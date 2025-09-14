<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, com.library.model.Transaction" %>
<!DOCTYPE html>
<html>
<head>
    <title>Transaction History</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<div class="container mt-5">
    <h2 class="text-center text-primary mb-4">📜 Transaction History</h2>

    <table class="table table-bordered table-hover">
        <thead class="table-secondary">
            <tr>
                <th>Transaction ID</th>
                <th>User</th>
                <th>Book</th>
                <th>Action</th>
                <th>Date/Time</th>
            </tr>
        </thead>
        <tbody>
            <%
                List<Transaction> transactions = (List<Transaction>) request.getAttribute("transactions");
                if (transactions != null && !transactions.isEmpty()) {
                    for (Transaction t : transactions) {
            %>
            <tr>
                <td><%= t.getTransactionId() %></td>
                <td><%= t.getUsername() %></td>
                <td><%= t.getBookTitle() %></td>
                <td><%= t.getAction() %></td>
                <td><%= t.getTimestamp() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr><td colspan="5" class="text-center text-danger">No transactions found.</td></tr>
            <% } %>
        </tbody>
    </table>

    <div class="text-center">
        <a href="admin_dashboard.jsp" class="btn btn-secondary">⬅ Back to Dashboard</a>
    </div>
</div>
</body>
</html>
