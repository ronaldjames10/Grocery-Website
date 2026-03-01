<%@ page language="java" contentType="text/html; charset=ISO-8859-1"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Product Data</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        .alert {
            padding: 20px;
            margin-bottom: 15px;
            border: 1px solid transparent;
            border-radius: 4px;
        }

        .alert-success {
            color: #3c763d;
            background-color: #dff0d8;
            border-color: #d6e9c6;
        }

        .alert-danger {
            color: #a94442;
            background-color: #f2dede;
            border-color: #ebccd1;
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
        String prodId = request.getParameter("prodid");
        String prodName = request.getParameter("prodname");
        String quantity = request.getParameter("qty");
        String price = request.getParameter("price");

        int qty = 0;
        if (quantity != null && !quantity.isEmpty()) {
            qty = Integer.parseInt(quantity);
        }

        double price2 = 0.0;
        if (price != null && !price.isEmpty()) {
            price2 = Double.parseDouble(price);
        }

        Connection con;
        PreparedStatement pstm;
        try {
            con = ConnectionProvider.createC();
            pstm = con.prepareStatement("update products set qty=?, price=? where prod_id=?");
            pstm.setInt(1, qty);
            pstm.setDouble(2, price2);
            pstm.setString(3, prodId);

            int rowsAffected = pstm.executeUpdate();

            con.close();

            if (rowsAffected > 0) {
    %>
                <div class="alert alert-success">
                    <strong>Success!</strong> Product data updated successfully.
                </div>
    <%
            } else {
    %>
                <div class="alert alert-danger">
                    <strong>Error!</strong> Failed to update product data. Please try again.
                </div>
    <%
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

    <a href='admin_dashboard.jsp' class='btn btn-success btn-back'>Back to Admin Dashboard</a>
</body>
</html>
