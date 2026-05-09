package com.mypackage.Servlet;

import com.mypackage.DAO.CategoryDAO;
import com.mypackage.model.Category;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CategoryServlet", urlPatterns = {"/CategoryServlet"})
public class CategoryServlet extends HttpServlet {

    private CategoryDAO dao = new CategoryDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("add".equals(action)) {
            Category c = new Category();
            c.setCategoryName(request.getParameter("name"));
            c.setCategoryDescription(request.getParameter("description"));
            boolean success = dao.addCategory(c);

            if (success) {
                request.setAttribute("message", "Category added successfully.");
            } else {
                request.setAttribute("errorMessage", "Failed to add category. Please try again.");
            }
            request.getRequestDispatcher("manageCategories.jsp").forward(request, response);
        } else if ("update".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                String name = request.getParameter("name");
                String description = request.getParameter("description");

                Category category = new Category();
                category.setCategoryId(id);
                category.setCategoryName(name);
                category.setCategoryDescription(description);

                if (dao.updateCategory(category)) {
                    response.sendRedirect("manageCategories.jsp?msg=Category Updated");
                } else {
                    response.sendRedirect("updateCategory.jsp?id=" + id + "&error=Update Failed");
                }
            } catch (NumberFormatException e) {
                response.sendRedirect("updateCategory.jsp?error=Invalid ID");
            }
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                int id = Integer.parseInt(request.getParameter("id"));
                boolean success = dao.deleteCategory(id);
                if (success) {
                    request.setAttribute("message", "Category deleted successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to delete category. Please try again.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid category ID.");
            }
            request.getRequestDispatcher("manageCategories.jsp").forward(request, response);
        }
    }
}
