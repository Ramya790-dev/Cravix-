package com.tap.model;

public class Checkout {
    
    private int checkoutId;
    private int userId;
    private String paymentMethod;
    private String deliveryAddress;
    private double totalAmount;

    public Checkout() {}

    public Checkout(int userId, String paymentMethod, String deliveryAddress, double totalAmount) {
        this.userId = userId;
        this.paymentMethod = paymentMethod;
        this.deliveryAddress = deliveryAddress;
        this.totalAmount = totalAmount;
    }

    public int getCheckoutId() {
        return checkoutId;
    }

    public void setCheckoutId(int checkoutId) {
        this.checkoutId = checkoutId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    @Override
    public String toString() {
        return "Checkout [checkoutId=" + checkoutId + ", userId=" + userId + ", paymentMethod=" + paymentMethod
                + ", deliveryAddress=" + deliveryAddress + ", totalAmount=" + totalAmount + "]";
    }
}
