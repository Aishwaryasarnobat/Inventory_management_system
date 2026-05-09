<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page session="true"%>
<%
    String username = (String) session.getAttribute("username");
    if (username == null) {
        System.out.println("Error");
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Admin Dashboard</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background: #f9f9f9;
            }

            h1 {
                text-align: center;
                background: #007BFF;
                color: white;
                padding: 15px;
                margin: 0;
            }

            h3 {
                text-align: center;
                margin-top: 10px;
                color: #333;
            }

            .container {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                gap: 20px;
                padding: 30px;
                max-width: 900px;
                margin: 0 auto;
            }

            .container div {
                background: white;
                border-radius: 10px;
                padding: 20px;
                text-align: center;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }

            .container div:hover {
                transform: translateY(-5px);
                box-shadow: 0 8px 16px rgba(0, 0, 0, 0.2);
            }

            .container a {
                text-decoration: none;
                font-size: 18px;
                font-weight: bold;
                color: #007BFF;
            }

            button {
                display: block;
                margin: 20px auto;
                background: #dc3545;
                color: white;
                border: none;
                padding: 10px 20px;
                border-radius: 5px;
                cursor: pointer;
                font-size: 16px;
                transition: background 0.3s ease;
            }

            button:hover {
                background: #c82333;
            }

            button a {
                color: white;
                text-decoration: none;
            }
        </style>
    </head>
    <body>
        <h1>Inventory Control</h1>
        <h3> Welcome, <%=username%> </h3>

        <div class="container">

            <div class="categories">
                <a href="manageCategories.jsp">Manage Categories</a>
            </div>

            <div class="products">
                <a href="manageProduct.jsp">Manage Products</a>
            </div>

            <div class="customers">
                <a href="manageCustomer.jsp">Manage Customers</a>
            </div>
            
            <div class="orders">
                <a href="manageOrders.jsp">Manage Orders</a>
            </div>

            <div class="reports">
                <a href="reports.jsp">View Reports</a>
            </div>

        </div>

        <button><a href="LogoutServlet">Logout</a></button>
    </body>
</html>
