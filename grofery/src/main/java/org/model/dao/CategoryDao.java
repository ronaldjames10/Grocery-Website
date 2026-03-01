package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import org.mis.ConnectionProvider;
import org.model.bean.ProductBean;

public class CategoryDao {
    private static final String IMAGE_BASE_PATH = "/grofery/images/product_images/";

    private static String constructImagePath(String imageName) {
        return IMAGE_BASE_PATH + imageName;
    }

    public static List<ProductBean> getProductsByCategory(String category) {
        List<ProductBean> products = new ArrayList<>();

        try (Connection con = ConnectionProvider.createC();
                PreparedStatement pst = con.prepareStatement("SELECT * FROM products WHERE category = ?")) {
            pst.setString(1, category);

            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    ProductBean product = new ProductBean();
                    product.setProd_id(rs.getString("prod_id"));
                    product.setProd_name(rs.getString("prod_name"));
                    product.setPrice(rs.getDouble("price"));
                    product.setCategory(rs.getString("category"));
                    product.setImg(constructImagePath(rs.getString("img")));
                    
                    

                    
                    System.out.println("Product ID: " + product.getProd_id());
                    System.out.println("Product Name: " + product.getProd_name());
                    System.out.println("Price: " + product.getPrice());
                    System.out.println("Category: " + product.getCategory());
                    System.out.println("Image Path: " + product.getImg());

                    

                    products.add(product);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return products;
    }
}
