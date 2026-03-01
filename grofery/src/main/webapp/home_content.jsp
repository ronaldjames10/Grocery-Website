<%@ page import="org.model.bean.ProductBean" %>
<%@ page import="org.model.dao.HomeDao" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<jsp:include page="index_header.jsp" />
<!DOCTYPE html>
<html lang="en">
<head>
   <style type="text/css">
        /* Ps.css */
        body {
            font-family: Arial, sans-serif;
            background-color: #f4f4f4;
            margin-top: 12rem;
            padding: 0;
        }
                .container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            padding: 20px;
        }

        .card-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: space-around;
            padding: 20px;
        }

        .card {
            width: 300px;
            height: 400px; /* Set a fixed height for the card */
            margin: 20px;
            padding: 15px;
            background-color: #fff;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            transition: box-shadow 0.3s ease;
            flex: 0 0 calc(25.55% - 40px); /* Distribute cards in a row with some spacing */
        }

        .card:hover {
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
        }

        .card img {
            width: 100%;
            height: 60%; /* Set a fixed height for the image */
            object-fit: cover; /* Maintain aspect ratio and cover the container */
            border-radius: 4px;
            margin-bottom: 10px;
        }

        .card h3 {
            margin-bottom: 10px;
            color: #333;
        }

        .card p {
            margin-bottom: 10px;
            color: #777;
            font-weight: bold;
            font-size: 1.1em; /* Adjust the size as needed */
        }

        .btn-container {
            display: flex;
            justify-content: space-between;
        }

        .btn {
            padding: 10px;
            width: 45%;
            text-align: center;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }

        .btn.addToCart {
            color: #fff;
            background-color: #3498db; 
        }

        .btn.buyNow {
            color: #fff;
            background-color: #2ecc71; 
        }
    </style>
    <meta charset="utf-8" />
    <title>Home</title>
    <!-- Add your styles and other head content here -->
</head>
<body> 
    <div class="card-container">
        <%
            List<String> categories = new ArrayList<>();
            categories.add("mFnV");
            categories.add("snacks");
            categories.add("ec");
            categories.add("he");
            categories.add("dp");
            categories.add("mt");
            // Add other categories as needed

            HomeDao homeDao = new HomeDao();
            
            for (String category : categories) {
                ProductBean product = homeDao.getRandomProductByCategory(category);
        %>
            <div class="card">
                <img src="<%= product.getImg() %>" alt="<%= product.getProd_name() %>">
                <h3><%= product.getProd_name() %></h3>
                <p>Price: Rs.<span style="font-size: 1.4em; font-weight: bold; color: black;"><%= product.getPrice() %></span></p>
                <div class="btn-container">
<button class="btn addToCart" onclick="<%= (session.getAttribute("EMAIL") == null) ? "showAlert()" : "addToCartClicked('" + product.getProd_id() + "', '" + product.getProd_name() + "', '" + product.getPrice() + "', '" + product.getImg() + "')" %>">Add To Cart</button>
                

        <button class="btn buyNow" onclick="<%= (session.getAttribute("EMAIL") == null) ? "showAlert()" : "buyNowClicked('" + product.getProd_id() + "', '" + product.getProd_name() + "', '" + product.getPrice() + "', '" + product.getImg() + "')" %>">Buy Now</button>
                </div>
            </div>
        <%
            }
        %>
    </div>
    <script src="pd.js"></script>
<script>
    function buyNowClicked(productId, productName, productPrice, imagePath) {
        var redirectUrl = 'CheckoutPage.jsp?productId1=' + encodeURIComponent(productId) +
                            '&productName1=' + encodeURIComponent(productName) +
                            '&productPrice1=' + encodeURIComponent(productPrice) +
                            '&imagePath1=' + encodeURIComponent(imagePath);
        window.location.href = redirectUrl;
    }
    function addToCartClicked(productId, productName, productPrice, imagePath) {
        // Make an AJAX request to the server to add the item to the cart
        var xhr = new XMLHttpRequest();
        xhr.open("GET", "AddToCart?productId=" + encodeURIComponent(productId) +
                          "&productName=" + encodeURIComponent(productName) +
                          "&price=" + encodeURIComponent(productPrice) +
                          "&imagePath=" + encodeURIComponent(imagePath), true);
        xhr.onreadystatechange = function () {
            if (xhr.readyState == 4 && xhr.status == 200) {
                // Handle the response, if needed
                console.log(xhr.responseText);
            }
        };
        xhr.send();

        // You can also update the UI to indicate that the item was added to the cart
        alert("Item added to cart: " + productName);
    }


</script>

</body>
<jsp:include page="footer.jsp" />
</html>