package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import org.mis.ConnectionProvider;
import org.model.bean.SearchBean;

public class SearchDAO {

    private static final String IMAGE_BASE_PATH = "/grofery/images/product_images/";

    private String constructImagePath(String imageName) {
        return IMAGE_BASE_PATH + imageName;
    }

    public List<SearchBean> searchProducts(String searchQuery) {
        List<SearchBean> results = new ArrayList<>();
        Connection connection = null;
        PreparedStatement statement = null;
        ResultSet resultSet = null;

        try {
            connection = ConnectionProvider.createC();
            String sql = "SELECT * FROM products WHERE prod_name LIKE ?";
            statement = connection.prepareStatement(sql);
            statement.setString(1, searchQuery + "%");

            resultSet = statement.executeQuery();

            while (resultSet.next()) {
                SearchBean product = new SearchBean();
                product.setProd_id(resultSet.getString("prod_id"));
                product.setProd_name(resultSet.getString("prod_name"));
                product.setCategory(resultSet.getString("category"));

                
                product.setImg(constructImagePath(resultSet.getString("img")));

                product.setQty(resultSet.getInt("qty"));
                product.setPrice(resultSet.getDouble("price"));

                results.add(product);
            }
            System.out.println("Search Results from DAO: " + results);
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            try {
                if (resultSet != null) {
                    resultSet.close();
                }
                if (statement != null) {
                    statement.close();
                }
                if (connection != null) {
                    connection.close();
                }
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
        }

        return results;
    }
}
