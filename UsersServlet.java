package com.mypackage.Servlet;

import com.mypackage.DAO.UserDAO;
import com.mypackage.model.User;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "UsersServlet", urlPatterns = {"/UsersServlet"})
public class UsersServlet extends HttpServlet {

    private UserDAO dao = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            User u = new User();
            u.setUsername(request.getParameter("username"));
            u.setEmail(request.getParameter("email"));
            u.setContact(request.getParameter("contact"));
            u.setPassword(request.getParameter("password"));
            u.setRole(request.getParameter("role"));
            u.setStatus(request.getParameter("status"));

            boolean success = dao.addUser(u);

            if (success) {
                request.setAttribute("message", "User added Successfully.");
            } else {
                request.setAttribute("errorMessage", "Failed to add User. Please try again.");
            }
            request.getRequestDispatcher("manageUsers.jsp").forward(request, response);

        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String contact = request.getParameter("contact");
                String password = request.getParameter("password");
                String role = request.getParameter("role");
                String status = request.getParameter("status");

                User user = new User();
                user.setId(id);
                user.setUsername(username);
                user.setEmail(email);
                user.setContact(contact);
                user.setPassword(password);
                user.setRole(role);
                user.setStatus(status);

                boolean success = dao.updateUser(user);

                if (success) {
                    request.setAttribute("message", "User Updated.");
                } else {
                    request.setAttribute("errorMessage", "Update Failed.");
                }
                request.getRequestDispatcher("manageUsers.jsp").forward(request, response);

            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid User ID.");
                request.getRequestDispatcher("manageUsers.jsp").forward(request, response);
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean success = dao.deleteUser(id);
                if (success) {
                    request.setAttribute("message", "User deleted Successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to delete user. Please try again.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid User ID.");
            }
            request.getRequestDispatcher("manageUsers.jsp").forward(request, response);
        }
    }
}
