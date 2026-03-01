<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Product List</title>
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

        .btn-action {
            margin: 5px;
        }

        .btn-back {
            margin-top: 20px;
        }
    </style>
</head>
<body>
    <h2>Product List</h2>
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover table-condensed">
            <thead>
                <tr>
                    <th>ProductId</th>
                    <th>ProductName</th>
                    <th>Category</th>
                    <th>Image</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th colspan="2">Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    PreparedStatement pstm = null;
                    ResultSet rs = null;

                    try {
                        conn = ConnectionProvider.createC();
                        pstm = conn.prepareStatement("select * from products");
                        rs = pstm.executeQuery();

                        while (rs.next()) {
                            String productId = rs.getString(1);
                            String productName = rs.getString(2);
                            String category = rs.getString(3);
                            
                            String image = rs.getString(4);
                            int quantity = rs.getInt(5);
                            double price = rs.getDouble(6);
                %>
                            <tr>
                                <td><%=productId%></td>
                                <td><%=productName%></td>
                                <td><%=category%></td>
                                <td><%=image%></td>
                                <td><%=quantity%></td>
                                <td><%=price%></td>
                                <td>
                                    <a href='update_product.jsp?prodId=<%=productId%>' class='btn btn-warning btn-action'>Update</a>
                                </td>
                                <td>
                                    <a href='delete_product.jsp?prodId=<%=productId%>' class='btn btn-danger btn-action'>Delete</a>
                                </td>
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
