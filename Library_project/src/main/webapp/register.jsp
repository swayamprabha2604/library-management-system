<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>User Registration</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            height: 100vh;
            background: url('https://images.unsplash.com/photo-1519337265831-281ec6cc8514?auto=format&fit=crop&w=1400&q=80') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            flex-direction: column;
        }

        header {
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(10px);
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: white;
        }

        header h1 {
            font-size: 24px;
        }

        nav a {
            color: white;
            margin: 0 15px;
            text-decoration: none;
            font-weight: 500;
        }

        nav a:hover {
            text-decoration: underline;
        }

        .main-content {
            flex-grow: 1;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-box {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(12px);
            padding: 30px 40px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
            width: 360px;
            text-align: center;
            color: #000;
        }

        .form-box h2 {
            margin-bottom: 20px;
            color: #fff;
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            width: 100%;
            padding: 10px;
            margin: 12px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
        }

        .show-pass {
            text-align: left;
            margin-bottom: 10px;
            color: #fff;
            font-size: 14px;
        }

        .btn {
            background-color: #28a745;
            color: #fff;
            border: none;
            padding: 10px;
            width: 100%;
            border-radius: 6px;
            cursor: pointer;
            font-weight: bold;
        }

        .btn:hover {
            background-color: #218838;
        }

        .extra-links {
            margin-top: 15px;
            font-size: 14px;
            color: #fff;
        }

        .extra-links a {
            color: #fff;
            text-decoration: underline;
        }

        footer {
            background: rgba(0, 0, 0, 0.5);
            backdrop-filter: blur(10px);
            text-align: center;
            padding: 15px;
            font-size: 14px;
            color: white;
        }
    </style>
    <script>
        function togglePassword() {
            var pass = document.getElementById("regPassword");
            if (pass.type === "password") {
                pass.type = "text";
            } else {
                pass.type = "password";
            }
        }
    </script>
</head>
<body>

<header>
    <h1>📚 Library Management</h1>
    <nav>
        <a href="index.html">Home</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
    </nav>
</header>

<div class="main-content">
    <div class="form-box">
        <h2>User Registration</h2>
        <form action="UserRegisterServlet" method="post">
            <input type="text" name="username" placeholder="Username" required />
            <input type="email" name="email" placeholder="Email" required />
            <input type="password" name="password" placeholder="Password" id="regPassword" required />
            <div class="show-pass">
                <input type="checkbox" onclick="togglePassword()"> Show Password
            </div>
            <input type="submit" class="btn" value="Register">
        </form>

        <div class="extra-links">
            <p>Already have an account? <a href="login.jsp">Login here</a></p>
        </div>
    </div>
</div>

<footer>
    &copy; 2025 Library Management System. All rights reserved.
</footer>

</body>
</html>
