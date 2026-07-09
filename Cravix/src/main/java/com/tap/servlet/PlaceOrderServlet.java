package com.tap.servlet;

import java.io.IOException;

import java.util.List;

import com.tap.DAO.CartDAO;
import com.tap.DAO.CartItemDAO;
import com.tap.DAO.OrderDAO;
import com.tap.DAO.OrderItemDAO;
import com.tap.DAO.UserDAO;
import com.tap.DAOImpl.CartDAOImpl;
import com.tap.DAOImpl.CartItemDAOImpl;
import com.tap.DAOImpl.OrderDAOImpl;
import com.tap.DAOImpl.OrderItemDAOImpl;
import com.tap.DAOImpl.UserDAOImpl;
import com.tap.model.CartItem;
import com.tap.model.Order;
import com.tap.model.OrderItem;
import com.tap.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.UUID;

import com.tap.DAO.PaymentDAO;
import com.tap.DAOImpl.PaymentDAOImpl;
import com.tap.model.Payment;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartItemDAO cartItemDAO;
    private CartDAO cartDAO;
    private OrderDAO orderDAO;
    private OrderItemDAO orderItemDAO;
    private UserDAO userDAO;
    private PaymentDAO paymentDAO;

    @Override
    public void init() throws ServletException {

        cartItemDAO = new CartItemDAOImpl();
        cartDAO = new CartDAOImpl();
        orderDAO = new OrderDAOImpl();
        orderItemDAO = new OrderItemDAOImpl();
        userDAO = new UserDAOImpl();
        paymentDAO = new PaymentDAOImpl();
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        User user = (User) session.getAttribute("loggedUser");

        if (user == null) {
            response.sendRedirect("login");
            return;
        }

        int userId = user.getUserId();

        // ===========================
        // Fetch Cart Items
        // ===========================

        List<CartItem> cartItems =
                cartItemDAO.getCartItemsWithDetails(userId);

        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("ViewCartServlet");
            return;
        }

        // ===========================
        // Calculate Cart Total
        // ===========================

        double cartTotal = 0;

        for (CartItem item : cartItems) {
            cartTotal += item.getSubTotal();
        }

        String amountParam = request.getParameter("finalAmount");

        double finalTotal;

        if (amountParam != null && !amountParam.isEmpty()) {
            finalTotal = Double.parseDouble(amountParam);
        } else {
            finalTotal = cartTotal;
        }        // ===========================
        // Redeem Coins
        // ===========================

        int availableCoins = userDAO.getCoins(userId);

        String redeem = request.getParameter("redeemCoins");

        if ("yes".equals(redeem) && availableCoins >= 100) {

            finalTotal -= 50;

            if (finalTotal < 0) {
                finalTotal = 0;
            }

            availableCoins -= 100;
        }

        // ===========================
        // Checkout Details
        // ===========================

        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");

        if (address == null || address.trim().isEmpty()) {
            address = user.getAddress();
        }
        String transactionId;

        if ("Cash On Delivery".equalsIgnoreCase(paymentMode)) {

            transactionId = "COD";

        } else {

            transactionId = "CRX-" +
                    UUID.randomUUID()
                            .toString()
                            .substring(0, 8)
                            .toUpperCase();
        }

        // ===========================
        // Create Order
        // ===========================

        Order order = new Order();

        order.setUserId(userId);
        order.setRestaurantId(cartItems.get(0).getRestaurantId());
        order.setTotalAmount(finalTotal);
        order.setStatus("Pending");
        order.setPaymentMode(paymentMode);
        order.setDeliveryAddress(address);

        int orderId = orderDAO.addOrder(order);

        System.out.println("Generated Order ID : " + orderId);

        if (orderId <= 0) {

            response.sendRedirect("ViewCartServlet?error=checkoutFailed");

            return;
        }
        Payment payment = new Payment();

        payment.setOrderId(orderId);
        payment.setUserId(userId);
        payment.setAmount(finalTotal);
        payment.setPaymentMethod(paymentMode);
        payment.setTransactionId(transactionId);

        if ("Cash On Delivery".equalsIgnoreCase(paymentMode)) {

            payment.setPaymentStatus("Pending");

        } else {

            payment.setPaymentStatus("Success");
        }

        paymentDAO.addPayment(payment);

        // ===========================
        // Insert Order Items
        // ===========================

        for (CartItem item : cartItems) {

            OrderItem orderItem = new OrderItem();

            orderItem.setOrderId(orderId);
            orderItem.setMenuId(item.getMenuId());
            orderItem.setQuantity(item.getQuantity());
            orderItem.setItemTotal(item.getSubTotal());

            orderItemDAO.addOrderItem(orderItem);
        }

        // ===========================
        // Reward Coins
        // ===========================

        int earnedCoins = 0;

        if (cartTotal >= 100 && cartTotal < 300) {
            earnedCoins = 10;
        }
        else if (cartTotal >= 300 && cartTotal < 500) {
            earnedCoins = 20;
        }
        else if (cartTotal >= 500 && cartTotal < 1000) {
            earnedCoins = 50;
        }
        else if (cartTotal >= 1000) {
            earnedCoins = 100;
        }

        availableCoins += earnedCoins;

        userDAO.updateCoins(userId, availableCoins);

        user.setCoins(availableCoins);

        session.setAttribute("loggedUser", user);

        // ===========================
        // Clear Cart
        // ===========================

        cartDAO.clearCart(userId);

        // ===========================
        // Send Data to JSP
        // ===========================

        request.setAttribute("orderId", "CRV-ORD-" + orderId);

        request.setAttribute("earnedCoins", earnedCoins);

        request.setAttribute("coinBalance", availableCoins);

        request.setAttribute("finalAmount", finalTotal);

        request.setAttribute("paymentMethod", paymentMode);

        request.setAttribute("transactionId", transactionId);

        request.setAttribute("paymentStatus",payment.getPaymentStatus());

        request.getRequestDispatcher(
                "/WEB-INF/views/orderConfirmation.jsp")
                .forward(request, response);
    }
    
}