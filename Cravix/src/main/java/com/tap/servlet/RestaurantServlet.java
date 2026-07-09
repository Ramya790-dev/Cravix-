package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RestaurantServlet")
public class RestaurantServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private RestaurantDAO restaurantDAO;

    @Override
    public void init() throws ServletException {
        restaurantDAO = new RestaurantDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        // Read collectionId from URL
        String collectionIdParam = request.getParameter("collectionId");

        List<Restaurant> restaurants;

        if (collectionIdParam != null && !collectionIdParam.isEmpty()) {

            int collectionId = Integer.parseInt(collectionIdParam);

            // Fetch restaurants for selected collection
            restaurants = restaurantDAO.getRestaurantsByCollection(collectionId);

        } else {

            // Fetch all restaurants
            restaurants = restaurantDAO.getAllRestaurants();
        }

        // Store list in request scope
        request.setAttribute("allRestaurant", restaurants);

        // Forward to JSP
        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/restaurant.jsp");

        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}