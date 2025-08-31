<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>TaskHub - User Registration</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Inter', sans-serif;
      background: #f1f5f9;
      color: #1f2937;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* Header */
    header {
      background: #0f172a;
      color: #fff;
      padding: 1rem 2rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    header h1 {
      margin: 0;
      font-size: 1.5rem;
      font-weight: 700;
      letter-spacing: 0.5px;
    }
    header nav a {
      margin-left: 1.2rem;
      color: #e2e8f0;
      text-decoration: none;
      font-weight: 500;
      transition: color 0.2s;
    }
    header nav a:hover {
      color: #fff;
    }

    /* Main container */
    .container {
      flex: 1;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 2rem;
    }
    .register-box {
      background: #fff;
      border-radius: 12px;
      padding: 2rem 2.5rem;
      max-width: 450px;
      width: 100%;
      box-shadow: 0 6px 18px rgba(0,0,0,0.08);
      border: 1px solid #e5e7eb;
    }
    .register-box h2 {
      text-align: center;
      margin-bottom: 1.5rem;
      font-size: 1.4rem;
      font-weight: 700;
      color: #0f172a;
    }

    label {
      display: block;
      margin: 0.8rem 0 0.3rem;
      font-weight: 600;
      font-size: 0.95rem;
    }
    input {
      width: 100%;
      padding: 0.7rem 0.9rem;
      border: 1px solid #cbd5e1;
      border-radius: 8px;
      font-size: 1rem;
      transition: border 0.2s;
    }
    input:focus {
      outline: none;
      border-color: #3b82f6;
      box-shadow: 0 0 0 2px rgba(59,130,246,0.2);
    }

    .btn {
      width: 100%;
      margin-top: 1.5rem;
      padding: 0.9rem 1.2rem;
      border-radius: 8px;
      background: #3b82f6;
      color: #fff;
      font-weight: 600;
      font-size: 1rem;
      border: none;
      cursor: pointer;
      transition: background 0.2s ease, transform 0.15s ease;
    }
    .btn:hover {
      background: #2563eb;
      transform: translateY(-2px);
    }

    .error-box {
      background: #fee2e2;
      color: #b91c1c;
      padding: 0.7rem;
      border-radius: 6px;
      margin-bottom: 1rem;
      text-align: center;
      font-weight: 600;
      font-size: 0.9rem;
    }

    /* Footer */
    footer {
      background: #0f172a;
      color: #94a3b8;
      text-align: center;
      padding: 0.8rem;
      font-size: 0.85rem;
    }
  </style>
</head>
<body>

  <!-- Header -->
  <header>
    <h1>TaskHub</h1>
    <nav>
      <a href="javascript:history.back()">Back</a>
      <a href="<c:url value='/admin/login'/>">Admin</a>
      <a href="<c:url value='/user/login'/>">User</a>
    </nav>
  </header>

  <!-- Register Form -->
  <div class="container">
    <div class="register-box">
      <h2>Create Account</h2>

      <c:if test="${not empty error}">
        <div class="error-box">${error}</div>
      </c:if>

      <form method="post" action="<c:url value='/user/register'/>">
        <label for="name">Full Name</label>
        <input id="name" type="text" name="name" required>

        <label for="email">Email</label>
        <input id="email" type="email" name="email" required>

        <label for="password">Password</label>
        <input id="password" type="password" name="password" required>

        <button type="submit" class="btn">Register</button>
      </form>
    </div>
  </div>

  <!-- Footer -->
  <footer>© 2025 TaskHub. All rights reserved.</footer>

</body>
</html>
