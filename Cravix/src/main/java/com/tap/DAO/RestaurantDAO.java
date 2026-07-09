package com.tap.DAO;

import java.util.List;

import com.tap.model.Restaurant;

public interface RestaurantDAO {

    // Fetch all restaurants
    List<Restaurant> getAllRestaurants();

    // Fetch restaurant by ID
    Restaurant getRestaurantById(int restaurantId);

    // Fetch restaurants by Collection ID
    List<Restaurant> getRestaurantsByCollection(int collectionId);
}