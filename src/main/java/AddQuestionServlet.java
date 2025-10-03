

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class AddQuestionServlet
 */
@WebServlet("/AddQuestionServlet")
public class AddQuestionServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String question = request.getParameter("question");
		String option1 = request.getParameter("option1");
		String option2 = request.getParameter("option2");
		String option3 = request.getParameter("option3");
		String option4 = request.getParameter("option4");
		String correctAnswer = request.getParameter("correctAnswer");
		
		String query = "insert into questions (question,option1,option2,option3,option4,correct_option) values(?,?,?,?,?,?)";
		try {
			
			Connection connection = DBConnect.getConnection();
			
			PreparedStatement ps = connection.prepareStatement(query);
			
			ps.setString(1,question);
			ps.setString(2,option1);
			ps.setString(3,option2);
			ps.setString(4,option3);
			ps.setString(5,option4);
			ps.setString(6,correctAnswer);
			
			int count = ps.executeUpdate();
			
			if(count!=0) {
				response.sendRedirect("question_success.jsp");
			}
			else {
				response.sendRedirect("question_error.jsp");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
