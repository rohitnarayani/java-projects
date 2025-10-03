<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.sql" prefix="sql" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Questions</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<div class="container mt-5">
    <h2 class="mb-4 text-center text-primary">All Questions</h2>

<sql:setDataSource var="db" driver="com.mysql.jdbc.Driver" url="jdbc:mysql://localhost:3306/quiz" user="root" password="12345"/>
<sql:query var="rs" dataSource="${db}">SELECT * FROM questions</sql:query>

    <table class="table table-bordered table-striped shadow">
        <thead class="table-dark text-center">
            <tr>
            	<th>Id</th>
                <th>Question</th>
                <th>Option1</th>
                <th>Option2</th>
                <th>Option3</th>
                <th>Option4</th>
                <th>Correct-Option</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody class="text-center">
        <c:forEach items="${rs.rows}" var="questions">
            <tr>
                <td><c:out value="${questions.id}" /></td>
                <td><c:out value="${questions.question}" /></td>
                <td><c:out value="${questions.option1}" /></td>
                <td><c:out value="${questions.option2}" /></td>
                <td><c:out value="${questions.option3}" /></td>
                <td><c:out value="${questions.option4}" /></td>
                <td><c:out value="${questions.correct_option}" /></td>
                
                <td>
                    <a href="DeleteQuestionServlet?id=${questions.id}" 
                       class="btn btn-danger btn-sm" 
                       onclick="return confirm('Are you sure you want to delete this student?');">
                       Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <div class="text-center">
        <a href="admin_dashboard.jsp" class="btn btn-secondary">Back to Home</a>
    </div>
</div>

</body>
</html>
