<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String path = request.getContextPath();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Registration | Wish Craft</title>

<!-- ✅ Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- ✅ Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<!-- ✅ jQuery -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.7.1/jquery.min.js"></script>

<!-- ✅ Your Common CSS -->
<%@ include file="/common/common_css.html" %>

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(-45deg, #fbc2eb, #a6c1ee, #f6d365, #ff9a9e);
    background-size: 400% 400%;
    animation: gradientBG 20s ease infinite;
}

@keyframes gradientBG {
    0% { background-position: 0% 50%; }
    50% { background-position: 100% 50%; }
    100% { background-position: 0% 50%; }
}

.card {
    backdrop-filter: blur(12px);
    background-color: rgba(255,255,255,0.85);
    border-radius: 15px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
}

.card-header {
    background: linear-gradient(to right, #28a745, #72d572);
    color: #fff;
    text-align: center;
    font-size: 1.4rem;
}

.btn-submit {
    background: linear-gradient(to right, #28a745, #72d572);
    color: #fff;
}

#ajaxMsg {
    color: red;
    font-size: 0.9rem;
}
</style>

<script>
$(document).ready(function () {

    $("#email").change(function () {
        let userEmail = $(this).val();

        $.ajax({
            url: "<%= path %>/UserRegistration",
            type: "GET",
            data: { "uEmail": userEmail },

            success: function (responseData) {
                if (responseData === "true") {
                    $("#ajaxMsg").text("Email already exists!");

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

<!-- ✅ HEADER -->
<%@ include file="/common/header.html" %>

<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-md-6">

            <div class="card">
                <div class="card-header">
                    <i class="fa-solid fa-user-plus"></i> User Registration
                </div>

                <div class="card-body">

                    <form action="<%= path %>/UserRegistration" 
                          method="post" 
                          enctype="multipart/form-data">

                        <div class="mb-3">
                            <label>Name</label>
                            <input type="text" class="form-control" name="name" required>
                        </div>

                        <div class="mb-3">
                            <label>Email</label>
                            <input type="email" class="form-control" id="email" name="email" required>
                            <span id="ajaxMsg"></span>
                        </div>

                        <div class="mb-3">
                            <label>Password</label>
                            <input type="password" class="form-control" name="password" required>
                        </div>

                        <div class="mb-3">
                            <label>Phone</label>
                            <input type="text" class="form-control" name="phone" required>
                        </div>

                        <div class="mb-3">
                            <label>City</label>
                            <input type="text" class="form-control" name="city" required>
                        </div>

                        <div class="mb-3">
                            <label>Profile Pic</label>
                            <input type="file" class="form-control" name="profile_pic" required>
                        </div>

                        <div class="d-grid">
                            <button type="submit" class="btn btn-submit">
                                Register
                            </button>
                        </div>

                    </form>

                </div>
            </div>

        </div>
    </div>
</div>

<!-- ✅ FOOTER -->
<%@ include file="/common/footer.jsp" %>

<!-- ✅ Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- ✅ Your JS -->
<script src="<%= path %>/javascript/validation.js"></script>

</body>
</html>