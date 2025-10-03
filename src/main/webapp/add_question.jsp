<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    // Session protection: redirect to login if not logged in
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
    <title>Add Question</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        body {
            margin: 0;
            padding: 0;
            height: 100vh;
            background: linear-gradient(135deg, rgba(106,17,203,0.9), rgba(37,117,252,0.9)),
                        url('https://images.unsplash.com/photo-1581091870622-2c9b3dca6f55?auto=format&fit=crop&w=1950&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center; 
            font-family: 'Segoe UI', sans-serif;
        }

        .card {
            width: 100%;
            max-width: 700px;
            padding: 40px 30px;
            border-radius: 20px;
            background-color: rgba(255, 255, 255, 0.95);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.3);
        }

        .title-bar {
            text-align: center;
            margin-bottom: 30px;
        }

        .title-bar h2 {
        	margin-top:100px;
            font-size: 28px;
            font-weight: bold;
            color: #343a40;
        }

        .form-label {
            font-weight: 500;
        }

        .form-control, .form-select {
            border-radius: 10px;
        }

        .btn-submit {
            background-color: #00b894;
            color: black;
            font-weight: 600;
            border-radius: 12px;
            transition: 0.3s;
        }

        .btn-submit:hover {
            background-color: #019875;
            transform: scale(1.03);
            color:white;
        }

        .btn-cancel {
            background-color: #636e72;
            color: black;
            font-weight: 600;
            border-radius: 12px;
            transition: 0.3s;
        }

        .btn-cancel:hover {
            background-color: #2d3436;
            transform: scale(1.03);
            color:white;
        }
    </style>
</head>
<body>

    <div class="card">
        <div class="title-bar">
            <h2>Add New Quiz Question</h2>
        </div>

        <form action="AddQuestionServlet" method="post">

            <div class="mb-3">
                <label for="question" class="form-label">Question</label>
                <textarea class="form-control" id="question" name="question" rows="1" required></textarea>
            </div>

            <div class="mb-3">
                <label for="option1" class="form-label">Option 1</label>
                <input type="text" class="form-control" id="option1" name="option1" required>
            </div>

            <div class="mb-3">
                <label for="option2" class="form-label">Option 2</label>
                <input type="text" class="form-control" id="option2" name="option2" required>
            </div>

            <div class="mb-3">
                <label for="option3" class="form-label">Option 3</label>
                <input type="text" class="form-control" id="option3" name="option3" required>
            </div>

            <div class="mb-3">
                <label for="option4" class="form-label">Option 4</label>
                <input type="text" class="form-control" id="option4" name="option4" required>
            </div>

            <div class="mb-4">
                <label for="correctAnswer" class="form-label">Correct Answer</label>
                <select class="form-select" id="correctAnswer" name="correctAnswer" required>
                    <option value="">-- Select Correct Option --</option>
                    <option value="1">Option 1</option>
                    <option value="2">Option 2</option>
                    <option value="3">Option 3</option>
                    <option value="4">Option 4</option>
                </select>
            </div>

            <div class="row">
                <div class="col-md-6 mb-2">
                    <button type="submit" class="btn btn-submit w-100">Submit Question</button>
                </div>
                <div class="col-md-6 mb-2">
                    <a href="admin_dashboard.jsp" class="btn btn-cancel w-100">Cancel</a>
                </div>
            </div>
        </form>
    </div>

</body>
</html>
