package org.controller;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.model.dao.SearchDAO;
import org.model.bean.SearchBean;

@WebServlet("/Search")
public class Search extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String searchQuery = request.getParameter("searchQuery");
        System.out.println("Search Query: " + searchQuery);

        SearchDAO searchDAO = new SearchDAO();
        List<SearchBean> searchResults = searchDAO.searchProducts(searchQuery);
        System.out.println("Search Results: " + searchResults);

        request.setAttribute("searchResults", searchResults);
        request.getRequestDispatcher("search_results.jsp").forward(request, response);
    }
}