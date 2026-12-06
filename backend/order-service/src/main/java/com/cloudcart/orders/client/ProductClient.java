package com.cloudcart.orders.client;

import org.springframework.stereotype.Component;
import org.springframework.web.client.RestClient;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import com.cloudcart.orders.dto.ProductResponse;

@Component
public class ProductClient {

    private final RestClient productRestClient;

    public ProductClient(RestClient productRestClient) {
        this.productRestClient = productRestClient;
    }

//    public ProductResponse getProductById(String productId) {
//
//        return productRestClient.get()
//                .uri("/products/{id}", productId)
//                .retrieve()
//                .body(ProductResponse.class);
//    }
    
//    public ProductResponse getProductById(String productId) {
//
//        try {
//            return productRestClient.get()
//                    .uri("/products/{id}", productId)
//                    .retrieve()
//                    .body(ProductResponse.class);
//
//        } catch (org.springframework.web.client.HttpClientErrorException.NotFound ex) {
//
//            throw new ResponseStatusException(
//                    HttpStatus.NOT_FOUND,
//                    "Product not found: " + productId
//            );
//        }
//    }   
    
    public ProductResponse getProductById(String productId) {

        try {
            return productRestClient.get()
                    .uri("/products/{id}", productId)
                    .retrieve()
                    .body(ProductResponse.class);

        } catch (org.springframework.web.client.HttpClientErrorException.NotFound ex) {

            throw new ResponseStatusException(
                    HttpStatus.NOT_FOUND,
                    "Product not found: " + productId
            );

        } catch (org.springframework.web.client.ResourceAccessException ex) {

            throw new ResponseStatusException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "Product Service is currently unavailable"
            );
        }
    }
    
    
}