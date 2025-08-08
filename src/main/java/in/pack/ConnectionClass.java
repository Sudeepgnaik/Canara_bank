package in.pack;


import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionClass {
 
	 public static Connection giveConnection() {
		 try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			System.out.println("loaded and registered");
			Connection con=DriverManager.getConnection("jdbc:mysql://localhost:3306/canara?user=root&password=761910");
			return con;
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		 return null;
		 
	 }
	 }
		
		