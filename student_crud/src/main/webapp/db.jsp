<%@ page import="java.sql.*" %>
<%
   
    
    
    String dbUrl = "jdbc:mysql://localhost:3306/testdb";
    String dbUser = "root";
    String dbPassword = "Akshu@123"; 

    Connection conn = null;

    try {
        
        Class.forName("com.mysql.cj.jdbc.Driver");
        
        
        conn = DriverManager.getConnection(dbUrl, dbUser, dbPassword);
        
        // If successful, 'conn' will be available to any JSP that includes this file
    } catch (Exception e) {
        out.println("<p style='color:red;'>Database Connection Error: " + e.getMessage() + "</p>");
    }
%>
