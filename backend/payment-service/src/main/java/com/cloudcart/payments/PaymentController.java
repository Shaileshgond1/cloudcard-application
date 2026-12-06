package com.cloudcart.payments;

import java.time.Instant;
import java.util.List;
import java.util.Map;
import java.util.UUID;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;

import com.cloudcart.payments.entity.Payment;
import com.cloudcart.payments.repository.PaymentRepository;

@RestController
@RequestMapping("/payments")
public class PaymentController {

    private final PaymentRepository paymentRepository;

    public PaymentController(PaymentRepository paymentRepository) {
        this.paymentRepository = paymentRepository;
    }

    @PostMapping("/mock")
    public Map<String, Object> pay(@RequestBody Map<String, Object> body) {

        String orderId = String.valueOf(body.getOrDefault("orderId", ""));

        if (orderId.isBlank()) {
            throw new ResponseStatusException(
                HttpStatus.BAD_REQUEST, "orderId is required"
            );
        }

        boolean success = !"fail".equalsIgnoreCase(
            String.valueOf(body.getOrDefault("outcome", "success"))
        );

        Payment payment = new Payment(
            UUID.randomUUID().toString(),
            orderId,
            success ? "SUCCESS" : "FAILED",
            "MOCK",
            success ? "Mock payment approved" : "Mock payment declined",
            Instant.now()
        );

        paymentRepository.save(payment);

        return toResponse(payment);
    }

    @GetMapping("/{paymentId}")
    public Map<String, Object> getPayment(@PathVariable String paymentId) {

        Payment payment = paymentRepository.findById(paymentId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Payment not found"
            ));

        return toResponse(payment);
    }

    @GetMapping("/order/{orderId}")
    public List<Map<String, Object>> getPaymentsByOrder(
            @PathVariable String orderId) {

        return paymentRepository.findByOrderId(orderId)
            .stream()
            .map(this::toResponse)
            .toList();
    }

    private Map<String, Object> toResponse(Payment payment) {

        return Map.of(
            "paymentId", payment.getPaymentId(),
            "orderId", payment.getOrderId(),
            "status", payment.getStatus(),
            "mode", payment.getMode(),
            "message", payment.getMessage(),
            "createdAt", payment.getCreatedAt().toString()
        );
    }
}