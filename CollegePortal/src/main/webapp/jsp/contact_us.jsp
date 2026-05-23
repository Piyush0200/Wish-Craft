<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Contact Us</title>

  <!-- Bootstrap CSS CDN -->
  <link
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
    rel="stylesheet"
  />

  <style>
    body {
      background-color: #f8f9fa;
      font-family: "Segoe UI", Tahoma, Geneva, Verdana, sans-serif;
    }

    h1 {
      text-align: center;
      color: #2c3e50;
      margin: 30px 0;
      font-weight: 700;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .contact-container {
      display: flex;
      justify-content: center;
      align-items: flex-start;
      gap: 50px;
      max-width: 1100px;
      margin: 40px auto;
      padding: 20px;
      flex-wrap: wrap;
    }

    .contact-image {
      flex: 1 1 300px;
      max-width: 400px;
    }

    .contact-image img {
      width: 100%;
      height: auto;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }

    .contact-form {
      flex: 1 1 300px;
      max-width: 500px;
      background-color: #ffffff;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }

    .btn-custom {
      background-color: #2c3e50;
      color: #fff;
      border: none;
    }

    .btn-custom:hover {
      background-color: #1a252f;
    }
  </style>
</head>
<body>

  <h1>Feel Free to Reach Us</h1>

  <div class="contact-container">
    
    <!-- Left Side: Image -->
    <div class="contact-image">
      <img src="/CollegePortal/images/pexels-pixabay-280229.jpg" alt="Contact Us Image" />
    </div>

    <!-- Right Side: Form -->
    <div class="contact-form">
    
      <form method="post" action="/CollegePortal/ContactUs">
      
        <div class="form-floating mb-3">
          <input type="text" class="form-control" name="name" placeholder="Your Name">
          <label for="name">Name</label>
        </div>

        <div class="form-floating mb-3">
          <input type="email" class="form-control" name="email" placeholder="name@example.com">
          <label for="email">Email address</label>
        </div>

        <div class="form-floating mb-3">
          <input type="tel" class="form-control" name="phone" placeholder="Phone">
          <label for="phone">Phone</label>
        </div>

        <div class="form-floating mb-3">
          <textarea class="form-control" placeholder="Leave a message here" name="message" style="height: 120px"></textarea>
          <label for="message">Message</label>
        </div>

        <button type="submit" class="btn btn-custom w-100">Submit</button>
      </form>
    </div>

  </div>

  <!-- Bootstrap JS (Optional) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>