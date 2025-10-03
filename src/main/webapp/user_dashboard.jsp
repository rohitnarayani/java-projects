<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="jakarta.servlet.http.*, jakarta.servlet.*" %>
<%
   
    if (session == null || session.getAttribute("email") == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }

    String userName = (String) session.getAttribute("name");
%>
<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(to right, #83a4d4, #b6fbff);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        .dashboard-container {
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
            text-align: center;
        }

        h1 {
            color: #2c3e50;
            margin-bottom: 20px;
        }

        .btn-custom {
            margin: 10px;
            padding: 12px 30px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 10px;
        }

        .btn-quiz {
            background-color: #27ae60;
            color: white;
        }

        .btn-quiz:hover {
            background-color: #219653;
        }

        .btn-result {
            background-color: #2980b9;
            color: white;
        }

        .btn-result:hover {
            background-color: #2471a3;
        }

        .btn-logout {
            background-color: #e74c3c;
            color: white;
        }

        .btn-logout:hover {
            background-color: #c0392b;
        }
    </style>
</head>
<body>
<div class="dashboard-container">
    <h1>Welcome, <%= userName %>!</h1>
    <div>
        <a href="StartQuizServlet" class="btn btn-custom btn-quiz">Start Quiz</a>
        <a href="view_results.jsp" class="btn btn-custom btn-result">View Results</a>
        <a href="logout.jsp" class="btn btn-custom btn-logout">Logout</a>
    </div>
</div>
</body>
</html>
