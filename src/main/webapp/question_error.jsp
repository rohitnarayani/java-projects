<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String admin = (String) session.getAttribute("uname");
    if (admin == null) {
        response.sendRedirect("admin_login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(to right, #ff416c, #ff4b2b);
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', sans-serif;
        }
        .message-box {
            background-color: white;
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        }
        .message-box h2 {
            color: #dc3545;
            font-weight: bold;
        }
        .btn-home {
            margin-top: 20px;
            background-color: #343a40;
            border: none;
        }
        .btn-home:hover {
            background-color: #1d2124;
        }
    </style>
</head>
<body>
    <div class="message-box">
        <h2>❌ Failed to Add Question!</h2>
        <a href="add_question.jsp" class="btn btn-home btn-dark">Try Again</a>
    </div>
</body>
</html>
