// ChangePassword.java
package org.controller;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import org.model.dao.UserDao;
import org.model.bean.CPBean;

@WebServlet("/ChangePassword")
public class ChangePassword extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        String userEmail = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");

        UserDao userDao = new UserDao();
        CPBean user = userDao.getUserByEmail(userEmail);

        if (user != null) {
            user.setPassword(newPassword);
            String resultMessage = userDao.updatePassword(userEmail, newPassword);

            out.println("<html><body>");
            out.println("<script>");
            out.println("alert('" + resultMessage + "');");
            if (resultMessage.equals("Password successfully changed!")) {
                out.println("window.location.href='home_content.jsp';");
            } else {
                out.println("window.location.href='forgot_pass.jsp';");
            }
            out.println("</script>");
            out.println("</body></html>");
        } else {
            out.println("<html><body>");
            out.println("<script>");
            out.println("alert('User not found. Please check the email address.');");
            out.println("window.location.href='forgot_pass.jsp';");
            out.println("</script>");
            out.println("</body></html>");
        }
    }
}
