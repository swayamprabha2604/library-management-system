package com.library.model;

import java.sql.Timestamp;

public class Transaction {
    private int transactionId;
    private int userId;
    private int bookId;
    private String username;
    private String bookTitle;
    private String action; // "borrowed" or "returned"
    private Timestamp timestamp;

    // Constructor for database-related fields
    public Transaction(int transactionId, int userId, int bookId, String action, Timestamp timestamp) {
        this.transactionId = transactionId;
        this.userId = userId;
        this.bookId = bookId;
        this.action = action;
        this.timestamp = timestamp;
    }

    // Constructor for displaying in the UI (using String for username and bookTitle)
    public Transaction(String username, String bookTitle, String action, String timestamp) {
        this.username = username;
        this.bookTitle = bookTitle;
        this.action = action;
        this.timestamp = Timestamp.valueOf(timestamp);
    }

    // Getters and Setters
    public int getTransactionId() {
        return transactionId;
    }

    public void setTransactionId(int transactionId) {
        this.transactionId = transactionId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public int getBookId() {
        return bookId;
    }

    public void setBookId(int bookId) {
        this.bookId = bookId;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getBookTitle() {
        return bookTitle;
    }

    public void setBookTitle(String bookTitle) {
        this.bookTitle = bookTitle;
    }

    public String getAction() {
        return action;
    }

    public void setAction(String action) {
        this.action = action;
    }

    public Timestamp getTimestamp() {
        return timestamp;
    }

    public void setTimestamp(Timestamp timestamp) {
        this.timestamp = timestamp;
    }
}
