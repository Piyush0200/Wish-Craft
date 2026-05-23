<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Contact Us | Wish Craft</title>

    <%@include file="/common/common_css.html"%>
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        /* === Subtle animated gradient background === */
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            background: linear-gradient(-45deg, #a8edea, #fed6e3, #fbc2eb, #a6c1ee);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            overflow-x: hidden;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* === Form Card Styles === */
        .contact-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            padding: 2rem;
            box-shadow: 0 10px 25px rgba(0,0,0,0.15);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .contact-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 30px rgba(0,0,0,0.25);
        }

        /* === Input Hover & Focus Effects === */
        .contact-card input, .contact-card textarea {
            transition: all 0.3s ease;
        }
        .contact-card input:focus, .contact-card textarea:focus {
            box-shadow: 0 0 10px rgba(72,239,128,0.6);
            border-color: #28a745;
        }

        /* === Submit Button === */
        .btn-submit {
            background: linear-gradient(to right, #28a745, #72d572);
            color: #fff;
            font-weight: 500;
            transition: all 0.3s ease;
        }
        .btn-submit:hover {
            transform: scale(1.05);
            box-shadow: 0 5px 15px rgba(40,167,69,0.4);
        }

        /* === Page Title === */
        .contact-title {
            color: #28a745;
            font-weight: 700;
            text-align: center;
            margin-bottom: 2rem;
            text-shadow: 1px 1px 3px rgba(0,0,0,0.1);
            cursor: default;
        }
    </style>

    <script>
        function checkAlpha(event) {
            let data = event.target.value;
            const regEx = /^[a-zA-Z ]*$/;
            if (!regEx.test(data)) {
                event.target.value = data.replace(/[^a-zA-Z ]/g, '');
                Swal.fire({
                    title: "Format Error",
                    text: "Only Alphabets are allowed",
                    icon: "error"
                });
            }
        }

        function checkDigit(event) {
            let data = event.target.value;
            if (event.key === "Backspace" || event.key === "Delete" || event.key === "ArrowLeft" || event.key === "ArrowRight") return;
            if (data.length > 10 && event.key !== "Backspace" && event.key !== "Delete") {
                Swal.fire({ title:"Digit Limit", text:"Only 10 digits allowed", icon:"warning"});
                event.preventDefault();
                return;
            }
            const regEx = /^[0-9]*$/;
            if (!regEx.test(data + event.key)) {
                Swal.fire({ title:"Number Format Error", text:"Only digits allowed", icon:"error"});
                event.preventDefault();
            }
        }
    </script>
</head>

<body>
    <%@include file="/common/header.html"%>

    <div class="container my-5">
        <h1 class="contact-title">Get in Touch with Us</h1>
        
        <form action="/WishCraft/ContactUs" method="post" class="contact-card mx-auto" style="max-width:600px;">
            <div class="mb-3">
                <input type="text" name="name" class="form-control" placeholder="Your Name" required oninput="checkAlpha(event)">
            </div>
            <div class="mb-3">
                <input type="email" name="email" class="form-control" placeholder="Email Address" required>
            </div>
            <div class="mb-3">
                <input type="text" name="phone" maxlength="10" onkeydown="checkDigit(event)" class="form-control" placeholder="Phone Number" required>
            </div>
            <div class="mb-3">
                <textarea name="question" rows="4" class="form-control" placeholder="Your Question" required></textarea>
            </div>
            <div class="text-center">
                <button type="submit" class="btn btn-submit w-100">
                    <i class="fas fa-paper-plane"></i> Send Message
                </button>
            </div>
        </form>

        <% 
            String msg = (String)request.getAttribute("message"); 
            if(msg != null){ 
        %>
        <div class="alert alert-warning alert-dismissible fade show mt-4" role="alert" style="max-width:600px; margin:auto;">
            <strong><%= msg %></strong>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
        <% } %>
    </div>

    <%@include file="/common/footer.jsp"%>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
