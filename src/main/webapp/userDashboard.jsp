<%@ page import="java.util.ArrayList" %>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<%
    HttpSession session1 = request.getSession(false);
    if (session1 == null || session1.getAttribute("userId") == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String name = (String) session1.getAttribute("name");
    Integer credits = (Integer) session1.getAttribute("credits");

    ArrayList<String[]> docs =
        (ArrayList<String[]>) request.getAttribute("documents");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

<style>
body{
    font-family: Arial;
    background:#f2f2f2;
    margin:0;
}
.header{
    background:#2c3e50;
    color:white;
    padding:15px;
    text-align:center;
    position:relative;
}
.logout{
    position:absolute;
    right:20px;
    top:20px;
    background:#e74c3c;
    color:white;
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
}
.container{
    width:85%;
    margin:20px auto;
    background:white;
    padding:20px;
    border-radius:8px;
}
.credit-box{
    display:inline-block;
    background:#27ae60;
    padding:6px 14px;
    border-radius:6px;
    margin-top:10px;
    font-size:16px;
}
table{
    width:100%;
    border-collapse:collapse;
    margin-top:20px;
}
th, td{
    border:1px solid #ccc;
    padding:10px;
    text-align:center;
}
th{
    background:#34495e;
    color:white;
}
a.btn{
    background:#3498db;
    color:white;
    padding:6px 12px;
    text-decoration:none;
    border-radius:4px;
}
button.delete{
    background:#c0392b;
    color:white;
    border:none;
    padding:6px 12px;
    border-radius:4px;
    cursor:pointer;
}
</style>
</head>

<body>

<div class="header">
    <a class="logout" href="LogoutServlet">Logout</a>
    <h2>Welcome, <%= name %></h2>
    <div class="credit-box">
        Credits Left: <strong><%= credits %></strong>
    </div>
</div>

<div class="container">

<h3>Upload Document</h3>

<% if (credits != null && credits > 0) { %>
<form action="UploadServlet" method="post" enctype="multipart/form-data">
    <input type="file" name="document" required>
    <input type="submit" value="Upload">
</form>
<% } else { %>
<p style="color:red;">You have no credits left.</p>
<% } %>

<h3>Your Documents</h3>

<table>
<tr>
    <th>ID</th>
    <th>Document Name</th>
    <th>Upload Date</th>
    <th>Actions</th>
</tr>

<%
if (docs != null && !docs.isEmpty()) {
    for (String[] d : docs) {
%>
<tr>
    <td><%= d[0] %></td>
    <td><%= d[1] %></td>
    <td><%= d[2] %></td>
    <td>
        <a class="btn" href="DownloadServlet?file=<%= d[1] %>">Download</a>

        <form action="UserDeleteDocumentServlet" method="post" style="display:inline;">
            <input type="hidden" name="docId" value="<%= d[0] %>">
            <input type="hidden" name="fileName" value="<%= d[1] %>">
            <button class="delete">Delete</button>
        </form>
    </td>
</tr>
<%
    }
} else {
%>
<tr>
    <td colspan="4">No documents uploaded</td>
</tr>
<%
}
%>

</table>

</div>
</body>
</html>
