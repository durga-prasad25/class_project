<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>WorkNest - Admin Registration</title>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Nunito', sans-serif;
      background: #eef2f3;
      color: #333;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* Topbar */
    .topbar {
      background: #0d3b3f;
      color: #fff;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1rem 2rem;
    }
    .topbar .brand {
      font-size: 1.5rem;
      font-weight: 700;
    }
    .topbar .menu a {
      margin-left: 1rem;
      color: #ffdd99;
      text-decoration: none;
      font-weight: 600;
      padding: 0.4rem 0.8rem;
      border-radius: 5px;
      transition: 0.3s;
    }
    .topbar .menu a:hover {
      background: rgba(255, 221, 153, 0.2);
    }

    /* Intro Section */
    .intro {
      text-align: center;
      padding: 2.5rem 1rem;
      background: #fff8f0;
      border-bottom: 2px solid #f4d4a0;
    }
    .intro h1 {
      margin: 0;
      font-size: 1.9rem;
      font-weight: 700;
      color: #0d3b3f;
    }
    .intro p {
      margin-top: 0.5rem;
      font-size: 1rem;
      color: #555;
    }

    /* Registration Box */
    .register-box {
      max-width: 440px;
      margin: 3rem auto;
      background: #ffffff;
      padding: 2rem;
      border-radius: 12px;
      box-shadow: 0 6px 18px rgba(0,0,0,0.08);
    }
    .register-box h3 {
      margin-bottom: 1.5rem;
      font-size: 1.3rem;
      font-weight: 700;
      text-align: center;
      color: #0d3b3f;
    }
    .register-box label {
      display: block;
      font-weight: 600;
      margin-bottom: 0.4rem;
      font-size: 0.9rem;
    }
    .register-box input {
      width: 100%;
      padding: 0.65rem;
      margin-bottom: 1rem;
      border: 1px solid #ccc;
      border-radius: 8px;
      font-size: 1rem;
      transition: 0.2s;
    }
    .register-box input:focus {
      border-color: #0d9488;
      outline: none;
      box-shadow: 0 0 4px rgba(13,148,136,0.3);
    }
    .register-btn {
      width: 100%;
      padding: 0.75rem;
      background: #0d9488;
      color: white;
      font-weight: 700;
      border: none;
      border-radius: 8px;
      cursor: pointer;
      transition: 0.3s;
    }
    .register-btn:hover {
      background: #0f766e;
    }

    /* Error Message */
    .error-box {
      background: #ffe3e3;
      color: #a10000;
      padding: 0.6rem;
      border-radius: 6px;
      font-weight: 600;
      text-align: center;
      margin-bottom: 1rem;
    }

    /* Footer */
    footer {
      margin-top: auto;
      background: #0d3b3f;
      color: #ddd;
      text-align: center;
      padding: 1rem;
      font-size: 0.85rem;
    }
  </style>
</head>
<body>
  <!-- Navbar -->
  <header class="topbar">
    <div class="brand">WorkNest</div>
    <div class="menu">
      <a href="javascript:history.back()">← Back</a>
      <a href="<c:url value='/admin/login'/>">Admin</a>
      <a href="<c:url value='/user/login'/>">User</a>
    </div>
  </header>

  <!-- Hero -->
  <section class="intro">
    <h1>Create Admin Account</h1>
    <p>Register now to unlock full management tools</p>
  </section>

  <!-- Register Box -->
  <div class="register-box">
    <h3>Admin Registration</h3>

    <c:if test="${not empty error}">
      <div class="error-box">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/admin/register'/>">
      <label>Full Name</label>
      <input type="text" name="name" required>

      <label>Email Address</label>
      <input type="email" name="email" required>

      <label>Password</label>
      <input type="password" name="password" required>

      <button type="submit" class="register-btn">Register</button>
    </form>
  </div>

  <!-- Footer -->
  <footer>
    © 2025 WorkNest | Built for productivity
  </footer>
</body>
</html>
