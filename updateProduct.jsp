<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mypackage.DAO.ProductDAO, com.mypackage.model.Product, java.util.List" %>
<%@page import="com.mypackage.DAO.CategoryDAO, com.mypackage.DAO.SupplierDAO, com.mypackage.model.Category, com.mypackage.model.Supplier" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    ProductDAO dao = new ProductDAO();
    Product p = dao.getProductById(id);

    CategoryDAO cdao = new CategoryDAO();
    List<Category> categories = cdao.getCategoryName();

    SupplierDAO sdao = new SupplierDAO();
    List<Supplier> suppliers = sdao.getSupplierName();

    String role = (String) session.getAttribute("role");
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Update Product</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                background: #f4f7fa;
                margin: 0;
                padding: 20px;
            }
            h2 {
                text-align: center;
                margin-bottom: 20px;
                color: #2c3e50;
            }
            form {
                background: #fff;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
                max-width: 600px;
                margin: 0 auto;
            }
            form label {
                display: block;
                margin-bottom: 6px;
                font-weight: bold;
                color: #34495e;
            }
            form input, form select, form textarea {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }
            button {
                width: 100%;
                padding: 12px;
                background: #27ae60;
                border: none;
                border-radius: 6px;
                color: white;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
                transition: background 0.3s;
            }
            button:hover {
                background: #1e8449;
            }
            .back-link {
                display: block;
                text-align: center;
                margin-top: 20px;
                color: #3498db;
                text-decoration: none;
                font-weight: bold;
            }
            .back-link:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <h2>Update Product</h2>

        <%
            String message = (String) request.getAttribute("message");
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (message != null) {%>
        <div style="color:green; text-align:center; margin-bottom:15px;"><%= message%></div>
        <% } else if (errorMessage != null) {%>
        <div style="color:red; text-align:center; margin-bottom:15px;"><%= errorMessage%></div>
        <% }%>

        <form action="ProductServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="id" value="<%=p.getProductId()%>">

            <label>Product Name:</label>
            <input type="text" name="name" value="<%=p.getProductName()%>" required>

            <label>Description:</label>
            <textarea name="description" required><%=p.getProductDescription()%></textarea>

            <label>Category:</label>
            <select name="categoryid" required>
                <option value="">-- Select Category --</option>
                <% for (Category c : categories) {%>
                <option value="<%=c.getCategoryId()%>" <%= (c.getCategoryId() == p.getCategoryId()) ? "selected" : ""%>>
                    <%=c.getCategoryName()%>
                </option>
                <% } %>
            </select>

            <label>Supplier:</label>
            <select name="supplierid" required>
                <option value="">-- Select Supplier --</option>
                <% for (Supplier s : suppliers) {
                        boolean selected = (s.getSupplierId() == p.getSupplierId());
                        if ("superadmin".equalsIgnoreCase(role)) {%>
                <option value="<%=s.getSupplierId()%>" <%= selected ? "selected" : ""%>>
                    <%=s.getSupplierName()%>
                </option>
                <% } else {%>
                <option value="<%=s.getSupplierId()%>" <%= selected ? "selected" : ""%>>
                    <%=s.getSupplierId()%>
                </option>
                <% }
                    }%>
            </select>

            <label>Purchased Price:</label>
            <input type="number" step="0.01" name="purchasePrice" value = "<%= p.getPurchasePrice()%>"required>

            <label>Price:</label>
            <input type="number" step="0.01" name="price" value="<%=p.getSellingPrice()%>" required>

            <label>Quantity:</label>
            <input type="number" name="quantity" value="<%=p.getProductQuantity()%>" required>

            <label>Minimum Stock Threshold:</label>
            <input type="number" name="minStock" value= "<%= p.getMinStockThreshold()%>" required>

            <label>Status:</label>
            <select name="status">
                <option value="AVAILABLE" <%= "AVAILABLE".equals(p.getProductStatus()) ? "selected" : ""%>>Available</option>
                <option value="UNAVAILABLE" <%= "UNAVAILABLE".equals(p.getProductStatus()) ? "selected" : ""%>>Unavailable</option>
            </select>

            <button type="submit">Update Product</button>
        </form>

        <a href="products.jsp" class="back-link">← Back to Manage Products</a>
    </body>
</html>
