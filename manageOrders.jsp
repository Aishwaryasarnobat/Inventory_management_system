<%@ page import="com.mypackage.model.*, com.mypackage.DAO.*, java.util.List" %>
<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%
    CustomerDAO dao = new CustomerDAO();
    List<Customer> customers = dao.getCustomerID();

    ProductDAO productDAO = new ProductDAO();
    List<Product> products = productDAO.getAllProducts();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Manage Orders</title>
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
            .message {
                text-align: center;
                margin-bottom: 15px;
                font-weight: bold;
            }
            .message.green {
                color: green;
            }
            .message.red {
                color: red;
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
            table {
                width: 100%;
                border-collapse: collapse;
                background: #fff;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            }
            th, td {
                padding: 12px 15px;
                text-align: center;
            }
            th {
                background: #3498db;
                color: white;
            }
            tr:nth-child(even) {
                background: #f9f9f9;
            }
            a {
                color: #3498db;
                text-decoration: none;
                font-weight: bold;
            }
            a:hover {
                text-decoration: underline;
            }
        </style>
    </head>
    <body>
        <h1>Manage Orders</h1>

        <% String message = (String) request.getAttribute("message");
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (message != null) {%>
        <div class="message green"><%= message%></div>
        <% } else if (errorMessage != null) {%>
        <div class="message red"><%= errorMessage%></div>
        <% } %>

        <form action="OrderServlet" method="post" id="orderForm">
            <input type="hidden" name="action" value="add">

            <label>Customer:</label>
            <select name="customerId" required>
                <option value="">--Select Customer--</option>
                <% for (Customer c : customers) {%>
                <option value="<%= c.getCustomerId()%>">
                    <%= c.getFirstName()%> <%= c.getLastName()%> (ID: <%= c.getCustomerId()%>)
                </option>
                <% } %>            
            </select>

            <h3>Products:</h3>
            <table id="orderItemsTable">
                <tr>
                    <th>Product</th>
                    <th>Price</th>
                    <th>Quantity</th>
                    <th>Total</th>
                    <th>Action</th>
                </tr>
                <!-- Rows will be added dynamically with JS -->
            </table>

            <button type="button" onclick="addProductRow()">Add Product</button>
            <!-- Hidden select with all products (rendered by JSP once) -->
            <select id="productTemplate" style="display:none">
                <option value="">--Select--</option>
                <% for (Product p : products) {%>
                <option value="<%= p.getProductId()%>" data-price="<%= p.getSellingPrice()%>">
                    <%= p.getProductName()%>
                </option>
                <% } %>
            </select>

            <h3>Grand Total: <span id="grandTotal">0.00</span></h3>

            <label>Status:</label>
            <select name="orderStatus">
                <option value="Pending">Pending</option>
                <option value="Processing">Processing</option>
                <option value="Completed">Completed</option>
                <option value="Cancelled">Cancelled</option>
            </select>

            <button type="submit">Submit Order</button>
        </form>

        <table>
            <tr>
                <th>Order ID</th>
                <th>Customer</th>
                <th>Product</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Total Amount</th>
                <th>Order Date</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            <%
                OrderDAO cdao = new OrderDAO();
                List<Order> orders = cdao.getAllOrders();
                for (Order o : orders) {
            %>
            <tr>
                <td><%= o.getOrderId()%></td>
                <td><%= o.getCustomerFirstName()%> <%= o.getCustomerLastName()%> (ID: <%= o.getCustomerId()%>)</td>
                <td><%= o.getProductId()%></td>
                <td><%= o.getPrice()%></td>
                <td><%= o.getQuantity()%></td>
                <td><%= o.getTotalAmount()%></td>
                <td><%= o.getOrderDate()%></td>
                <td><%= o.getStatus()%></td>
                <td>
                    <a href="updateOrder.jsp?order_id=<%= o.getOrderId()%>">Update</a> |
                    <a href="OrderServlet?action=delete&order_id=<%= o.getOrderId()%>"
                       onclick="return confirm('Are you sure you want to delete this order?');">Delete</a>
                </td>
            </tr>
            <% }%>
        </table>

        <script>
            function addProductRow() {
                let table = document.getElementById("orderItemsTable");
                let row = table.insertRow();

                // clone the ready-made dropdown
                let productSelect = document.getElementById("productTemplate").cloneNode(true);
                productSelect.style.display = "block";
                productSelect.name = "productId[]";
                productSelect.setAttribute("onchange", "updatePrice(this)");

                row.innerHTML = `
            <td></td>
            <td><input type="number" name="price[]" readonly></td>
            <td><input type="number" name="quantity[]" value="1" min="1" oninput="updateLineTotal(this)" required></td>
            <td><input type="number" name="lineTotal[]" readonly></td>
            <td><button type="button" onclick="removeRow(this)">Remove</button></td>
        `;

                // insert the product select into first cell
                row.cells[0].appendChild(productSelect);
            }

            function updatePrice(select) {
                let priceInput = select.parentElement.nextElementSibling.children[0];
                let quantityInput = select.parentElement.nextElementSibling.nextElementSibling.children[0];
                let lineTotalInput = select.parentElement.nextElementSibling.nextElementSibling.nextElementSibling.children[0];

                let price = parseFloat(select.selectedOptions[0].dataset.price) || 0;
                priceInput.value = price.toFixed(2);
                lineTotalInput.value = (price * quantityInput.value).toFixed(2);

                updateGrandTotal();
            }

            function updateLineTotal(quantityInput) {
                let row = quantityInput.parentElement.parentElement;
                let price = parseFloat(row.children[1].children[0].value) || 0;
                row.children[3].children[0].value = (price * quantityInput.value).toFixed(2);

                updateGrandTotal();
            }

            function removeRow(btn) {
                btn.parentElement.parentElement.remove();
                updateGrandTotal();
            }

            function updateGrandTotal() {
                let total = 0;
                document.querySelectorAll('input[name="lineTotal[]"]').forEach(i => {
                    total += parseFloat(i.value) || 0;
                });
                document.getElementById("grandTotal").innerText = total.toFixed(2);
            }
        </script>

    </body>
</html>
