
package com.cloudcart.orders.client;

import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.client.RestClient;
import org.springframework.web.server.ResponseStatusException;

import com.cloudcart.orders.dto.CartResponse;

@Component
public class CartClient {

    private final RestClient cartRestClient;

    public CartClient(RestClient.Builder builder) {
        this.cartRestClient = builder
                .baseUrl("http://localhost:8083")
                .build();
    }

    public CartResponse getCartByUserId(String userId) {

        try {
            return cartRestClient.get()
                    .uri("/cart/{userId}", userId)
                    .retrieve()
                    .body(CartResponse.class);

        } catch (ResourceAccessException ex) {

            throw new ResponseStatusException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "Cart Service is currently unavailable"
            );
        }
    }
}
