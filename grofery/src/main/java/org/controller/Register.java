package org.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.model.bean.UserBean;
import org.model.dao.RegisterDao;

/**
 * Servlet implementation class Register
 */
@WebServlet("/Register")
public class Register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Register() {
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
		response.setContentType("text/html");
		PrintWriter pw=response.getWriter();
		String fname=request.getParameter("uname");
		String lname=request.getParameter("lname");
		String email=request.getParameter("uemail");
		String db=request.getParameter("udob");
		String phno=request.getParameter("uphno");
		String gen=request.getParameter("ugen");
		String pass=request.getParameter("upass");
		String answer=request.getParameter("uanswer");
		
		UserBean ubean=new UserBean();
	      ubean.setFname(fname);
	      ubean.setLname(lname);
	      ubean.setEmail(email);
	      ubean.setDb(db);
	      ubean.setPhno(phno);
	      ubean.setGen(gen);
	      ubean.setPass(pass);
	      ubean.setAnswer(answer);
	      
	      RegisterDao rd=new RegisterDao();
	      int status=rd.insert(ubean);
		     if(status!=0)
		     {
		    	 pw.println("<script>alert('Successfully Registered');</script>");
		    	 pw.println("<script>window.location = 'home_content.jsp';</script>");
		     }
		     else
		     {
		     pw.println("<h2>There might be some issue</h2>");
		
		     }
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
