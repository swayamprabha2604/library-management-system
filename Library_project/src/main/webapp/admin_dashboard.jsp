<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        /* General Body Styles */
        body {
            background: linear-gradient(135deg, #f9f8f5, #d0d0d0);
            font-family: 'Segoe UI', sans-serif;
            margin: 0;
            padding: 0;
            color: #3a3a3a;
        }

        /* Main Dashboard Container */
        .dashboard-container {
            width: 90%;
            margin: 40px auto;
            padding: 40px;
            background: rgba(255, 255, 255, 0.8); /* Transparent background */
            border-radius: 20px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.1);
            text-align: center;
            backdrop-filter: blur(10px); /* Adding blur effect for transparency */
        }

        /* Dashboard Header */
        .dashboard-header {
            margin-bottom: 60px;
        }

        .dashboard-header h1 {
            font-size: 40px;
            color: #4a4a4a;
            letter-spacing: 1px;
            font-weight: 700;
        }

        .dashboard-header h1::before {
            content: "📚 ";
        }

        .dashboard-header p {
            font-size: 18px;
            color: #6d6d6d;
            font-style: italic;
        }

        /* Card Section */
        .dashboard-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); /* More space between cards */
            gap: 30px;
            margin-top: 40px;
        }

        /* Individual Card Styling */
        .card-box {
            background: rgba(255, 255, 255, 0.7); /* Transparent background for each card */
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            padding: 40px;
            text-align: center;
            transition: transform 0.3s ease-in-out, box-shadow 0.3s ease;
            backdrop-filter: blur(10px); /* Transparent blur effect */
        }

        .card-box:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.25);
        }

        .card-box .icon {
            font-size: 45px;
            color: #a17e5b;
            margin-bottom: 25px;
        }

        .card-box h4 {
            font-size: 24px;
            color: #4b2e83;
            margin-bottom: 10px;
        }

        .card-box p {
            font-size: 16px;
            color: #737373;
            margin-bottom: 25px;
        }

        .card-box .btn-custom {
            padding: 12px 25px;
            font-weight: bold;
            border-radius: 25px;
            font-size: 16px;
            background-color: #4b2e83;
            color: #fff;
            border: none;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        .card-box .btn-custom:hover {
            background-color: #6c409f;
            transform: scale(1.05);
        }

        /* Footer Styling */
        .footer {
            text-align: center;
            margin-top: 50px;
            color: #777;
            font-size: 14px;
        }

        /* Custom Logout Button */
        .logout-btn {
            background-color: #db4437;
            border: none;
            padding: 14px 40px;
            color: white;
            font-size: 18px;
            border-radius: 25px;
            transition: background-color 0.3s ease;
            text-transform: uppercase;
            width: auto;  /* Adjust width to fit content */
            margin-top: 30px; /* Added margin for spacing */
            display: inline-block; /* Allow the button to fit content */
        }

        .logout-btn:hover {
            background-color: #b83d2e;
        }

        /* Adjustments for responsiveness */
        @media (max-width: 768px) {
            .dashboard-container {
                padding: 20px;
            }

            .dashboard-cards {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

<!-- Main Dashboard Container -->
<div class="container dashboard-container">
    <!-- Dashboard Header -->
    <div class="dashboard-header">
        <h1>Admin Dashboard</h1>
        <p>Your library management hub with a vintage touch.</p>
    </div>

    <!-- Dashboard Cards Section -->
    <div class="dashboard-cards">

        <!-- Book Management Card -->
        <div class="card-box">
            <div class="icon">📖</div>
            <h4>Book Management</h4>
            <p>Add, update, or delete books in the system.</p>
            <a href="manage_books.jsp" class="btn-custom">Manage Books</a>
        </div>

        <!-- Registered Users Card -->
        <div class="card-box">
            <div class="icon">👥</div>
            <h4>Registered Users</h4>
            <p>View the list of registered users.</p>
            <a href="ViewUsersServlet" class="btn-custom">View Users</a>
        </div>

        <!-- Borrow Requests Card -->
        <div class="card-box">
            <div class="icon">⏳</div>
            <h4>Borrow Requests</h4>
            <p>Approve or reject borrow requests.</p>
            <a href="ViewBorrowRequestsServlet" class="btn-custom">Manage Requests</a>
        </div>

        <!-- Transaction History Card -->
        <div class="card-box">
            <div class="icon">📄</div>
            <h4>Transaction History</h4>
            <p>Track all borrow/return transactions.</p>
            <a href="ViewTransactionsServlet" class="btn-custom">View History</a>
        </div>

    </div>

    <!-- Logout Button -->
    <div class="text-center">
        <a href="logout.jsp" class="logout-btn">🚪 Logout</a>
    </div>

    <!-- Footer -->
    <div class="footer">
        <p>&copy; 2025 Library Management System | All Rights Reserved</p>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
