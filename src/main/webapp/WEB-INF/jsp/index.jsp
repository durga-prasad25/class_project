<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>WorkNest - Home</title>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    body {
      margin: 0;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
      font-family: 'Nunito', sans-serif;
      background: #fafafa;
      color: #2b2b2b;
    }

    /* Header Bar */
    .header {
      background: #0d3b3f;
      color: #fff;
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 1rem 2rem;
    }
    .header .logo {
      font-size: 1.6rem;
      font-weight: 700;
      letter-spacing: 1px;
    }
    .header .nav-links a {
      margin-left: 1rem;
      padding: 0.5rem 1rem;
      border-radius: 5px;
      text-decoration: none;
      font-weight: 600;
      background: #ffb84d;
      color: #0d3b3f;
      transition: 0.3s;
    }
    .header .nav-links a:hover {
      background: #e6a53f;
    }

    /* Showcase Section */
    .showcase {
      text-align: center;
      padding: 3.5rem 1.5rem;
      background: linear-gradient(to right, #0d9488, #0f766e);
      color: white;
    }
    .showcase h1 {
      font-size: 2.4rem;
      margin-bottom: 0.5rem;
      font-weight: 700;
    }
    .showcase p {
      font-size: 1rem;
      max-width: 620px;
      margin: 0 auto;
      opacity: 0.9;
    }

    /* Feature Grid */
    .grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
      gap: 2rem;
      max-width: 1100px;
      margin: 3rem auto;
      padding: 0 1.5rem;
    }
    .feature-box {
      background: #ffffff;
      padding: 2rem;
      border-radius: 12px;
      box-shadow: 0 4px 14px rgba(0,0,0,0.08);
      transition: 0.3s;
      text-align: center;
    }
    .feature-box:hover {
      transform: translateY(-6px);
      box-shadow: 0 8px 20px rgba(0,0,0,0.12);
    }
    .feature-box h2 {
      color: #0d9488;
      font-size: 1.4rem;
      margin-bottom: 1rem;
    }
    .feature-box p {
      color: #555;
      margin-bottom: 1.5rem;
      line-height: 1.5;
    }

    /* Buttons */
    .link-btn {
      display: inline-block;
      background: #0d9488;
      color: #fff;
      padding: 0.7rem 1.4rem;
      border-radius: 8px;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }
    .link-btn:hover {
      background: #0f766e;
    }

    /* Footer */
    footer {
      background: #0d3b3f;
      color: #eee;
      text-align: center;
      padding: 1rem;
      margin-top: auto;
      font-size: 0.9rem;
    }
  </style>
</head>
<body>
  <!-- Header -->
  <header class="header">
    <div class="logo">WorkNest</div>
    <div class="nav-links">
      <a href="<c:url value='/admin/login'/>">Admin</a>
      <a href="<c:url value='/user/login'/>">User</a>
    </div>
  </header>

  <!-- Hero/Showcase -->
  <section class="showcase">
    <h1>Welcome to WorkNest</h1>
    <p>Your all-in-one workspace for managing tasks and boosting productivity.</p>
  </section>

  <!-- Feature Cards -->
  <div class="grid">
    <div class="feature-box">
      <h2>Admin Portal</h2>
      <p>Control tasks, assign work, and track your team's progress from one place.</p>
      <a href="<c:url value='/admin/login'/>" class="link-btn">Go to Admin Login</a>
    </div>
    <div class="feature-box">
      <h2>User Portal</h2>
      <p>Stay focused, collaborate with teammates, and stay organized with ease.</p>
      <a href="<c:url value='/user/login'/>" class="link-btn">Go to User Login</a>
    </div>
  </div>

  <!-- Footer -->
  <footer>© 2025 WorkNest | All Rights Reserved</footer>
</body>
</html>
