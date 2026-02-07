<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Upload Document</title>
<style>
body{font-family:Arial;background:#f2f2f2;}
.box{
    width:400px;
    margin:120px auto;
    background:white;
    padding:25px;
    border-radius:8px;
    text-align:center;
}
input{margin:15px 0;}
button{
    padding:10px 20px;
    background:#28a745;
    color:white;
    border:none;
}
a{display:block;margin-top:15px;}
</style>
</head>
<body>

<div class="box">
<h2>Upload Document</h2>
<form action="UploadServlet" method="post" enctype="multipart/form-data">
<input type="file" name="document" required>
<br>
<button>Upload</button>
</form>
<a href="UserDashboardServlet">Back to Dashboard</a>
</div>

</body>
</html>
