<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

<style>
    *{
        box-sizing:border-box;
        font-family:Arial, Helvetica, sans-serif;
    }

    body{
        margin:0;
        height:100vh;
        display:flex;
        justify-content:center;
        align-items:center;
        background:linear-gradient(135deg,#43cea2,#185a9d);
    }

    .box{
        width:360px;
        background:#fff;
        padding:30px;
        border-radius:10px;
        box-shadow:0 10px 25px rgba(0,0,0,0.2);
    }

    h2{
        text-align:center;
        margin-bottom:20px;
        color:#333;
    }

    input{
        width:100%;
        padding:10px;
        margin:10px 0;
        border:1px solid #ccc;
        border-radius:5px;
    }

    input:focus{
        border-color:#185a9d;
        outline:none;
    }

    input[type=submit]{
        background:#185a9d;
        color:white;
        border:none;
        font-size:16px;
        cursor:pointer;
        transition:0.3s;
    }

    input[type=submit]:hover{
        background:#134e86;
    }

    .msg{
        text-align:center;
        margin-bottom:10px;
        color:green;
    }

    .error{
        text-align:center;
        margin-bottom:10px;
        color:red;
    }

    .back{
        text-align:center;
        margin-top:15px;
    }

    .back a{
        text-decoration:none;
        color:#185a9d;
    }
</style>
</head>

<body>

<div class="box">
    <h2>Forgot Password</h2>

    <% if(request.getAttribute("msg") != null){ %>
        <div class="msg"><%= request.getAttribute("msg") %></div>
    <% } %>

    <% if(request.getAttribute("error") != null){ %>
        <div class="error"><%= request.getAttribute("error") %></div>
    <% } %>

    <form action="ForgotPasswordServlet" method="post">
        <input type="email" name="email" placeholder="Enter registered email" required>
        <input type="password" name="password" placeholder="Enter new password" required>
        <input type="submit" value="Reset Password">
    </form>

    <div class="back">
        <a href="login.jsp">Back to Login</a>
    </div>
</div>

</body>
</html>
