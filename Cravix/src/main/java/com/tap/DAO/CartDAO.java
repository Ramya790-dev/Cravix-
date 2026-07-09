package com.tap.DAO;

import java.util.List;

import com.tap.model.Cart;

public interface CartDAO {

    boolean addItem(Cart cart);

    boolean updateItem(Cart cart);

    boolean updateQuantity(int cartId, int quantity);

    boolean removeItem(int cartId);

    Cart getCartItem(int userId, int menuId);

    List<Cart> getCartItems(int userId);

    boolean clearCart(int userId);


}
