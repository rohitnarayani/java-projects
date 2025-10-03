<%@ page import="java.util.*, model.Question, model.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
if (session == null || session.getAttribute("email") == null) {
    response.sendRedirect("user_login.jsp");
    return;
}

String email = (String) session.getAttribute("email");
int score = (Integer) request.getAttribute("score");
int total = (Integer) request.getAttribute("total");

List<Question> questions = (List<Question>) session.getAttribute("quizQuestions");
Map<Integer, String> userAnswers = new HashMap<>();

String[] questionIds = request.getParameterValues("questionIds");
for (String qidStr : questionIds) {
    int qid = Integer.parseInt(qidStr);
    String answer = request.getParameter("answer_" + qid);
    userAnswers.put(qid, answer);
}
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quiz Results</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background: linear-gradient(to right, #0f2027, #203a43, #2c5364);
            color: white;
            font-family: 'Segoe UI', sans-serif;
        }
        .result-container {
            background-color: rgba(0,0,0,0.7);
            padding: 30px;
            margin-top: 40px;
            border-radius: 15px;
        }
        .question-block {
            margin-bottom: 25px;
            padding: 15px;
            border-left: 5px solid #17a2b8;
            background-color: rgba(255,255,255,0.05);
            border-radius: 8px;
        }
        .correct {
            color: #28a745;
            font-weight: bold;
        }
        .wrong {
            color: #dc3545;
            font-weight: bold;
        }
        .highlight {
            background-color: #1d2124;
            padding: 5px;
            border-radius: 5px;
            display: inline-block;
        }
        .score-badge {
            font-size: 1.5rem;
            padding: 10px 20px;
            background: #ffc107;
            color: #212529;
            border-radius: 50px;
            display: inline-block;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="result-container">
        <h2 class="text-center">🎉 Quiz Result</h2>
        <div class="text-center my-3">
            <span class="score-badge">Score: <%=score%> / <%=total%></span>
        </div>

        <%
        int qno = 1;
        for (Question q : questions) {
            String userAns = request.getParameter("answer_" + q.getId());
            String correctAns = q.getCorrectOption();
        %>
        <div class="question-block">
            <h5>Q<%=qno++%>: <%=q.getQuestionText()%></h5>

            <p>
                Your Answer: 
                <span class="highlight <%=userAns.equalsIgnoreCase(correctAns) ? "correct" : "wrong"%>">
                    <%= userAns %> - 
                    <%= userAns.equals("A") ? q.getOptionA() : userAns.equals("B") ? q.getOptionB() : userAns.equals("C") ? q.getOptionC() : q.getOptionD() %>
                </span>
            </p>

            <%
            if (!userAns.equalsIgnoreCase(correctAns)) {
            %>
            <p>
                Correct Answer:
                <span class="highlight correct">
                    <%= correctAns %> - 
                    <%= correctAns.equals("A") ? q.getOptionA() : correctAns.equals("B") ? q.getOptionB() : correctAns.equals("C") ? q.getOptionC() : q.getOptionD() %>
                </span>
            </p>
            <% } %>
        </div>
        <% } %>

        <div class="text-center mt-4">
            <a href="user_dashboard.jsp" class="btn btn-warning btn-lg">Back to Dashboard</a>
        </div>
    </div>
</div>
</body>
</html>
