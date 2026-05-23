<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Wish Generator</title>
    <%@ include file="/common/common_css.html" %>
    <script src="https://kit.fontawesome.com/your-kit-id.js" crossorigin="anonymous"></script> <!-- Replace with actual kit ID -->

    <style>
        /* ================= BODY BACKGROUND ================= */
        body {
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            min-height: 100vh;
            background-color: #e0e0e0; /* Normal professional light grey */
            display: flex;
            flex-direction: column;
        }

        /* ================= HEADER ================= */
        #fixedHeader {
            position: relative; /* or 'fixed' if you want sticky */
            width: 100%;
            z-index: 9999;
        }

        /* ================= FORM STYLING ================= */
        form.bg-light {
            background-color: #ffffff; /* White card for form */
            border-radius: 12px;
            padding: 30px 25px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            max-width: 600px;
            margin: 120px auto 40px auto; /* top margin for header space */
        }

        .form-label {
            font-weight: 600;
            color: #333333;
        }

        input.form-control, select.form-select {
            border-radius: 8px;
            border: 1px solid #ccc;
            padding: 10px;
        }

        button.btn-success {
            border-radius: 8px;
            padding: 12px;
            font-weight: 600;
            transition: 0.3s ease;
        }

        button.btn-success:hover {
            background-color: #28a745cc; /* Slightly darker hover */
        }

        /* ================= ALERT ================= */
        .alert {
            width: 50%;
            margin: 20px auto 0;
            text-align: center;
            border-radius: 8px;
        }
    </style>
</head>
<body>

    <%@ include file="/user/user_header.html" %>

    <form action="/WishCraft/WishGenerator" method="post" class="bg-light rounded shadow">
        
        <!-- Receiver Name -->
        <div class="mb-3 d-flex align-items-center">
            <label for="reciver" class="form-label me-2">Receiver's Name</label>
            <input type="text" name="reciver" class="form-control" placeholder="Receiver's Name" required>
        </div>

        <!-- Occasion Dropdown -->
        <div class="mb-3">
            <label for="occasion" class="form-label">Please Select Occasion</label>
            <select class="form-select" name="occasion" id="occasion" required>
                <option selected disabled>Select occasion</option>
                <option value="Birthday">Birthday</option>
                <option value="Anniversary">Anniversary</option>
                <option value="Farewell">Farewell</option>
                <option value="Fresher">Fresher</option>
                <option value="Retirement">Retirement</option>
            </select>
        </div>

        <!-- Sender Name -->
        <div class="mb-3 d-flex align-items-center">
            <label for="sender" class="form-label me-2">Sender</label>
            <input type="text" name="sender" class="form-control" placeholder="Sender's Name" required>
        </div>

        <!-- Number of Lines -->
        <div class="mb-3 d-flex align-items-start">
            <label for="lines" class="form-label me-2">No of Lines</label>
            <input type="text" name="No of lines" value="3" class="form-control" placeholder="No of lines" required>
        </div>
        
        <!-- Phone Number -->
        <div class="mb-3 d-flex align-items-start">
            <label for="phone" class="form-label me-2">Phone Number</label>
            <input type="text" name="phone" class="form-control" placeholder="Phone number of Receiver" required>
        </div>

        <!-- Submit Button -->
        <div class="text-center">
            <button type="submit" class="btn btn-success w-100">
                <i class="fas fa-paper-plane"></i> Submit
            </button>
        </div>
    </form>

    <!-- Message Display -->
    <%
        String msg = (String) request.getAttribute("message");
        if (msg != null) {
    %>
        <div class="alert alert-warning alert-dismissible fade show" role="alert">
            <strong><%= msg %></strong>
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
        </div>
    <%
        }
    %>

    <%@ include file="/common/footer.jsp" %>

    <script src="/WishCraft/javascript/validation.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/js/bootstrap.bundle.min.js"
        integrity="sha384-MrcW6ZMFYlzcLA8Nl+NtUVF0sA7MsXsP1UyJoMp4YLEuNSfAP+JcXn/tWtIaxVXM"
        crossorigin="anonymous"></script>
</body>
</html>
