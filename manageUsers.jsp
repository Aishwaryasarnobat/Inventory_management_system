,<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mypackage.DAO.UserDAO, com.mypackage.model.User, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Users</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: #f4f7f9;
            margin: 0;
            padding: 0;
        }
        .container {
            width: 80%;
            margin: 30px auto;
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
        }
        h1, h2 {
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
            background: #28a745;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
        }
        button:hover {
            background: #218838;
        }
        .message { color: green; margin: 10px 0; }
        .error { color: red; margin: 10px 0; }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 25px;
        }
        table th, table td {
            border: 1px solid #ccc;
            padding: 10px;
            text-align: center;
        }
        table th {
            background: #007bff;
            color: white;
        }
        table tr:nth-child(even) {
            background: #f9f9f9;
        }
        a {
            color: #007bff;
            text-decoration: none;
            margin: 0 5px;
        }
        a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h1>Manage Users</h1>

    <%
        String message = (String) request.getAttribute("message");
        String errorMessage = (String) request.getAttribute("errorMessage");
        if (message != null) {
    %>
    <div class="message"><%= message %></div>
    <% } else if (errorMessage != null) { %>
    <div class="error"><%= errorMessage %></div>
    <% } %>

    <!-- Add User Form -->
    <form action="UsersServlet" method="post">
        <input type="hidden" name="action" value="add">

        <label>Username:</label>
        <input type="text" name="username" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Contact:</label>
        <input type="tel" name="contact" required>

        <label>Password:</label>
        <input type="password" name="password" required>

        <label>Role:</label>
        <select name="role">
            <option value="admin">Admin</option>
            <option value="superadmin">Super Admin</option>
        </select>

        <label>Status:</label>
        <select name="status">
            <option value="active">Active</option>
            <option value="inactive">Inactive</option>
        </select>

        <button type="submit">Add User</button>
    </form>

    <!-- User List -->
    <h2>User List</h2>
    <table>
        <tr>
            <th>ID</th>
            <th>Username</th>
            <th>Email</th>
            <th>Contact</th>
            <th>Role</th>
            <th>Status</th>
            <th>Created At</th>
            <th>Last Login</th>
            <th>Updated At</th>
            <th>Action</th>
        </tr>

        <%
            UserDAO dao = new UserDAO();
            List<User> users = dao.getAllUsers();
            for (User u : users) {
        %>
        <tr>
            <td><%= u.getId()%></td>
            <td><%= u.getUsername()%></td>
            <td><%= u.getEmail()%></td>
            <td><%= u.getContact()%></td>
            <td><%= u.getRole()%></td>
            <td><%= u.getStatus()%></td>
            <td><%= u.getCreatedAt()%></td>
            <td><%= u.getLastLogin()%></td>
            <td><%= u.getUpdatedAt()%></td>
            <td>
                <a href="updateUsers.jsp?id=<%= u.getId()%>">Update</a>
                <a href="UsersServlet?action=delete&id=<%= u.getId()%>" 
                   onclick="return confirm('Are you sure you want to delete this user?');">Delete</a>
            </td>
        </tr>
        <% } %>
    </table>
</div>
</body>
</html>
