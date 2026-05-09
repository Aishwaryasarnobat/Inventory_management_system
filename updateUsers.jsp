<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mypackage.DAO.UserDAO, com.mypackage.model.User" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    UserDAO dao = new UserDAO();
    User u = dao.getUserById(id);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update User</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f4f7f9;
                margin: 0;
                padding: 0;
            }
            .container {
                width: 60%;
                margin: 50px auto;
                background: #fff;
                padding: 25px;
                border-radius: 10px;
                box-shadow: 0 0 15px rgba(0,0,0,0.1);
            }
            h2 {
                text-align: center;
                color: #333;
            }
            label {
                display: block;
                margin-top: 10px;
                font-weight: bold;
            }
            input, select {
                width: 100%;
                padding: 8px;
                margin-top: 5px;
                border: 1px solid #ccc;
                border-radius: 5px;
            }
            button {
                margin-top: 15px;
                background: #007bff;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
            }
            button:hover {
                background: #0056b3;
            }
            .message {
                color: green;
                margin: 10px 0;
            }
            .error {
                color: red;
                margin: 10px 0;
            }
            a {
                display: inline-block;
                margin-top: 20px;
                color: #dc3545;
                text-decoration: none;
            }
            a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Update User</h2>

            <%
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div class="message"><%= message%></div>
            <% } else if (errorMessage != null) {%>
            <div class="error"><%= errorMessage%></div>
            <% }%>

            <form action="UsersServlet" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= u.getId()%>">

                <label>Username:</label>
                <input type="text" name="username" value="<%= u.getUsername()%>" required>

                <label>Email:</label>
                <input type="email" name="email" value="<%= u.getEmail()%>" required>

                <label>Contact:</label>
                <input type="tel" name="contact" value="<%= u.getContact()%>" required>

                <label>Password:</label>
                <input type="password" name="password" value="<%= u.getPassword()%>" required>

                <label>Role:</label>
                <select name="role" required>
                    <option value="admin" <%= "admin".equals(u.getRole()) ? "selected" : ""%>>Admin</option>
                    <option value="superadmin" <%= "superadmin".equals(u.getRole()) ? "selected" : ""%>>Super Admin</option>
                </select>

                <label>Status:</label>
                <select name="status">
                    <option value="active" <%= "active".equals(u.getStatus()) ? "selected" : ""%>>Active</option>
                    <option value="inactive" <%= "inactive".equals(u.getStatus()) ? "selected" : ""%>>Inactive</option>
                </select>

                <button type="submit">Update User</button>
            </form>

            <a href="UsersServlet?action=delete&id=<%= u.getId()%>" 
               onclick="return confirm('Are you sure you want to delete this user?');">
                Delete User
            </a>
        </div>
    </body>
</html>
