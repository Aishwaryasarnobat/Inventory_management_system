package com.mypackage.Servlet;

import com.mypackage.db.DBConnection;
import java.sql.*;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ResetPassServlet", urlPatterns = {"/ResetPassServlet"})
public class ResetPassServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String newPassword = request.getParameter("password");
            String confirmPassword = request.getParameter("confirmPassword");

            if (newPassword == null || confirmPassword == null || !newPassword.equals(confirmPassword)) {
                request.setAttribute("errorMessage", "Confirm Password should be same as New Password");
                request.getRequestDispatcher("resetPassword.jsp").forward(request, response);
                return;
            }

            HttpSession session = request.getSession();
            String email = (String) session.getAttribute("resetEmail");

            if (email == null) {
                request.setAttribute("errorMessage", "Error! Enter Email");
                response.sendRedirect("forgotPassword.jsp");
                return;
            }

            try (Connection conn = DBConnection.getConnection()) {
                String sql = "UPDATE users2 SET password = ? WHERE email = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, newPassword);
                ps.setString(2, email);

                int rows = ps.executeUpdate();

                if (rows > 0) {
                    session.removeAttribute("resetEmail");
                    response.sendRedirect("login.jsp");
                } else {
                    request.setAttribute("errorMessage", "Password reset failed. Please try again.");
                    request.getRequestDispatcher("resetPassword.jsp").forward(request, response);
                }
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Error: " + e.getMessage());
                request.getRequestDispatcher("resetPassword.jsp").forward(request, response);
            }
        }
    }
}
