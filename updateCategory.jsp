<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*, com.mypackage.DAO.CategoryDAO, com.mypackage.model.Category"%>
<%
    String role = (String) session.getAttribute("role");
    int id = Integer.parseInt(request.getParameter("id"));
    CategoryDAO dao = new CategoryDAO();
    Category c = dao.getCategoryById(id);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Category</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background-color: #f4f7fa;
            }

            .container {
                max-width: 600px;
                margin: 40px auto;
                background: white;
                padding: 25px;
                border-radius: 8px;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }

            h2 {
                margin-bottom: 20px;
                color: #2c3e50;
                text-align: center;
            }

            label {
                display: block;
                margin-top: 12px;
                font-weight: 500;
            }

            input, textarea, select {
                width: 100%;
                padding: 10px;
                margin-top: 6px;
                border: 1px solid #ccc;
                border-radius: 6px;
            }

            button {
                margin-top: 20px;
                padding: 12px;
                background: #3498db;
                border: none;
                color: white;
                border-radius: 6px;
                cursor: pointer;
                width: 100%;
            }

            .message {
                margin-bottom: 15px;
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
            <h2>Update Category</h2>

            <%
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div class="message success"><%= message%></div>
            <% } else if (errorMessage != null) {%>
            <div class="message error"><%= errorMessage%></div>
            <% }%>

            <form action="CategoryServlet" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= c.getCategoryId()%>">

                <% if ("superadmin".equals(role)) {%>
                <label>ID:</label>
                <input type="text" value="<%= c.getCategoryId()%>" readonly>
                <% }%>

                <label>Name:</label>
                <input type="text" name="name" value="<%= c.getCategoryName()%>" required>

                <label>Description:</label>
                <textarea name="description"><%= c.getCategoryDescription()%></textarea>

                <button type="submit">Update</button>
            </form>
        </div>
    </body>
</html>
