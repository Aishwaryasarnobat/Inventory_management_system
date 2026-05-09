package com.mypackage.Servlet;

import java.sql.*;
import com.mypackage.db.DBConnection;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet(name = "ForgotPassServlet", urlPatterns = {"/ForgotPassServlet"})
public class ForgotPassServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String email = request.getParameter("email");

            try (Connection conn = DBConnection.getConnection()) {
                String sql = "SELECT id FROM users WHERE email = ?";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, email);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("resetemail", email);
                    response.sendRedirect("resetPassword.jsp");
                } else {
                    request.setAttribute("errorMessage", "No account found with that email.");
                    request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
                }

            } catch (Exception e) {
                request.setAttribute("errorMessage", "Error: " + e.getMessage());
                request.getRequestDispatcher("forgotPassword.jsp").forward(request, response);
            }
        }
    }

}
