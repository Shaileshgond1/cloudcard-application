
package com.cloudcart.orders.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cloudcart.orders.entity.Order;

public interface OrderRepository extends JpaRepository<Order, String> {

    List<Order> findByUserId(String userId);
}
