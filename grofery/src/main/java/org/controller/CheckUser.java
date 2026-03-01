package org.controller;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.mis.ConnectionProvider;

@WebServlet("/CheckUser")
public class CheckUser extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type"); // 'email' or 'phone'
        String value = request.getParameter("value");

        // Simulated database lookup
        boolean exists = checkIfExists(type, value);

        // Send the response
        response.setContentType("text/plain");
        response.getWriter().write(String.valueOf(exists));
    }

    private boolean checkIfExists(String type, String value) {
        boolean exists = false;
        String column = "";

        if ("email".equals(type)) {
            column = "email";
        } else if ("phone".equals(type)) {
            column = "phno";
        }

        try (Connection connection = ConnectionProvider.createC();
                PreparedStatement preparedStatement = connection.prepareStatement("SELECT COUNT(*) AS count FROM user WHERE " + column + " = ?")) {

            preparedStatement.setString(1, value);
            ResultSet resultSet = preparedStatement.executeQuery();

            if (resultSet.next()) {
                int count = resultSet.getInt("count");
                exists = count > 0;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return exists;
    }
}
