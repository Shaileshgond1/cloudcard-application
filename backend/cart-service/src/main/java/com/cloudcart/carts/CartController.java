
package com.cloudcart.carts;

import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.stream.Collectors;

import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.bind.annotation.*;

import com.cloudcart.carts.entity.CartItem;
import com.cloudcart.carts.repository.CartRepository;

@RestController
@RequestMapping("/cart")
public class CartController {

    private final CartRepository cartRepository;

    public CartController(CartRepository cartRepository) {
        this.cartRepository = cartRepository;
    }

    @GetMapping("/{userId}")
    public Map<String, Object> get(@PathVariable String userId) {

        List<CartItem> items = cartRepository.findByUserId(userId);

        Map<String, Integer> cartItems = items.stream()
            .collect(Collectors.toMap(
                CartItem::getProductId,
                CartItem::getQuantity,
                Integer::sum
            ));

        return Map.of(
            "userId", userId,
            "items", cartItems
        );
    }

    @PostMapping("/{userId}/items")
    @Transactional
    public Map<String, Object> add(
            @PathVariable String userId,
            @RequestBody Map<String, Object> body) {

        String productId = String.valueOf(body.get("productId"));

        int quantity = Integer.parseInt(
            String.valueOf(body.getOrDefault("quantity", 1))
        );

        if (productId.equals("null") || productId.isBlank()) {
            throw new IllegalArgumentException("productId is required");
        }

        if (quantity < 1) {
            throw new IllegalArgumentException("quantity must be positive");
        }

        CartItem item = cartRepository
            .findByUserIdAndProductId(userId, productId)
            .orElseGet(() -> new CartItem(
                UUID.randomUUID().toString(),
                userId,
                productId,
                0
            ));

        item.setQuantity(item.getQuantity() + quantity);

        cartRepository.saveAndFlush(item);

        return get(userId);
    }

    @DeleteMapping("/{userId}/items/{productId}")
    @Transactional
    public Map<String, Object> remove(
            @PathVariable String userId,
            @PathVariable String productId) {

        cartRepository.findByUserIdAndProductId(userId, productId)
            .ifPresent(cartRepository::delete);

        return get(userId);
    }
}
