package com.cloudcart.payments.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.cloudcart.payments.entity.Payment;

public interface PaymentRepository extends JpaRepository<Payment, String> {

    List<Payment> findByOrderId(String orderId);

}