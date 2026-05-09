<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mypackage.DAO.ProductDAO, com.mypackage.model.Product, java.util.*" %>
<%@page import="com.mypackage.model.Supplier, com.mypackage.DAO.SupplierDAO, com.mypackage.model.Category, com.mypackage.DAO.CategoryDAO"%>
<%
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
        <title>Manage Products</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                background: #f4f7fa;
                margin: 0;
                padding: 20px;
            }
            h1 {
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
                margin: 0 auto 30px auto;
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
            form button {
                width: 100%;
                padding: 12px;
                background: #3498db;
                border: none;
                border-radius: 6px;
                color: white;
                font-size: 16px;
                font-weight: bold;
                cursor: pointer;
                transition: background 0.3s;
            }
            form button:hover {
                background: #2980b9;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                background: #fff;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }
            table th, table td {
                padding: 12px;
                border-bottom: 1px solid #ddd;
                text-align: center;
            }
            table th {
                background: #3498db;
                color: white;
            }
            table tr:hover {
                background: #f1f1f1;
            }
            .action-links a {
                color: #3498db;
                text-decoration: none;
                margin: 0 5px;
            }
            .action-links a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <h1>Manage Products</h1>

        <%
            String message = (String) request.getAttribute("message");
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (message != null) {%>
        <div style="color:green; text-align:center; margin-bottom:15px;"><%= message%></div>
        <% } else if (errorMessage != null) {%>
        <div style="color:red; text-align:center; margin-bottom:15px;"><%= errorMessage%></div>
        <% } %>

        <!-- Product Form -->
        <form action="ProductServlet" method="post">
            <input type="hidden" name="action" value="add">
            <label>Product Name:</label>
            <input type="text" name="name" required>

            <label>Description:</label>
            <textarea name="description" required></textarea>

            <label>Category:</label>
            <select name="categoryid" required>
                <option value="">-- Select Category --</option>
                <% for (Category c : categories) {%>
                <option value="<%=c.getCategoryId()%>"><%=c.getCategoryName()%></option>
                <% } %>
            </select>

            <label>Supplier:</label>
            <select name="supplierid" required>
                <option value="">-- Select Supplier --</option>
                <% for (Supplier s : suppliers) {%>
                <option value="<%=s.getSupplierId()%>"><%= "superadmin".equals(role) ? s.getSupplierName() : s.getSupplierId()%></option>
                <% } %>
            </select>

            <label>Purchased Price:</label>
            <input type="number" step="0.01" name="purchasePrice" required>

            <label>Price:</label>
            <input type="number" step="0.01" name="price" required>

            <label>Quantity:</label>
            <input type="number" name="quantity" required>

            <label>Minimum Stock Threshold:</label>
            <input type="number" name="minStock" required>

            <label>Status:</label>
            <select name="status">
                <option value="AVAILABLE">Available</option>
                <option value="UNAVAILABLE">Unavailable</option>
            </select>

            <button type="submit">Add Product</button>
        </form>

        <table>
            <tr>
                <th>ID</th>
                <th>Product</th>
                <th>Description</th>
                <th>Category</th>
                <th>Supplier</th>
                <th>Purchased Price</th>
                <th>Selling Price</th>
                <th>Stocks</th>
                <th>Minimum Stock</th>
                <th>Status</th>
                <th>Added At</th>
                <th>Updated At</th>
                <th>Actions</th>
            </tr>
            <%
                ProductDAO dao = new ProductDAO();
                List<Product> products = dao.getAllProducts();
                for (Product p : products) {
            %>
            <tr>
                <td><%= p.getProductId()%></td>
                <td><%= p.getProductName()%></td>
                <td><%= p.getProductDescription()%></td>
                <td><%= p.getCategoryName()%></td>
                <td><%= "superadmin".equals(role) ? p.getSupplierName() : p.getSupplierId()%></td>
                <td><%= p.getPurchasePrice()%></td>
                <td><%= p.getSellingPrice()%></td>
                <td><%= p.getProductQuantity()%></td>
                <td><%= p.getMinStockThreshold()%></td>
                <td><%= p.getProductStatus()%></td>
                <td><%= p.getCreatedAt()%></td>
                <td><%= p.getUpdatedAt()%></td>
                <td class="action-links">
                    <a href="updateProduct.jsp?id=<%=p.getProductId()%>">Update</a> |
                    <a href="ProductServlet?action=delete&id=<%=p.getProductId()%>" onclick="return confirm('Are you sure you want to delete this product?');">Delete</a>
                </td>
            </tr>
            <% }%>
        </table>
    </body>
</html>
