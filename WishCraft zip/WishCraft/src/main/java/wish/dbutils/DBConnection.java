package wish.dbutils;


import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	
	private static Connection con;
	
	
	public static Connection openConnection()
	{
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/wish_db","root","root");
			
		}
		catch(ClassNotFoundException|SQLException cse)
		{
			cse.printStackTrace();
		}
		return con;
	}
	
	/*
	 * public static void main(String[]agrs) { Connection con=openConnection();
	 * System.out.println(con); }
	 */
	

}
