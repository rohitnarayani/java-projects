

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Question;

/**
 * Servlet implementation class StartQuizServlet
 */
@WebServlet("/StartQuizServlet")
public class StartQuizServlet extends HttpServlet {
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String query = "select * from questions";
		
		try {
			
			Connection connection = DBConnect.getConnection();
			
			PreparedStatement ps = connection.prepareStatement(query);
			
			ResultSet rs = ps.executeQuery();
			
			List<Question> quizQuestion = new ArrayList<Question>();
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String questionText = rs.getString(2);
				String option1 = rs.getString(3);
				String option2 = rs.getString(4);
				String option3 = rs.getString(5);
				String option4 = rs.getString(6);
				String correctOption = rs.getString(7);
				Question q = new Question(id,questionText,option1,option2,option3,option4,correctOption);
				quizQuestion.add(q);
			}
			
			HttpSession session = request.getSession();
			session.setAttribute("quizQuestions",quizQuestion);
			
			response.sendRedirect("quiz.jsp");
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
