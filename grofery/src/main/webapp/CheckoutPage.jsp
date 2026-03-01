<%@ page import="org.model.bean.ProductBean" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.net.URLEncoder" %>

<jsp:include page="index_header.jsp" />
<!DOCTYPE html>
<html lang="en">
<head>
    <style type="text/css">
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            padding: 20px;
            margin-top: 12rem;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #2ecc71;
            color: #fff;
        }

        .checkout-btn {
            padding: 5px; /* Adjust the padding to make the button smaller */
            width: auto; /* Let the button size adjust to its content */
            text-align: center;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            background-color: #2ecc71;
            color: #fff;
            font-size: 1em; /* Adjust the font size as needed */
        }

        .product-card {
            width: 300px;
            margin: 20px;
            padding: 15px;
            background-color: #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .product-card img {
            width: 100%;
            max-height: 200px;
            object-fit: cover;
            border-radius: 4px;
            margin-bottom: 10px;
        }

        .product-card h3 {
            margin-bottom: 10px;
            color: #333;
        }

        .product-card p {
            margin-bottom: 10px;
            color: #777;
            font-weight: bold;
            font-size: 1.1em;
        }

        .quantity-input {
            width: 50px;
        }
    </style>
    <meta charset="utf-8" />
    <title>Checkout</title>
 <script>
        // Retrieve product details from request parameters
        var productPrice1 = <%= request.getParameter("productPrice1") %>;

        function updateTotal(index) {
            var quantity = document.getElementById('quantity_' + index).value;
            var total = quantity * productPrice1;
            document.getElementById('total_' + index).innerText = 'Rs.' + total.toFixed(2);
        }

        function checkout() {
            // Retrieve user information from the session
            var userEmail = '<%= (String) session.getAttribute("EMAIL") %>';
            var userFirstName = '<%= (String) session.getAttribute("FIRST_NAME") %>';
            var userLastName = '<%= (String) session.getAttribute("LAST_NAME") %>';
            var phoneNumber = '<%= (String) session.getAttribute("PHNO") %>';
            // Retrieve product details from request parameters
            var productId1 = '<%= request.getParameter("productId1") %>';
            var productName1 = '<%= request.getParameter("productName1") %>';
            var quantity1 = document.getElementById('quantity_1').value;

            // Calculate total price
            var totalPrice1 = quantity1 * productPrice1;

            // Redirect to payment page with necessary parameters
            var redirectUrl = 'Payment.jsp' +
                '?userEmail=' + encodeURIComponent(userEmail) +
                '&userFirstName=' + encodeURIComponent(userFirstName) +
                '&userLastName=' + encodeURIComponent(userLastName) +
                '&phoneNumber=' + encodeURIComponent(phoneNumber) +
                '&productId1=' + encodeURIComponent(productId1) +
                '&productName1=' + encodeURIComponent(productName1) +
                '&productPrice1=' + encodeURIComponent(productPrice1) +
                '&quantity1=' + encodeURIComponent(quantity1) +
                '&totalPrice1=' + encodeURIComponent(totalPrice1);

            window.location.href = redirectUrl;
        }
    </script>

</head>
<body>
    <h2>Your Selected Products</h2>
    <table>
        <thead>
            <tr>
                <th>Sl No</th>
                <th>Product Name</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total</th>
                <th>Image</th>
            </tr>
        </thead>
        <tbody>
            <%
                // Retrieve user information from the session
                String userEmail = (String) session.getAttribute("EMAIL");
                String userFirstName = (String) session.getAttribute("FIRST_NAME");
                String userLastName = (String) session.getAttribute("LAST_NAME");
                String phoneNumber = (String) session.getAttribute("PHNO");
                // Retrieve product details from request parameters
                String productId1 = request.getParameter("productId1");
                String productName1 = request.getParameter("productName1");
                String productPrice1 = request.getParameter("productPrice1");
                String imagePath1 = request.getParameter("imagePath1");
            %>
            <tr>
                <td>1</td>
                <td><%= productName1 %></td>
                <td>Rs.<span style="font-size: 1.4em; font-weight: bold; color: black;"><%= productPrice1 %></span></td>
                <td><input type="number" id="quantity_1" class="quantity-input" value="1" oninput="updateTotal(1, <%= productPrice1 %>)" /></td>
                <td id="total_1">Rs.<%= productPrice1 %></td>
                <td><img src="<%= imagePath1 %>" alt="<%= productName1 %>" style="width: 50px; height: 50px;"></td>
            </tr>
        </tbody>
    </table>
    <button class="checkout-btn" onclick="<%= (userEmail == null) ? "showAlert()" : "checkout()" %>">Proceed to Payment</button>
</body>
</html>