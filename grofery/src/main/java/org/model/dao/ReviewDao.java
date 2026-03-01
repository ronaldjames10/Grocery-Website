package org.model.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import org.mis.ConnectionProvider;
import org.model.bean.ReviewBean;

public class ReviewDao {
    public int insert(ReviewBean bean) {
        String name = bean.getName();
        String prod_name = bean.getProd_name();
        String rating = bean.getRating();
        String review = bean.getReview();

        Connection con;
        PreparedStatement pstm;
        int i = 0;
        try {
            con = ConnectionProvider.createC();
            pstm = con.prepareStatement("INSERT INTO review (name, prod_name, rating, review) VALUES (?, ?, ?, ?);");
            pstm.setString(1, name);
            pstm.setString(2, prod_name);
            pstm.setString(3, rating);
            pstm.setString(4, review);

            i = pstm.executeUpdate();

        } catch (Exception e) {
            e.printStackTrace();
        }
        return i;
    }
}
