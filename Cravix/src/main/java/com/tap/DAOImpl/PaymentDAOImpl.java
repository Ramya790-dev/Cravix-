package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.PaymentDAO;
import com.tap.model.Payment;
import com.tap.util.DBConnection;

public class PaymentDAOImpl implements PaymentDAO {

    @Override
    public boolean addPayment(Payment payment) {

        String sql = "INSERT INTO Payment(UserID,OrderID,Amount,PaymentMethod,TransactionID,PaymentStatus) VALUES(?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setInt(1, payment.getUserId());
            pstmt.setInt(2, payment.getOrderId());
            pstmt.setDouble(3, payment.getAmount());
            pstmt.setString(4, payment.getPaymentMethod());
            pstmt.setString(5, payment.getTransactionId());
            pstmt.setString(6, payment.getPaymentStatus());

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {

            e.printStackTrace();
        }

        return false;
    }

    @Override
    public Payment getPaymentByOrderId(int orderId) {

        Payment payment = null;

        String sql = "SELECT * FROM Payment WHERE OrderID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setInt(1, orderId);

            ResultSet rs = pstmt.executeQuery();

            if(rs.next()){

                payment = new Payment();

                payment.setPaymentId(rs.getInt("PaymentID"));
                payment.setOrderId(rs.getInt("OrderID"));
                payment.setUserId(rs.getInt("UserID"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setPaymentMethod(rs.getString("PaymentMethod"));
                payment.setTransactionId(rs.getString("TransactionID"));
                payment.setPaymentStatus(rs.getString("PaymentStatus"));
                payment.setPaymentDate(rs.getTimestamp("PaymentDate"));

            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return payment;
    }

    @Override
    public List<Payment> getPaymentsByUserId(int userId) {

        List<Payment> payments = new ArrayList<>();

        String sql = "SELECT * FROM Payment WHERE UserID=? ORDER BY PaymentDate DESC";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(sql);

            pstmt.setInt(1, userId);

            ResultSet rs = pstmt.executeQuery();

            while(rs.next()){

                Payment payment = new Payment();

                payment.setPaymentId(rs.getInt("PaymentID"));
                payment.setOrderId(rs.getInt("OrderID"));
                payment.setUserId(rs.getInt("UserID"));
                payment.setAmount(rs.getDouble("Amount"));
                payment.setPaymentMethod(rs.getString("PaymentMethod"));
                payment.setTransactionId(rs.getString("TransactionID"));
                payment.setPaymentStatus(rs.getString("PaymentStatus"));
                payment.setPaymentDate(rs.getTimestamp("PaymentDate"));

                payments.add(payment);
            }

        } catch (Exception e) {

            e.printStackTrace();
        }

        return payments;
    }

}