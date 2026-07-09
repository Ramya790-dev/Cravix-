package com.tap.DAO;

import com.tap.model.User;

public interface UserDAO {
    boolean registerUser(User user);
    User    loginUser(String email, String password);
    boolean updateUserProfile(User user);
    boolean updateCoins(int userId, int coins);
    int getCoins(int userId);
}
