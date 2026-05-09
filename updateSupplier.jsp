<%@page contentType="text/html" pageEncoding="UTF-8" %>
<%@page import="com.mypackage.DAO.SupplierDAO, com.mypackage.model.Supplier" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    SupplierDAO dao = new SupplierDAO();
    Supplier s = dao.getSupplierById(id);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Supplier</title>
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
            .message { color: green; margin: 10px 0; }
            .error { color: red; margin: 10px 0; }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Update Supplier</h2>
            <%
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div class="message"><%= message %></div>
            <% } else if (errorMessage != null) { %>
            <div class="error"><%= errorMessage %></div>
            <% } %>

            <form action="SuppliersServlet" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= s.getSupplierId()%>">

                <label>Name:</label>
                <input type="text" name="name" value="<%= s.getSupplierName()%>" required>

                <label>Contact Person:</label>
                <input type="text" name="contact_person" value="<%= s.getContactPerson()%>" required>

                <label>Contact No.:</label>
                <input type="number" name="contact" value="<%= s.getSupplierContact()%>" required>

                <label>Email:</label>
                <input type="email" name="email" value="<%= s.getSupplierEmail()%>" required>

                <label>Status:</label>
                <select name="status">
                    <option value="active" <%= "active".equals(s.getSupplierStatus()) ? "selected" : ""%>>Active</option>
                    <option value="inactive" <%= "inactive".equals(s.getSupplierStatus()) ? "selected" : ""%>>Inactive</option>
                </select>

                <button type="submit">Update</button>
            </form>
        </div>
    </body>
</html>
