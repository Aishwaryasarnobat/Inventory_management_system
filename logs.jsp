<%@page import="com.mypackage.model.Log"%>
<%@page import="java.util.*, com.mypackage.DAO.LogDAO" %>
<!DOCTYPE html>
<html>
    <head>
        <title>System Logs</title>
        <style>
            body {
                font-family: 'Segoe UI', sans-serif;
                margin: 0;
                background-color: #f4f7fa;
            }

            .container {
                padding: 30px;
                max-width: 1000px;
                margin: auto;
            }

            h2 {
                color: #2c3e50;
                margin-bottom: 20px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background-color: white;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.05);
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

            tr:hover {
                background-color: #f9f9f9;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>System Logs</h2>
            <table>
                <tr>
                    <th>Log ID</th>
                    <th>Action</th>
                    <th>Description</th>
                    <th>Time</th>
                </tr>
                <%
                    LogDAO dao = new LogDAO();
                    List<Log> logs = dao.getAllLogs();
                    for (Log log : logs) {
                %>
                <tr>
                    <td><%= log.getId()%></td>
                    <td>LOGIN</td> 
                    <td><%= log.getDescription()%></td>
                    <td><%= log.getLogTime()%></td>
                </tr>
                <% }%>
            </table>
        </div>
    </body>
</html>
