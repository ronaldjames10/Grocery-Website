package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.mis.ConnectionProvider;
import org.model.bean.UserBean;

public class RegisterDao {
public int insert(UserBean bean)
{
	String fname=bean.getFname();
	String lname=bean.getLname();
	String email=bean.getEmail();
	String db=bean.getDb();
	String phno=bean.getPhno();
	String gen=bean.getGen();
	String pass=bean.getPass();
	String answer=bean.getAnswer();
	Connection con;
	PreparedStatement pstm;
	int i=0;
	try
	{
	con=ConnectionProvider.createC();
	pstm=con.prepareStatement("INSERT INTO user VALUES (?,?,?,?,?,?,?,?);");
	pstm.setString(1, fname);
	pstm.setString(2, lname);
	pstm.setString(3, email);
	pstm.setString(4, db);
	pstm.setString(5, phno);
	pstm.setString(6, gen);
	pstm.setString(7, pass);
	pstm.setString(8, answer);
	i=pstm.executeUpdate();
	
}catch(Exception e) {}
	return i;
}
}
