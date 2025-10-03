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
    <title>Admin Dashboard</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    html, body {
        height: 100%;
    }

    body {
		background-image: url('https://images.unsplash.com/photo-1521791136064-7986c2920216?auto=format&fit=crop&w=1470&q=80');
        background-size: cover;
        background-position: center;
        font-family: 'Segoe UI', sans-serif;
        position: relative;
    }

    .overlay {
        position: absolute;
        top: 0;
        left: 0;
        height: 100%;
        width: 100%;
        background-color: rgba(0, 0, 0, 0.6);
        z-index: 1;
    }

    .dashboard {
        position: relative;
        z-index: 2;
        background-color: rgba(255, 255, 255, 0.95);
        padding: 50px;
        border-radius: 15px;
        max-width: 500px;
        margin: auto;
        margin-top: 80px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    }

    h2 {
        color: #343a40;
        margin-bottom: 30px;
    }

    .btn-custom {
        width: 100%;
        margin: 15px 0;
        padding: 15px;
        font-size: 18px;
        font-weight: 600;
        border-radius: 12px;
        transition: all 0.3s ease;
    }

    .btn-add { background: #00b894; color: #fff; }
    .btn-add:hover { background: #019875; }

    .btn-view { background: #0984e3; color: #fff; }
    .btn-view:hover { background: #086fc7; }

    .btn-delete { background: #fdcb6e; color: #000; }
    .btn-delete:hover { background: #e4b548; }

    .btn-logout { background: #d63031; color: #fff; }
    .btn-logout:hover { background: #c0392b; }
</style>

</head>
<body>
    <div class="overlay"></div>
    <div class="dashboard">
        <h2>Welcome, <%= admin %> 👋</h2>

        <form action="add_question.jsp" method="get">
            <button type="submit" class="btn btn-custom btn-add">➕ Add Question</button>
        </form>

        <form action="view_question.jsp" method="get">
            <button type="submit" class="btn btn-custom btn-view">📝 View All Questions</button>
        </form>

        <form action="edit_search_question.jsp" method="post">
            <button type="submit" class="btn btn-custom btn-delete">🗑️ Edit Question</button>
        </form>

        <form action="LogoutServlet" method="post">
            <button type="submit" class="btn btn-custom btn-logout">🚪 Logout</button>
        </form>
    </div>
</body>
</html>
