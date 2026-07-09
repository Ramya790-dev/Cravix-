package com.tap.DAO;

import java.util.List;
import com.tap.model.Menu;

public interface MenuDAO {

    // Fetch all menu items of a restaurant
    List<Menu> getMenuByRestaurantId(int restaurantId);

    // Fetch a single menu item
    Menu getMenuById(int menuId);

    // Add a menu item
    boolean addMenu(Menu menu);

    // Update a menu item
    boolean updateMenu(Menu menu);

    // Delete a menu item
    boolean deleteMenu(int menuId);
}