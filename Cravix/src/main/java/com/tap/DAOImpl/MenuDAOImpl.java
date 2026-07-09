package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;
import com.tap.util.DBConnection;

public class MenuDAOImpl implements MenuDAO {

    @Override
    public List<Menu> getMenuByRestaurantId(int restaurantId) {

        List<Menu> menuList = new ArrayList<>();

        String query = "SELECT * FROM Menu WHERE RestaurantID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setInt(1, restaurantId);

            ResultSet rs = pstmt.executeQuery();

            while(rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getBigDecimal("Price"));
                menu.setImagePath(rs.getString("ImagePath"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setCategory(rs.getString("Category"));

                menuList.add(menu);
            }

            rs.close();
            pstmt.close();
            con.close();

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public Menu getMenuById(int menuId) {

        Menu menu = null;

        String query = "SELECT * FROM Menu WHERE MenuID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setInt(1, menuId);

            ResultSet rs = pstmt.executeQuery();

            if(rs.next()) {

                menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getBigDecimal("Price"));
                menu.setImagePath(rs.getString("ImagePath"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setCategory(rs.getString("Category"));
            }

            rs.close();
            pstmt.close();
            con.close();

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public boolean addMenu(Menu menu) {

        String query = "INSERT INTO Menu(RestaurantID,ItemName,Description,Price,ImagePath,IsAvailable,Category) VALUES(?,?,?,?,?,?,?)";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setInt(1, menu.getRestaurantId());
            pstmt.setString(2, menu.getItemName());
            pstmt.setString(3, menu.getDescription());
            pstmt.setBigDecimal(4, menu.getPrice());
            pstmt.setString(5, menu.getImagePath());
            pstmt.setBoolean(6, menu.isAvailable());
            pstmt.setString(7, menu.getCategory());

            return pstmt.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean updateMenu(Menu menu) {

        String query = "UPDATE Menu SET ItemName=?,Description=?,Price=?,ImagePath=?,IsAvailable=?,Category=? WHERE MenuID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setString(1, menu.getItemName());
            pstmt.setString(2, menu.getDescription());
            pstmt.setBigDecimal(3, menu.getPrice());
            pstmt.setString(4, menu.getImagePath());
            pstmt.setBoolean(5, menu.isAvailable());
            pstmt.setString(6, menu.getCategory());
            pstmt.setInt(7, menu.getMenuId());

            return pstmt.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public boolean deleteMenu(int menuId) {

        String query = "DELETE FROM Menu WHERE MenuID=?";

        try {

            Connection con = DBConnection.getConnection();

            PreparedStatement pstmt = con.prepareStatement(query);

            pstmt.setInt(1, menuId);

            return pstmt.executeUpdate() > 0;

        }
        catch(Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}