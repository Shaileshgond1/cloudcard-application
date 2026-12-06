
package com.cloudcart.orders;
import java.math.BigDecimal;
import java.math.RoundingMode;
import java.time.Instant;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;

import com.cloudcart.orders.client.UserClient;
import com.cloudcart.orders.client.CartClient;
import com.cloudcart.orders.client.ProductClient;
import com.cloudcart.orders.client.InventoryClient;
import com.cloudcart.orders.client.PaymentClient;

import com.cloudcart.orders.entity.Order;
import com.cloudcart.orders.repository.OrderRepository;

@RestController
@RequestMapping("/orders")
public class OrderController {

    private final ProductClient productClient;
    private final OrderRepository orderRepository;
    private final ObjectMapper objectMapper;
    private final InventoryClient inventoryClient;
    private final PaymentClient paymentClient;
    private final UserClient userClient;
    private final CartClient cartClient;

    public OrderController(
            OrderRepository orderRepository,
            ObjectMapper objectMapper,
            ProductClient productClient,
            InventoryClient inventoryClient,
            PaymentClient paymentClient,
            UserClient userClient,
            CartClient cartClient) {

        this.orderRepository = orderRepository;
        this.objectMapper = objectMapper;
        this.productClient = productClient;
        this.inventoryClient = inventoryClient;
        this.paymentClient = paymentClient;
        this.userClient = userClient;
        this.cartClient = cartClient;
    }

    @PostMapping
    public Map<String, Object> create(
            @RequestBody Map<String, Object> body) {

        // 1. Get customer ID
        String userId = String.valueOf(body.getOrDefault("userId", ""));

        if (userId.isBlank() || "null".equals(userId)) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "User ID is required"
            );
        }

        // 2. Validate customer through User Service
        userClient.getUserById(userId);

        // 3. Fetch customer's cart from Cart Service
        var cart = cartClient.getCartByUserId(userId);

        Map<String, Integer> cartItems = cart.getItems();

        if (cartItems == null || cartItems.isEmpty()) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, "Cart is empty"
            );
        }

        List<Map<String, Object>> validatedItems = new ArrayList<>();
        BigDecimal totalAmount = BigDecimal.ZERO;

        // 4. Process cart items
        for (Map.Entry<String, Integer> cartEntry : cartItems.entrySet()) {

            String productId = cartEntry.getKey();
            Integer quantityValue = cartEntry.getValue();

            if (productId == null || productId.isBlank()) {
                throw new ResponseStatusException(
                        HttpStatus.BAD_REQUEST, "Product ID is required"
                );
            }

            if (quantityValue == null || quantityValue <= 0) {
                throw new ResponseStatusException(
                        HttpStatus.BAD_REQUEST, "Quantity must be positive"
                );
            }

            int quantity = quantityValue;

            // Fetch product details
            var product = productClient.getProductById(productId);

            // Check available inventory
            var inventory = inventoryClient.getInventory(productId);

            if (inventory.getAvailable() < quantity) {
                throw new ResponseStatusException(
                        HttpStatus.CONFLICT,
                        "Insufficient stock for product: " + productId
                );
            }

            // Reserve inventory
            inventoryClient.reserveInventory(productId, quantity);

            // Calculate actual price
            BigDecimal price = product.getPrice();

            BigDecimal subtotal = price.multiply(
                    BigDecimal.valueOf(quantity)
            ).setScale(2, RoundingMode.HALF_UP);

            Map<String, Object> orderItem = new HashMap<>();
            orderItem.put("productId", product.getId());
            orderItem.put("productName", product.getName());
            orderItem.put("quantity", quantity);
            orderItem.put("price", price);
            orderItem.put("subtotal", subtotal);

            validatedItems.add(orderItem);
            totalAmount = totalAmount.add(subtotal);
        }

        // 5. Prepare order details
        Map<String, Object> orderDetails = new HashMap<>();
        orderDetails.put("userId", userId);
        orderDetails.put("items", validatedItems);
        orderDetails.put("totalAmount", totalAmount);

        // 6. Save order
        Order order = new Order(
                UUID.randomUUID().toString(),
                userId,
                "PENDING_PAYMENT",
                Instant.now(),
                toJson(orderDetails)
        );

        orderRepository.save(order);

        // 7. Process payment
        String outcome = String.valueOf(
                body.getOrDefault("outcome", "success")
        );

        var payment = paymentClient.processPayment(
                order.getId(),
                outcome
        );

        // 8. Update order status
        if ("SUCCESS".equalsIgnoreCase(payment.getStatus())) {

            order.setStatus("CONFIRMED");

        } else {

            order.setStatus("PAYMENT_FAILED");

            // Restore reserved inventory after failed payment
            for (Map<String, Object> item : validatedItems) {

                String productId = String.valueOf(item.get("productId"));
                int quantity = ((Number) item.get("quantity")).intValue();

                inventoryClient.releaseInventory(productId, quantity);
            }
        }

        // 9. Save updated order
        orderRepository.save(order);

        // 10. Return response
        Map<String, Object> response = toResponse(order);
        response.put("payment", payment);

        return response;
    }

    @GetMapping("/{userId}")
    public List<Map<String, Object>> byUser(
            @PathVariable String userId) {

        return orderRepository.findByUserId(userId)
                .stream()
                .map(this::toResponse)
                .toList();
    }

    @PatchMapping("/{orderId}/status")
    public Map<String, Object> update(
            @PathVariable String orderId,
            @RequestBody Map<String, String> body) {

        Order order = orderRepository.findById(orderId)
                .orElseThrow(() -> new ResponseStatusException(
                        HttpStatus.NOT_FOUND, "Order not found"
                ));

        order.setStatus(body.getOrDefault("status", "PROCESSING"));

        orderRepository.save(order);

        return toResponse(order);
    }

    private String toJson(Map<String, Object> body) {

        try {
            return objectMapper.writeValueAsString(body);

        } catch (JsonProcessingException e) {
            throw new IllegalArgumentException("Invalid order data", e);
        }
    }

    private Map<String, Object> toResponse(Order order) {

        try {
            Map<String, Object> response = objectMapper.readValue(
                    order.getOrderDetails(),
                    new com.fasterxml.jackson.core.type.TypeReference<
                            Map<String, Object>>() {}
            );

            response.put("id", order.getId());
            response.put("status", order.getStatus());
            response.put("createdAt", order.getCreatedAt().toString());

            return response;

        } catch (JsonProcessingException e) {
            throw new IllegalStateException("Unable to read order data", e);
        }
    }
}
