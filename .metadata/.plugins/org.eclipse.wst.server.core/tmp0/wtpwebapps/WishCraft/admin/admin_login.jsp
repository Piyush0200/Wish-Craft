<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Login | Wish Craft</title>
<%@include file="/common/common_css.html" %>

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

<style>
    /* === Animated Gradient Background === */
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(120deg, #a1c4fd, #c2e9fb, #ffdde1, #ee9ca7);
        background-size: 400% 400%;
        animation: gradientShift 12s ease infinite;
        overflow-x: hidden;
    }

    @keyframes gradientShift {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    /* === Floating Particles Background === */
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
        backdrop-filter: blur(12px);
        background: rgba(255, 255, 255, 0.15);
        box-shadow: 0 8px 32px rgba(31, 38, 135, 0.37);
        color: #fff;
        transition: all 0.3s ease;
        border: 1px solid rgba(255, 255, 255, 0.2);
        padding: 30px;
        animation: fadeIn 1s ease-out;
    }

    .login-card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 40px rgba(0, 0, 0, 0.25);
    }

    @keyframes fadeIn {
        0% { opacity: 0; transform: translateY(30px); }
        100% { opacity: 1; transform: translateY(0); }
    }

    .login-header {
        text-align: center;
        color: #fff;
        font-weight: 700;
        margin-bottom: 1.5rem;
        text-shadow: 0 0 8px rgba(255, 255, 255, 0.6);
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
        background-color: #ff4b2b;
        border: none;
        border-radius: 30px;
        padding: 10px 0;
        font-weight: 600;
        transition: 0.3s;
        width: 100%;
        color: white;
    }

    .btn-login:hover {
        background-color: #ff416c;
        box-shadow: 0 0 15px rgba(255, 65, 108, 0.6);
        transform: scale(1.02);
    }

    footer {
        margin-top: auto;
    }
</style>
</head>

<body class="d-flex flex-column min-vh-100">

<!-- Particle Background -->
<canvas id="particle-canvas"></canvas>

<%@include file="/common/header.html" %>

<main class="flex-fill">
    <div class="login-card text-center">
        <h2 class="login-header"><i class="fa-solid fa-lock"></i> Admin Login</h2>

        <form action="/WishCraft/AdminLogin" method="post">
            <div class="input-group mb-4">
                <span class="input-group-text"><i class="fa-solid fa-envelope"></i></span>
                <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
            </div>
            <div class="input-group mb-4">
                <span class="input-group-text"><i class="fa-solid fa-key"></i></span>
                <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
            </div>
            <button type="submit" class="btn btn-login mt-3">
                <i class="fa-solid fa-arrow-right-to-bracket me-2"></i> Login
            </button>
        </form>
    </div>
</main>

<%@include file="/common/footer.jsp" %>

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
