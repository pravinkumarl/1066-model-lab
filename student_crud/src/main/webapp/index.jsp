<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Management System</title>
    <!-- Bootstrap CSS for professional styling -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
    <style>
        body { background-color: #f8f9fa; }
        .card { box-shadow: 0 4px 6px rgba(0,0,0,0.1); border: none; }
        .table-hover tbody tr:hover { background-color: #f1f3f5; }
    </style>
</head>
<body>

<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-10">
            <div class="card">
                <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                    <h4 class="mb-0"><i class="bi bi-people-fill me-2"></i>Student Records</h4>
                    <a href="add.jsp" class="btn btn-light btn-sm fw-bold text-primary">
                        <i class="bi bi-plus-circle me-1"></i> Add New Student
                    </a>
                </div>
                <div class="card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover table-striped mb-0">
                            <thead class="table-light">
                                <tr>
                                    <th class="ps-4">ID</th>
                                    <th>Name</th>
                                    <th>Age</th>
                                    <th class="text-center">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                            <%
                                if (conn != null) {
                                    try {
                                        String sql = "SELECT * FROM student";
                                        PreparedStatement pstmt = conn.prepareStatement(sql);
                                        ResultSet rs = pstmt.executeQuery();
                                        
                                        boolean hasRecords = false;
                                        while (rs.next()) {
                                            hasRecords = true;
                                            int id = rs.getInt("id");
                                            String name = rs.getString("name");
                                            int age = rs.getInt("age");
                            %>
                                            <tr>
                                                <td class="ps-4 fw-bold"><%= id %></td>
                                                <td><%= name %></td>
                                                <td><span class="badge bg-secondary"><%= age %> years</span></td>
                                                <td class="text-center">
                                                    <a href="edit.jsp?id=<%= id %>" class="btn btn-sm btn-outline-warning me-2">
                                                        <i class="bi bi-pencil-square"></i> Edit
                                                    </a>
                                                    <a href="delete.jsp?id=<%= id %>" class="btn btn-sm btn-outline-danger" onclick="return confirm('Are you sure you want to delete <%= name %>?');">
                                                        <i class="bi bi-trash"></i> Delete
                                                    </a>
                                                </td>
                                            </tr>
                            <%
                                        }
                                        if (!hasRecords) {
                                            out.println("<tr><td colspan='4' class='text-center py-4 text-muted'>No students found. Add one!</td></tr>");
                                        }
                                        
                                        rs.close();
                                        pstmt.close();
                                        conn.close();
                                        
                                    } catch (Exception e) {
                                        out.println("<tr><td colspan='4' class='text-center text-danger'>Error: " + e.getMessage() + "</td></tr>");
                                    }
                                }
                            %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
