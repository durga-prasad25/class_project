<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<title>WorkNest - New Task</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
<style>
  body {
    margin: 0;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    font-family: 'Nunito', sans-serif;
    background: #fafafa;
    color: #2c2c2c;
  }

  /* Top bar */
  .topbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #0d3b3f;
    padding: 1rem 2rem;
    color: white;
  }
  .topbar .brand {
    font-size: 1.5rem;
    font-weight: 700;
  }
  .topbar .links a {
    margin-left: 1rem;
    padding: 0.5rem 1rem;
    text-decoration: none;
    background: #ffb84d;
    color: #0d3b3f;
    border-radius: 6px;
    font-weight: 600;
    transition: 0.3s;
  }
  .topbar .links a:hover {
    background: #e6a53f;
  }

  /* Page intro */
  .intro {
    text-align: center;
    padding: 2.5rem 1rem;
    background: linear-gradient(90deg, #0d9488, #0f766e);
    color: white;
  }
  .intro h1 {
    font-size: 2rem;
    margin-bottom: 0.3rem;
  }
  .intro p {
    font-size: 1rem;
    opacity: 0.9;
  }

  /* Form container */
  .form-wrapper {
    max-width: 720px;
    margin: 2rem auto;
    background: #ffffff;
    border-radius: 12px;
    padding: 2rem 2.5rem;
    box-shadow: 0 6px 16px rgba(0,0,0,0.1);
  }

  .form-group {
    margin-bottom: 1.2rem;
  }
  .form-group label {
    display: block;
    margin-bottom: 0.4rem;
    font-weight: 600;
    color: #333;
  }
  .form-group input,
  .form-group textarea,
  .form-group select {
    width: 100%;
    padding: 0.7rem;
    border-radius: 8px;
    border: 1px solid #ccc;
    font-size: 0.95rem;
    background: #fdfdfd;
    transition: 0.2s;
  }
  .form-group input:focus,
  .form-group textarea:focus,
  .form-group select:focus {
    border-color: #0d9488;
    outline: none;
    background: #fff;
  }

  .submit-btn {
    display: inline-block;
    background: #0d9488;
    color: white;
    padding: 0.8rem 1.6rem;
    border-radius: 8px;
    font-weight: 600;
    border: none;
    cursor: pointer;
    transition: 0.3s;
  }
  .submit-btn:hover {
    background: #0f766e;
  }

  .error-message {
    color: #b00020;
    font-weight: 600;
    margin-bottom: 1rem;
  }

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
  <!-- Top bar -->
  <div class="topbar">
    <div class="brand">WorkNest</div>
    <div class="links">
      <a href="javascript:history.back()">Back</a>
      <a href="<c:url value='/admin/login'/>">Admin</a>
      <a href="<c:url value='/user/login'/>">User</a>
    </div>
  </div>

  <!-- Intro -->
  <section class="intro">
    <h1>New Task</h1>
    <p>Fill out the details below to create a new task</p>
  </section>

  <!-- Task form -->
  <div class="form-wrapper">
    <c:if test="${not empty error}">
      <div class="error-message">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/tasks/create'/>">
      <div class="form-group">
        <label>Title</label>
        <input name="title" required>
      </div>

      <div class="form-group">
        <label>Description</label>
        <textarea name="description" rows="4"></textarea>
      </div>

      <div class="form-group">
        <label>Start Date</label>
        <input name="startDate" type="date">
      </div>

      <div class="form-group">
        <label>Due Date</label>
        <input name="dueDate" type="date">
      </div>

      <div class="form-group">
        <label>Assign To</label>
        <select name="assignedUserId" required>
          <c:forEach items="${users}" var="u">
            <option value="${u.userId}">${u.name} (${u.email})</option>
          </c:forEach>
        </select>
      </div>

      <button class="submit-btn">Create Task</button>
    </form>
  </div>

  <!-- Footer -->
  <footer>© 2025 WorkNest | Task Management</footer>
</body>
</html>
