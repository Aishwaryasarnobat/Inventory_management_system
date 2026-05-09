package com.mypackage.Servlet;

import com.mypackage.DAO.SupplierDAO;
import com.mypackage.model.Supplier;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "SuppliersServlet", urlPatterns = {"/SuppliersServlet"})
public class SuppliersServlet extends HttpServlet {

    private SupplierDAO dao = new SupplierDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String action = request.getParameter("action");

            if ("add".equals(action)) {
                Supplier s = new Supplier();
                s.setSupplierName(request.getParameter("name"));
                s.setContactPerson(request.getParameter("contact_person"));
                s.setSupplierContact(request.getParameter("contact"));
                s.setSupplierEmail(request.getParameter("email"));
                s.setSupplierStatus(request.getParameter("status"));
                boolean success = dao.addSupplier(s);

                if (success) {
                    request.setAttribute("message", "Supplier added Successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to add supplier. Please try again.");
                }
                request.getRequestDispatcher("manageSuppliers.jsp").forward(request, response);
            } else if ("update".equals(action)) {
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    String name = request.getParameter("name");
                    String contact_person = request.getParameter("contact_person");
                    String contact = request.getParameter("contact");
                    String email = request.getParameter("email");
                    String status = request.getParameter("status");

                    Supplier supplier = new Supplier();
                    supplier.setSupplierId(id);
                    supplier.setSupplierName(name);
                    supplier.setContactPerson(contact_person);
                    supplier.setSupplierContact(contact);
                    supplier.setSupplierEmail(email);
                    supplier.setSupplierStatus(status);

                    if (dao.updateSupplier(supplier)) {
                        request.setAttribute("message", "Supplier Updated");
                        request.getRequestDispatcher("manageSuppliers.jsp").forward(request, response);
                    } else {
                        request.setAttribute("errorMessage", "Update Failed");
                        request.getRequestDispatcher("updateSupplier.jsp?id=" + id).forward(request, response);
                    }
                } catch (NumberFormatException e) {
                    response.sendRedirect("updateSupplier.jsp?errorMessage=Invalid ID");
                }
            }
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String action = request.getParameter("action");

            if ("delete".equals(action)) {
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    boolean success = dao.deleteSupplier(id);
                    if (success) {
                        request.setAttribute("message", "Supplier deleted Successfully.");
                    } else {
                        request.setAttribute("errorMessage", "Failed to delete supplier. Please try again.");
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("errorMessage", "Invalid supplier ID.");
                }
                request.getRequestDispatcher("manageSuppliers.jsp").forward(request, response);
            }
        }
    }
}
