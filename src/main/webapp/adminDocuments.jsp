<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.ArrayList" %>

<%
ArrayList<String[]> docs = (ArrayList<String[]>) request.getAttribute("docs");
%>

<h2>All Uploaded Documents</h2>

<table border="1" width="100%">
<tr>
<th>ID</th><th>Document</th><th>User</th><th>Date</th>
</tr>

<% for(String[] d : docs){ %>
<tr>
<td><%=d[0]%></td>
<td><%=d[1]%></td>
<td><%=d[2]%></td>
<td><%=d[3]%></td>
</tr>
<% } %>
</table>
