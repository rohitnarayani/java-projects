<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page session="true" %>
<%
    String name = (String) session.getAttribute("name");
    if (name == null) {
        response.sendRedirect("user_login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Welcome - Quiz System</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    
    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .bg-image {
            background-image: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
                url('https://images.unsplash.com/photo-1581091012184-7e0cdfbb6797?auto=format&fit=crop&w=1950&q=80');
            background-size: cover;
            background-position: center;
            height: 100vh;
        }

        .welcome-box {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            padding: 40px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
            text-align: center;
        }

        .btn-custom {
            padding: 12px 30px;
            font-size: 18px;
            font-weight: 600;
            border-radius: 10px;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            transform: scale(1.05);
        }

        .btn-logout {
            background-color: #c0392b;
            color: white;
        }

        .btn-logout:hover {
            background-color: #a93226;
        }

        h1 {
            font-size: 36px;
            font-weight: bold;
            color: #2c3e50;
        }

        p {
            font-size: 18px;
            color: #34495e;
        }
    </style>
</head>
<body>
    <div class="bg-image d-flex justify-content-center align-items-center">
        <div class="welcome-box">
            <h1>Welcome, <%= name %>!</h1>
            <p class="mt-3 mb-4">You have successfully logged in to the Online Quiz Portal.</p>

            <div class="d-grid gap-3 d-md-flex justify-content-md-center">
                <a href="user_dashboard.jsp" class="btn btn-custom btn-primary">Go to Dashboard</a>
                <a href="logout.jsp" class="btn btn-custom btn-logout">Logout</a>
            </div>
        </div>
    </div>
</body>
</html>
