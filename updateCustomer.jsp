<%@page import="com.mypackage.DAO.CustomerDAO, com.mypackage.model.Customer"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    int id = Integer.parseInt(request.getParameter("customer_id"));
    CustomerDAO dao = new CustomerDAO();
    Customer c = dao.getCustomerById(id);
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Update Customer</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background-color: #f4f7fa;
            }
            .container {
                padding: 30px;
                max-width: 600px;
                margin: auto;
                background: white;
                border-radius: 10px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            }
            h1 {
                color: #2c3e50;
                margin-bottom: 20px;
            }
            label {
                font-weight: 500;
                display: block;
                margin-top: 10px;
            }
            input, textarea {
                width: 100%;
                padding: 10px;
                margin-top: 6px;
                border: 1px solid #ccc;
                border-radius: 6px;
            }
            button {
                margin-top: 20px;
                padding: 10px 16px;
                background-color: #3498db;
                color: white;
                border: none;
                border-radius: 6px;
                cursor: pointer;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Update Customer</h1>
            <%
                String message = (String) request.getAttribute("message");
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (message != null) {
            %>
            <div style="color:green;"><%= message%></div>
            <% } else if (errorMessage != null) {%>
            <div style="color:red;"><%= errorMessage%></div>
            <% }%>

            <form action="CustomerServlet" method="post">
                <input type="hidden" name="customer_id" value="<%= c.getCustomerId()%>">
                <input type="hidden" name="action" value="update">

                <label>First Name:</label>
                <input type="text" name="fname" value="<%= c.getFirstName()%>" required>

                <label>Last Name:</label>
                <input type="text" name="lname" value="<%= c.getLastName()%>" required>

                <label>Email:</label>
                <input type="email" name="email" value="<%= c.getCustomerEmail()%>" required>

                <label>Phone:</label>
                <input type="tel" name="phone" value="<%= c.getCustomerPhone()%>" required>

                <label>Address:</label>
                <textarea name="address" required><%= c.getCustomerAddress()%></textarea>

                <label>City:</label>
                <input type="text" name="city" value="<%= c.getCustomerCity()%>" required>

                <label>Country:</label>
                <input type="text" name="country" value="<%= c.getCustomerCountry()%>" required>

                <button type="submit">Update</button>
            </form>
        </div>
    </body>
</html>
