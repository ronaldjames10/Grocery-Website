package org.controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import org.model.bean.UserBean;
import org.model.dao.LoginDao;

/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Login() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email=request.getParameter("lemail");
		String pass=request.getParameter("lpass");
		
		HttpSession session =request.getSession();
		
		UserBean ubean=new UserBean();
		ubean.setEmail(email);
		ubean.setPass(pass);
		
		LoginDao ld=new LoginDao();
		boolean status=ld.login(ubean);
		if(status) {
		    session.setAttribute("EMAIL", email);

		    // Retrieve first name and last name from the database
		    String firstName = ld.getFirstName(email);
		    String lastName = ld.getLastName(email);
		    String phoneNumber =ld.getPhoneNumber(email);
		    // Store first name and last name in the session
		    session.setAttribute("FIRST_NAME", firstName);
		    session.setAttribute("LAST_NAME", lastName);
		    session.setAttribute("PHNO", phoneNumber);
		    response.sendRedirect("home_content.jsp");
		}
		else
		{
			response.sendRedirect("home_content.jsp?msg=invalid");
		}		// TODO Auto-generated method stub
		doGet(request, response);
	}
}
