<!-- edit_student.jsp -->
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Session protection: only allow if admin is logged in
    String admin = (String) session.getAttribute("uname");
    if (admin == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Question</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(120deg, #e0c3fc 0%, #8ec5fc 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            background-color: #ffffffdd;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }
        h2 {
            font-weight: 700;
        }
        .btn-cancel {
            background-color: #6c757d;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #495057;
        }
    </style>
</head>
<body>
<div class="container">
    <h2 class="mb-4 text-center">Edit Question</h2>
    <form action="edit_question.jsp" method="get">
        <div class="mb-3">
            <label for="id" class="form-label">Enter Question ID:</label>
            <input type="text" name="id" id="id" class="form-control" required>
        </div>
        <div class="d-flex justify-content-between">
            <button type="submit" class="btn btn-primary">Submit</button>
            <a href="admin_dashboard.jsp" class="btn btn-cancel">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
