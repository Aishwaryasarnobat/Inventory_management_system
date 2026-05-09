package com.mypackage.Servlet;

import com.mypackage.DAO.CustomerDAO;
import com.mypackage.model.Customer;
import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "CustomerServlet", urlPatterns = {"/CustomerServlet"})
public class CustomerServlet extends HttpServlet {

    private CustomerDAO dao = new CustomerDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String action = request.getParameter("action");

            if ("add".equals(action)) {
                Customer c = new Customer();
                c.setFirstName(request.getParameter("fname"));
                c.setLastName(request.getParameter("lname"));
                c.setCustomerEmail(request.getParameter("email"));
                c.setCustomerPhone(request.getParameter("phone"));
                c.setCustomerAddress(request.getParameter("address"));
                c.setCustomerCity(request.getParameter("city"));
                c.setCustomerCountry(request.getParameter("country"));
                boolean success = dao.addCustomer(c);

                if (success) {
                    request.setAttribute("message", "Customer added Successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to add customer. Please try again.");
                }
                request.getRequestDispatcher("manageCustomer.jsp").forward(request, response);
            } else if ("update".equals(action)) {
                try {
                    int id = Integer.parseInt(request.getParameter("customer_id"));
                    String fname = request.getParameter("fname");
                    String lname = request.getParameter("lname");
                    String email = request.getParameter("email");
                    String phone = request.getParameter("phone");
                    String address = request.getParameter("address");
                    String city = request.getParameter("city");
                    String country = request.getParameter("country");
                    
                    Customer customer = new Customer();
                    customer.setCustomerId(id);
                    customer.setFirstName(fname);
                    customer.setLastName(lname);
                    customer.setCustomerEmail(email);
                    customer.setCustomerPhone(phone);
                    customer.setCustomerAddress(address);
                    customer.setCustomerCity(city);
                    customer.setCustomerCountry(country);                   

                    if (dao.updateCustomer(customer)) {
                        response.sendRedirect("manageCustomer.jsp?msg=Customer Updated");
                    } else {
                        response.sendRedirect("updateCustomer.jsp?id=" + id + "&error=Update Failed");
                    }
                } catch (NumberFormatException e) {
                    response.sendRedirect("updateCustomer.jsp?error=Invalid ID");
                }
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
                boolean success = dao.deleteCustomer(id);
                if (success) {
                    request.setAttribute("message", "Customer deleted successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to delete customer. Please try again.");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Invalid customer ID.");
            }
            request.getRequestDispatcher("manageCustomer.jsp").forward(request, response);
        }
    }

}
