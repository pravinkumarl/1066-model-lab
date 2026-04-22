<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<%
    
    String studentId = request.getParameter("id");

    if (studentId != null && conn != null) {
        try {
            int id = Integer.parseInt(studentId);

            // 2. SQL DELETE statement
            String sql = "DELETE FROM student WHERE id = ?";
            
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, id);
            
            pstmt.executeUpdate();
            
            pstmt.close();
            conn.close();

        } catch (Exception e) {
            // If there's an error, print it (usually this would just be logged)
            out.println("<p style='color:red;'>Error deleting student: " + e.getMessage() + "</p>");
        }
    }

    // 4. Redirect back to the student list page
    response.sendRedirect("index.jsp");
%>
