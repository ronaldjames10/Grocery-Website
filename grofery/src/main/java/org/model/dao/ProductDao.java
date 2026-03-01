package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.mis.ConnectionProvider;
import org.model.bean.ProductBean;

public class ProductDao {
public int addProduct(ProductBean pbean)
{
	String prod_id=pbean.getProd_id();
	String prod_name=pbean.getProd_name();
	String category=pbean.getCategory();
	String img=pbean.getImg();
	int qty=pbean.getQty();
	double price=pbean.getPrice();
	Connection con;
	PreparedStatement pstm;
	int i=0;
	try
	{
		con=ConnectionProvider.createC();
		pstm=con.prepareStatement("INSERT INTO products VALUES (?,?,?,?,?,?);");
		pstm.setString(1, prod_id);
		pstm.setString(2, prod_name);
		pstm.setString(3, category);
		pstm.setString(4, img);
		pstm.setInt(5, qty);
		pstm.setDouble(6, price);
		i=pstm.executeUpdate();
	}catch(Exception e) {}
	return i;
}
}
