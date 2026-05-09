<%@page import="com.mypackage.DAO.CustomerDAO, java.util.List, com.mypackage.model.Customer"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Manage Customer - Inventory Control System</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background-color: #f4f7fa;
            }

            .topbar {
                background-color: #3498db;
                color: white;
                padding: 15px 30px;
                font-size: 20px;
                font-weight: 600;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 6px rgba(0, 0, 0, 0.15);
            }

            .container {
                padding: 30px;
                max-width: 1200px;
                margin: auto;
            }

            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 25px;
            }

            .header h2 {
                color: #2c3e50;
                margin: 0;
            }

            form {
                background: white;
                padding: 25px;
                border-radius: 8px;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
                margin-bottom: 30px;
            }

            label {
                display: block;
                margin-top: 12px;
                margin-bottom: 6px;
                font-weight: 500;
                color: #34495e;
            }

            input, textarea {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }

            textarea {
                resize: vertical;
                min-height: 60px;
            }

            button {
                margin-top: 15px;
                padding: 12px 18px;
                background-color: #3498db;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 15px;
                transition: background-color 0.3s ease;
            }

            button:hover {
                background-color: #2980b9;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background-color: white;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
                border-radius: 8px;
                overflow: hidden;
            }

            th, td {
                padding: 12px 15px;
                text-align: left;
                border-bottom: 1px solid #eee;
            }

            th {
                background-color: #ecf0f1;
                color: #2c3e50;
                font-weight: 600;
            }

            .actions a {
                margin-right: 8px;
                text-decoration: none;
                font-size: 13px;
                padding: 6px 12px;
                border-radius: 4px;
                display: inline-block;
            }

            .edit-btn {
                background-color: #f39c12;
                color: white;
            }

            .edit-btn:hover {
                background-color: #d68910;
            }

            .delete-btn {
                background-color: #e74c3c;
                color: white;
            }

            .delete-btn:hover {
                background-color: #c0392b;
            }

            .message {
                margin-bottom: 15px;
                padding: 10px;
                border-radius: 6px;
                font-size: 14px;
            }

            .success {
                background-color: #d4efdf;
                color: #1e8449;
            }

            .error {
                background-color: #f5b7b1;
                color: #922b21;
            }
        </style>
    </head>
    <body>
        <div class="topbar">Customer Management</div>
        <div class="container">
            <div class="header">
                <h2>Manage Customers</h2>
            </div>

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

            <!-- Add Customer Form -->
            <form action="CustomerServlet" method="post">
                <input type="hidden" name="action" value="add">

                <label>First Name:</label>
                <input type="text" name="fname" required>

                <label>Last Name:</label>
                <input type="text" name="lname" required>

                <label>Email:</label>
                <input type="email" name="email" required>

                <label>Phone:</label>
                <input type="tel" name="phone">

                <label>Address:</label>
                <textarea name="address"></textarea>

                <label>City:</label>
                <input type="text" name="city">

                <label>Country:</label>
                <input type="text" name="country">

                <button type="submit">Add Customer</button>
            </form>

            <table>
                <tr>
                    <th>ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Address</th>
                    <th>City</th>
                    <th>Country</th>
                    <th>Created At</th>
                    <th>Updated At</th>
                    <th>Action</th>
                </tr>
                <%
                    CustomerDAO dao = new CustomerDAO();
                    List<Customer> list = dao.getAllCustomers();
                    for (Customer c : list) {
                %>
                <tr>
                    <td><%= c.getCustomerId()%></td>
                    <td><%= c.getFirstName()%></td>
                    <td><%= c.getLastName()%></td>
                    <td><%= c.getCustomerEmail()%></td>
                    <td><%= c.getCustomerPhone()%></td>
                    <td><%= c.getCustomerAddress()%></td>
                    <td><%= c.getCustomerCity()%></td>
                    <td><%= c.getCustomerCountry()%></td>
                    <td><%= c.getCreatedAt()%></td>
                    <td><%= c.getUpdatedAt()%></td>
                    <td class="actions">
                        <a href="updateCustomer.jsp?customer_id=<%= c.getCustomerId()%>" class="edit-btn">Update</a>
                        <% if ("superadmin".equals(role)) {%>
                        <a href="CustomerServlet?action=delete&id=<%= c.getCustomerId()%>" 
                           class="delete-btn"
                           onclick="return confirm('Are you sure you want to delete this customer?');">Delete</a>
                        <% } %>
                    </td>
                </tr>
                <% }%>
            </table>
        </div>
    </body>
</html>
