<%@ page import="java.sql.*" %>
<%@ page import="com.mypackage.db.DBConnection" %>
<!DOCTYPE html>
<html>
    <head>
        <title>Reports</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background: #f4f7fa;
            }

            .container {
                padding: 30px;
                max-width: 1200px;
                margin: auto;
            }

            h1 {
                color: #2c3e50;
                margin-bottom: 30px;
            }

            h2 {
                color: #3498db;
                margin-bottom: 15px;
            }

            .report-section {
                margin-bottom: 40px;
                background: #fff;
                padding: 20px;
                border-radius: 8px;
                box-shadow: 0 4px 10px rgba(0,0,0,0.05);
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background-color: white;
            }

            th, td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #ddd;
            }

            th {
                background-color: #ecf0f1;
                color: #2c3e50;
            }

            tr:nth-child(even) {
                background-color: #f9f9f9;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h1>Reports</h1>

            <!-- Sales Report -->
            <div class="report-section">
                <h2>Sales Report</h2>
                <table>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Total Amount</th>
                        <th>Date</th>
                    </tr>
                    <%
                        Connection con = DBConnection.getConnection();
                        Statement st = con.createStatement();
                        ResultSet rs = st.executeQuery(
                                "SELECT o.order_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, "
                                + "o.total_amount, o.order_date "
                                + "FROM orders o "
                                + "JOIN customers c ON o.customer_id = c.customer_id "
                                + "WHERE o.order_status='Completed'"
                        );
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("order_id")%></td>
                        <td><%= rs.getString("customer_name")%></td>
                        <td><%= rs.getDouble("total_amount")%></td>
                        <td><%= rs.getTimestamp("order_date")%></td>
                    </tr>
                    <% }
                        rs.close();
                        st.close(); %>
                </table>
            </div>

            <!-- Cancelled Orders Report -->
            <div class="report-section">
                <h2>Cancelled Orders Report</h2>
                <table>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Total Amount</th>
                        <th>Date</th>
                    </tr>
                    <%
                        st = con.createStatement();
                        rs = st.executeQuery(
                                "SELECT o.order_id, CONCAT(c.first_name,' ',c.last_name) AS customer_name, "
                                + "o.total_amount, o.order_date "
                                + "FROM orders o "
                                + "JOIN customers c ON o.customer_id = c.customer_id "
                                + "WHERE o.order_status='Cancelled'"
                        );
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("order_id")%></td>
                        <td><%= rs.getString("customer_name")%></td>
                        <td><%= rs.getDouble("total_amount")%></td>
                        <td><%= rs.getTimestamp("order_date")%></td>
                    </tr>
                    <% }
                        rs.close();
                        st.close(); %>
                </table>
            </div>

            <!-- Low Stock Report -->
            <div class="report-section">
                <h2>Low Stock Report</h2>
                <table>
                    <tr>
                        <th>Product ID</th>
                        <th>Name</th>
                        <th>Stock (Quantity)</th>
                    </tr>
                    <%
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT product_id, product_name, product_quantity FROM products WHERE product_quantity < 10");
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("product_id")%></td>
                        <td><%= rs.getString("product_name")%></td>
                        <td><%= rs.getInt("product_quantity")%></td>
                    </tr>
                    <% }
                        rs.close();
                        st.close(); %>
                </table>
            </div>

            <!-- Customer Report -->
            <div class="report-section">
                <h2>Customer Report</h2>
                <table>
                    <tr>
                        <th>ID</th>
                        <th>Name</th>
                        <th>Email</th>
                        <th>Registered On</th>
                    </tr>
                    <%
                        st = con.createStatement();
                        rs = st.executeQuery("SELECT customer_id, CONCAT(first_name,' ',last_name) AS full_name, customer_email, created_at FROM customers");
                        while (rs.next()) {
                    %>
                    <tr>
                        <td><%= rs.getInt("customer_id")%></td>
                        <td><%= rs.getString("full_name")%></td>
                        <td><%= rs.getString("customer_email")%></td>
                        <td><%= rs.getTimestamp("created_at")%></td>
                    </tr>
                    <% }
                        rs.close();
                        st.close();
                        con.close();%>
                </table>
            </div>
        </div>
    </body>
</html>
