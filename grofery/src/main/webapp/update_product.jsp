<%@ page language="java" contentType="text/html; charset=ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Product</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        form {
            width: 50%;
            margin: 20px auto;
        }

        label {
            display: block;
            margin: 10px 0;
        }

        input[type="text"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            box-sizing: border-box;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        input[type="text"][readonly] {
            background-color: #f2f2f2; /* Grayish background for read-only fields */
        }

        input[type="submit"] {
            width: 100%;
            background-color: #4CAF50;
            color: white;
            padding: 12px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #45a049;
        }

        .btn-back {
            margin-top: 20px;
            display: block;
            text-align: center;
        }
    </style>
</head>
<body>
    <%
        String prodId = request.getParameter("prodId");
        Connection con;
        PreparedStatement pstm;
        ResultSet rs;
        String prodName = null;
        int qty = 0;
        double price = 0;
        try {
            con = ConnectionProvider.createC();
            pstm = con.prepareStatement("select * from products where prod_id=?");
            pstm.setString(1, prodId);
            rs = pstm.executeQuery();
            while (rs.next()) {
                prodName = rs.getString(2);
                qty = rs.getInt(5);
                price = rs.getDouble(6);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } 
    %>

    <h2>Update Product</h2>
    <form action="update_data.jsp" method="post">
        <label for="prodid">Product Id:</label>
        <input type="text" name="prodid" readonly value="<%= request.getParameter("prodId") %>">

        <label for="prodname">Product Name:</label>
        <input type="text" name="prodname" readonly value="<%=prodName %>">

        <label for="qty">Quantity:</label>
        <input type="text" name="qty" value="<%=qty %>">

        <label for="price">Price:</label>
        <input type="text" name="price" value="<%=price %>">

        <input type="submit" value="Update Product">
    </form>

    <a href='admin_dashboard.jsp' class='btn btn-success btn-back'>Back to Admin Dashboard</a>
</body>
</html>
