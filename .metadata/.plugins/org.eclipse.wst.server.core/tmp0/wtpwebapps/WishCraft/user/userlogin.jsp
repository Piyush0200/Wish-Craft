<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>User Login | Wish Craft</title>

<%@include file="/common/common_css.html" %>

<!-- Font Awesome & Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/all.min.css">

<style>
  /* === Background Animation === */
  body {
      margin: 0;
      font-family: 'Poppins', sans-serif;
      background: linear-gradient(-45deg, #8EC5FC, #E0C3FC, #C2E9FB, #F9F9F9);
      background-size: 400% 400%;
      animation: gradientShift 12s ease infinite;
      overflow-x: hidden;
  }

  @keyframes gradientShift {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
  }

  /* === Particle Canvas === */
  #particle-canvas {
      position: fixed;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      z-index: -1;
      pointer-events: none;
  }

  /* === Login Card === */
  .login-card {
      max-width: 420px;
      margin: 100px auto;
      border-radius: 20px;
      padding: 35px 30px;
      backdrop-filter: blur(15px);
      background: rgba(255, 255, 255, 0.15);
      box-shadow: 0 8px 32px rgba(31, 38, 135, 0.37);
      border: 1px solid rgba(255, 255, 255, 0.3);
      animation: fadeIn 1s ease-out;
  }

  .login-card:hover {
      transform: translateY(-8px);
      box-shadow: 0 12px 40px rgba(0, 0, 0, 0.3);
  }

  @keyframes fadeIn {
      from { opacity: 0; transform: translateY(30px); }
      to { opacity: 1; transform: translateY(0); }
  }

  .login-header {
      text-align: center;
      color: #fff;
      font-weight: 700;
      margin-bottom: 1.5rem;
      text-shadow: 0 0 8px rgba(255, 255, 255, 0.6);
  }

  .login-header i {
      font-size: 2rem;
      color: #007bff;
      animation: pulse 2s infinite;
  }

  @keyframes pulse {
      0%, 100% { transform: scale(1); color: #007bff; }
      50% { transform: scale(1.2); color: #00bcd4; }
  }

  .input-group-text {
      background-color: rgba(255, 255, 255, 0.2);
      color: #fff;
      border: none;
  }

  .form-control {
      background: rgba(255, 255, 255, 0.2);
      color: #fff;
      border: none;
      border-radius: 10px;
      padding: 12px;
  }

  .form-control::placeholder {
      color: #e5e5e5;
  }

  .btn-login {
      background: linear-gradient(90deg, #007bff, #00bcd4);
      border: none;
      border-radius: 30px;
      padding: 10px 0;
      font-weight: 600;
      transition: 0.4s ease;
      width: 100%;
      color: white;
      position: relative;
      overflow: hidden;
  }

  .btn-login:hover {
      box-shadow: 0 0 20px rgba(0, 188, 212, 0.6);
      transform: scale(1.03);
  }

  .btn-login::after {
      content: "";
      position: absolute;
      top: 0;
      left: -100%;
      width: 100%;
      height: 100%;
      background: rgba(255, 255, 255, 0.2);
      transition: 0.4s;
  }

  .btn-login:hover::after {
      left: 100%;
  }

  footer {
      margin-top: auto;
  }
</style>
</head>

<body class="d-flex flex-column min-vh-100">

<!-- Floating Particles Background -->
<canvas id="particle-canvas"></canvas>

<%@include file="/common/header.html" %>

<main class="flex-fill">
  <div class="login-card text-center">
      <div class="login-header">
          <i class="fa-solid fa-user-circle"></i>
          <h2 class="mt-2">User Login</h2>
          <p class="text-light fs-6">Welcome back! Please sign in to continue ✨</p>
      </div>

      <form action="/WishCraft/UserLogin" method="post" novalidate class="needs-validation">
          <div class="input-group mb-3">
              <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
              <input type="text" name="email" class="form-control" placeholder="Enter email" required>
              <div class="invalid-feedback">Please Enter Email</div>
          </div>
          <div class="input-group mb-3">
              <span class="input-group-text"><i class="fa-solid fa-key"></i></span>
              <input type="password" name="password" class="form-control" placeholder="Enter password" required>
              <div class="invalid-feedback">Please Enter password</div>
          </div>
          <div class="text-center">
              <button type="submit" class="btn btn-login">
                  <i class="fa-solid fa-right-to-bracket me-2"></i> Login
              </button>
          </div>
      </form>
  </div>
</main>

<!-- Optional Validation Script -->
<script src="/WishCraft/javascript/validation.js"></script>

<%@include file="/common/footer.jsp" %>

<!-- Message Alert -->
<%
  String msg = (String) request.getAttribute("message");
  if (msg != null) {
%>
<div class="alert alert-warning alert-dismissible fade show" role="alert" style="width:50%; margin:auto;">
  <strong><%= msg %></strong>
  <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
</div>
<% } %>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<!-- === Particle Animation Script === -->
<script>
const canvas = document.getElementById('particle-canvas');
const ctx = canvas.getContext('2d');
let particlesArray;

function initParticles() {
    canvas.width = window.innerWidth;
    canvas.height = window.innerHeight;
    particlesArray = [];
    const numParticles = 100;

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
