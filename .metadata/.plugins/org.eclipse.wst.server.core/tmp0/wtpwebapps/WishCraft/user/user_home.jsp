<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="wishcraft.beans.*" %>
<%@ page import="wishcraft.dao.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Profile</title>
    <%@ include file="/common/common_css.html" %>

    <!-- 🔵 Professional Animated Gradient Background -->
    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            height: 100vh;

            /* Animated Gradient */
            background: linear-gradient(-45deg, #6db3f2, #1e69de, #9ad0f5, #ffffff);
            background-size: 400% 400%;
            animation: gradientBG 12s ease infinite;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .main-div {
            padding-top: 40px;
            padding-bottom: 40px;
        }
    </style>

</head>

<body>
<%@ include file="user_header.html" %>
<br><br><br>

<%
    String userEmail = (String) session.getAttribute("sessionKey");
    String userRole = (String) session.getAttribute("role");

    if (userEmail != null && userRole != null && userRole.equals("user")) {
        UserDao dao = new UserDao();
        UserDetails user = dao.userProfile(userEmail);
        String uploadPath = request.getContextPath();
        String imageUrl = uploadPath + "/" + user.getProfile_pic().replace("\\", "/");
%>

<div class="main-div">
    <div class="container" style="padding-top: 40px; padding-bottom: 40px;">
        <h2 class="text-center" style="color: #343a40;">Welcome, <%= user.getName() %> 👤</h2>

        <div class="mx-auto" style="max-width: 350px; background-color: #ffffff; border-radius: 10px; box-shadow: 0px 4px 10px rgba(0,0,0,0.1); padding: 20px; text-align: center;">
            <img src="<%= imageUrl %>" alt="Profile Picture" class="img-fluid rounded-circle" style="width: 120px; height: 120px; object-fit: cover; border: 3px solid #007bff; margin-bottom: 15px;">
            <h4 class="text-muted" style="margin-bottom: 10px;">📧 <%= user.getEmail() %></h4>
            <h4 class="text-muted" style="margin-bottom: 10px;">📍 <%= user.getCity() %></h4>
            <h4 class="text-muted" style="margin-bottom: 10px;">📞 <%= user.getPhone() %></h4>
        </div>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>

<%
    } else {
        request.setAttribute("message", "Unauthorized Access 🙏");
        RequestDispatcher rd = request.getRequestDispatcher("/user/userlogin.jsp");
        rd.forward(request, response);
    }
%>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
