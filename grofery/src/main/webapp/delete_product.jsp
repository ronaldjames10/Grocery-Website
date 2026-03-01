<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@page import="java.sql.*" %>
    <%@page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String prodId=request.getParameter("prodId");
Connection con;
PreparedStatement pstm;
try{
	con=ConnectionProvider.createC();
	pstm=con.prepareStatement("delete from products where prod_id=?");
	pstm.setString(1, prodId);
	pstm.executeUpdate();
	con.close();
	response.sendRedirect("view_product.jsp");
}catch (Exception e){}
%>
</body>
</html>