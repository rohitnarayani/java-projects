<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<!-- Bootstrap CSS -->
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
	rel="stylesheet">

<!-- Google Font -->
<link
	href="https://fonts.googleapis.com/css2?family=Roboto:wght@400;700&display=swap"
	rel="stylesheet">

<!-- Custom CSS -->
<style>
body {
	margin: 0;
	padding: 0;
	font-family: 'Roboto', sans-serif;
	background: linear-gradient(to right, #43cea2, #185a9d);
	height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.login-box {
	background: white;
	padding: 40px;
	border-radius: 16px;
	box-shadow: 0px 10px 25px rgba(0, 0, 0, 0.3);
	width: 100%;
	max-width: 420px;
}

.login-box h2 {
	text-align: center;
	font-weight: bold;
	margin-bottom: 25px;
	color: #185a9d;
}

.form-control {
	border-radius: 8px;
	padding: 12px;
	font-size: 16px;
}

.btn-login {
	background: linear-gradient(to right, #667eea, #764ba2);
	color: white;
	padding: 12px;
	border: none;
	font-weight: bold;
	border-radius: 8px;
	width: 100%;
	transition: 0.3s ease;
}

.btn-login:hover {
	background: linear-gradient(to right, #764ba2, #667eea);
}

.error-msg {
	color: red;
	text-align: center;
	margin-bottom: 15px;
}
</style>
</head>
<body>

	<div class="login-box">
		<h2>Admin Login</h2>

		<!-- Error Message (Optional) -->
		<% String error = (String) request.getAttribute("error"); %>
		<% if (error != null) { %>
		<div class="error-msg"><%= error %></div>
		<% } %>

		<!-- Login Form -->
		<form action="AdminLogin" method="post">
			<div class="mb-3">
				<label for="username" class="form-label">Username</label> <input
					type="text" class="form-control" id="username" name="username"
					placeholder="Enter username" required>
			</div>

			<div class="mb-3">
				<label for="password" class="form-label">Password</label> <input
					type="password" class="form-control" id="password" name="password"
					placeholder="Enter password" required>
			</div>

			<button type="submit" class="btn btn-login mt-3">Login</button>
		</form>
	</div>

</body>
</html>