<%@ page import="java.util.*, java.sql.*, model.Question, model.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    // 🛡️ Check login first
    if (session == null || session.getAttribute("email") == null) {
        response.sendRedirect("user_login.jsp");
    }

    String email = (String) session.getAttribute("email");
    boolean hasGivenQuiz = false;
    int userId = -1;

    try (Connection conn = DBConnection.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("SELECT id FROM users WHERE email = ?");
        ps.setString(1, email);
        ResultSet rs = ps.executeQuery();
        if (rs.next()) {
            userId = rs.getInt("id");
        }
    }

    if (userId != -1) {
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement("SELECT COUNT(*) FROM results WHERE user_id = ?");
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();
            if (rs.next() && rs.getInt(1) > 0) {
                hasGivenQuiz = true;
            }
        }
    }

    List<Question> questions = (List<Question>) session.getAttribute("quizQuestions");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Take Quiz</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(rgba(0, 0, 0, 0.6), rgba(0, 0, 0, 0.6)),
            url('https://images.unsplash.com/photo-1600195077077-7c815f540a3f') no-repeat center center fixed;
            background-size: cover;
            color: #fff;
            font-family: 'Segoe UI', sans-serif;
        }
        .quiz-container {
            background-color: rgba(33, 37, 41, 0.95);
            padding: 30px;
            border-radius: 15px;
            margin-top: 50px;
            color: #ffffff;
        }
        .question-box {
            margin-bottom: 30px;
        }
        h2 {
            color: #ffffff;
        }
        .form-check-label {
            color: #dddddd;
        }
        .form-check-input:checked+.form-check-label {
            color: #ffffff;
            font-weight: bold;
        }
        .btn-submit {
            background-color: #28a745;
            color: white;
            border: none;
        }
        .btn-submit:hover {
            background-color: #218838;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="quiz-container shadow-lg">
        <h2 class="text-center mb-4">📝 Online Quiz</h2>

        <%
            if (hasGivenQuiz) {
        %>
        <div class="alert alert-info text-center">
            <h4>You have already submitted the quiz.</h4>
            <a href="user_dashboard.jsp" class="btn btn-primary mt-3">⬅ Back to Dashboard</a>
        </div>
        <%
            } else if (questions == null || questions.isEmpty()) {
        %>
        <div class="alert alert-warning text-center">
            <h4>No questions found for this quiz.</h4>
            <a href="user_dashboard.jsp" class="btn btn-primary mt-3">⬅ Back to Dashboard</a>
        </div>
        <%
            } else {
        %>
        <form action="SubmitQuizServlet" method="post">
            <%
                int qno = 1;
                for (Question q : questions) {
            %>
            <div class="question-box">
                <h5>Q<%=qno++%>: <%=q.getQuestionText()%></h5>
                <input type="hidden" name="questionIds" value="<%=q.getId()%>">
                <input type="hidden" name="correctOption" value="<%=q.getCorrectOption()%>">

                <div class="form-check">
                    <input class="form-check-input" type="radio" name="answer_<%=q.getId()%>" value="A" required>
                    <label class="form-check-label"><%=q.getOptionA()%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="answer_<%=q.getId()%>" value="B">
                    <label class="form-check-label"><%=q.getOptionB()%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="answer_<%=q.getId()%>" value="C">
                    <label class="form-check-label"><%=q.getOptionC()%></label>
                </div>
                <div class="form-check">
                    <input class="form-check-input" type="radio" name="answer_<%=q.getId()%>" value="D">
                    <label class="form-check-label"><%=q.getOptionD()%></label>
                </div>
            </div>
            <%
                }
            %>
            <div class="text-center">
                <button type="submit" class="btn btn-submit px-4 py-2">Submit Quiz</button>
            </div>
        </form>
        <%
            }
        %>
    </div>
</div>
</body>
</html>
