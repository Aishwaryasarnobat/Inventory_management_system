package com.mypackage.Servlet;

import java.sql.*;
import com.mypackage.db.DBConnection;
import com.mypackage.DAO.LogDAO;
import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet(name = "LoginServlet", urlPatterns = {"/LoginServlet"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM users WHERE email = ? AND password = ? AND role = ? AND status = 'active'";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email.trim().toLowerCase());
            ps.setString(2, password.trim());
            ps.setString(3, role.trim());

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                HttpSession session = request.getSession();
                String username = rs.getString("username");
                int userId = rs.getInt("id");

                session.setAttribute("username", username);
                session.setAttribute("role", role);

                // Update last_login field in database
                String updateSql = "UPDATE users SET last_login = NOW() WHERE id = ?";
                PreparedStatement updatePs = conn.prepareStatement(updateSql);
                updatePs.setInt(1, userId);
                updatePs.executeUpdate();

                LogDAO logDAO = new LogDAO();
                logDAO.addLog(userId, "LOGIN", "User " + username + " logged in successfully.");

                if (role.equalsIgnoreCase("superadmin")) {
                    response.sendRedirect("superadminDashboard.jsp");
                } else if (role.equalsIgnoreCase("admin")) {
                    response.sendRedirect("adminDashboard.jsp");
                } else {
                    request.setAttribute("errorMessage", "Unknown role or dashboard not available.");
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }

            } else {
                request.setAttribute("errorMessage", "Invalid credentials or inactive account.");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
