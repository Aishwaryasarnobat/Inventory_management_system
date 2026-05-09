<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page session="true"%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8" />
        <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
        <title>Super Admin Dashboard</title>
        <style>
            * {
                box-sizing: border-box;
                margin: 0;
                padding: 0;
            }

            body {
                font-family: 'Segoe UI', sans-serif;
                background-color: #f4f7fa;
                display: flex;
                height: 100vh;
            }

            .sidebar {
                width: 220px;
                background-color: #2c3e50;
                color: white;
                padding: 20px;
                display: flex;
                flex-direction: column;
            }

            .sidebar h2 {
                margin-bottom: 30px;
                font-size: 20px;
                text-align: center;
            }

            .sidebar a {
                color: white;
                text-decoration: none;
                margin: 10px 0;
                padding: 10px;
                border-radius: 6px;
                transition: background-color 0.3s ease;
            }

            .sidebar a:hover {
                background-color: #34495e;
            }

            .main {
                flex: 1;
                display: flex;
                flex-direction: column;
            }

            .topbar {
                background-color: #3498db;
                color: white;
                padding: 15px 30px;
                font-size: 18px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .content {
                padding: 30px;
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 20px;
            }

            .card {
                background-color: white;
                padding: 20px;
                border-radius: 10px;
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.08);
                text-align: center;
                transition: transform 0.2s ease;
            }

            .card:hover {
                transform: translateY(-5px);
            }

            .card h3 {
                margin-bottom: 10px;
                color: #34495e;
            }

            .card p {
                font-size: 14px;
                color: #7f8c8d;
            }

            .card a {
                display: inline-block;
                margin-top: 12px;
                padding: 10px 16px;
                background-color: #3498db;
                color: white;
                text-decoration: none;
                border-radius: 6px;
                font-size: 14px;
            }

            .card a:hover {
                background-color: #2980b9;
            }

            .logout {
                margin-left: auto;
            }

            .logout a {
                color: white;
                text-decoration: none;
                background: #e74c3c;
                padding: 8px 14px;
                border-radius: 6px;
                transition: background 0.3s ease;
            }

            .logout a:hover {
                background: #c0392b;
            }
        </style>
    </head>
    <body>
        <!-- Sidebar -->
        <div class="sidebar">
            <h2>Inventory Menu</h2>
            <a href="manageUsers.jsp">Manage Users</a>
            <a href="manageSuppliers.jsp">Manage Suppliers</a>
            <a href="manageCategories.jsp">Manage Categories</a>
            <a href="manageProduct.jsp">Manage Products</a>
            <a href="manageCustomer.jsp">Manage Customers</a>
            <a href="manageOrders.jsp">Manage Orders</a>
            <a href="reports.jsp">View Reports</a>
            <a href="logs.jsp">View Logs</a>
        </div>

        <!-- Main Content -->
        <div class="main">
            <div class="topbar">
                <div>Inventory Control Dashboard</div>
                <div>
                    Logged in as: <strong><%= username%></strong>
                    <span class="logout"><a href="LogoutServlet">Logout</a></span>
                </div>
            </div>

            <div class="content">
                <div class="card">
                    <h3>User Management</h3>
                    <p>Manage system users and roles.</p>
                    <a href="manageUsers.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Suppliers</h3>
                    <p>Track and manage supplier details.</p>
                    <a href="manageSuppliers.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Categories</h3>
                    <p>Organize products by category.</p>
                    <a href="manageCategories.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Products</h3>
                    <p>Add, edit, and view product inventory.</p>
                    <a href="manageProduct.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Customers</h3>
                    <p>Manage customer profiles and history.</p>
                    <a href="manageCustomer.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Orders</h3>
                    <p>Process and track orders.</p>
                    <a href="manageOrders.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Orders Items</h3>
                    <p>Process and track orders.</p>
                    <a href="manageOrderItems.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Reports</h3>
                    <p>Generate and view inventory reports.</p>
                    <a href="reports.jsp">Go</a>
                </div>
                <div class="card">
                    <h3>Logs</h3>
                    <p>View system activity and audit trails.</p>
                    <a href="logs.jsp">Go</a>
                </div>
            </div>
        </div>
    </body>
</html>
