package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.tap.DAO.CheckoutDAO;
import com.tap.model.Checkout;
import com.tap.util.DBConnection;

public class CheckoutDAOImpl implements CheckoutDAO {

    private static final String SAVE_CHECKOUT = "INSERT INTO checkout (userId, paymentMethod, deliveryAddress, totalAmount) VALUES (?, ?, ?, ?)";

    @Override
    public boolean saveCheckout(Checkout checkout) {
        boolean isSaved = false;
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(SAVE_CHECKOUT)) {
            
            pstmt.setInt(1, checkout.getUserId());
            pstmt.setString(2, checkout.getPaymentMethod());
            pstmt.setString(3, checkout.getDeliveryAddress());
            pstmt.setDouble(4, checkout.getTotalAmount());
            
            int res = pstmt.executeUpdate();
            if (res > 0) {
                isSaved = true;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return isSaved;
    }
}
