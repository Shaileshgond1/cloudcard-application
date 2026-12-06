package com.cloudcart.products.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import com.cloudcart.products.entity.Product;

public interface ProductRepository extends JpaRepository<Product, String> {

}