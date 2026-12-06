
package com.cloudcart.orders.client;

import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import com.cloudcart.orders.dto.PaymentResponse;

import java.util.Map;

@Component
public class PaymentClient {

    private final RestClient paymentRestClient;

    public PaymentClient(RestClient.Builder builder) {
        this.paymentRestClient = builder
                .baseUrl("http://localhost:8086")
                .build();
    }

    public PaymentResponse processPayment(String orderId, String outcome) {

        Map<String, String> request = Map.of(
                "orderId", orderId,
                "outcome", outcome
        );

        return paymentRestClient.post()
                .uri("/payments/mock")
                .body(request)
                .retrieve()
                .body(PaymentResponse.class);
    }
}
