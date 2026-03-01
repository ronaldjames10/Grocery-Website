<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="org.mis.ConnectionProvider" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Review List</title>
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
    <h2>Feedback List</h2>
    <div class="table-responsive">
        <table class="table table-striped table-bordered table-hover table-condensed">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Product Name</th>
                    <th>Rating</th>
                    <th>Review</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    PreparedStatement pstm = null;
                    ResultSet rs = null;

                    try {
                        conn = ConnectionProvider.createC();
                        pstm = conn.prepareStatement("select * from review");
                        rs = pstm.executeQuery();

                        while (rs.next()) {
                            String name = rs.getString("name");
                            String prodName = rs.getString("prod_name");
                            String rating = rs.getString("rating");
                            String review = rs.getString("review");
                %>
                            <tr>
                                <td><%=name%></td>
                                <td><%=prodName%></td>
                                <td><%=rating%></td>
                                <td><%=review%></td>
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
