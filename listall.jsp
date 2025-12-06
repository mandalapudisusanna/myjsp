<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>List Of Books</title>
</head>
<body>
<center>
<h2>List of Books</h2>
<table border="1" cellpadding="10" cellspacing="0">
<tr>
    <th>BookID</th>
    <th>BookName</th>
    <th>Author</th>
</tr>
<%
Connection connection = null;
Statement stmt = null;
ResultSet rs = null;

try {
    // Load JDBC Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Connect to MySQL database
    connection = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/demobase",   // your DB name here
        "root",                                   // username
        "12345"                                   // password
    );

    stmt = connection.createStatement();
    String query = "SELECT book_id, book_name, author FROM books_details";
    rs = stmt.executeQuery(query);

    while (rs.next()) {
        int bookID = rs.getInt("book_id");
        String bookName = rs.getString("book_name");
        String author = rs.getString("author");
%>
<tr>
    <td><%= bookID %></td>
    <td><%= bookName %></td>
    <td><%= author %></td>
</tr>
<%
    }
} catch (Exception e) {
    out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
} finally {
    try {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (connection != null) connection.close();
    } catch (SQLException se) {
        out.println("<p style='color:red;'>Error closing resources: " + se.getMessage() + "</p>");
    }
}
%>
</table>
</center>
</body>
</html>