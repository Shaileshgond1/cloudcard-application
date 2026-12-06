package com.cloudcart.orders.dto;

public class InventoryResponse {

    private String productId;
    private int available;

    public InventoryResponse() {
    }

    public String getProductId() {
        return productId;
    }

    public void setProductId(String productId) {
        this.productId = productId;
    }

    public int getAvailable() {
        return available;
    }

    public void setAvailable(int available) {
        this.available = available;
    }
}