<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>About Us | Wish Craft</title>

  <%@include file="/common/common_css.html" %>

  <style>
    body {
      margin: 0;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(-45deg, #ff9a9e, #fad0c4, #a1c4fd, #c2e9fb);
      background-size: 400% 400%;
      animation: gradientBG 12s ease infinite;
      overflow-x: hidden;
      position: relative;
    }

    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    #particle-canvas {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      z-index: -1;
      pointer-events: none;
    }

    .fade-in {
      opacity: 0;
      transform: translateY(30px);
      animation: fadeInUp 1s ease forwards;
    }

    @keyframes fadeInUp {
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .float-animation {
      animation: float 4s ease-in-out infinite;
    }

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-12px); }
    }

    .card {
      border: none;
      border-radius: 15px;
      backdrop-filter: blur(10px);
      background: rgba(255, 255, 255, 0.85);
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
      transform: translateY(-5px);
      box-shadow: 0 10px 20px rgba(0,0,0,0.2);
    }

    .modal-content {
      border-radius: 15px;
      background: linear-gradient(135deg, #ffffff, #f9f9ff);
      box-shadow: 0 5px 30px rgba(0,0,0,0.3);
    }

    .modal-title {
      color: #28a745;
      font-weight: 600;
    }

    footer {
      background: rgba(0, 0, 0, 0.85);
      color: #fff;
    }

    .glow-on-hover:hover {
      transform: scale(1.08);
      text-shadow: 0 0 20px rgba(72,239,128,0.8);
    }

    .vmg-img:hover {
      transform: scale(1.15);
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
  </style>
</head>

<body>
  <%@include file="/common/header.html"%>

  <canvas id="particle-canvas"></canvas>

  <div class="container text-center py-5 fade-in">
    <h1 class="display-5 fw-bold text-success glow-on-hover" data-bs-toggle="modal" data-bs-target="#aboutModal">
      KNOW ABOUT US 
    </h1>
    <h2 class="text-muted">Founder and Developer</h2>
  </div>

  <!-- ✅ UPDATED IMAGE SECTION -->
  <div class="container text-center mb-4 fade-in" style="animation-delay: 0.3s;">
    <div style="display: flex; justify-content: center; gap: 20px; flex-wrap: wrap;">
      
      <img src="/WishCraft/images/myself.jpeg" 
           class="rounded-circle img-thumbnail float-animation"
           style="width:220px;height:220px;object-fit:cover;">

      <img src="/WishCraft/images/rajneesh.jpeg" 
           class="rounded-circle img-thumbnail float-animation"
           style="width:220px;height:220px;object-fit:cover;">
    </div>
  </div>

  <div class="container mb-5 fade-in" style="animation-delay: 0.6s;">
    <div class="card mx-auto shadow-sm" style="max-width: 700px;">
      <div class="card-body text-center">
        <h3 class="card-title text-success">Piyush / Rajneesh</h3>
        <p class="card-text">
          Hi! I'm the creator of <strong>Wish Craft</strong> — a creative platform where imagination meets innovation.
        </p>
      </div>
    </div>
  </div>

  <!-- Vision / Mission / Goal -->
  <div class="container mb-5 fade-in" style="animation-delay: 0.9s;">
    <div class="row text-center g-4">
      
      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/vision.jpg" class="card-img-top vmg-img" style="width:100px;height:100px;border-radius:50%;margin:auto;margin-top:15px;">
          <div class="card-body">
            <h5 class="text-primary">Vision</h5>
            <p>To inspire creativity and bring joy.</p>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/mission.jpg" class="card-img-top vmg-img" style="width:100px;height:100px;border-radius:50%;margin:auto;margin-top:15px;">
          <div class="card-body">
            <h5 class="text-primary">Mission</h5>
            <p>To craft personalized digital solutions.</p>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/goal.jpg" class="card-img-top vmg-img" style="width:100px;height:100px;border-radius:50%;margin:auto;margin-top:15px;">
          <div class="card-body">
            <h5 class="text-primary">Goal</h5>
            <p>To build a community where every wish counts.</p>
          </div>
        </div>
      </div>

    </div>
  </div>

  <footer class="text-center py-4">
    <p>📞 9696917735 | 📧 piyushshukla032004@gmail.com</p>
    <p>© 2026 Wish Craft</p>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>