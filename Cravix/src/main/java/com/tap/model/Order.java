package com.tap.model;

import java.time.LocalDateTime;

public class Order {
    
    private int orderId;
    private int userId;
    private double totalAmount;
    private String status;
    private String paymentMode;
    private String deliveryAddress;
    private LocalDateTime orderDate;
    private String restaurantName;
    
    public Order() {}

    public Order(int userId, double totalAmount, String status, String paymentMode, String deliveryAddress, LocalDateTime orderDate) {
        this.userId = userId;
        this.totalAmount = totalAmount;
        this.status = status;
        this.paymentMode = paymentMode;
        this.deliveryAddress = deliveryAddress;
        this.orderDate = orderDate;
    }
    
    public String getRestaurantName() {
        return restaurantName;
    }

    public void setRestaurantName(String restaurantName) {
        this.restaurantName = restaurantName;
    }
    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public double getTotalAmount() { return totalAmount; }
    public void setTotalAmount(double totalAmount) { this.totalAmount = totalAmount; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPaymentMode() { return paymentMode; }
    public void setPaymentMode(String paymentMode) { this.paymentMode = paymentMode; }

    public String getDeliveryAddress() { return deliveryAddress; }
    public void setDeliveryAddress(String deliveryAddress) { this.deliveryAddress = deliveryAddress; }

    public LocalDateTime getOrderDate() { return orderDate; }
    public void setOrderDate(LocalDateTime orderDate) { this.orderDate = orderDate; }

@Override
public String toString() {
    return "Order{" +
            "orderId=" + orderId +
            ", userId=" + userId +
            ", restaurantName=" + restaurantName +
            ", totalAmount=" + totalAmount +
            ", status='" + status + '\'' +
            ", paymentMode='" + paymentMode + '\'' +
            ", orderDate=" + orderDate +
            ", deliveryAddress='" + deliveryAddress + '\'' +
            '}';
}
}