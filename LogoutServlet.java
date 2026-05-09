package com.mypackage.Servlet;

import com.mypackage.DAO.LogDAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LogoutServlet")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session != null) {
            String username = (String) session.getAttribute("username");
            Integer userId = (Integer) session.getAttribute("userId"); 

            if (userId != null && username != null) {
                LogDAO logDAO = new LogDAO();
                logDAO.addLog(userId, "LOGOUT", "User " + username + " logged out successfully.");
            }

            session.invalidate();
        }

        response.sendRedirect("login.jsp");
    }
}