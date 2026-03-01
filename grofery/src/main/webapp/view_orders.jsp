<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Order List</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/4.1.3/css/bootstrap.min.css">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            padding: 20px;
        }

        h2 {
            text-align: center;
        }

        table {
            width: 80%;
            margin: 20px auto;
        }

        th, td {
            text-align: center;
        }

        .btn-back {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <h2>Order List</h2>
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover table-condensed">
            <thead>
                <tr>
                    <th>Customer Name</th>
                    <th>ProductID</th>
                    <th>ProductName</th>
                    <th>Quantity</th>
                    <th>Total Price</th>
                    <th>Address</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    PreparedStatement pstm = null;
                    ResultSet rs = null;

                    try {
                        conn = ConnectionProvider.createC();
                        // Assuming you have a table named "orders" with relevant columns
                        pstm = conn.prepareStatement("SELECT * FROM orders");
                        rs = pstm.executeQuery();

                        while (rs.next()) {
                            String Customer_Name = rs.getString("fname") + " " + rs.getString("lname");
                            String productId = rs.getString("prod_id");
                            String productName = rs.getString("prod_name");
                            int quantity = rs.getInt("qty");
                            double totalPrice = rs.getDouble("t_price");
                            String Address = rs.getString("address");
                %>
                            <tr>
                                <td><%= Customer_Name %></td>
                                <td><%= productId %></td>
                                <td><%= productName %></td>
                                <td><%= quantity %></td>
                                <td><%= totalPrice %></td>
                                <td><%= Address %></td>
                            </tr>
                <%
                        }
                    } catch (Exception e) {
                        e.printStackTrace();
                    } finally {
                        // Close resources (Connection, PreparedStatement, ResultSet) here if needed
                    }
                %>
            </tbody>
        </table>
    </div>

    <a href='admin_dashboard.jsp' class='btn btn-success btn-back'>Back to Admin Dashboard</a>
</body>
</html>
