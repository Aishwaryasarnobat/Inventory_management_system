<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Register - Inventory Control System</title>
        <style>
            body {
                margin: 0;
                font-family: 'Segoe UI', sans-serif;
                background: linear-gradient(to right, #f0f4f8, #d9e2ec);
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
            }

            .register-container {
                background-color: white;
                padding: 40px;
                border-radius: 12px;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
                max-width: 450px;
                width: 100%;
            }

            h2 {
                text-align: center;
                color: #2c3e50;
                margin-bottom: 25px;
            }

            label {
                display: block;
                margin-bottom: 8px;
                font-weight: 500;
                color: #34495e;
            }

            input, select {
                width: 100%;
                padding: 10px;
                margin-bottom: 20px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }

            button {
                width: 100%;
                padding: 12px;
                background-color: #27ae60;
                color: white;
                border: none;
                border-radius: 6px;
                font-size: 16px;
                cursor: pointer;
                transition: background-color 0.3s ease;
            }

            button:hover {
                background-color: #1e8449;
            }

            .link {
                display: block;
                text-align: center;
                margin-top: 15px;
                color: #3498db;
                text-decoration: none;
                font-size: 14px;
            }

            .link:hover {
                text-decoration: underline;
            }

            .error {
                color: red;
                margin-bottom: 15px;
                text-align: center;
            }
        </style>
    </head>
    <body>
        <div class="register-container">
            <h2>Register</h2>

            <% String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {%>
            <div class="error"><%= errorMessage%></div>
            <% }%>

            <form action="SignupServlet" method="post">
                <label>Username:</label>
                <input type="text" name="username" required>

                <label>Email:</label>
                <input type="email" name="email" required>

                <label>Contact:</label>
                <input type="text" name="contact" required>

                <label>Password:</label>
                <input type="password" name="password" required>

                <label>Role:</label>
                <select name="role" required>
                    <option value="admin">Admin</option>
                    <option value="superadmin">Super Admin</option>
                </select>

                <button type="submit">Register</button>
            </form>

            <a href="login.jsp" class="link">Already have an account? Login here</a>
        </div>
    </body>
</html>
