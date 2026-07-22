import java.sql.*;

public class DBConnection{

	public static Connection getConnection() throws Exception {

	    System.out.println("Method Called");

	    Class.forName("com.mysql.cj.jdbc.Driver");

	    System.out.println("Driver Loaded");

	    return DriverManager.getConnection(
	            "jdbc:mysql://localhost:3306/university",
	            "root",
	            "Saurabh1");
	}}