<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mypackage.DAO.SupplierDAO, com.mypackage.model.Supplier, java.util.*" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Suppliers</title>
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
            input, select, textarea {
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
            .message {
                color: green;
                margin: 10px 0;
            }
            .error {
                color: red;
                margin: 10px 0;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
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
            <h1>Manage Suppliers</h1>

            <%
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div class="message"><%= message%></div>
            <% } else if (errorMessage != null) {%>
            <div class="error"><%= errorMessage%></div>
            <% } %>

            <!-- Add Supplier Form -->
            <form action="SuppliersServlet" method="post">
                <input type="hidden" name="action" value="add">

                <label>Supplier Name:</label>
                <input type="text" name="name" required>

                <label>Contact Person:</label>
                <input type="text" name="contact_person" required>

                <label>Contact:</label>
                <input type="number" name="contact" required>

                <label>Email:</label>
                <input type="email" name="email" required>

                <label>Status:</label>
                <select name="status">
                    <option value="active">Active</option>
                    <option value="inactive">Inactive</option>
                </select>

                <button type="submit">Add Supplier</button>
            </form>

            <!-- Supplier List -->
            <h2>Supplier List</h2>
            <table>
                <tr>
                    <th>ID</th>
                    <th>Supplier Name</th>
                    <th>Contact Person</th>
                    <th>Contact No.</th>
                    <th>Email</th>
                    <th>Status</th>
                    <th>Added At</th>
                    <th>Updated At</th>
                    <th>Actions</th>
                </tr>

                <%
                    SupplierDAO dao = new SupplierDAO();
                    List<Supplier> list = dao.getAllSuppliers();
                    for (Supplier s : list) {
                %>
                <tr>
                    <td><%= s.getSupplierId()%></td>
                    <td><%= s.getSupplierName()%></td>
                    <td><%= s.getContactPerson()%></td>
                    <td><%= s.getSupplierContact()%></td>
                    <td><%= s.getSupplierEmail()%></td>
                    <td><%= s.getSupplierStatus()%></td>
                    <td><%= s.getCreatedAt()%></td>
                    <td><%= s.getUpdatedAt()%></td>
                    <td>
                        <a href="updateSupplier.jsp?id=<%= s.getSupplierId()%>">Update</a> 
                        <a href="SuppliersServlet?action=delete&id=<%= s.getSupplierId()%>" onclick="return confirm('Are you sure?');">Delete</a>
                    </td>
                </tr>
                <% }%>
            </table>
        </div>
    </body>
</html>
