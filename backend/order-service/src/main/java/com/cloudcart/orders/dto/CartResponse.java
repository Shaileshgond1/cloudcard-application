
package com.cloudcart.orders.dto;

import java.util.Map;

public class CartResponse {

    private String userId;
    private Map<String, Integer> items;

    public CartResponse() {
    }

    public String getUserId() {
        return userId;
    }

    public void setUserId(String userId) {
        this.userId = userId;
    }

    public Map<String, Integer> getItems() {
        return items;
    }

    public void setItems(Map<String, Integer> items) {
        this.items = items;
    }
}
