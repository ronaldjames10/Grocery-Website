package org.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.model.bean.PaymentBean;
import org.model.dao.PaymentDao;

/**
 * Servlet implementation class Payment
 */
@WebServlet("/Payment")
public class Payment extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Payment() {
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
		String fname=request.getParameter("firstName");
		String lname=request.getParameter("lastName");
		String email=request.getParameter("email");
		String phno=request.getParameter("phno");
		String prod_name=request.getParameter("productName");
		String prod_id=request.getParameter("productId");
		String qty=request.getParameter("quantity");
		String t_price=request.getParameter("totalPrice");
		String address=request.getParameter("address");
		
		PaymentBean pbean=new PaymentBean();
	      pbean.setFname(fname);
	      pbean.setLname(lname);
	      pbean.setEmail(email);
	      pbean.setPhno(phno);
	      pbean.setProd_name(prod_name);
	      pbean.setProd_id(prod_id);
	      pbean.setQty(qty);
	      pbean.setT_price(t_price);
	      pbean.setAddress(address);
	      
	      PaymentDao rd=new PaymentDao();
	      int status=rd.insert(pbean);
		     if(status!=0)
		     {
		    	 pw.println("<script>alert('Order Is Place Successfully');</script>");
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
