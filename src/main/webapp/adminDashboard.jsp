<%@ page import="java.util.ArrayList" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
body{font-family:Arial;background:#f4f6f8;}
.box{
    width:900px;
    margin:40px auto;
    background:white;
    padding:25px;
    border-radius:8px;
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:15px;
}
th,td{
    border:1px solid #ccc;
    padding:10px;
    text-align:center;
}
th{background:#eee;}
button{
    padding:6px 12px;
    border:none;
    cursor:pointer;
}
.reset{background:#28a745;color:white;}
.delete{background:red;color:white;}
.logout{
    float:right;
    background:black;
    color:white;
    padding:8px 14px;
    text-decoration:none;
}
</style>
</head>
<body>

<div class="box">
<a href="LogoutServlet" class="logout">Logout</a>
<h2>Admin Dashboard</h2>

<h3>Users</h3>
<table>
<tr>
<th>ID</th><th>Name</th><th>Email</th><th>Credits</th><th>Action</th>
</tr>

<%
ArrayList<String[]> users=(ArrayList<String[]>)request.getAttribute("users");
for(String[] u:users){
%>
<tr>
<td><%=u[0]%></td>
<td><%=u[1]%></td>
<td><%=u[2]%></td>
<td><%=u[3]%></td>
<td>
<form action="ResetCreditsServlet" method="post">
<input type="hidden" name="id" value="<%=u[0]%>">
<button class="reset">Reset Credits</button>
</form>
</td>
</tr>
<% } %>
</table>

<h3 style="margin-top:30px;">Documents</h3>
<table>
<tr>
<th>ID</th><th>Document</th><th>Uploaded By</th><th>Action</th>
</tr>

<%
ArrayList<String[]> docs=(ArrayList<String[]>)request.getAttribute("documents");
for(String[] d:docs){
%>
<tr>
<td><%=d[0]%></td>
<td><%=d[1]%></td>
<td><%=d[2]%></td>
<td>
<form action="DeleteDocumentServlet" method="post">
<input type="hidden" name="docId" value="<%=d[0]%>">
<input type="hidden" name="file" value="<%=d[1]%>">
<button class="delete">Delete</button>
</form>
</td>
</tr>
<% } %>
</table>

</div>
</body>
</html>
