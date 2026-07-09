package com.tap.servlet;

import java.io.IOException;

import com.tap.DAO.CartDAO;
import com.tap.DAOImpl.CartDAOImpl;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/RemoveCartServlet")
public class RemoveCartServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CartDAO cartDAO;

    @Override
    public void init() throws ServletException {
        cartDAO = new CartDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        int cartId;

        try {
            cartId = Integer.parseInt(request.getParameter("cartId"));
        } catch (NumberFormatException e) {
            response.sendRedirect("ViewCartServlet");
            return;
        }

        cartDAO.removeItem(cartId);

        response.sendRedirect("ViewCartServlet");
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}
