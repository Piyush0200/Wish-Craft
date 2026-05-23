<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@page import="java.util.*" %>
<%@page import="wishcraft.dao.*" %>
<%@page import="wishcraft.beans.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Feedback Management</title>
    <%@ include file="/common/common_css.html" %>

    <style>
        /* ---------- Body & Background ---------- */
        body {
            margin: 0;
            font-family: "Inter", "Segoe UI", sans-serif;
            color: #1f2937;
            background-color: #f5f7fb; /* base neutral */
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

        input[type="checkbox"] {
            transform: scale(1.1);
            accent-color: #2563eb;
        }

        .btn-danger {
            background: #dc2626;
            border: none;
            color: #fff;
            font-weight: 500;
            padding: 10px 22px;
            border-radius: 6px;
            cursor: pointer;
            margin: 20px 0;
            transition: background 0.3s ease, transform 0.2s ease;
        }

        .btn-danger:hover {
            background: #b91c1c;
            transform: translateY(-2px);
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
    ArrayList<FeedBack> feedbackList = dao.allFeedback();
    int size = feedbackList.size();
%>

<%@ include file="/admin/admin_header.html" %>

<div class="main-div">
    <div class="header-bar">Feedback Management</div>

    <form action="/WishCraft/DeleteFeedback" method="post">
        <% if(size > 0) { %>
        <div class="table-container">
            <table>
                <thead>
                    <tr>
                        <th>Select</th>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Rating</th>
                        <th>Remarks</th>
                        <th>Date</th>
                    </tr>
                </thead>
                <tbody>
                    <% for(FeedBack c : feedbackList) { %>
                    <tr>
                        <td><input type="checkbox" name="chk" value="<%=c.getId()%>"></td>
                        <td><%=c.getId()%></td>
                        <td><%=c.getName()%></td>
                        <td><%=c.getEmail()%></td>
                        <td><%=c.getRating()%></td>
                        <td><%=c.getRemarks()%></td>
                        <td><%=c.getDate()%></td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>

        <div class="text-center">
            <button type="submit" class="btn-danger">Delete Selected</button>
        </div>

        <% } else { %>
            <div class="empty-state">No Feedback Available</div>
        <% } %>
    </form>
</div>

<%@ include file="/common/footer.jsp" %>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
