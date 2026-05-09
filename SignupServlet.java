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

@WebServlet(name = "SignupServlet", urlPatterns = {"/SignupServlet"})
public class SignupServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {

            String email = request.getParameter("email");
            String username = request.getParameter("username");
            String contact = request.getParameter("contact");
            String password = request.getParameter("password");
            String role = request.getParameter("role");

            try (Connection conn = DBConnection.getConnection()) {
                
                String checksql = "SELECT id FROM users WHERE email = ?";
                PreparedStatement ps1 = conn.prepareStatement(checksql);
                ps1.setString(1, email);
                ResultSet rs = ps1.executeQuery();
                
                if(rs.next()){
                    request.setAttribute("errorMessage", "User already exists!");
                    request.getRequestDispatcher("signup.jsp").forward(request, response);
                    return;
                }
                        
                String sql = "INSERT INTO users (username, email, contact, password, role) VALUES (?, ?, ?, ?, ? )";
                PreparedStatement ps = conn.prepareStatement(sql);
                ps.setString(1, username.trim().toLowerCase());
                ps.setString(2, email.trim().toLowerCase());
                ps.setString(3, contact.trim().toLowerCase());
                ps.setString(4, password.trim().toLowerCase());
                ps.setString(5, role.trim().toLowerCase());
                
                int rows = ps.executeUpdate();
                
                if(rows > 0){
                    response.sendRedirect("login.jsp");
                }
                else{
                    request.setAttribute("errorMessage", "Signup failed! Please try again.");
                    request.getRequestDispatcher("signup.jsp").forward(request, response);
                }
                
            } catch (Exception e) {
                out.println("<div style='color:red;'>Error during signup: " + e.getMessage() + "</div>");
            }
        }
    }

}
