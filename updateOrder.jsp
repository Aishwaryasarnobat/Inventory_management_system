<%@page import="com.mypackage.DAO.OrderDAO, com.mypackage.DAO.CustomerDAO, com.mypackage.DAO.ProductDAO"%>
<%@page import="com.mypackage.model.Order, com.mypackage.model.Customer, com.mypackage.model.Product"%>
<%@page import="java.util.List"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    int id = Integer.parseInt(request.getParameter("order_id"));
    OrderDAO orderDao = new OrderDAO();
    Order o = orderDao.getOrderById(id);

    CustomerDAO customerDao = new CustomerDAO();
    List<Customer> customers = customerDao.getCustomerID();

    ProductDAO productDao = new ProductDAO();
    List<Product> products = productDao.getAllProducts();
%>

<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Update Order</title>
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
                margin: 0 auto;
            }
            form label {
                display: block;
                margin-bottom: 6px;
                font-weight: bold;
                color: #34495e;
            }
            form input, form select {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }
            form input:focus, form select:focus {
                border-color: #3498db;
                outline: none;
                box-shadow: 0 0 5px rgba(52,152,219,0.5);
            }
            button {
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
            button:hover {
                background: #2980b9;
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
        <script>
            function calculateTotal() {
                const quantity = parseFloat(document.getElementById("quantity").value) || 0;
                const price = parseFloat(document.getElementById("price").value) || 0;
                const total = quantity * price;
                document.getElementById("totalAmount").value = total.toFixed(2);
            }
        </script>
    </head>
    <body>
        <h1>Update Order</h1>

        <form action="OrderServlet" method="post">
            <input type="hidden" name="action" value="update">
            <input type="hidden" name="orderId" value="<%= o.getOrderId()%>">

            <label>Customer:</label>
            <select name="customerId" required>
                <% for (Customer c : customers) {%>
                <option value="<%= c.getCustomerId()%>" <%= (c.getCustomerId() == o.getCustomerId()) ? "selected" : ""%>>
                    <%= c.getFirstName()%> <%= c.getLastName()%> (ID: <%= c.getCustomerId()%>)
                </option>
                <% } %>
            </select>

            <label>Product:</label>
            <select name="productId" required>
                <% for (Product p : products) {%>
                <option value="<%= p.getProductId()%>" <%= (p.getProductId() == o.getProductId()) ? "selected" : ""%>>
                    <%= p.getProductName()%>
                </option>
                <% }%>
            </select>

            <label>Quantity:</label>
            <input type="number" name="quantity" id="quantity" value="<%= o.getQuantity()%>" min="1" required oninput="calculateTotal()">

            <label>Price:</label>
            <input type="number" name="price" id="price" step="0.01" value="<%= o.getPrice()%>" required oninput="calculateTotal()">

            <label>Total Amount:</label>
            <input type="text" name="totalAmount" id="totalAmount" value="<%= o.getTotalAmount()%>" readonly>

            <label>Order Status:</label>
            <select name="orderStatus" required>
                <% String[] statuses = {"Pending", "Processing", "Completed", "Cancelled"}; %>
                <% for (String status : statuses) {%>
                <option value="<%= status%>" <%= status.equals(o.getOrderStatus()) ? "selected" : ""%>><%= status%></option>
                <% }%>
            </select>

            <button type="submit">Update Order</button>
        </form>

        <a href="manageOrders.jsp" class="back-link">← Back to Manage Orders</a>
    </body>
</html>
