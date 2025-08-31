<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Admin Console - TaskFlow</title>
  <link href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;500;700&display=swap" rel="stylesheet">
  <style>
    body {
      margin: 0;
      font-family: 'Roboto', sans-serif;
      background: #fdfdfd;
      color: #333;
      display: flex;
      min-height: 100vh;
    }

    /* Side Panel */
    .side-panel {
      width: 230px;
      background: #145b6e;
      color: #fff;
      display: flex;
      flex-direction: column;
      padding: 1.5rem 1rem;
    }
    .side-panel h2 {
      font-size: 1.3rem;
      font-weight: 700;
      margin-bottom: 2rem;
      text-align: center;
      letter-spacing: 1px;
      color: #f3f9f9;
    }
    .side-panel a {
      display: block;
      padding: 0.7rem 1rem;
      margin: 0.4rem 0;
      color: #cfeaec;
      text-decoration: none;
      border-radius: 5px;
      font-weight: 500;
      transition: 0.25s;
    }
    .side-panel a:hover {
      background: #0e3f4c;
      color: #fff;
    }

    /* Main Area */
    .main-area {
      flex-grow: 1;
      padding: 2rem;
      background: #f8fbfc;
    }
    .topbar {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 2rem;
    }
    .topbar h2 {
      margin: 0;
      font-size: 1.5rem;
      font-weight: 600;
      color: #145b6e;
    }
    .topbar .btn {
      background: #f97316;
      color: #fff;
      padding: 0.6rem 1.1rem;
      border-radius: 6px;
      text-decoration: none;
      font-weight: 600;
      transition: 0.25s;
    }
    .topbar .btn:hover {
      background: #ea580c;
    }

    /* Data Tables */
    table {
      width: 100%;
      border-collapse: collapse;
      margin: 1.5rem 0;
      background: #fff;
      border: 1px solid #e5e7eb;
      border-radius: 8px;
      overflow: hidden;
    }
    table th, table td {
      padding: 0.8rem 1rem;
      text-align: left;
      border-bottom: 1px solid #f0f0f0;
      font-size: 0.93rem;
    }
    table th {
      background: #e6f3f5;
      font-weight: 600;
      color: #145b6e;
    }
    table tr:hover td {
      background: #fafcfd;
    }

    /* Action Buttons */
    .btn-small {
      background: #14b8a6;
      color: #fff;
      padding: 0.4rem 0.8rem;
      border-radius: 4px;
      border: none;
      font-size: 0.82rem;
      font-weight: 600;
      cursor: pointer;
      transition: 0.2s;
    }
    .btn-small:hover {
      background: #0d9488;
    }
    select {
      padding: 0.35rem 0.5rem;
      border: 1px solid #ccc;
      border-radius: 4px;
      font-size: 0.9rem;
    }
  </style>
</head>
<body>

  <!-- Side Navigation -->
  <aside class="side-panel">
    <h2>TaskFlow</h2>
    <a href="<c:url value='/tasks/new'/>">New Task</a>
    <a href="<c:url value='/admin/logout'/>">Logout</a>
    <a href="<c:url value='/user/login'/>">User Login</a>
  </aside>

  <!-- Main Content -->
  <div class="main-area">
    <div class="topbar">
      <h2>Admin Console</h2>
      <a class="btn" href="javascript:history.back()">Back</a>
    </div>

    <!-- Users Table -->
    <h3 style="color:#145b6e;">Users</h3>
    <table>
      <thead>
        <tr>
          <th>Name</th>
          <th>Email</th>
          <th>Role</th>
          <th style="width:120px;">Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach items="${users}" var="u">
          <tr>
            <td>${u.name}</td>
            <td>${u.email}</td>
            <td>${u.role}</td>
            <td>
              <form method="post" action="<c:url value='/user/delete/${u.userId}'/>" 
                    onsubmit="return confirm('Delete user?')">
                <button class="btn-small">Delete</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>

    <!-- Tasks Table -->
    <h3 style="color:#145b6e;">Tasks</h3>
    <table>
      <thead>
        <tr>
          <th>Title</th>
          <th>Assigned To</th>
          <th>Status</th>
          <th>Due Date</th>
          <th>Action</th>
        </tr>
      </thead>
      <tbody>
        <c:forEach var="t" items="${pendingTasks}">
          <tr>
            <td>${t.title}</td>
            <td>${t.assignedUser.name}</td>
            <td>Pending</td>
            <td>${t.dueDate}</td>
            <td></td>
          </tr>
        </c:forEach>

        <c:forEach var="t" items="${inProgressTasks}">
          <tr>
            <td>${t.title}</td>
            <td>${t.assignedUser.name}</td>
            <td>In Progress</td>
            <td>${t.dueDate}</td>
            <td></td>
          </tr>
        </c:forEach>

        <c:forEach var="t" items="${completedTasks}">
          <tr>
            <td>${t.title}</td>
            <td>${t.assignedUser.name}</td>
            <td>Completed</td>
            <td>${t.dueDate}</td>
            <td></td>
          </tr>
        </c:forEach>

        <c:forEach var="t" items="${delayedTasks}">
          <tr>
            <td><strong style="color:#b91c1c;">${t.title}</strong></td>
            <td>${t.assignedUser.name}</td>
            <td style="color:#b91c1c;">Delayed</td>
            <td>${t.dueDate}</td>
            <td>
              <form action="<c:url value='/admin/reassignTask'/>" method="post" style="display:flex; gap:.5rem; align-items:center;">
                <input type="hidden" name="taskId" value="${t.taskId}" />
                <select name="newUserId">
                  <c:forEach var="u" items="${users}">
                    <option value="${u.userId}">${u.name}</option>
                  </c:forEach>
                </select>
                <button type="submit" class="btn-small">Reassign</button>
              </form>
            </td>
          </tr>
        </c:forEach>
      </tbody>
    </table>
  </div>

</body>
</html>
