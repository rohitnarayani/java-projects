<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="sql" uri="jakarta.tags.sql"%>
<%@ page import="java.sql.*"%>

<%
	int qid = Integer.parseInt(request.getParameter("id")); // Get question ID from query parameter
%>

<sql:setDataSource var="db" driver="com.mysql.cj.jdbc.Driver"
	url="jdbc:mysql://localhost:3306/quiz" user="root" password="12345" />

<sql:query var="rs" dataSource="${db}">
    SELECT * FROM questions WHERE id = ?
    <sql:param value="<%=qid%>" />
</sql:query>

<!DOCTYPE html>
<html>
<head>
<title>Edit Question</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body>
	<div class="container mt-5">
		<h2>Edit Question</h2>

		<c:choose>
			<c:when test="${not empty rs.rows}">
				<c:forEach var="questions" items="${rs.rows}">
					<form action="EditQuestionServlet" method="post" class="mt-4">
						<input type="hidden" name="id" value="${questions.id}" />
						<div class="mb-3">
							<label for="question" class="form-label">Question</label>
							<textarea class="form-control" id="question" name="question" rows="3" required>
								<c:out value="${questions.question}" />
							</textarea>
						</div>
						<div class="mb-3">
							<label>Option-1</label> <input type="text" name="option1"
								value="${questions.option1}" class="form-control" required />
						</div>
						<div class="mb-3">
							<label>Option-2</label> <input type="text" name="option2"
								value="${questions.option2}" class="form-control" required />
						</div>
						<div class="mb-3">
							<label>Option-3</label> <input type="text" name="option3"
								value="${questions.option3}" class="form-control" required />
						</div>
						<div class="mb-3">
							<label>Option-4</label> <input type="text" name="option4"
								value="${questions.option4}" class="form-control" required />
						</div>
						<div class="mb-3">
							<label>Correct-Answer</label> <input type="text" name="correct_option"
								value="${questions.correct_option}" class="form-control" required />
						</div>
						
						<button type="submit" class="btn btn-primary">Update</button>
						<a href="admin_dashboard.jsp" class="btn btn-secondary">Cancel</a>
					</form>
				</c:forEach>
			</c:when>
			<c:otherwise>
				<div class="alert alert-danger mt-4">
					Student with ID
					<%=qid%>
					not found!
				</div>
				<a href="view_question.jsp" class="btn btn-warning mt-2">Back</a>
			</c:otherwise>
		</c:choose>
	</div>
</body>
</html>
