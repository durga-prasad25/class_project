<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>WorkNest - Task Info</title>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;600;700&display=swap" rel="stylesheet">
  <style>
    body {
      font-family: 'Nunito', sans-serif;
      background: #f9fafb;
      margin: 0;
      padding: 2rem;
      color: #222;
    }

    .card {
      max-width: 780px;
      margin: auto;
      background: #ffffff;
      padding: 2rem 2.5rem;
      border-radius: 12px;
      box-shadow: 0 8px 20px rgba(0,0,0,0.08);
    }

    h2 {
      font-size: 1.8rem;
      margin-bottom: 1.5rem;
      color: #0d3b3f;
      border-bottom: 3px solid #e5e7eb;
      padding-bottom: 0.5rem;
    }

    .detail {
      margin: 0.8rem 0;
      font-size: 15px;
    }
    .label {
      font-weight: 700;
      color: #0f766e;
      margin-right: 6px;
    }

    /* Status chips */
    .status-chip {
      display: inline-block;
      padding: 6px 14px;
      border-radius: 16px;
      font-size: 13px;
      font-weight: 700;
    }
    .status-PENDING { background: #fff0d5; color: #9a660f; }
    .status-IN_PROGRESS { background: #d1f5f0; color: #0d3b3f; }
    .status-COMPLETED { background: #d6f6df; color: #146a28; }
    .status-DELAYED { background: #ffe2e2; color: #a12323; }

    /* Action buttons */
    .actions {
      margin-top: 1.5rem;
    }
    .btn {
      padding: 0.7rem 1.4rem;
      border: none;
      border-radius: 8px;
      background: #0d9488;
      color: #fff;
      font-size: 14px;
      font-weight: 600;
      cursor: pointer;
      margin-right: 10px;
      transition: background 0.3s;
    }
    .btn:hover {
      background: #0f766e;
    }

    /* Back link */
    .back-link {
      display: inline-block;
      margin-top: 2rem;
      padding: 0.7rem 1.4rem;
      background: #ffb84d;
      color: #0d3b3f;
      border-radius: 8px;
      font-size: 14px;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }
    .back-link:hover {
      background: #e6a53f;
    }
  </style>
</head>
<body>
  <div class="card">
    <h2>Task Information</h2>

    <div class="detail"><span class="label">Title:</span> ${task.title}</div>
    <div class="detail"><span class="label">Description:</span> ${task.description}</div>
    <div class="detail"><span class="label">Assigned To:</span> ${task.assignedUser.name}</div>
    <div class="detail"><span class="label">Start Date:</span> ${task.startDate}</div>
    <div class="detail"><span class="label">Due Date:</span> ${task.dueDate}</div>
    <div class="detail"><span class="label">Status:</span>
      <span class="status-chip status-${task.status}">${task.status}</span>
    </div>

    <c:if test="${!isAdmin}">
      <div class="actions">
        <form method="post" action="<c:url value='/tasks/status/${task.taskId}'/>" style="display:inline;">
          <input type="hidden" name="status" value="IN_PROGRESS">
          <button class="btn">Set In Progress</button>
        </form>
        <form method="post" action="<c:url value='/tasks/status/${task.taskId}'/>" style="display:inline;">
          <input type="hidden" name="status" value="COMPLETED">
          <button class="btn">Set Completed</button>
        </form>
      </div>
    </c:if>

    <a href="<c:url value='/tasks/my'/>" class="back-link">Back to My Tasks</a>
  </div>
</body>
</html>
