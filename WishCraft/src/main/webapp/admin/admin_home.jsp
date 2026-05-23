<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="wishcraft.dao.*" %>
<%@page import="wishcraft.beans.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Home - WishCraft</title>
    <%@ include file="/common/common_css.html" %>
    <style>
        body {
            margin: 0;
            font-family: "Inter", "Segoe UI", sans-serif;
            color: #1f2937;
            background-color: #f5f7fb;
            position: relative;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }
        .blob {
            position: absolute;
            border-radius: 50%;
            filter: blur(120px);
            opacity: 0.6;
            animation: moveBlob 30s infinite alternate;
            z-index: 0;
        }
        .blob:nth-child(1) { width: 400px; height: 400px; background: #3b82f6; top: -100px; left: -150px; animation-duration: 35s; }
        .blob:nth-child(2) { width: 500px; height: 500px; background: #6366f1; bottom: -150px; right: -200px; animation-duration: 40s; }
        .blob:nth-child(3) { width: 300px; height: 300px; background: #f472b6; top: 30%; left: 65%; animation-duration: 45s; }
        @keyframes moveBlob {
            0%   { transform: translate(0, 0) scale(1); }
            25%  { transform: translate(50px, -20px) scale(1.05); }
            50%  { transform: translate(-30px, 40px) scale(0.95); }
            75%  { transform: translate(20px, -30px) scale(1.02); }
            100% { transform: translate(0, 0) scale(1); }
        }
        .main-container {
            position: relative;
            z-index: 1;
            flex: 1;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            padding: 100px 20px 50px 20px;
        }
        .welcome-text {
            font-size: 2.5rem;
            font-weight: 700;
            color: #1e3a8a;
            margin-bottom: 50px;
            text-transform: uppercase;
            cursor: pointer;
            transition: transform 0.2s ease, color 0.2s ease;
        }
        .welcome-text:hover {
            color: #f472b6;
            transform: scale(1.1);
        }
        .cards-container {
            display: flex;
            gap: 40px;
            flex-wrap: wrap;
            justify-content: center;
        }
        .card {
            background: #ffffff;
            padding: 50px 40px;
            border-radius: 16px;
            box-shadow: 0 8px 30px rgba(0,0,0,0.1);
            font-weight: 600;
            font-size: 1.3rem;
            color: #1e3a8a;
            text-decoration: none;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            min-width: 180px;
            transition: all 0.3s ease;
        }
        .card:hover {
            transform: translateY(-8px);
            background: #3b82f6;
            color: #fff;
        }
        .count {
            font-size: 2rem;
            font-weight: 700;
            margin-top: 10px;
            color: #1e3a8a;
        }
        footer {
            background: #1e3a8a;
            color: #fff;
            text-align: center;
            padding: 15px 0;
            margin-top: auto;
        }
        @media (max-width: 768px) {
            .welcome-text { font-size: 2rem; }
            .cards-container { gap: 20px; }
            .card { padding: 30px 20px; font-size: 1rem; min-width: 140px; }
            .count { font-size: 1.5rem; }
        }
    </style>
</head>
<body>
<%@ include file="/admin/admin_header.html" %>

<div class="blob"></div>
<div class="blob"></div>
<div class="blob"></div>

<%
    AdminDao dao = new AdminDao();
    ArrayList<UserDetails> userList = dao.allUserDetails();
    int userCount = userList.size();
    ArrayList<FeedBack> feedbackList = dao.allFeedback();
    int feedbackCount = feedbackList.size();
    ArrayList<Contact> contactList = dao.allContacts();
    int contactCount = contactList.size();
%>

<div class="main-container">
    <div class="welcome-text">WELCOME TO ADMIN PANEL</div>
    <div class="cards-container">
        <a href="allUsers.jsp" class="card">
            USERS
            <div class="count"><%= userCount %></div>
        </a>
        <a href="allFeedback.jsp" class="card">
            FEEDBACK
            <div class="count"><%= feedbackCount %></div>
        </a>
        <a href="allContacts.jsp" class="card">
            CONTACTS
            <div class="count"><%= contactCount %></div>
        </a>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
