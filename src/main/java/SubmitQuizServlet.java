

import model.DBConnection;
import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/SubmitQuizServlet")
public class SubmitQuizServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession();
		if (session == null || session.getAttribute("email") == null) {
			response.sendRedirect("user_login.jsp");
			return;
		}

		String email = (String) session.getAttribute("email");
		int userId = getUserIdByEmail(email); // Helper function

		String[] questionIds = request.getParameterValues("questionIds");
		int score = 0;

		try (Connection conn = DBConnection.getConnection()) {

			for (String qidStr : questionIds) {
				int questionId = Integer.parseInt(qidStr);
				String selectedOption = request.getParameter("answer_" + questionId);

				// Fetch correct answer
				String correctOption = null;
				PreparedStatement ps = conn.prepareStatement("SELECT correct_option FROM questions WHERE id = ?");
				ps.setInt(1, questionId);
				ResultSet rs = ps.executeQuery();
				if (rs.next()) {
					correctOption = rs.getString("correct_option");
				}

				// Compare and calculate
				boolean isCorrect = selectedOption.equalsIgnoreCase(correctOption);
				if (isCorrect) {
					score++;
				}

				// Store in attempts
				PreparedStatement insertAttempt = conn.prepareStatement(
						"INSERT INTO attempts (user_id, question_id, selected_option, is_correct) VALUES (?, ?, ?, ?)");
				insertAttempt.setInt(1, userId);
				insertAttempt.setInt(2, questionId);
				insertAttempt.setString(3, selectedOption);
				insertAttempt.setBoolean(4, isCorrect);
				insertAttempt.executeUpdate();
			}

			// Insert score into results table
			PreparedStatement insertResult = conn.prepareStatement(
					"INSERT INTO results (user_id,score, quiz_date) VALUES (?, ?, ?)");
			insertResult.setInt(1, userId);
			insertResult.setInt(2, score);
			insertResult.setDate(3, Date.valueOf(LocalDate.now()));
			insertResult.executeUpdate();

			// Forward to result.jsp
			request.setAttribute("score", score);
			request.setAttribute("total", questionIds.length);
			request.getRequestDispatcher("result.jsp").forward(request, response);

		} catch (Exception e) {
			e.printStackTrace();
			response.sendRedirect("error.jsp");
		}
	}

	private int getUserIdByEmail(String email) {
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
		return userId;
	}
}
