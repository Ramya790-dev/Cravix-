package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderDAO;
import com.tap.model.Order;
import com.tap.util.DBConnection;

public class OrderDAOImpl implements OrderDAO {

	private static final String GET_ORDERS_BY_USER =
			"SELECT o.*, r.Name AS RestaurantName " +
			"FROM OrderTable o " +
			"JOIN Restaurant r ON o.RestaurantID = r.RestaurantID " +
			"WHERE o.UserID = ? " +
			"ORDER BY o.OrderDate DESC";
	private static final String ADD_ORDER =
		    "INSERT INTO OrderTable(UserID, RestaurantID, TotalAmount, Status, PaymentMethod, DeliveryAddress) "
		    		  + "VALUES (?, ?, ?, ?, ?, ?)";
	@Override
	public int addOrder(Order order) {

	    int orderId = -1;

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement pstmt =
	                 con.prepareStatement(ADD_ORDER, Statement.RETURN_GENERATED_KEYS)) {

	      

	        pstmt.setInt(1, order.getUserId());
	        pstmt.setString(2, order.getRestaurantName());
	        pstmt.setDouble(3, order.getTotalAmount());
	        pstmt.setString(4, order.getStatus());
	        pstmt.setString(5, order.getPaymentMode());
	        pstmt.setString(6, order.getDeliveryAddress());
	        
	        int res = pstmt.executeUpdate();
	        System.out.println("Rows Inserted = " + res);

	        System.out.println("Rows Inserted : " + res);

	        if (res > 0) {

	            ResultSet rs = pstmt.getGeneratedKeys();

	            if (rs.next()) {

	                orderId = rs.getInt(1);

	                System.out.println("Generated Order ID : " + orderId);
	            }
	        }

	    } catch (SQLException e) {

	        System.out.println("===== SQL ERROR =====");
	        e.printStackTrace();
	    }

	    return orderId;
	}

    @Override
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(GET_ORDERS_BY_USER)) {
            
            pstmt.setInt(1, userId);
            try (ResultSet rs = pstmt.executeQuery()) {
            	while (rs.next()) {

            	    Order order = new Order();

            	    order.setOrderId(rs.getInt("OrderID"));
            	    order.setUserId(rs.getInt("UserID"));
            	    order.setRestaurantName(rs.getString("RestaurantName"));            	    
            	    order.setTotalAmount(rs.getDouble("TotalAmount"));
            	    order.setStatus(rs.getString("Status"));
            	    order.setPaymentMode(rs.getString("PaymentMethod"));
            	    

            	    if (rs.getTimestamp("OrderDate") != null) {
            	        order.setOrderDate(rs.getTimestamp("OrderDate").toLocalDateTime());
            	    }

            	    orders.add(order);
            	}
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
}
