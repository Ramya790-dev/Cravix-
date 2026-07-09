package com.tap.servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Receive data from Checkout page
        String amount = request.getParameter("amount");
        String address = request.getParameter("address");
        String paymentMode = request.getParameter("paymentMode");
        String redeemCoins = request.getParameter("redeemCoins");

        // Send data to payment.jsp
        request.setAttribute("amount", amount);
        request.setAttribute("address", address);
        request.setAttribute("paymentMode", paymentMode);
        request.setAttribute("redeemCoins", redeemCoins);

        RequestDispatcher rd =
                request.getRequestDispatcher("/WEB-INF/views/payment.jsp");

        rd.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}