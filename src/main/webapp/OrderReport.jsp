<%@page import="master.dao.OrderDao"%>
<%@page import="java.sql.ResultSet"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <jsp:include page="Nav.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>FOOD REPORT</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
<div style="width:30%;margin:50px auto;">
<h2 class="text-secondary" style="text-align:center">LIST OF AVAILABLE FOODS</h2>
<table class="table table-hover table-striped table-border">
<thead class="table-dark">
<tr>
<th>ORDER ID</th>
<th>ORDER DATE</th>
<th>FOOD ID</th>
<th>QUANTITY</th>
<th>CUSTOMER ID</th>
</tr>
</thead>
<%
OrderDao fdao=new OrderDao();
ResultSet rs=fdao.getData();
while(rs.next())
{
%>
<tbody>
<tr>
<td><%=rs.getInt(1) %></td>
<td><%=rs.getDate(2) %></td>
<td><%=rs.getString(3) %></td>
<td><%=rs.getInt(4) %></td>
<td><%=rs.getString(5) %></td>
</tr>
</tbody>
<% 
}
%>
</table>
</div>
</body>
</html>