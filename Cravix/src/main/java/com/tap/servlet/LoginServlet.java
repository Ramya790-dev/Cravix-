package com.tap.servlet;

import java.io.IOException;

import com.tap.DAO.CartDAO;
import com.tap.DAO.UserDAO;
import com.tap.DAOImpl.CartDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.Cart;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO userDAO = new UserDAOImpl();
        User user = userDAO.loginUser(email, password);

        if (user == null) {
            response.sendRedirect("login.html?error=invalid");
            return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("loggedUser", user);

        String pendingMenuId = (String) session.getAttribute("pendingMenuId");
        if (pendingMenuId != null) {
            addPendingItemToCart(user, pendingMenuId);
            session.removeAttribute("pendingMenuId");
            response.sendRedirect("ViewCartServlet");
            return;
        }

        String redirectUrl = (String) session.getAttribute("postLoginRedirect");
        if (redirectUrl != null) {
            session.removeAttribute("postLoginRedirect");
            response.sendRedirect(redirectUrl);
            return;
        }

        response.sendRedirect("home");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect("login.html");
    }

    private void addPendingItemToCart(User user, String pendingMenuId) {
        try {
            int menuId = Integer.parseInt(pendingMenuId);
            CartDAO cartDAO = new CartDAOImpl();
            Cart existing = cartDAO.getCartItem(user.getUserId(), menuId);

            if (existing != null) {
                existing.setQuantity(existing.getQuantity() + 1);
                cartDAO.updateItem(existing);
                return;
            }

            Cart cart = new Cart();
            cart.setUserId(user.getUserId());
            cart.setMenuId(menuId);
            cart.setQuantity(1);
            cartDAO.addItem(cart);
        } catch (NumberFormatException e) {
            // Ignore invalid pending cart values and continue the login flow.
        }
    }
}
