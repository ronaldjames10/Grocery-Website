package org.mis;

import java.sql.Connection;
import java.sql.DriverManager;

public class ConnectionProvider {
static Connection con;
public static  Connection createC()
{
	
	try
	{
	Class.forName("com.mysql.cj.jdbc.Driver");
	con=DriverManager.getConnection("jdbc:mysql://localhost:3306/grofery1","root","Admin@211");
}catch(Exception e) {
	
}
	return con;
}
}
