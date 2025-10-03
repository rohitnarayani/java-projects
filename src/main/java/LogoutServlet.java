
import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class LogoutServlet
 */
@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();

		session.removeAttribute("uname");

		response.setHeader("Cache-Control", "no-cache,no-store,must-revalidate");// HTTP 1.1

		response.setHeader("pragma", "no-cache");// HTTP 1.0

		response.setHeader("Expires", "0");
		
		response.sendRedirect("admin_login.jsp");
	}

}
