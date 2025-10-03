<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration - Quiz Portal</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Custom CSS -->
    <style>
        body, html {
            height: 100%;
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .bg-img {
            background-image: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)),
                url('https://images.unsplash.com/photo-1557683316-973673baf926?auto=format&fit=crop&w=1950&q=80');
            background-size: cover;
            background-position: center;
            height: 100vh;
        }

        .register-box {
            background: rgba(255, 255, 255, 0.95);
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
            max-width: 500px;
            margin: auto;
        }

        .register-box h2 {
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 25px;
        }

        .form-control {
            border-radius: 10px;
        }

        .btn-register {
            background-color: #27ae60;
            color: white;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            padding: 10px 25px;
        }

        .btn-register:hover {
            background-color: #219653;
        }
    </style>
</head>
<body>

<div class="bg-img d-flex justify-content-center align-items-center">
    <div class="register-box">
        <h2 class="text-center">User Registration</h2>
        <form action="UserRegistrationServlet" method="post">
            <div class="mb-3">
                <label for="name" class="form-label">Full Name:</label>
                <input type="text" class="form-control" name="name" required>
            </div>
            <div class="mb-3">
                <label for="email" class="form-label">Email Address:</label>
                <input type="email" class="form-control" name="email" required>
            </div>
            
            <div class="mb-3">
                <label for="password" class="form-label">Password:</label>
                <input type="password" class="form-control" name="password" required>
            </div>
            <div class="d-grid gap-2">
                <button type="submit" class="btn btn-register">Register</button>
            </div>
        </form>
        <div class="text-center mt-3">
            Already have an account? <a href="user_login.jsp">Login here</a>
        </div>
    </div>
</div>

</body>
</html>
