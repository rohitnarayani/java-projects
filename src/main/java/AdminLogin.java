
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;


@WebServlet("/AdminLogin")

public class AdminLogin extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String username = request.getParameter("username");
		String password = request.getParameter("password");
		
		String query = "select * from admin where username=? and password=?";
		
		Connection connection;
		try {
			
			connection = DBConnect.getConnection();
			
			PreparedStatement ps = connection.prepareStatement(query);
			ps.setString(1,username);
			ps.setString(2,password);
			ResultSet rs = ps.executeQuery();
			
			HttpSession session = request.getSession();
			
			if(rs.next()) {
				session.setAttribute("uname",username);
				response.sendRedirect("admin_dashboard.jsp");
			}
			else {
				request.setAttribute("error","Invalid username or password");
				RequestDispatcher rd = request.getRequestDispatcher("admin_login.jsp");
				rd.forward(request, response);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		
	}

}