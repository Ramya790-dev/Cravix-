package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;

import com.tap.DAO.UserDAO;
import com.tap.model.User;
import com.tap.util.DBConnection;

public class UserDAOImpl implements UserDAO {

    @Override
    public boolean registerUser(User user) {

        String sqlWithPhone = "INSERT INTO User(username,password,email,phone,address,role,createDate,lastLoginDate) "
                            + "VALUES(?,?,?,?,?,?,NOW(),NOW())";
        String sqlWithoutPhone = "INSERT INTO User(username,password,email,address,role,createDate,lastLoginDate) "
                               + "VALUES(?,?,?,?,?,NOW(),NOW())";

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                return false;
            }

            try (PreparedStatement ps = con.prepareStatement(sqlWithPhone)) {
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());
                ps.setString(3, user.getEmail());
                ps.setString(4, user.getPhone());
                ps.setString(5, user.getAddress());
                ps.setString(6, user.getRole());

                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                if (!isUnknownColumn(e)) {
                    throw e;
                }
            }

            try (PreparedStatement ps = con.prepareStatement(sqlWithoutPhone)) {
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPassword());
                ps.setString(3, user.getEmail());
                ps.setString(4, user.getAddress());
                ps.setString(5, user.getRole());

                return ps.executeUpdate() > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    @Override
    public User loginUser(String email, String password) {

        String sql = "SELECT * FROM User WHERE email=? AND password=?";

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                return null;
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, email);
                ps.setString(2, password);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    User user = new User();

                    user.setUserId(rs.getInt("userId"));
                    user.setUsername(rs.getString("username"));
                    user.setPassword(rs.getString("password"));
                    user.setEmail(rs.getString("email"));
                    user.setPhone(getOptionalString(rs, "phone"));
                    user.setAddress(rs.getString("address"));
                    user.setRole(rs.getString("role"));
                    user.setCreateDate(rs.getTimestamp("createDate"));
                    user.setLastLoginDate(rs.getTimestamp("lastLoginDate"));
                    user.setCoins(rs.getInt("Coins"));

                    return user;
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public boolean updateUserProfile(User user) {

        String sqlWithPhone = "UPDATE User SET username=?, phone=?, address=? WHERE userId=?";
        String sqlWithoutPhone = "UPDATE User SET username=?, address=? WHERE userId=?";

        try (Connection con = DBConnection.getConnection()) {
            if (con == null) {
                return false;
            }

            try (PreparedStatement ps = con.prepareStatement(sqlWithPhone)) {
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getPhone());
                ps.setString(3, user.getAddress());
                ps.setInt(4, user.getUserId());

                return ps.executeUpdate() > 0;
            } catch (SQLException e) {
                if (!isUnknownColumn(e)) {
                    throw e;
                }
            }

            try (PreparedStatement ps = con.prepareStatement(sqlWithoutPhone)) {
                ps.setString(1, user.getUsername());
                ps.setString(2, user.getAddress());
                ps.setInt(3, user.getUserId());

                return ps.executeUpdate() > 0;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    private String getOptionalString(ResultSet rs, String columnName) throws SQLException {
        ResultSetMetaData metaData = rs.getMetaData();

        for (int i = 1; i <= metaData.getColumnCount(); i++) {
            if (columnName.equalsIgnoreCase(metaData.getColumnLabel(i))) {
                return rs.getString(columnName);
            }
        }

        return "";
    }

    private boolean isUnknownColumn(SQLException e) {
        String message = e.getMessage() == null ? "" : e.getMessage().toLowerCase();
        return "42S22".equals(e.getSQLState()) || message.contains("unknown column");
    }
    @Override
    public boolean updateCoins(int userId, int coins) {

        String sql = "UPDATE User SET Coins=? WHERE userId=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, coins);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
    @Override
    public int getCoins(int userId) {

        int coins = 0;

        String sql = "SELECT Coins FROM User WHERE userId=?";

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
                coins = rs.getInt("Coins");
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return coins;
    }
    
}

