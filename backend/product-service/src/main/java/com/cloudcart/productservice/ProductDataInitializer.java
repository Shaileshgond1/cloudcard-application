
package com.cloudcart.productservice;

import java.util.List;

import org.springframework.boot.CommandLineRunner;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import com.cloudcart.products.entity.Product;
import com.cloudcart.products.repository.ProductRepository;

@Configuration
public class ProductDataInitializer {

    @Bean
    CommandLineRunner initializeProducts(ProductRepository repository) {

        return args -> {

            if (repository.count() == 0) {

                List<Product> products = List.of(

                    new Product(
                        "p-100",
                        "Everyday Backpack",
                        "Durable 20L backpack",
                        "Accessories",
                        39.99,
                        "/products/backpack.png"
                    ),

                    new Product(
                        "p-101",
                        "Wireless Headphones",
                        "Over-ear Bluetooth headphones",
                        "Electronics",
                        79.00,
                        "/products/headphones.png"
                    ),

                    new Product(
                        "p-102",
                        "Ceramic Coffee Mug",
                        "Minimal 350ml ceramic mug",
                        "Home",
                        12.50,
                        "/products/mug.png"
                    ),

                    new Product(
                        "p-103",
                        "Running Sneakers",
                        "Lightweight daily running shoes",
                        "Fashion",
                        64.95,
                        "/products/sneakers.png"
                    )
                );

                repository.saveAll(products);

                System.out.println("CloudCart products inserted successfully!");
            }
        };
    }
}
