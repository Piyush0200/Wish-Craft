<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="wishcraft.dao.*" %>
<%@page import="wishcraft.beans.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Management</title>
    <%@ include file="/common/common_css.html" %>

    <style>
        /* ---------- Body & Background ---------- */
        body {
            margin: 0;
            font-family: "Inter", "Segoe UI", sans-serif;
            color: #1f2937;
            background-color: #f5f7fb;
            position: relative;
            overflow-x: hidden;
            min-height: 100vh;
        }

        /* ---------- Animated Gradient Blobs ---------- */
        .blob {
            position: absolute;
            border-radius: 50%;
            filter: blur(100px);
            opacity: 0.6;
            animation: moveBlob 25s infinite alternate;
            z-index: 0;
        }

        .blob:nth-child(1) {
            width: 400px;
            height: 400px;
            background: #3b82f6;
            top: -100px;
            left: -150px;
            animation-duration: 30s;
        }

        .blob:nth-child(2) {
            width: 500px;
            height: 500px;
            background: #6366f1;
            bottom: -150px;
            right: -200px;
            animation-duration: 35s;
        }

        .blob:nth-child(3) {
            width: 300px;
            height: 300px;
            background: #f472b6;
            top: 20%;
            left: 70%;
            animation-duration: 40s;
        }

        @keyframes moveBlob {
            0%   { transform: translate(0, 0) scale(1); }
            25%  { transform: translate(50px, -20px) scale(1.05); }
            50%  { transform: translate(-30px, 40px) scale(0.95); }
            75%  { transform: translate(20px, -30px) scale(1.02); }
            100% { transform: translate(0, 0) scale(1); }
        }

        /* ---------- Main Container ---------- */
        .main-div {
            position: relative;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.08);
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
            background: #1e3a8a;
            color: #fff;
            padding: 18px 30px;
            font-size: 1.4rem;
            font-weight: 600;
            letter-spacing: 0.5px;
        }

        /* ---------- Table ---------- */
        .table-container {
            max-height: 520px;
            overflow-y: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            font-size: 0.95rem;
        }

        thead th {
            position: sticky;
            top: 0;
            background-color: #f3f4f6;
            color: #374151;
            text-transform: uppercase;
            letter-spacing: 0.4px;
            font-weight: 600;
            padding: 14px 16px;
            border-bottom: 2px solid #e5e7eb;
        }

        tbody td {
            padding: 14px 16px;
            text-align: center;
            border-bottom: 1px solid #e5e7eb;
            color: #4b5563;
        }

        tbody tr:hover {
            background-color: #f9fafb;
            transition: background-color 0.3s ease;
        }

        .text-center {
            text-align: center;
        }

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
    ArrayList<Contact> contactList = dao.allContacts();
    int size = contactList.size();
%>

<%@ include file="/admin/admin_header.html" %>

<div class="main-div">
    <div class="header-bar">Contact Management</div>

    <div class="table-container">
        <% if(size > 0) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Phone</th>
                        <th>Question</th>
                        <th>Contact Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(Contact c : contactList) { %>
                    <tr>
                        <td><%=c.getId()%></td>
                        <td><%=c.getName()%></td>
                        <td><%=c.getEmail()%></td>
                        <td><%=c.getPhone()%></td>
                        <td><%=c.getQuestion()%></td>
                        <td><%=c.getDate()%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div class="empty-state">No Contacts Available</div>
        <% } %>
    </div>
</div>

<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
