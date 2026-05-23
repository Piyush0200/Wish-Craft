<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
    rel="stylesheet"
/>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css" integrity="sha512-Evv84Mr4kqVGRNSgIGL/F/aIDqQb7xQ2vcrdIwxfjThSH8CSR7PBEakCr51Ck+w+/U6swU2Im1vVX0SVk9ABhg==" crossorigin="anonymous" referrerpolicy="no-referrer" />
</head>
<body>
<%String projectPath=request.getContextPath();
System.out.println("path of the project is"+projectPath);

%>
<h1 style="text-align: center">Admin Login</h1>
<div class="w-25 mx-auto bg-info p-4 mt-5 rounded shadow">

<form action="<%=projectPath %>/AdminLogin" method="post">

  <div class="input-group mb-3">
    <span class="input-group-text"><i class="fa-regular fa-envelope"></i></span>
    <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
  </div>

  <div class="input-group mb-3">
    <span class="input-group-text"><i class="fa-solid fa-lock"></i></span>
    <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
  </div>

  <div class="text-center">
    <button type="submit" class="btn btn-danger w-100">Login</button>
  </div>

</form>

<%
String errorMessage = (String) request.getAttribute("message");
if (errorMessage != null) {
%>
    <div class="alert alert-danger text-center w-50 mx-auto" role="alert">
        <%= errorMessage %>
    </div>
<%} %>


</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>