<%@page import="java.sql.ResultSet"%>
<%@page import="master.dao.OrderDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <jsp:include page="NavClient.jsp"></jsp:include>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bill Form</title>
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"/>
</head>
<body>
<div style="width:30%;margin:50px auto;">
<form action="Billing.jsp" method="post">
<h2 class="text-primary">YOUR BILL</h2>
<input type="text" class="form-control" name="uname" placeholder="ENTER THE USERNAME "/>
<input type="submit" class="btn btn-outline-primary" value="SEARCH"/>
</form>

</div>


<div style="width:50%; margin:50px auto;">
<h2 class="text-primary" style="text-align:center;"> BILLING INFORMATION</h2>
<table class="table table-hover table-striped table-bordered">
   <thead class="table-dark">
     <tr>
       <th>ORDER ID</th>
       <th>ORDER DATE</th>
       <th>FOOD ID</th>
       <th>FOOD NAME</th>
       <th>QUANTITY</th>
       <th>PRICE</th>
       <th>NETPRICE</th>
       <th>UNAME</th>
     </tr>  
   </thead>
 
  <tbody>
  <%
  String uname=request.getParameter("uname");
  OrderDao fdao=new OrderDao();
  ResultSet rs=fdao.billing(uname);
  
  while(rs.next())
  {
  %>
  
    <tr>
    <td><%=rs.getInt(1) %></td>
    <td><%=rs.getDate(2) %></td>
    <td><%=rs.getString(3) %></td>
    <td><%=rs.getString(4) %></td>
    <td><%=rs.getInt(5) %></td>
    <td><%=rs.getDouble(6) %></td>
     <td><%=rs.getDouble(7) %></td>
    <td><%=rs.getString(8) %></td>
    </tr>
  </tbody>
  <%
  }
  %>
</table>

</div>
</body>
</html>