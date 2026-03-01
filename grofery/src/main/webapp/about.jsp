<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html lang="en">

<jsp:include page="index_header.jsp" />
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            margin-top:18rem;
            padding: 0;
            box-sizing: border-box;
        }

        header {
            background-color: #333;
            color: black;
            padding: 10px;
            text-align: center;
        }

        footer {
            background-color: #333;
            color: white;
            padding: 10px;
            text-align: center;
            position: fixed;
            bottom: 0;
            width: 100%;
        }

        .about-section {
            max-width: 800px;
            margin: 20px auto;
            padding: 20px;
        }

        .about-section h2 {
            font-size: 36px; /* Increase the font size for the heading */
        }

        .about-section p {
            font-size: 18px; /* Increase the font size for the paragraph text */
        }
    </style>
</head>

<body>



    <!-- About Section -->
    <section class="about-section">
        <h2>About Us</h2>
        <p>Explore the freshest flavors and unbeatable deals at our Grocery website! Dive into a world of quality groceries, exclusive offers, and a seamless shopping experience. Your one-stop destination for premium produce and pantry essentials. Visit us today and elevate your grocery shopping to a whole new level.</p>
    </section>

    <jsp:include page="footer.jsp" />
    

</body>

</html>
