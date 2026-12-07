package com.vcube.utility;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {


	public Connection getConnection() {
		Connection con=null;

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con=DriverManager.getConnection("jdbc:mysql://localhost:3306/b72","root","root");

		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return con;

	}
}
