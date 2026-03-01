package org.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class AdminLogin
 */
@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		 String email = request.getParameter("aemail");
	        String pass = request.getParameter("apass");
	        
	        if (isValidAdmin(email, pass)) {
	            request.getSession().setAttribute("adminLoggedIn", true);
	            response.sendRedirect("admin_dashboard.jsp");
	        } else {
	            response.sendRedirect("admin_login.jsp?msg=invalid");
	        }
	    }

	    private boolean isValidAdmin(String email, String password) {
	        return "admin@grofery.com".equals(email) && "12345".equals(password);
	    }
	}


