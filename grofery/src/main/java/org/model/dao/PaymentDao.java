package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.mis.ConnectionProvider;
import org.model.bean.PaymentBean;
public class PaymentDao {
	public int insert(PaymentBean bean)
	{
String fname=bean.getFname();
String lname=bean.getLname();
String email=bean.getEmail();
String phno=bean.getPhno();
String prod_name=bean.getProd_name();
String prod_id=bean.getProd_id();
String qty=bean.getQty();
String t_price=bean.getT_price();
String address=bean.getAddress();

Connection con;
PreparedStatement pstm;
int i=0;
try
{
con=ConnectionProvider.createC();
pstm=con.prepareStatement("INSERT INTO orders VALUES (?,?,?,?,?,?,?,?,?);");
pstm.setString(1, fname);
pstm.setString(2, lname);
pstm.setString(3, email);
pstm.setString(4, phno);
pstm.setString(5, prod_name);
pstm.setString(6, prod_id);
pstm.setString(7, qty);
pstm.setString(8, t_price);
pstm.setString(9, address);
i=pstm.executeUpdate();

}catch(Exception e) {}
return i;
}
}

