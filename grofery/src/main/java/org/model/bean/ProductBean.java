package org.model.bean;

public class ProductBean {
private String prod_id,prod_name,category,img;
private int qty;
private double price;
public String getProd_id() {
	return prod_id;
}
public void setProd_id(String prod_id) {
	this.prod_id = prod_id;
}
public String getProd_name() {
	return prod_name;
}
public void setProd_name(String prod_name) {
	this.prod_name = prod_name;
}
public String getCategory() {
	return category;
}
public void setCategory(String category) {
	this.category = category;
}
public String getImg() {
	return img;
}
public void setImg(String img) {
	this.img = img;
}
public int getQty() {
	return qty;
}
public void setQty(int qty) {
	this.qty = qty;
}
public double getPrice() {
	return price;
}
public void setPrice(double price) {
	this.price = price;
}
}