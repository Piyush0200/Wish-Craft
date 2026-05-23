<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="wishcraft.beans.*" %>
<%@ page import="wishcraft.dao.*" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Wish Craft</title>

  <%@include file="/common/common_css.html" %>

  <!-- Swiper CSS -->
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/swiper@9/swiper-bundle.min.css" />

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">

  <style>
    html, body {
      margin: 0;
      padding: 0;
      height: 100%;
      font-family: 'Poppins', sans-serif;
      overflow-x: hidden;
    }

    /* Animated background */
    #bg-animation {
      position: fixed;
      width: 100%;
      height: 100%;
      z-index: -1;
      top: 0;
      left: 0;
      background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
      background-size: 400% 400%;
      animation: gradientBG 15s ease infinite;
    }

    @keyframes gradientBG {
      0% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
      100% { background-position: 0% 50%; }
    }

    .main-content {
      position: relative;
      z-index: 1;
    }

    /* Swiper styles */
    .swiper {
      width: 80%;
      height: 90vh;
      margin: 40px auto;
    }

    .swiper-slide {
      position: relative;
      display: flex;
      justify-content: center;
      align-items: center;
      overflow: hidden;
      border-radius: 40px;
      background: transparent;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
    }

    .swiper-slide img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      transition: transform 0.4s ease;
    }

    .swiper-slide img:hover {
      transform: scale(1.03);
    }

    .slide-caption {
      position: absolute;
      left: 40px;
      bottom: 40px;
      background: rgba(0, 0, 0, 0.65);
      color: #fff;
      padding: 20px 30px;
      border-radius: 12px;
      max-width: 400px;
      backdrop-filter: blur(4px);
      box-shadow: 0 5px 15px rgba(0,0,0,0.4);
    }

    .slide-caption h3 {
      margin: 0 0 10px;
      font-size: 2rem;
      color: #ffd369;
    }

    .slide-caption p {
      margin: 0;
      font-size: 1.1rem;
    }

    .swiper-button-next,
    .swiper-button-prev {
      color: #ffd369;
    }

    .swiper-pagination-bullet {
      background: white;
      opacity: 0.7;
    }

    .swiper-pagination-bullet-active {
      background: #ffd369;
    }
  </style>
</head>
<body>

<!-- Animated Background -->
<div id="bg-animation"></div>

<!-- Header -->
<%@include file="/common/header.html" %>

<!-- Main Content -->
<div class="main-content">
  <!-- Swiper Slider -->
  <div class="swiper mySwiper">
    <div class="swiper-wrapper">

      <div class="swiper-slide">
        <img src="/WishCraft/images/1.jpg.jpg" alt="Crafting Tools" />
        <div class="slide-caption">
          <h3>Essential Craft Tools</h3>
          <p>Everything you need to create magic with your hands.</p>
        </div>
      </div>

      <div class="swiper-slide">
        <img src="/WishCraft/images/2.jpg.jpg" alt="Gift Wrapping" />
        <div class="slide-caption">
          <h3>Beautiful Gift Wrapping</h3>
          <p>Wrap your emotions with elegance and love.</p>
        </div>
      </div>

      <div class="swiper-slide">
        <img src="/WishCraft/images/3.jpg.jpg" alt="Greeting Cards" />
        <div class="slide-caption">
          <h3>Handmade Greeting Cards</h3>
          <p>Say it your way with personalized cards.</p>
        </div>
      </div>

      <div class="swiper-slide">
        <img src="/WishCraft/images/christmas-greetings-concept.jpg" alt="Holiday Crafts" />
        <div class="slide-caption">
          <h3>Festive Greetings</h3>
          <p>Celebrate the season with heartfelt designs.</p>
        </div>
      </div>

      <div class="swiper-slide">
        <img src="/WishCraft/images/49814.jpg" alt="Handmade Badge" />
        <div class="slide-caption">
          <h3>Authentic Handmade Products</h3>
          <p>Crafted with care, made with passion.</p>
        </div>
      </div>

    </div>

    <!-- Pagination & Navigation -->
    <div class="swiper-pagination"></div>
    <div class="swiper-button-prev"></div>
    <div class="swiper-button-next"></div>
  </div>
</div>

<!-- Footer -->
<%@include file="/common/footer.jsp" %>

<!-- Swiper Script -->
<script src="https://cdn.jsdelivr.net/npm/swiper@9/swiper-bundle.min.js"></script>
<script>
  const swiper = new Swiper('.mySwiper', {
    loop: true,
    pagination: {
      el: '.swiper-pagination',
      clickable: true,
    },
    navigation: {
      nextEl: '.swiper-button-next',
      prevEl: '.swiper-button-prev',
    },
    autoplay: {
      delay: 4000,
      disableOnInteraction: false,
    },
  });
</script>

</body>
</html>
