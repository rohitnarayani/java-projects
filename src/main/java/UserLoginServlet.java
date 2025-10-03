

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Servlet implementation class UserLoginServlet
 */
@WebServlet("/UserLoginServlet")
public class UserLoginServlet extends HttpServlet {


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		String query = "select name from users where email=? and password=?";
		
		try {
			
			Connection connection = DBConnect.getConnection();
			
			PreparedStatement ps = connection.prepareStatement(query);
			
			ps.setString(1,email);
			ps.setString(2,password);
			
			ResultSet rs = ps.executeQuery();
			
			if(rs.next()) {
				String name = rs.getString("name");
				HttpSession session = request.getSession();
				session.setAttribute("email",email);
				session.setAttribute("name",name);
				response.sendRedirect("user_welcome.jsp");
			}
			else {
				
				ServletContext ctx = getServletContext();
				ctx.setAttribute("error","Invalid email or password");
				response.sendRedirect("user_login.jsp");
			}
		}catch(SQLException e) {
			e.printStackTrace();
		}
	}

}
