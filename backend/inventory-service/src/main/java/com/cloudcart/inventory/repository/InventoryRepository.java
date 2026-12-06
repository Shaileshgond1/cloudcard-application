
package com.cloudcart.inventory.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.cloudcart.inventory.entity.Inventory;

public interface InventoryRepository extends JpaRepository<Inventory, String> {
}
