package com.tap.servlet;

import java.io.IOException;
import java.util.List;

import com.tap.DAO.CollectionDAO;
import com.tap.DAOImpl.CollectionDAOImpl;
import com.tap.model.Collection;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/collections")
public class CollectionServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private CollectionDAO collectionDAO;

    @Override
    public void init() throws ServletException {
        collectionDAO = new CollectionDAOImpl();
    }

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        List<Collection> collections = collectionDAO.getAllCollections();

        request.setAttribute("collections", collections);

        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/views/collection.jsp");

        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        doGet(request, response);
    }
}

