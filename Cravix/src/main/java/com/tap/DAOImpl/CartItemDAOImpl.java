package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.CartItemDAO;
import com.tap.model.CartItem;
import com.tap.util.DBConnection;

public class CartItemDAOImpl implements CartItemDAO {

	private static final String GET_CART_ITEMS_WITH_DETAILS =
			"SELECT c.cartId, c.userId, c.menuId, c.quantity, " +
			"m.itemName, m.imagePath, m.price, m.restaurantId " +
			"FROM cart c " +
			"JOIN menu m ON c.menuId = m.menuId " +
			"WHERE c.userId = ?";

    @Override
    public List<CartItem> getCartItemsWithDetails(int userId) {
        List<CartItem> cartItems = new ArrayList<>();
        Connection connection = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;

        try {
            connection = DBConnection.getConnection();
            pstmt = connection.prepareStatement(GET_CART_ITEMS_WITH_DETAILS);
            pstmt.setInt(1, userId);
            
            rs = pstmt.executeQuery();

            while (rs.next()) {
                CartItem item = new CartItem();
                item.setCartId(rs.getInt("cartId"));
                item.setUserId(rs.getInt("userId"));
                item.setMenuId(rs.getInt("menuId"));
                item.setRestaurantId(rs.getInt("restaurantId"));
                item.setQuantity(rs.getInt("quantity"));
                item.setItemName(rs.getString("itemName"));
                item.setImagePath(rs.getString("imagePath"));
                
                double price = rs.getDouble("price");
                item.setPrice(price);
                
                cartItems.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }

        return cartItems;
    }
}
