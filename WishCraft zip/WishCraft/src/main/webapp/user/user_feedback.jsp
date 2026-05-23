<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Feedback</title>
    <%@ include file="/common/common_css.html" %>

    <style>
        /* ================= BODY BACKGROUND ================= */
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #f6d365 100%);
            display: flex;
            flex-direction: column;
        }

        /* ================= HEADER ================= */
        #fixedHeader {
            position: relative; /* or 'fixed' for sticky header */
            width: 100%;
            z-index: 9999;
        }

        /* ================= FEEDBACK CARD ================= */
        .feedback-card {
            backdrop-filter: blur(15px) saturate(180%);
            -webkit-backdrop-filter: blur(15px) saturate(180%);
            background-color: rgba(255, 255, 255, 0.3);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.3);
            box-shadow: 0 12px 30px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
            margin: 120px auto 40px auto; /* space for header */
            padding: 40px 30px;
            text-align: center;
            color: #fff;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }

        .feedback-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 20px 50px rgba(0,0,0,0.15);
        }

        h3 {
            margin-bottom: 30px;
            font-weight: 700;
        }

        .form-label {
            font-weight: 600;
            color: #fff;
        }

        input.form-control, textarea.form-control {
            border-radius: 12px;
            border: 1px solid rgba(255,255,255,0.3);
            background-color: rgba(255,255,255,0.15);
            color: #fff;
            padding: 10px 12px;
            transition: box-shadow 0.2s ease;
        }

        input.form-control::placeholder,
        textarea.form-control::placeholder {
            color: rgba(255,255,255,0.7);
        }

        input.form-control:focus, textarea.form-control:focus {
            box-shadow: 0 0 8px rgba(255,255,255,0.5);
            border-color: #fff;
            color: #fff;
        }

        .rating-group {
            display: flex;
            justify-content: space-between;
            max-width: 180px;
            margin: 5px auto 20px auto;
        }

        .btn-outline-warning {
            border: none;
            font-size: 1.2rem;
            color: #fff;
            transition: transform 0.2s ease, color 0.2s ease;
        }

        .btn-outline-warning:hover, .btn-check:checked + .btn-outline-warning {
            color: #ffbf00;
            transform: scale(1.3);
        }

        .btn-primary {
            background: linear-gradient(90deg, #ff9a9e, #f6d365);
            border: none;
            font-weight: 600;
            color: #fff;
            border-radius: 12px;
            padding: 12px 0;
            margin-top: 15px;
            width: 100%;
            transition: 0.3s ease;
        }

        .btn-primary:hover {
            background: linear-gradient(90deg, #fecfef, #ff9a9e);
            transform: scale(1.05);
        }

        .alert {
            width: 90%;
            max-width: 450px;
            margin: 20px auto 0;
            text-align: center;
            border-radius: 12px;
        }

        /* ================= FOOTER ================= */
        footer {
            margin-top: auto;
            padding: 20px 0;
            text-align: center;
            background: rgba(0,0,0,0.2);
            color: #fff;
        }

        @media(max-width: 500px){
            .feedback-card {
                padding: 30px 20px;
            }
        }
    </style>
</head>

<body>

<%
    String userEmail = (String)session.getAttribute("sessionKey");
    String userRole = (String)session.getAttribute("role");
    if(userEmail != null && "user".equals(userRole)) {
%>

    <!-- ================= HEADER ================= -->
    <div id="fixedHeader">
        <%@ include file="/user/user_header.html" %>
    </div>

    <!-- ================= FEEDBACK FORM ================= -->
    <div class="feedback-card">
        <h3>We Value Your Feedback</h3>

        <form action="/WishCraft/UserFeedback" method="post">
            <div class="mb-3">
                <label for="name" class="form-label">Your Name</label>
                <input type="text" class="form-control" id="name" name="name" placeholder="Enter your name" required>
            </div>

            <div class="mb-3">
                <label for="email" class="form-label">Email Address</label>
                <input type="email" class="form-control" id="email" name="email" placeholder="name@example.com" required>
            </div>

            <div class="mb-3">
                <label class="form-label">Rating</label>
                <div class="rating-group">
                    <% for(int i=1;i<=5;i++) { %>
                        <input type="radio" class="btn-check" name="rating" id="rate<%=i%>" value="<%=i%>" autocomplete="off" required>
                        <label class="btn btn-outline-warning" for="rate<%=i%>">
                            <i class="fa-solid fa-star"></i>
                        </label>
                    <% } %>
                </div>
            </div>

            <div class="mb-3">
                <label for="remarks" class="form-label">Remarks</label>
                <textarea class="form-control" id="remarks" name="remarks" rows="4" placeholder="Tell us what you liked or what could be improved…" required></textarea>
            </div>

            <button type="submit" class="btn btn-primary w-100">Submit Feedback</button>
        </form>
    </div>

<%
    String msg = (String)request.getAttribute("message"); 
    if(msg != null){
%>
    <div class="alert alert-warning alert-dismissible fade show" role="alert">
        <strong><%=msg %></strong>
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
<% } %>

    <!-- ================= FOOTER ================= -->
    <footer>
        <%@ include file="/common/footer.jsp" %>
    </footer>

<% } else {
        request.setAttribute("message", "Unauthorized Access");
        RequestDispatcher rd = request.getRequestDispatcher("/user/userlogin.jsp");
        rd.forward(request, response);
} %>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
