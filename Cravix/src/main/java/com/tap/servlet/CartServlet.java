package com.tap.servlet;

import java.io.IOException;

import com.tap.DAO.CartDAO;
import com.tap.DAOImpl.CartDAOImpl;
import com.tap.model.Cart;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CartServlet")
public class CartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Ensure a session exists (create if missing)
        HttpSession session = request.getSession(true);

        // Retrieve logged user from session
        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            // Store original request URL for redirection after successful login
            String originalUrl = request.getRequestURI() + (request.getQueryString() != null ? "?" + request.getQueryString() : "");
            session.setAttribute("postLoginRedirect", originalUrl);
            // Store the intended menuId for after login
            String pendingMenuId = request.getParameter("menuId");
            session.setAttribute("pendingMenuId", pendingMenuId);
            response.sendRedirect("login");
            return;
        }

        int userId = user.getUserId();
        int menuId;

        try {
            menuId = Integer.parseInt(request.getParameter("menuId"));
        } catch (NumberFormatException e) {
            response.sendRedirect("RestaurantServlet");
            return;
        }

        Cart existingCart = cartDAO.getCartItem(userId, menuId);

        if (existingCart != null) {

            System.out.println("Item already exists. Updating quantity...");

            existingCart.setQuantity(existingCart.getQuantity() + 1);

            cartDAO.updateItem(existingCart);

        } else {

            System.out.println("Adding new item to cart...");

            Cart cart = new Cart();

            cart.setUserId(userId);
            cart.setMenuId(menuId);
            cart.setQuantity(1);

            boolean result = cartDAO.addItem(cart);

            System.out.println("Insert Result : " + result);
        }

        response.sendRedirect("ViewCartServlet");
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("ViewCartServlet");

    }
}
