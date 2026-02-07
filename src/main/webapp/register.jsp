<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Registration</title>

<style>
body{
    font-family: Arial;
    background:#f4f6f8;
}
.box{
    width:380px;
    margin:100px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    box-shadow:0 0 10px #aaa;
}
h2{
    text-align:center;
}
input{
    width:100%;
    padding:10px;
    margin:10px 0;
}
button{
    width:100%;
    padding:10px;
    background:#28a745;
    color:white;
    border:none;
    cursor:pointer;
}
a{
    text-align:center;
    display:block;
    margin-top:10px;
}
.msg-success{
    color:green;
    text-align:center;
    font-weight:bold;
}
.msg-error{
    color:red;
    text-align:center;
}
</style>
</head>

<body>

<div class="box">
<h2>User Registration</h2>

<%
    String success = request.getParameter("success");
    String error = request.getParameter("error");

    if ("1".equals(success)) {
%>
    <p class="msg-success">
        Registration successful! Please login.
    </p>
<%
    } else if ("email".equals(error)) {
%>
    <p class="msg-error">
        Email already registered. Please login.
    </p>
<%
    } else if ("server".equals(error)) {
%>
    <p class="msg-error">
        Something went wrong. Try again later.
    </p>
<%
    }
%>

<form action="RegisterServlet" method="post">
    <input type="text" name="name" placeholder="Full Name" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="password" name="password" placeholder="Password" required>
    <button type="submit">Register</button>
</form>

<a href="login.jsp">Already registered? Login</a>
</div>

</body>
</html>
