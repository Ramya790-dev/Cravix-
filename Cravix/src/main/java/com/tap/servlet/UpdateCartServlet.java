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

@WebServlet("/UpdateCartServlet")
public class UpdateCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = session == null ? null : (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        int cartId;

        try {
            cartId = Integer.parseInt(request.getParameter("cartId"));
        } catch (NumberFormatException e) {
            response.sendRedirect("ViewCartServlet");
            return;
        }

        String action = request.getParameter("action");

        Cart cart = null;

        // Find the cart item
        for (Cart c : cartDAO.getCartItems(user.getUserId())) {

            if (c.getCartId() == cartId) {
                cart = c;
                break;
            }
        }

        if (cart != null) {

            int quantity = cart.getQuantity();

            if ("increase".equals(action)) {
                quantity++;
            } else if ("decrease".equals(action) && quantity > 1) {
                quantity--;
            }

            cartDAO.updateQuantity(cartId, quantity);
        }

        response.sendRedirect("ViewCartServlet");
    }
}
