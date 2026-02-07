<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    *{
        box-sizing: border-box;
        font-family: Arial, Helvetica, sans-serif;
    }

    body{
        margin:0;
        height:100vh;
        display:flex;
        align-items:center;
        justify-content:center;
        background: linear-gradient(135deg, #667eea, #764ba2);
    }

    .login-box{
        width:350px;
        background:#fff;
        padding:30px;
        border-radius:10px;
        box-shadow:0 10px 25px rgba(0,0,0,0.2);
    }

    .login-box h2{
        text-align:center;
        margin-bottom:20px;
        color:#333;
    }

    .login-box input[type="email"],
    .login-box input[type="password"]{
        width:100%;
        padding:10px;
        margin:10px 0;
        border:1px solid #ccc;
        border-radius:5px;
        outline:none;
    }

    .login-box input[type="email"]:focus,
    .login-box input[type="password"]:focus{
        border-color:#667eea;
    }

    .login-box input[type="submit"]{
        width:100%;
        padding:10px;
        margin-top:15px;
        border:none;
        background:#667eea;
        color:white;
        font-size:16px;
        border-radius:5px;
        cursor:pointer;
        transition:0.3s;
    }

    .login-box input[type="submit"]:hover{
        background:#5a67d8;
    }

    .error{
        background:#ffe0e0;
        color:#c0392b;
        padding:8px;
        text-align:center;
        border-radius:5px;
        margin-bottom:10px;
        font-size:14px;
    }

    .links{
        text-align:center;
        margin-top:15px;
    }

    .links a{
        text-decoration:none;
        color:#667eea;
        font-size:14px;
    }

    .links a:hover{
        text-decoration:underline;
    }
</style>
</head>

<body>

<div class="login-box">
    <h2>Login</h2>

    <!-- Error message -->
    <%
        String error = (String) request.getAttribute("error");
        if(error != null){
    %>
        <div class="error"><%= error %></div>
    <%
        }
    %>

    <form action="LoginServlet" method="post">
        <input type="email" name="email" placeholder="Enter Email" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>

    <div class="links">
        <p>New user? <a href="register.jsp">Register</a></p>
        <p><a href="forgotPassword.jsp">Forgot Password?</a></p>
    </div>
</div>

</body>
</html>
