<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration | Wish Craft</title>

    <!-- jQuery for AJAX -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js" crossorigin="anonymous"></script>

    <!-- Bootstrap & Font Awesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

    <%@include file="/common/common_css.html" %>

    <style>
        /* === Animated Gradient Background === */
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(-45deg, #fbc2eb, #a6c1ee, #f6d365, #ff9a9e);
            background-size: 400% 400%;
            animation: gradientBG 20s ease infinite;
            min-height: 100vh;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* === Glassmorphism Card === */
        .card {
            backdrop-filter: blur(12px);
            background-color: rgba(255, 255, 255, 0.85);
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.3);
        }

        /* === Card Header === */
        .card-header {
            background: linear-gradient(to right, #28a745, #72d572);
            color: #fff;
            font-weight: 600;
            text-align: center;
            font-size: 1.4rem;
            border-radius: 15px 15px 0 0;
        }

        /* === Input Focus Effect === */
        .form-control:focus {
            border-color: #28a745;
            box-shadow: 0 0 8px rgba(72,239,128,0.5);
            transition: all 0.3s ease;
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

        /* === AJAX message styling === */
        #ajaxMsg {
            font-size: 0.9rem;
            color: red;
            display: block;
            margin-top: 0.3rem;
        }
    </style>

    <script>
        $(document).ready(function () {
            // Check if email already exists
            $("#email").change(function () {
                let userEmail = $(this).val();

                $.ajax({
                    url: "/MapMyService/UserRegistration",
                    type: "GET",
                    data: { "uEmail": userEmail },
                    success: function (responseData) {
                        if (responseData === "true") {
                            $("#ajaxMsg").text("User Email Already Exists. Please choose another one 🙏");
                            setTimeout(function () {
                                $("#email").val("");
                                $("#ajaxMsg").text("");
                            }, 3000);
                        }
                    }
                });
            });
        });
    </script>
</head>
<body>

    <%@include file="/common/header.html" %>

    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-8 col-lg-6">
                <div class="card">
                    <div class="card-header">
                        <i class="fa-solid fa-user-plus me-2"></i>Registration Form
                    </div>
                    <div class="card-body">
                        <form action="/MapMyService/UserRegistration" method="post" enctype="multipart/form-data" novalidate class="needs-validation">

                            <div class="mb-3">
                                <label for="name" class="form-label"><i class="fa-solid fa-user me-2"></i>Name</label>
                                <input type="text" class="form-control" name="name" required>
                                <div class="invalid-feedback">Please enter your name.</div>
                            </div>

                            <div class="mb-3">
                                <label for="email" class="form-label"><i class="fa-solid fa-envelope me-2"></i>Email</label>
                                <input type="email" class="form-control" id="email" name="email" required>
                                <span id="ajaxMsg"></span>
                                <div class="invalid-feedback">Please enter your email.</div>
                            </div>

                            <div class="mb-3">
                                <label for="password" class="form-label"><i class="fa-solid fa-lock me-2"></i>Password</label>
                                <input type="password" class="form-control" name="password" required>
                                <div class="invalid-feedback">Please enter your password.</div>
                            </div>

                            <div class="mb-3">
                                <label for="phone" class="form-label"><i class="fa-solid fa-phone me-2"></i>Phone Number</label>
                                <input type="tel" class="form-control" id="phone" name="phone" required>
                                <div class="invalid-feedback">Please enter your phone number.</div>
                            </div>

                            <div class="mb-3">
                                <label for="city" class="form-label"><i class="fa-solid fa-city me-2"></i>City</label>
                                <input type="text" name="city" class="form-control" required>
                                <div class="invalid-feedback">Please enter your city.</div>
                            </div>

                            <div class="mb-3">
                                <label for="profile_pic" class="form-label"><i class="fa-solid fa-image me-2"></i>Profile Picture</label>
                                <input type="file" class="form-control" id="profile_pic" name="profile_pic" accept="image/*" required>
                                <div class="invalid-feedback">Please upload a profile picture.</div>
                            </div>

                            <div class="d-grid">
                                <button type="submit" class="btn btn-submit">
                                    <i class="fa-solid fa-paper-plane me-2"></i>Submit
                                </button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <%@include file="/common/footer.jsp" %>

    <script src="/wishcraft/javascript/validation.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
