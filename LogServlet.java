package com.mypackage.Servlet;

import com.mypackage.DAO.LogDAO;
import com.mypackage.model.Log;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "LogServlet", urlPatterns = {"/LogServlet"})
public class LogServlet extends HttpServlet {

    private LogDAO dao = new LogDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Log> logs = dao.getAllLogs();
        request.setAttribute("logs", logs);
        request.getRequestDispatcher("manageLogs.jsp").forward(request, response);
    }
}
