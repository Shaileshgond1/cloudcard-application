
package com.cloudcart.inventory;

import java.util.Map;

import org.springframework.web.bind.annotation.*;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;

import com.cloudcart.inventory.entity.Inventory;
import com.cloudcart.inventory.repository.InventoryRepository;

@RestController
@RequestMapping("/inventory")
public class InventoryController {

    private final InventoryRepository inventoryRepository;

    public InventoryController(InventoryRepository inventoryRepository) {
        this.inventoryRepository = inventoryRepository;
    }

    @GetMapping("/{productId}")
    public Map<String, Object> get(@PathVariable String productId) {

        Inventory inventory = inventoryRepository.findById(productId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Product inventory not found"
            ));

        return Map.of(
            "productId", productId,
            "available", inventory.getQuantity()
        );
    }

    @PutMapping("/{productId}")
    public Map<String, Object> update(
            @PathVariable String productId,
            @RequestBody Map<String, Integer> body) {

        int qty = body.getOrDefault("quantity", 0);

        if (qty < 0) {
            throw new IllegalArgumentException(
                "quantity cannot be negative"
            );
        }

        Inventory inventory = inventoryRepository.findById(productId)
            .orElseGet(() -> new Inventory(productId, 0));

        inventory.setQuantity(qty);
        inventoryRepository.save(inventory);

        return get(productId);
    }
    

@PostMapping("/{productId}/release")
public Map<String, Object> release(
        @PathVariable String productId,
        @RequestBody Map<String, Integer> body) {

    int qty = body.getOrDefault("quantity", 0);

    if (qty < 1) {
        throw new ResponseStatusException(
            HttpStatus.BAD_REQUEST,
            "Quantity must be positive"
        );
    }

    Inventory inventory = inventoryRepository.findById(productId)
        .orElseThrow(() -> new ResponseStatusException(
            HttpStatus.NOT_FOUND,
            "Product inventory not found"
        ));

    // Restore reserved stock
    inventory.setQuantity(inventory.getQuantity() + qty);

    inventoryRepository.save(inventory);

    return get(productId);
}


    @PostMapping("/{productId}/reserve")
    public Map<String, Object> reserve(
            @PathVariable String productId,
            @RequestBody Map<String, Integer> body) {

        int qty = body.getOrDefault("quantity", 1);

        if (qty < 1) {
            throw new IllegalArgumentException(
                "quantity must be positive"
            );
        }

        Inventory inventory = inventoryRepository.findById(productId)
            .orElseThrow(() -> new ResponseStatusException(
                HttpStatus.NOT_FOUND, "Product inventory not found"
            ));

        if (inventory.getQuantity() < qty) {
            throw new ResponseStatusException(
                HttpStatus.CONFLICT, "Insufficient stock"
            );
        }

        inventory.setQuantity(inventory.getQuantity() - qty);
        inventoryRepository.save(inventory);

        return get(productId);
    }
}
