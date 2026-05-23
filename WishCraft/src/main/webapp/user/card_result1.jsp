<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page import="java.net.URLEncoder" %>
<html>
<head>
    <title>Your AI Greeting Card</title>
    <style>
        html, body {
            margin: 0;
            padding: 0;
            height: 100%;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f8ff;
            display: flex;
            flex-direction: column;
        }

        .content {
            flex: 1;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .card {
            background-color: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 0 20px rgba(0,0,0,0.1);
            width: 500px;
            text-align: center;
        }

        .card h2 {
            color: #3366cc;
            margin-bottom: 20px;
        }

        .card p {
            font-size: 18px;
            color: #333;
        }

        .back-link {
            margin-top: 25px;
        }

        .back-link a {
            text-decoration: none;
            color: white;
            background-color: #0077cc;
            padding: 10px 20px;
            border-radius: 5px;
        }

        .back-link a:hover {
            background-color: #005fa3;
        }
    </style>

    <%@ include file="/common/common_css.html" %>
</head>
<body>

    <%@ include file="/user/user_header.html" %> 

<%
String userPhone = (String) request.getAttribute("userPhone"); 
String generatedMessage = (String) request.getAttribute("generatedMessage");
String encodedMessage = "";

if (generatedMessage != null) {
    encodedMessage = URLEncoder.encode(generatedMessage, "UTF-8")
                                .replace("+", "%20");
}

String whatsappLink = "https://api.whatsapp.com/send?phone=" + userPhone + "&text=" + encodedMessage;
%>
    <div class="content">
        <div class="card">
            <h2>🎉 Your AI-Powered Greeting Card</h2>

            <p><strong>Generated Message:</strong></p>

            <p style="margin-top: 20px;">
                <c:out value="${generatedMessage}" />
            </p>
     
    <div class="back-link" style="margin-top: 20px;">
        <a href="<%= whatsappLink %>" target="_blank">📤 Share via WhatsApp</a>
    </div>

            <div class="back-link">
                <a href="/WishCraft/user/wishgenerator.jsp">← Create Another Card</a>
            </div>
        </div>
    </div>

    <%@ include file="/common/footer.jsp" %>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
