<%@ page import="java.util.UUID" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="java.util.Date" %>
<%@ page import="java.io.*" %>
<%@ page import="java.nio.charset.StandardCharsets" %>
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

        form {
            max-width: 600px;
            margin: 0 auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            color: #333;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #777;
        }

        input,
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 16px;
            box-sizing: border-box;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 1em;
        }

        button {
            background-color: #2ecc71;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 1em;
        }

        #cardDetailsSection {
            display: none;
            margin-top: 20px;
            border-top: 1px solid #ddd;
            padding-top: 20px;
        }
    </style>
    <meta charset="utf-8" />
    <title>Payment</title>
    <script>
    function toggleCardDetails() {
        var paymentMethod = document.getElementById("paymentMethod").value;
        var cardDetailsSection = document.getElementById("cardDetailsSection");
        var cardNumberInput = document.getElementById("cardNumber");
        var expirationDateInput = document.getElementsByName("expirationDate")[0];
        var cvvInput = document.getElementsByName("cvv")[0];

        if (paymentMethod === "card") {
            cardDetailsSection.style.display = "block";
            cardNumberInput.required = true;
            expirationDateInput.required = true;
            cvvInput.required = true;
        } else {
            cardDetailsSection.style.display = "none";
            cardNumberInput.required = false;
            expirationDateInput.required = false;
            cvvInput.required = false;
        }
    }
        function formatCardNumber(input) {
            // Remove non-numeric characters
            var cardNumber = input.value.replace(/\D/g, '');
            
            // Add hyphens every 4 characters
            var formattedCardNumber = '';
            for (var i = 0; i < cardNumber.length; i++) {
                if (i > 0 && i % 4 === 0) {
                    formattedCardNumber += '-';
                }
                formattedCardNumber += cardNumber.charAt(i);
            }

            // Update the input value
            input.value = formattedCardNumber;
        }
    </script>
</head>

<body>
    <h2>Payment Details</h2>

    <form action="Payment" method="post">
        <!-- User Information -->
        <label for="firstName">First Name:</label>
        <input type="text" name="firstName" value="<%= request.getParameter("userFirstName") %>" readonly /><br />

        <label for="lastName">Last Name:</label>
        <input type="text" name="lastName" value="<%= request.getParameter("userLastName") %>" readonly /><br />

        <label for="email">Email:</label>
        <input type="email" name="email" value="<%= request.getParameter("userEmail") %>" readonly /><br />
		<label for="phone">Phone Number:</label>
        <input type="number" name="phno" value="<%= request.getParameter("phoneNumber") %>" readonly /><br />
        <!-- Product Information -->
        <label for="productName">Product Name:</label>
        <input type="text" name="productName" value="<%= request.getParameter("productName1") %>" readonly /><br />

        <label for="productId">Product ID:</label>
        <input type="text" name="productId" value="<%= request.getParameter("productId1") %>" readonly /><br />

        <!-- Quantity and Total -->
        <label for="quantity">Quantity:</label>
        <input type="number" name="quantity" value="<%= request.getParameter("quantity1") %>" readonly /><br />

        <label for="totalPrice">Total Price:</label>
        <input type="text" name="totalPrice" value="<%= request.getParameter("totalPrice1") %>" readonly /><br />

        <!-- Address Information -->
       <label for="address">Address:</label>
<textarea name="address" rows="4" style="width: 100%; padding: 10px; box-sizing: border-box; border:1px solid;" placeholder="Enter your address" required></textarea><br />

        <!-- Payment Options -->
        <label for="paymentMethod">Select Payment Method:</label>
        <select name="paymentMethod" id="paymentMethod" onchange="toggleCardDetails()" required>
           <option value="card">Choose a Payment Method</option>
            <option value="card">Credit/Debit Card</option>
            <option value="cod">Cash on Delivery</option>
        </select><br />

        <!-- Card Details -->
       <div id="cardDetailsSection">
    <h3>Card Details</h3>
    <label for="cardNumber">Card Number:</label>
    <input type="text" name="cardNumber" id="cardNumber" placeholder="Enter card number" required oninput="formatCardNumber(this);" maxlength="19" /><br />

    <label for="expirationDate">Expiration Date:</label>
    <input type="text" name="expirationDate" placeholder="MM/YYYY" required /><br />

    <label for="cvv">CVV:</label>
    <input type="text" name="cvv" placeholder="Enter CVV" required /><br />
</div>


        <button type="submit">Submit Payment</button>
    </form>
</body>
<jsp:include page="footer.jsp" />

</html>
