package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import org.mis.ConnectionProvider;
import org.model.bean.ProductBean;

public class HomeDao {
    private static final String IMAGE_BASE_PATH = "/grofery/images/product_images/";

    // Remove 'static' to make it an instance method
    private String constructImagePath(String imageName) {
        return IMAGE_BASE_PATH + imageName;
    }

    public ProductBean getRandomProductByCategory(String category) {
        ProductBean product = null;

        try (Connection con = ConnectionProvider.createC();
                PreparedStatement pst = con.prepareStatement("SELECT * FROM products WHERE category = ? ORDER BY RAND() LIMIT 1")) {
            pst.setString(1, category);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    product = mapResultSetToProductBean(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }

    // Add this method to retrieve a ProductBean by its ID
    public ProductBean getProductById(String productId) {
        ProductBean product = null;

        try (Connection con = ConnectionProvider.createC();
                PreparedStatement pst = con.prepareStatement("SELECT * FROM products WHERE prod_id = ?")) {
            pst.setString(1, productId);

            try (ResultSet rs = pst.executeQuery()) {
                if (rs.next()) {
                    product = mapResultSetToProductBean(rs);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return product;
    }

    // Helper method to map ResultSet to ProductBean
    private ProductBean mapResultSetToProductBean(ResultSet rs) throws Exception {
        ProductBean product = new ProductBean();
        product.setProd_id(rs.getString("prod_id"));
        product.setProd_name(rs.getString("prod_name"));
        product.setPrice(rs.getDouble("price"));
        product.setCategory(rs.getString("category"));

        // Use the common method to construct the full image path
        product.setImg(constructImagePath(rs.getString("img")));

        // Set other product details

        // Print product details to the console for debugging
        System.out.println("Product ID: " + product.getProd_id());
        System.out.println("Product Name: " + product.getProd_name());
        System.out.println("Price: " + product.getPrice());
        System.out.println("Category: " + product.getCategory());
        System.out.println("Image Path: " + product.getImg());

        return product;
    }
}
