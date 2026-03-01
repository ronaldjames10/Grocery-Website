<%@ page language="java" contentType="text/html; charset=ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="org.model.bean.SearchBean" %>
<jsp:include page="index_header.jsp" />
<!DOCTYPE html>
<html>
<head>
<link rel="stylesheet" href="Ps.css">
    <meta charset="UTF-8">
    <title>Search Results</title>
    
</head>
<body>
    <div class="container">
        <% 
            List<SearchBean> searchResults = (List<SearchBean>)request.getAttribute("searchResults");
            if (searchResults != null && !searchResults.isEmpty()) {
                for (SearchBean product : searchResults) {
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
            } else {
               
                String error = (String)request.getAttribute("error");
                if (error != null) {
        %>
        <p><%= error %></p>
        <% 
                }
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
