package com.cloudcart.orders.client;

import java.util.Map;

import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;

import com.cloudcart.orders.dto.InventoryResponse;

@Component
public class InventoryClient {

    private final RestClient inventoryRestClient;

    public InventoryClient(RestClient.Builder builder) {
        this.inventoryRestClient = builder
                .baseUrl("http://localhost:8084")
                .build();
    }

    // Fetch available stock
    public InventoryResponse getInventory(String productId) {

        return inventoryRestClient.get()
                .uri("/inventory/{productId}", productId)
                .retrieve()
                .body(InventoryResponse.class);
    }

    // Reserve stock
    public void reserveInventory(String productId, int quantity) {

        inventoryRestClient.post()
                .uri("/inventory/{productId}/reserve", productId)
                .body(Map.of("quantity", quantity))
                .retrieve()
                .toBodilessEntity();
    }
    
 // Release reserved stock
    public void releaseInventory(String productId, int quantity) {

        inventoryRestClient.post()
                .uri("/inventory/{productId}/release", productId)
                .body(Map.of("quantity", quantity))
                .retrieve()
                .toBodilessEntity();
    }
}