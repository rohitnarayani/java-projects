<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Update Failed</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #ff9a9e, #fad0c4);
            color: #333;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .card {
            padding: 40px;
            border-radius: 20px;
            background-color: #fff;
            box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            text-align: center;
        }
        .card h2 {
            color: #d9534f;
        }
        .btn-custom {
            background: #d9534f;
            border: none;
            color: white;
            padding: 10px 25px;
            border-radius: 8px;
            font-weight: bold;
            transition: background 0.3s ease;
        }
        .btn-custom:hover {
            background: #c9302c;
        }
    </style>
</head>
<body>
    <div class="card">
        <h2>Update Failed!</h2>
        <p>Something went wrong while updating the questions details.</p>
        <a href="edit_question.jsp" class="btn btn-custom mt-3">Try Again</a>
    </div>
</body>
</html>
