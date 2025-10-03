package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	
	public static Connection getConnection() throws SQLException {
		
		String url = "jdbc:mysql://localhost:3306/quiz";
        String user = "root";
        String password = "12345";
		Connection connection = DriverManager.getConnection(url,user,password);
		
		return connection;
	}

}
