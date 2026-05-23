<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>About Us | Wish Craft</title>

  <%@include file="/common/common_css.html" %>

  <style>
    /* === Animated gradient background === */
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

    /* === Particle canvas === */
    #particle-canvas {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      z-index: -1;
      pointer-events: none;
    }

    /* === Animations === */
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

    /* === Card Styles === */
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

    /* === Pop-up Modal Styling === */
    .modal-content {
      border-radius: 15px;
      background: linear-gradient(135deg, #ffffff, #f9f9ff);
      box-shadow: 0 5px 30px rgba(0,0,0,0.3);
    }

    .modal-header {
      border-bottom: none;
    }

    .modal-title {
      color: #28a745;
      font-weight: 600;
    }

    footer {
      background: rgba(0, 0, 0, 0.85);
      color: #fff;
      backdrop-filter: blur(10px);
    }

    /* === Hover glow for the title === */
    .glow-on-hover {
      display: inline-block;
      transition: transform 0.2s ease, text-shadow 0.3s ease;
      cursor: pointer;
    }

    .glow-on-hover:hover {
      transform: scale(1.08);
      text-shadow: 0 0 20px rgba(72,239,128,0.8);
    }

    /* === Vision / Mission / Goal Image Hover Effect === */
    .vmg-img {
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .vmg-img:hover {
      transform: scale(1.15);
      box-shadow: 0 10px 25px rgba(0,0,0,0.2);
    }
  </style>
</head>

<body>
  <%@include file="/common/header.html"%>

  <!-- Background Particle Canvas -->
  <canvas id="particle-canvas"></canvas>

  <!-- Page Title -->
  <div class="container text-center py-5 fade-in">
    <h1 id="aboutTitle" class="display-5 fw-bold text-success glow-on-hover" data-bs-toggle="modal" data-bs-target="#aboutModal">
      KNOW ABOUT US 
    </h1>
    <h2 class="text-muted">Founder and Developer</h2>
  </div>

  <!-- Founder Image -->
  <!-- Founder Image -->
<div class="container text-center mb-4 fade-in" style="animation-delay: 0.3s;">
  <img src="/WishCraft/images/you.jpeg" 
       alt="Riya" 
       class="rounded-circle img-thumbnail float-animation"
       style="
         width: 220px; 
         max-width: 100%; 
         height: 220px; 
         object-fit: cover; 
         border: 5px solid rgba(255,255,255,0.7); 
         box-shadow: 0 10px 25px rgba(0,0,0,0.25);
       ">
</div>
  

  <!-- Founder Text -->
  <div class="container mb-5 fade-in" style="animation-delay: 0.6s;">
    <div class="card mx-auto shadow-sm" style="max-width: 700px;">
      <div class="card-body text-center">
        <h3 class="card-title text-success">Riya</h3>
        <p class="card-text">Hi! I'm the creator of <strong>Wish Craft</strong> — a creative platform where imagination meets innovation. Wish Craft is designed to make every wish feel special, whether it's through thoughtful gifts, custom experiences, or heartfelt connections. As a passionate developer, I built this with the dream of spreading joy and creativity in a personalized way.</p>
      </div>
    </div>
  </div>

  <!-- Vision / Mission / Goal Section -->
  <div class="container mb-5 fade-in" style="animation-delay: 0.9s;">
    <div class="row text-center g-4">
      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/vision.jpg" class="card-img-top rounded mx-auto d-block mt-3 vmg-img" alt="Vision" style="width: 100px; height: 100px; object-fit: cover; border-radius: 50%;">
          <div class="card-body">
            <h5 class="card-title text-primary">Vision</h5>
            <p class="card-text">To inspire creativity and bring joy by turning simple wishes into meaningful experiences for everyone.</p>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/mission.jpg" class="card-img-top rounded mx-auto d-block mt-3 vmg-img" alt="Mission" style="width: 100px; height: 100px; object-fit: cover; border-radius: 50%;">
          <div class="card-body">
            <h5 class="card-title text-primary">Mission</h5>
            <p class="card-text">To craft personalized digital solutions that help people celebrate, connect, and cherish moments through unique gifting and wish-based services.</p>
          </div>
        </div>
      </div>

      <div class="col-md-4">
        <div class="card h-100 shadow-sm">
          <img src="/WishCraft/images/goal.jpg" class="card-img-top rounded mx-auto d-block mt-3 vmg-img" alt="Goal" style="width: 100px; height: 100px; object-fit: cover; border-radius: 50%;">
          <div class="card-body">
            <h5 class="card-title text-primary">Goal</h5>
            <p class="card-text">To build a vibrant community where every wish counts and is transformed into a beautiful, crafted reality.</p>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- Footer -->
  <footer class="text-white text-center py-4 mt-5">
    <div class="container">
      <p class="mb-1">📞 Phone: 7392057656 | 📧 Email: pathakriya2108@gmail.com | 📍 Lucknow, India</p>
      <p class="mb-0">© 2025 Created by Riya | Wish Craft Project</p>
    </div>
  </footer>

  <!-- About Modal -->
  <div class="modal fade" id="aboutModal" tabindex="-1" aria-labelledby="aboutModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered">
      <div class="modal-content text-center p-3">
        <div class="modal-header border-0">
          <h5 class="modal-title" id="aboutModalLabel">🌟 Welcome to Wish Craft!</h5>
          <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
        </div>
        <div class="modal-body">
          <p>At <strong>Wish Craft</strong>, we turn imagination into reality. Each project, each wish, and each crafted piece is made with love and creativity. Thank you for being part of our journey 💖</p>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

  <!-- === Particle Animation Script === -->
  <script>
    const canvas = document.getElementById('particle-canvas');
    const ctx = canvas.getContext('2d');
    let particlesArray;

    function initParticles() {
      canvas.width = window.innerWidth;
      canvas.height = window.innerHeight;
      particlesArray = [];
      const numParticles = 80;

      for (let i = 0; i < numParticles; i++) {
        const size = Math.random() * 2 + 1;
        const x = Math.random() * canvas.width;
        const y = Math.random() * canvas.height;
        const speedX = (Math.random() - 0.5) * 0.6;
        const speedY = (Math.random() - 0.5) * 0.6;
        particlesArray.push({ x, y, size, speedX, speedY });
      }
    }

    function animateParticles() {
      ctx.clearRect(0, 0, canvas.width, canvas.height);
      ctx.fillStyle = 'rgba(255, 255, 255, 0.8)';
      particlesArray.forEach(p => {
        ctx.beginPath();
        ctx.arc(p.x, p.y, p.size, 0, Math.PI * 2);
        ctx.fill();
        p.x += p.speedX;
        p.y += p.speedY;

        if (p.x < 0 || p.x > canvas.width) p.speedX *= -1;
        if (p.y < 0 || p.y > canvas.height) p.speedY *= -1;
      });
      requestAnimationFrame(animateParticles);
    }

    window.addEventListener('resize', initParticles);
    initParticles();
    animateParticles();
  </script>
</body>
</html>
