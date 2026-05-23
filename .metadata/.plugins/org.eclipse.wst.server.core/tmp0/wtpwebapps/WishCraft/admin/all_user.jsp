<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="wishcraft.dao.*" %>
<%@page import="wishcraft.beans.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>All Users</title>
    <%@ include file="/common/common_css.html" %>

    <style>
        /* ---------- Body & Animated Background ---------- */
        body {
            margin: 0;
            font-family: "Inter", "Segoe UI", sans-serif;
            color: #1f2937;
            background-color: #f5f7fb;
            position: relative;
            overflow-x: hidden;
            min-height: 100vh;
        }

        .blob {
            position: absolute;
            border-radius: 50%;
            filter: blur(100px);
            opacity: 0.55;
            animation: moveBlob 25s infinite alternate;
            z-index: 0;
        }

        .blob:nth-child(1) {
            width: 450px;
            height: 450px;
            background: #0ea5e9;
            top: -100px;
            left: -150px;
            animation-duration: 30s;
        }

        .blob:nth-child(2) {
            width: 550px;
            height: 550px;
            background: #22d3ee;
            bottom: -150px;
            right: -200px;
            animation-duration: 35s;
        }

        .blob:nth-child(3) {
            width: 320px;
            height: 320px;
            background: #818cf8;
            top: 15%;
            left: 65%;
            animation-duration: 40s;
        }

        @keyframes moveBlob {
            0%   { transform: translate(0, 0) scale(1); }
            25%  { transform: translate(40px, -20px) scale(1.05); }
            50%  { transform: translate(-30px, 50px) scale(0.95); }
            75%  { transform: translate(30px, -40px) scale(1.02); }
            100% { transform: translate(0, 0) scale(1); }
        }

        /* ---------- Main Container ---------- */
        .main-div {
            position: relative;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(20px);
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
            margin: 100px auto;
            width: 92%;
            max-width: 1200px;
            overflow: hidden;
            z-index: 1;
            animation: fadeIn 0.8s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        /* ---------- Header ---------- */
        .header-bar {
            background: linear-gradient(90deg, #06b6d4, #3b82f6, #6366f1);
            color: #fff;
            padding: 18px 30px;
            font-size: 1.4rem;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        /* ---------- Table Styling ---------- */
        .table-container {
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            border-spacing: 0;
            table-layout: fixed;
        }

        thead {
            background-color: #f0f9ff;
        }

        th, td {
            padding: 14px 16px;
            text-align: center;
            vertical-align: middle;
            border-bottom: 1px solid #e5e7eb;
            font-size: 0.95rem;
            word-wrap: break-word;
        }

        th {
            color: #0369a1;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.4px;
        }

        td {
            color: #374151;
        }

        tbody tr:hover {
            background-color: rgba(240, 249, 255, 0.8);
            transition: background-color 0.3s ease;
        }

        /* ---------- Empty State ---------- */
        .empty-state {
            padding: 60px 0;
            text-align: center;
            color: #6b7280;
            font-size: 1.1rem;
        }

        /* ---------- Responsive ---------- */
        @media (max-width: 768px) {
            .header-bar {
                font-size: 1.1rem;
                padding: 14px 20px;
            }
            table, th, td {
                font-size: 0.85rem;
                padding: 10px;
            }
            .main-div {
                margin: 50px auto;
            }
        }
    </style>
</head>
<body>
    <!-- Animated Background Blobs -->
    <div class="blob"></div>
    <div class="blob"></div>
    <div class="blob"></div>

<%
    AdminDao dao = new AdminDao(); 
    ArrayList<UserDetails> userList = dao.allUserDetails();
    int size = userList.size();
%>

<%@ include file="/admin/admin_header.html" %>

<div class="main-div">
    <div class="header-bar">All Users</div>

    <div class="table-container">
        <% if(size > 0) { %>
            <table>
                <thead>
                    <tr>
                        <th>Email</th>
                        <th>Password</th>
                        <th>Name</th>
                        <th>Phone</th>
                        <th>City</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(UserDetails user : userList) { %>
                    <tr>
                        <td><%=user.getEmail()%></td>
                        <td><%=user.getPassword()%></td>
                        <td><%=user.getName()%></td>
                        <td><%=user.getPhone()%></td>
                        <td><%=user.getCity()%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="empty-state">No User Details Available</div>
        <% } %>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
