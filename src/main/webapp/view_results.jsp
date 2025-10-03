<%@ page import="java.sql.*, java.util.*, model.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // Session check
    String email = (String) session.getAttribute("email");
    if (email == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    int userId = -1;
    try (Connection conn = DBConnection.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE email = ?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            userId = rs.getInt("id");
        }
    } catch (Exception e) {
        e.printStackTrace();
    }

    class ResultEntry {
        java.sql.Date quizDate;
        int score;

        ResultEntry(java.sql.Date quizDate, int score) {
            this.quizDate = quizDate;
            this.score = score;
        }
    }

    List<ResultEntry> results = new ArrayList<>();

    try (Connection conn = DBConnection.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("SELECT quiz_date, score FROM results WHERE user_id = ?");
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        while (rs.next()) {
            results.add(new ResultEntry(rs.getDate("quiz_date"), rs.getInt("score")));
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Quiz Results</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: #fff;
            min-height: 100vh;
        }
        .container {
            padding-top: 60px;
            padding-bottom: 60px;
        }
        .card {
            background-color: #fff;
            color: #333;
            border: none;
            border-radius: 15px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.2);
        }
        .card-title {
            font-weight: 600;
        }
        .btn-custom {
            background-color: #4e54c8;
            color: white;
            border: none;
        }
        .btn-custom:hover {
            background-color: #5e64d8;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="text-center mb-5">
        <h1 class="fw-bold">📊 Your Quiz Results</h1>
        <p class="lead">Track your quiz attempts and performance</p>
    </div>

    <div class="row justify-content-center">
        <%
            if (results.isEmpty()) {
        %>
        <div class="col-md-6">
            <div class="card p-4 text-center">
                <h4 class="mb-3">You haven't taken any quiz yet.</h4>
                <a href="quiz.jsp" class="btn btn-custom mt-2">Start Quiz</a>
            </div>
        </div>
        <%
            } else {
                for (ResultEntry entry : results) {
        %>
        <div class="col-md-6 mb-4">
            <div class="card p-4">
                <h5 class="card-title">🗓️ Date: <%= entry.quizDate %></h5>
                <p class="card-text fs-5">✅ Score: <strong><%= entry.score %></strong></p>
            </div>
        </div>
        <%
                }
            }
        %>
    </div>

    <div class="text-center mt-5">
        <a href="user_dashboard.jsp" class="btn btn-light btn-lg">⬅️ Back to Dashboard</a>
    </div>
</div>
</body>
</html>
