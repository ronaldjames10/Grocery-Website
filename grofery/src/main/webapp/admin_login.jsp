<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="adstyl.css">
</head>
<body>
<div class="login-container">
        <div class="login-form">
           <h2>Admin Login</h2>
            <form action="AdminLogin" method="post">
            
                <input type="email" id="email" name="aemail" class="box" placeholder="Email" required>
                <input type="password" id="password" name="apass" class="box" placeholder="Password" required>
                <button type="submit" class="login-button">Login</button>
            </form>
    
        </div>
    </div>
    
</body>
</html>