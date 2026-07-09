package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.CartDAO;
import com.tap.model.Cart;
import com.tap.util.DBConnection;

public class CartDAOImpl implements CartDAO {

	@Override
	public boolean addItem(Cart cart) {

	    String query = "INSERT INTO Cart(UserID, MenuID, Quantity) VALUES (?, ?, ?)";

	    try (Connection con = DBConnection.getConnection();
	         PreparedStatement pstmt = con.prepareStatement(query)) {

	        System.out.println("===== ADD ITEM =====");
	        System.out.println("UserID   : " + cart.getUserId());
	        System.out.println("MenuID   : " + cart.getMenuId());
	        System.out.println("Quantity : " + cart.getQuantity());

	        pstmt.setInt(1, cart.getUserId());
	        pstmt.setInt(2, cart.getMenuId());
	        pstmt.setInt(3, cart.getQuantity());

	        int rows = pstmt.executeUpdate();

	        System.out.println("Rows Inserted : " + rows);

	        return rows > 0;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return false;
	}

    @Override
    public boolean updateItem(Cart cart) {

        String query = "UPDATE Cart SET Quantity=? WHERE CartID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, cart.getQuantity());
            pstmt.setInt(2, cart.getCartId());

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    
    @Override
    public boolean updateQuantity(int cartId, int quantity) {

        String query = "UPDATE Cart SET Quantity=? WHERE CartID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, quantity);
            pstmt.setInt(2, cartId);

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean removeItem(int cartId) {

        String query = "DELETE FROM Cart WHERE CartID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, cartId);

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public Cart getCartItem(int userId, int menuId) {

        Cart cart = null;

        String query = "SELECT * FROM Cart WHERE UserID=? AND MenuID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, userId);
            pstmt.setInt(2, menuId);

            ResultSet rs = pstmt.executeQuery();

            if (rs.next()) {

                cart = new Cart();

                cart.setCartId(rs.getInt("CartID"));
                cart.setUserId(rs.getInt("UserID"));
                cart.setMenuId(rs.getInt("MenuID"));
                cart.setQuantity(rs.getInt("Quantity"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cart;
    }

    @Override
    public List<Cart> getCartItems(int userId) {

        List<Cart> cartList = new ArrayList<>();

        String query = "SELECT * FROM Cart WHERE UserID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, userId);

            ResultSet rs = pstmt.executeQuery();

            while (rs.next()) {

                Cart cart = new Cart();

                cart.setCartId(rs.getInt("CartID"));
                cart.setUserId(rs.getInt("UserID"));
                cart.setMenuId(rs.getInt("MenuID"));
                cart.setQuantity(rs.getInt("Quantity"));

                cartList.add(cart);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return cartList;
    }

    @Override
    public boolean clearCart(int userId) {

        String query = "DELETE FROM Cart WHERE UserID=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pstmt = con.prepareStatement(query)) {

            pstmt.setInt(1, userId);

            return pstmt.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}