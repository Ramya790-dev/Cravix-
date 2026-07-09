package com.tap.DAO;

import java.util.List;
import com.tap.model.CartItem;

public interface CartItemDAO {
    List<CartItem> getCartItemsWithDetails(int userId);
}
