<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the current session
    session.invalidate();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Logged Out</title>
    <meta http-equiv="refresh" content="3;URL=user_login.jsp">
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(to right, #1f4037, #99f2c8);
            color: #fff;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
            text-align: center;
        }
        .logout-box {
            background-color: rgba(0,0,0,0.6);
            padding: 40px;
            border-radius: 15px;
        }
        h2 {
            color: #ffc107;
        }
    </style>
</head>
<body>
    <div class="logout-box">
        <h2>👋 You have been logged out.</h2>
        <p>Redirecting to login page in 3 seconds...</p>
        <p>If not redirected, <a href="user_login.jsp" class="text-warning font-weight-bold">click here</a>.</p>
    </div>
</body>
</html>
