<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<% 
    String str = (String) session.getAttribute("EMAIL");
    String loginMessage = (String) session.getAttribute("loginMessage");
    String firstName = (String) session.getAttribute("FIRST_NAME");
    String lastName = (String) session.getAttribute("LAST_NAME");
    String phoneNumber = (String) session.getAttribute("PHNO");

%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <title>Grocery Web Application</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
    <link rel="stylesheet" href="style.css">
    <style type="text/css">
        .categories-dropdown {
            position: relative;
            display: inline-block;
        }
		
		
        .categories-btn {
            background-color: transparent;
            color: var(--black);
            font-size: 1.7rem;
            border: none;
            cursor: pointer;
        }

        .categories-content {
            display: none;
            position: absolute;
            background-color: white;
            box-shadow: var(--box-shadow);
            border-radius: 0.5rem;
            z-index: 1;
        }

        .categories-content a {
            color: var(--black);
            padding: 1rem;
            text-decoration: none;
            display: block;
            transition: background-color 0.3s, color 0.3s;
        }

        .categories-content a:hover {
            background-color: none;
            color: black;
        }

        .categories-dropdown:hover .categories-content {
            display: block;
        }

        
    </style>
</head>
<body>
    <header class="header">
        <a href="#" class="logo"><i class="fa fa-shopping-basket" aria-hidden="true"></i>Grofery</a>
        <nav class="navbar">
            <a href="home_content.jsp">Home</a>
            <div class="categories-dropdown">
                <button class="categories-btn">Categories <i class="fa fa-caret-down"></i></button>
                <div class="categories-content">
                    <a href="Category?category=mFnV">Fruits and Vegetables</a>
                    <a href="Category?category=snacks">Snacks</a>
                    <a href="Category?category=he">Home Essentials</a>
                    <a href="Category?category=dp">Dairy Products</a>
                    <a href="Category?category=mt">Meat</a>
                    <a href="Category?category=ec">Electronics</a>
                </div>
            </div>
            
            <a href="about.jsp">About</a>
            <div class="categories-dropdown">
                <button class="categories-btn">Reviews <i class="fa fa-caret-down"></i></button>
                <div class="categories-content">
                    <a href="review_form.jsp">Write a Review</a>
                </div>
            </div>
        </nav>

        <div class="icons">
            <div class="fa fa-search" id="srcbtn" onclick="executeSearch()"></div>
            <div class="fa fa-shopping-cart" id="crt" onclick="redirectToCheckout()"></div>
            
            <div class="fa fa-user" id="usr"></div>

            <h4>
                Welcome:
                <% 
                    if (firstName != null && lastName != null) {
                        out.print(firstName + " " + lastName);
                    } else {
                        out.print("Visitor");
                    }
                %>
                <% if (str != null) { %>
                    <br>
                    <a class="nav-link" href="LogoutServlet.jsp">Logout</a>
                <% } else { %>
                    <form action="Login" class="login-form" method="post">
                        <h3>Login Now</h3>
                        <input type="email" name="lemail" placeholder="Enter Your E-Mail" class="box">
                        <input type="password" name="lpass" placeholder="Enter Your Password" class="box">
                        <p> Forgot Your Password <a href="forgot_pass.jsp">Click Here</a></p>
                        <p> Create an Account <a href="Sign_up.jsp">Click Here</a></p>
                        <input type="submit" value="Login" class="btn">
                        <% String msg = request.getParameter("msg");
                        if ("invalid".equals(msg)) { %>
                            <script>alert('Email or Password Error');</script>
                        <% } %>
                    </form>
                <% } %>
            </h4>
        </div>
        <form id="searchForm" action="Search" method="post" class="srchfrm">
            <input type="search" id="srchbx" name="searchQuery" placeholder="Enter an item....">
            <label for="srchbx" class="fa fa-search"></label>
        </form>
    </header>

    <script src="js.js"></script>
    <script>
    function redirectToCheckout() {
        // Redirect to the checkout page
        window.location.href = 'view_cart.jsp';
    }
</script>
    

    <% if (str != null && "success".equals(loginMessage)) { %>
        <script>alert('Successfully logged in!');</script>
        <% session.setAttribute("loginMessage", "displayed"); %>
    <% } %>
</body>
</html>
