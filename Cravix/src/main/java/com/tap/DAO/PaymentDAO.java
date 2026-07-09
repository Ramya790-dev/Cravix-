package com.tap.DAO;

import java.util.List;
import com.tap.model.Payment;

public interface PaymentDAO {

    boolean addPayment(Payment payment);

    Payment getPaymentByOrderId(int orderId);

    List<Payment> getPaymentsByUserId(int userId);

}