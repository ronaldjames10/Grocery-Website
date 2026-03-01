package org.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import org.model.bean.ReviewBean;


import org.model.dao.ReviewDao;
/**
 * Servlet implementation class Review
 */
@WebServlet("/Review")
public class Review extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Review() {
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
		String name=request.getParameter("name");
		String prod_name=request.getParameter("product");
		String rating=request.getParameter("rating");
		String review=request.getParameter("review");
		// TODO Auto-generated method stub
		
		ReviewBean rvbean=new ReviewBean();
	      rvbean.setName(name);
	      rvbean.setProd_name(prod_name);
	      rvbean.setRating(rating);
	      rvbean.setReview(review);
	      
	      ReviewDao rd=new ReviewDao();
	      int status=rd.insert(rvbean);
		     if(status!=0)
		     {
		    	 pw.println("<script>alert('Review Submitted');</script>");
		    	 pw.println("<script>window.location = 'home_content.jsp';</script>");
		     }
		     else
		     {
		     pw.println("<h2>There might be some issue</h2>");
		
		     }
		doGet(request, response);
	}

}
