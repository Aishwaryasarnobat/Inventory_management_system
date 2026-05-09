package com.mypackage.Servlet;

import java.io.IOException;
import java.io.PrintWriter;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import com.mypackage.DAO.ProductDAO;
import com.mypackage.model.Product;

@WebServlet(name = "ProductServlet", urlPatterns = {"/ProductServlet"})
public class ProductServlet extends HttpServlet {

    private ProductDAO dao = new ProductDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String action = request.getParameter("action");

            if ("add".equals(action)) {
                Product p = new Product();
                p.setProductName(request.getParameter("name"));
                p.setProductDescription(request.getParameter("description"));
                p.setCategoryId(Integer.parseInt(request.getParameter("categoryid")));
                p.setSupplierId(Integer.parseInt(request.getParameter("supplierid")));
                p.setPurchasePrice(Double.parseDouble(request.getParameter("purchasePrice")));
                p.setSellingPrice(Double.parseDouble(request.getParameter("price")));
                p.setProductQuantity(Integer.parseInt(request.getParameter("quantity")));
                p.setMinStockThreshold(Integer.parseInt(request.getParameter("minStock")));
                p.setProductStatus(request.getParameter("status"));
                p.setDeleted(false);

                boolean success = dao.addProduct(p);
                if (success) {
                    request.setAttribute("message", "Product added Successfully.");
                } else {
                    request.setAttribute("errorMessage", "Failed to add product. Please try again.");
                }
                request.getRequestDispatcher("manageProduct.jsp").forward(request, response);
            } else if ("update".equals(action)) {
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    String name = request.getParameter("name");
                    String description = request.getParameter("description");
                    int cId = Integer.parseInt(request.getParameter("categoryid"));
                    int sId = Integer.parseInt(request.getParameter("supplierid"));
                    double purchasePrice = Double.parseDouble(request.getParameter("purchasePrice")); 
                    double price = Double.parseDouble(request.getParameter("price"));
                    int quantity = Integer.parseInt(request.getParameter("quantity"));
                    int minStock = Integer.parseInt(request.getParameter("minStock"));                 
                    String status = request.getParameter("status");

                    Product p = new Product();
                    p.setProductId(id);
                    p.setProductName(name);
                    p.setProductDescription(description);
                    p.setCategoryId(cId);
                    p.setSupplierId(sId);
                    p.setPurchasePrice(purchasePrice); 
                    p.setSellingPrice(price);
                    p.setProductQuantity(quantity);
                    p.setMinStockThreshold(minStock); 
                    p.setProductStatus(status);

                    if (dao.updateProduct(p)) {
                        request.setAttribute("message", "Product Updated");
                        request.getRequestDispatcher("manageProduct.jsp").forward(request, response);
                    } else {
                        request.setAttribute("errorMessage", "Update Failed");
                        request.getRequestDispatcher("updateProduct.jsp?id=" + id).forward(request, response);
                    }
                } catch (NumberFormatException e) {
                    response.sendRedirect("updateProduct.jsp?errorMessage=Invalid ID");
                }
            }

        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            String action = request.getParameter("action");

            if ("delete".equals(action)) {
                try {
                    int id = Integer.parseInt(request.getParameter("id"));
                    boolean success = dao.deleteProduct(id);
                    if (success) {
                        request.setAttribute("message", "Product deleted Successfully.");
                    } else {
                        request.setAttribute("errorMessage", "Failed to delete product. Please try again.");
                    }
                } catch (NumberFormatException e) {
                    request.setAttribute("errorMessage", "Invalid product ID.");
                }
                request.getRequestDispatcher("manageProduct.jsp").forward(request, response);
            }
        }
    }

}
