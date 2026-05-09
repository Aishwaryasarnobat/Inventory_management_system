<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Forgot Password</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background: #f4f7f9;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 100vh;
                margin: 0;
            }
            .container {
                background: #fff;
                padding: 25px 30px;
                border-radius: 12px;
                box-shadow: 0px 4px 12px rgba(0,0,0,0.15);
                width: 350px;
                text-align: center;
            }
            h2 {
                margin-bottom: 20px;
                color: #333;
            }
            label {
                display: block;
                text-align: left;
                margin-bottom: 5px;
                font-weight: bold;
                color: #555;
            }
            input[type="email"] {
                width: 100%;
                padding: 10px;
                margin-bottom: 15px;
                border: 1px solid #ccc;
                border-radius: 6px;
                font-size: 14px;
            }
            button {
                background: #007bff;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 14px;
                transition: background 0.3s ease;
            }
            button:hover {
                background: #0056b3;
            }
            .error {
                color: red;
                margin-bottom: 10px;
                font-size: 14px;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>Forgot Password</h2>

            <% String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {%>
            <div style="color:red; margin-bottom:10px;">
                <%= errorMessage%>
            </div>
            <% }%>

            <form action="ForgotPassServlet" method="post">
                <label>Enter your registered Email:</label><br>
                <input type="email" name="email" required><br>
                <button type="submit">Next</button>
            </form>
        </div>
    </body>
</html>
