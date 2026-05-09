<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, com.mypackage.DAO.CategoryDAO, com.mypackage.model.Category"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Categories</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background-color: #f4f7fa;
            }

            .container {
                padding: 30px;
                max-width: 1000px;
                margin: auto;
            }

            h1 {
                text-align: center;
                color: #2c3e50;
                margin-bottom: 30px;
            }

            .form-section {
                background: white;
                padding: 20px;
                border-radius: 8px;
                margin-bottom: 30px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            .form-section label {
                display: block;
                margin-top: 10px;
                font-weight: 500;
            }

            .form-section input,
            .form-section textarea,
            .form-section select {
                width: 100%;
                padding: 10px;
                margin-top: 6px;
                border: 1px solid #ccc;
                border-radius: 6px;
            }

            .form-section button {
                margin-top: 15px;
                padding: 10px 16px;
                background-color: #3498db;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background: white;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            th, td {
                padding: 12px;
                border-bottom: 1px solid #ddd;
                text-align: left;
            }

            th {
                background: #3498db;
                color: white;
            }

            .actions a {
                margin-right: 10px;
                text-decoration: none;
                padding: 6px 10px;
                border-radius: 4px;
                color: white;
            }

            .update-btn {
                background: #f39c12;
            }

            .delete-btn {
                background: #e74c3c;
            }

            .message {
                margin: 15px 0;
                font-weight: bold;
            }

            .success {
                color: green;
            }

            .error {
                color: red;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Manage Categories</h1>

            <%
                String role = (String) session.getAttribute("role");
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div class="message success"><%= message%></div>
            <% } else if (errorMessage != null) {%>
            <div class="message error"><%= errorMessage%></div>
            <% } %>

            <!-- Add Category Form -->
            <div class="form-section">
                <form action="CategoryServlet" method="post">
                    <input type="hidden" name="action" value="add">
                    <label>Name:</label>
                    <input type="text" name="name" required>
                    <label>Description:</label>
                    <input type="text" name="description">
                    <button type="submit">Add Category</button>
                </form>
            </div>

            <!-- Category Table -->
            <table>
                <tr>
                    <% if ("superadmin".equalsIgnoreCase(role)) { %>
                    <th>ID</th>
                        <% } %>
                    <th>Name</th>
                    <th>Description</th>
                    <th>Created At</th>
                    <th>Updated At</th>
                    <th>Actions</th>
                </tr>
                <%
                    CategoryDAO dao = new CategoryDAO();
                    List<Category> list = dao.getAllCategories();
                    for (Category c : list) {
                %>
                <tr>
                    <% if ("superadmin".equalsIgnoreCase(role)) {%>
                    <td><%= c.getCategoryId()%></td>
                    <% }%>
                    <td><%= c.getCategoryName()%></td>
                    <td><%= c.getCategoryDescription()%></td>
                    <td><%= c.getUpdatedAt()%></td>
                    <td><%= c.getCreatedAt()%></td>
                    <td class="actions">
                        <a class="update-btn" href="updateCategory.jsp?id=<%= c.getCategoryId()%>">Update</a>
                        <a class="delete-btn" href="CategoryServlet?action=delete&id=<%= c.getCategoryId()%>" onclick="return confirm('Are you sure you want to delete this category?');">Delete</a>
                    </td>
                </tr>
                <% }%>
            </table>
        </div>
    </body>
</html>
