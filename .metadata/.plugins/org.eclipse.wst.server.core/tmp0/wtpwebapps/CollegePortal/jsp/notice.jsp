<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Add Notice</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  
  <!-- Optional: Bootstrap CSS for alert styling -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    :root {
      --primary-color: #4CAF50;
      --bg-color: #f9f9f9;
      --text-color: #333;
      --input-border: #ccc;
    }

    * {
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      margin: 0;
      padding: 40px 20px;
      background-color: var(--bg-color);
      color: var(--text-color);
    }

    .container {
      max-width: 600px;
      margin: auto;
      background: #fff;
      padding: 30px;
      border-radius: 10px;
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
    }

    h2 {
      text-align: center;
      margin-bottom: 25px;
      color: var(--text-color);
    }

    label {
      display: block;
      margin-bottom: 6px;
      font-weight: 600;
    }

    input[type="text"],
    textarea {
      width: 100%;
      padding: 12px;
      border: 1px solid var(--input-border);
      border-radius: 5px;
      font-size: 16px;
      margin-bottom: 20px;
      transition: border-color 0.3s ease;
    }

    input:focus,
    textarea:focus {
      border-color: var(--primary-color);
      outline: none;
    }

    textarea {
      min-height: 120px;
      resize: vertical;
    }

    button {
      background-color: var(--primary-color);
      color: #fff;
      padding: 14px;
      border: none;
      border-radius: 6px;
      font-size: 16px;
      width: 100%;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    button:hover {
      background-color: #43a047;
    }

    @media (max-width: 600px) {
      body {
        padding: 20px 10px;
      }
    }
  </style>
</head>
<body>

<%
  String msg = (String) request.getAttribute("Task");
  if (msg != null) {
%>
  <div class="container mt-3">
    <div class="alert alert-warning alert-dismissible fade show" role="alert">
      <strong><%= msg %></strong>
      <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
  </div>
<%
  }
%>

<div class="container">
  <h2>Add Notice</h2>
  <form method="post" action="/CollegePortal/Notice">
    <label for="title">Title:</label>
    <input type="text" id="title" name="title" aria-required="true" required>

    <label for="content">Content:</label>
    <textarea id="content" name="content" aria-required="true" required></textarea>

    <button type="submit">Submit</button>
  </form>
</div>


</body>
</html>