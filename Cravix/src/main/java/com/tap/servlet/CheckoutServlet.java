package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.CartItemDAO;
import com.tap.DAOImpl.CartItemDAOImpl;
import com.tap.model.CartItem;
import com.tap.model.User;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/CheckoutServlet")
public class CheckoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartItemDAO cartItemDAO;

    @Override
    public void init() throws ServletException {
        cartItemDAO = new CartItemDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("loggedUser");

        if(user == null){
            response.sendRedirect("login");
            return;
        }

        List<CartItem> cartItems =
                cartItemDAO.getCartItemsWithDetails(user.getUserId());

        double cartTotal = 0;

        for(CartItem item : cartItems){
            cartTotal += item.getSubTotal();
        }

        double deliveryFee = 49;
        double gst = cartTotal * 0.05;

        double finalAmount = cartTotal + deliveryFee + gst;

        request.setAttribute("cartTotal", cartTotal);
        request.setAttribute("deliveryFee", deliveryFee);
        request.setAttribute("gst", gst);
        request.setAttribute("finalAmount", finalAmount);

        RequestDispatcher rd =
                request.getRequestDispatcher("/WEB-INF/views/checkout.jsp");

        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}