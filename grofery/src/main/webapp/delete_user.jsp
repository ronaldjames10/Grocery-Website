<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Delete User</title>
</head>
<body>
<%
String userId = request.getParameter("userId");
Connection con;
PreparedStatement pstm;

try {
    con = ConnectionProvider.createC();
    pstm = con.prepareStatement("delete from user where phno=?");
    pstm.setString(1, userId);
    int rowsAffected = pstm.executeUpdate();
    con.close();

    if (rowsAffected > 0) {
        response.sendRedirect("view_user.jsp");
    } else {
%>
        <script>
            alert("Failed to delete user. Please try again.");
            window.location.href = "view_user.jsp";
        </script>
<%
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>
</body>
</html>
