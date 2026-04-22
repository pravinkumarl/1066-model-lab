<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Student</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .card { box-shadow: 0 4px 6px rgba(0,0,0,0.1); border: none; }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-6">
            
            <%
                String studentId = request.getParameter("id");
                
                // Process the form submission (Update)
                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    String newName = request.getParameter("name");
                    String newAgeStr = request.getParameter("age");

                    if (studentId != null && newName != null && newAgeStr != null && conn != null) {
                        try {
                            int id = Integer.parseInt(studentId);
                            int age = Integer.parseInt(newAgeStr);

                            String updateSql = "UPDATE student SET name = ?, age = ? WHERE id = ?";
                            PreparedStatement updateStmt = conn.prepareStatement(updateSql);
                            updateStmt.setString(1, newName);
                            updateStmt.setInt(2, age);
                            updateStmt.setInt(3, id);
                            
                            int rowsUpdated = updateStmt.executeUpdate();
                            
                            if (rowsUpdated > 0) {
                                out.println("<div class='alert alert-success'><i class='bi bi-check-circle-fill me-2'></i>Student updated successfully! Redirecting...</div>");
                                response.setHeader("Refresh", "2; URL=index.jsp");
                            }
                            
                            updateStmt.close();
                        } catch (Exception e) {
                            out.println("<div class='alert alert-danger'><i class='bi bi-exclamation-triangle-fill me-2'></i>Error: " + e.getMessage() + "</div>");
                        }
                    }
                }

                // Fetch current details to prepopulate the form
                String currentName = "";
                String currentAge = "";

                if (studentId != null && conn != null) {
                    try {
                        String sql = "SELECT * FROM student WHERE id = ?";
                        PreparedStatement pstmt = conn.prepareStatement(sql);
                        pstmt.setInt(1, Integer.parseInt(studentId));
                        ResultSet rs = pstmt.executeQuery();
                        
                        if (rs.next()) {
                            currentName = rs.getString("name");
                            currentAge = String.valueOf(rs.getInt("age"));
                        }
                        rs.close();
                        pstmt.close();
                    } catch (Exception e) {
                        // Ignore for simplicity, error shown on submit if any
                    }
                }
            %>

            <div class="card">
                <div class="card-header bg-warning text-dark">
                    <h5 class="mb-0"><i class="bi bi-pencil-square me-2"></i>Edit Student Details</h5>
                </div>
                <div class="card-body p-4">
                    <form method="POST" action="edit.jsp">
                        <!-- Hidden field for ID -->
                        <input type="hidden" name="id" value="<%= studentId %>">
                        
                        <div class="mb-3">
                            <label for="name" class="form-label fw-bold">Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-person"></i></span>
                                <input type="text" class="form-control" id="name" name="name" value="<%= currentName %>" required>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <label for="age" class="form-label fw-bold">Age</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                                <input type="number" class="form-control" id="age" name="age" value="<%= currentAge %>" min="1" max="120" required>
                            </div>
                        </div>
                        
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-warning"><i class="bi bi-arrow-clockwise me-1"></i> Update Student</button>
                            <a href="index.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i> Cancel</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
