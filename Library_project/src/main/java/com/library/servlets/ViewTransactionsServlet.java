
// ✅ ViewTransactionsServlet.java (Admin Transaction History)
package com.library.servlets;

import com.library.DBConnection;
import com.library.model.Transaction;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/ViewTransactionsServlet")
public class ViewTransactionsServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<Transaction> transactions = new ArrayList<>();

        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT t.transaction_id, u.username, b.title, t.action, t.timestamp FROM Transactions t " +
                         "JOIN users u ON t.user_id = u.user_id " +
                         "JOIN books b ON t.book_id = b.book_id ORDER BY t.timestamp DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Transaction txn = new Transaction(0, 0, 0, sql, null);
                txn.setTransactionId(rs.getInt("transaction_id"));
                txn.setUsername(rs.getString("username"));
                txn.setBookTitle(rs.getString("title"));
                txn.setAction(rs.getString("action"));
                txn.setTimestamp(rs.getTimestamp("timestamp"));
                transactions.add(txn);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("transactions", transactions);
        request.getRequestDispatcher("view_transactions.jsp").forward(request, response);
    }
}
