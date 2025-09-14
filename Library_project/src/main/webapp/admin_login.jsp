<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login</title>
    <style>
        /* Global body styling */
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background:url('https://images.unsplash.com/photo-1519337265831-281ec6cc8514?auto=format&fit=crop&w=1400&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            color: #fff;
            text-align: center;
            position: relative;
        }

        /* Adding a dark overlay over the background for better contrast */
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: rgba(0, 0, 0, 0.6); /* Semi-transparent black overlay */
            z-index: -1;
        }

        /* Login form container */
        .login-container {
            background: rgba(255, 255, 255, 0.1); /* Transparent white background */
            padding: 40px;
            border-radius: 20px;
            width: 380px;
            max-width: 100%;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(12px); /* Adds background blur effect */
            z-index: 1;
            display: flex;
            flex-direction: column;
            align-items: center;
        }

        /* Header styling */
        .login-container h2 {
            font-size: 32px;
            color: #fff;
            margin-bottom: 25px;
            font-weight: bold;
            letter-spacing: 1px;
        }

        /* Input field styling */
        .login-container input[type="text"],
        .login-container input[type="password"] {
            width: 100%;
            padding: 14px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.7); /* Slight transparency */
            color: #333;
            font-size: 16px;
            transition: all 0.3s ease;
        }

        .login-container input[type="text"]:focus,
        .login-container input[type="password"]:focus {
            border-color: #45b649; /* Green border on focus */
            background: rgba(255, 255, 255, 1); /* Fully opaque on focus */
        }

        /* Submit button styling */
        .login-container input[type="submit"] {
            background-color: #45b649; /* Green color */
            color: white;
            border: none;
            padding: 14px;
            font-size: 18px;
            width: 100%;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .login-container input[type="submit"]:hover {
            background-color: #3b9e40; /* Darker green on hover */
        }

        /* Error message styling */
        .error {
            color: #d9534f;
            font-size: 14px;
            margin-top: 10px;
            font-weight: bold;
        }

        /* Header Styling */
        header {
            position: absolute;
            top: 10px;
            left: 50%;
            transform: translateX(-50%);
            color: #fff;
            font-size: 36px;
            font-weight: bold;
        }

        /* Navigation Links Styling */
        nav {
            margin-top: 10px;
            font-size: 18px;
        }

        nav a {
            color: #fff;
            text-decoration: none;
            margin: 0 15px;
            padding: 10px;
            border-radius: 8px;
            background: rgba(255, 255, 255, 0.3);
            transition: background-color 0.3s, transform 0.3s;
        }

        nav a:hover {
            background: rgba(0, 0, 0, 0.5);
            transform: translateY(-5px);
        }

        /* Footer styling */
        footer {
            background: rgba(0, 0, 0, 0.6);
            color: #fff;
            text-align: center;
            padding: 10px;
            position: fixed;
            width: 100%;
            bottom: 0;
        }

        /* Responsive design */
        @media (max-width: 600px) {
            .login-container {
                width: 90%;
                padding: 25px;
            }

            .login-container h2 {
                font-size: 28px;
            }

            header {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>

<header>
    <h1>📚 Library Management</h1>
    <nav>
        <a href="index.jsp">Home</a>
        <a href="UserLogin.jsp">User Login</a>
        <a href="UserRegister.jsp">User Register</a>
    </nav>
</header>

<div class="login-container">
    <h2>Admin Login</h2>
    <form action="AdminLoginServlet" method="post">
        <input type="text" name="username" placeholder="Enter Admin Username" required>
        <input type="password" name="password" placeholder="Enter Password" required>
        <input type="submit" value="Login">
    </form>

    <div class="error">
        <%= request.getAttribute("errorMessage") != null ? request.getAttribute("errorMessage") : "" %>
    </div>
</div>

<footer>
    &copy; 2025 Library Management System. All rights reserved.
</footer>

</body>
</html>
