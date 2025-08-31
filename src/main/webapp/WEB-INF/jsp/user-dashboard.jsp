<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>WorkNest - My Tasks</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Inter', sans-serif;
      background: #f9fafb;
      color: #1e293b;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
    }

    /* Header */
    header {
      background: #0d9488; /* teal */
      color: #fff;
      padding: 1rem 2rem;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    header h2 {
      margin: 0;
      font-size: 1.4rem;
      font-weight: 600;
    }
    header .menu a {
      color: #fff;
      text-decoration: none;
      margin-left: 1rem;
      font-weight: 500;
      padding: 0.4rem 0.8rem;
      border-radius: 6px;
      transition: background 0.2s;
    }
    header .menu a:hover {
      background: #115e59;
    }

    /* Content */
    .content {
      flex: 1;
      padding: 2rem;
      max-width: 1000px;
      margin: auto;
    }
    .page-title {
      font-size: 1.6rem;
      font-weight: 600;
      margin-bottom: 1rem;
      border-bottom: 2px solid #e2e8f0;
      padding-bottom: 0.5rem;
      color: #0f766e;
    }

    /* Task List */
    .task-list {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
      gap: 1.5rem;
    }
    .task-card {
      background: #fff;
      border: 1px solid #e5e7eb;
      border-radius: 10px;
      padding: 1rem 1.2rem;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
      box-shadow: 0 2px 6px rgba(0,0,0,0.05);
      transition: transform 0.2s ease, box-shadow 0.2s ease;
    }
    .task-card:hover {
      transform: translateY(-3px);
      box-shadow: 0 4px 14px rgba(0,0,0,0.1);
    }

    .task-header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: .5rem;
    }
    .task-title {
      font-weight: 600;
      font-size: 1.1rem;
      color: #1e293b;
    }

    /* Status Badges */
    .badge {
      font-size: 0.75rem;
      padding: 0.3rem 0.7rem;
      border-radius: 6px;
      font-weight: 600;
    }
    .badge-success { background: #10b981; color: #fff; }
    .badge-warning { background: #f59e0b; color: #fff; }
    .badge-danger { background: #ef4444; color: #fff; }
    .badge-info { background: #3b82f6; color: #fff; }

    .task-desc {
      margin: 0.3rem 0;
      color: #475569;
      font-size: 0.95rem;
    }
    .task-dates {
      font-size: 0.8rem;
      color: #6b7280;
      margin-bottom: 1rem;
    }

    .task-actions form {
      display: inline-block;
      margin-right: 0.4rem;
    }

    /* Buttons */
    .btn {
      padding: 0.45rem 1rem;
      font-size: 0.85rem;
      font-weight: 600;
      border-radius: 6px;
      border: none;
      cursor: pointer;
      transition: background 0.2s ease;
    }
    .btn-primary { background: #0d9488; color: #fff; }
    .btn-primary:hover { background: #0f766e; }
    .btn-success { background: #16a34a; color: #fff; }
    .btn-success:hover { background: #15803d; }
    .btn-outline {
      background: transparent;
      border: 1px solid #0d9488;
      color: #0d9488;
    }
    .btn-outline:hover {
      background: #0d9488;
      color: #fff;
    }

    /* Empty state */
    .empty-box {
      background: #ccfbf1;
      color: #0f766e;
      padding: 1rem;
      border-radius: 8px;
      margin: 1rem 0;
      text-align: center;
      font-weight: 500;
    }

    /* Footer */
    footer {
      background: #0d9488;
      color: #ecfdf5;
      text-align: center;
      padding: 0.8rem;
      font-size: 0.85rem;
    }
  </style>
</head>
<body>

  <!-- Header -->
  <header>
    <h2>Welcome, ${user.name}</h2>
    <div class="menu">
      <a href="javascript:history.back()">Back</a>
      <a href="<c:url value='/admin/login'/>">Admin</a>
      <a href="<c:url value='/user/login'/>">User</a>
    </div>
  </header>

  <!-- Main Content -->
  <main class="content">
    <h3 class="page-title">My Tasks</h3>

    <c:if test="${empty tasks}">
      <div class="empty-box">
        No tasks assigned to you yet.
      </div>
    </c:if>

    <div class="task-list">
      <c:forEach items="${tasks}" var="t">
        <div class="task-card">
          <div>
            <div class="task-header">
              <span class="task-title">${t.title}</span>
              <span class="badge 
                ${t.status == 'COMPLETED' ? 'badge-success' 
                : t.status == 'IN_PROGRESS' ? 'badge-warning' 
                : t.status == 'DELAYED' ? 'badge-danger' 
                : 'badge-info'}">${t.status}</span>
            </div>
            <p class="task-desc">${t.description}</p>
            <p class="task-dates">Start: ${t.startDate} | Due: ${t.dueDate}</p>
          </div>
          <div class="task-actions">
            <form method="post" action="<c:url value='/tasks/status/${t.taskId}'/>">
              <input type="hidden" name="status" value="IN_PROGRESS">
              <button class="btn btn-primary">Mark In Progress</button>
            </form>
            <form method="post" action="<c:url value='/tasks/status/${t.taskId}'/>">
              <input type="hidden" name="status" value="COMPLETED">
              <button class="btn btn-success">Mark Completed</button>
            </form>
          </div>
        </div>
      </c:forEach>
    </div>

    <div style="margin-top:1.5rem;">
      <a class="btn btn-outline" href="<c:url value='/user/logout'/>">Logout</a>
    </div>
  </main>

  <!-- Footer -->
  <footer>© 2025 WorkNest</footer>

</body>
</html>
