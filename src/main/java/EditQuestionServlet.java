

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class EditQuestionServlet
 */
@WebServlet("/EditQuestionServlet")
public class EditQuestionServlet extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		int id = Integer.parseInt(request.getParameter("id"));
		
		String question = request.getParameter("question");
		String option1 = request.getParameter("option1");
		String option2 = request.getParameter("option2");
		String option3 = request.getParameter("option3");
		String option4 = request.getParameter("option4");
		String correctAnswer = request.getParameter("correct_option");
		String query = "update questions set question=?,option1=?,option2=?,option3=?,option4=?,correct_option=? where id=?";
		
		try {
			
			Connection connection = DBConnect.getConnection();
			
			PreparedStatement ps = connection.prepareStatement(query);
			ps.setString(1,question);
			ps.setString(2,option1);
			ps.setString(3,option2);
			ps.setString(4,option3);
			ps.setString(5,option4);
			ps.setString(6,correctAnswer);
			ps.setInt(7,id);
			
			int count = ps.executeUpdate();
			
			if(count!=0) {
				response.sendRedirect("view_question.jsp");
			}
			else {
				response.sendRedirect("update_failed.jsp");
			}
		}
		catch(Exception e) {
			e.printStackTrace();
		}
	}

}
