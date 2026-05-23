<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>AdminHome</title>
</head>
<body>
<%
String email=(String)session.getAttribute("sessionKey");
%>
<h1 style="text-align: center; color:red">Hello Admin</h1>
<h1 style="color:blue">Your Email is<%=email %></h1>

<div style="width:100%;height:50px;background-color: cyan">

<%
String orgEmail=application.getInitParameter("Email");
String orgPhone=application.getInitParameter("Phone");

%>

<h3>Mail Us on <%=orgEmail %></h3>
<h3>Contact us on <%=orgPhone %></h3>
</div>
</body>
</html>