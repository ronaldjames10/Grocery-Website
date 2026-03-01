<%@ page import="java.text.DecimalFormat" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ page import="java.util.List" %>
<%@ page import="org.model.bean.CartItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Shopping Cart</title>

    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f8f8f8;
            margin: 0;
            padding: 0;
            margin-top: 12rem;
        }

        .container {
            max-width: 800px;
            margin: 20px auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 15px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        .checkout-section {
            border-top: 1px solid #ddd;
            padding-top: 20px;
            text-align: right;
        }

        .checkout-button {
            padding: 10px 20px;
            background-color: #3498db;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .empty-cart-message {
            color: #777;
            font-size: 18px;
        }

        .delete-button {
            padding: 5px 10px;
            background-color: #e74c3c;
            color: #fff;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
    </style>
</head>
<body>
    <div class="container">
         <%@ include file="index_header.jsp" %>
    
        <h2>Your Shopping Cart</h2>

        <%
            // Retrieve the cart from the session
            HttpSession cartSession = request.getSession();
            List<CartItem> cart = (List<CartItem>) cartSession.getAttribute("cart");

            // Create a decimal format for formatting prices
            DecimalFormat decimalFormat = new DecimalFormat("#,##0.00");
        %>

        <% if (cart != null && !cart.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Product</th>
                        <th>Price</th>
                        <th>Image</th>
                        
                    </tr>
                </thead>
                <tbody>
                    <% for (CartItem item : cart) { %>
                        <tr>
                            <td><%= item.getProductName() %></td>
                            <td>Rs. <%= (item.getPrice() != null) ? decimalFormat.format(Double.parseDouble(item.getPrice())) : "" %></td>
                            <td><img src="<%= item.getImagePath() %>" alt="Product Image" style="max-width: 100px;"></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <p class="empty-cart-message">Your cart is empty.</p>
        <% } %>

        <div class="checkout-section">
            <button class="checkout-button" onclick="location.href='home_content.jsp'">Add More Items</button>
        </div>
    </div>
     <%@ include file="footer.jsp" %>



</body>
</html>
