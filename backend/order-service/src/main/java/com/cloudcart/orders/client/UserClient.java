
package com.cloudcart.orders.client;

import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.web.client.HttpClientErrorException;
import org.springframework.web.client.ResourceAccessException;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.http.HttpStatus;

import com.cloudcart.orders.dto.UserResponse;

@Component
public class UserClient {

    private final RestClient userRestClient;

    public UserClient(RestClient.Builder builder) {
        this.userRestClient = builder
                .baseUrl("http://localhost:8081")
                .build();
    }

    public UserResponse getUserById(String userId) {

        try {
            return userRestClient.get()
                    .uri("/users/{userId}", userId)
                    .retrieve()
                    .body(UserResponse.class);

        } catch (HttpClientErrorException.NotFound ex) {

            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "User not found: " + userId
            );

        } catch (ResourceAccessException ex) {

            throw new ResponseStatusException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "User Service is currently unavailable"
            );
        }
    }
}
