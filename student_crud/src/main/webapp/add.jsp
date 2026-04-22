<%@ page import="java.sql.*" %>
<%@ include file="db.jsp" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Student</title>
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
                if ("POST".equalsIgnoreCase(request.getMethod())) {
                    String name = request.getParameter("name");
                    String ageStr = request.getParameter("age");

                    if (name != null && ageStr != null && conn != null) {
                        try {
                            int age = Integer.parseInt(ageStr);
                            String sql = "INSERT INTO student (name, age) VALUES (?, ?)";
                            PreparedStatement pstmt = conn.prepareStatement(sql);
                            pstmt.setString(1, name);
                            pstmt.setInt(2, age);
                            
                            int rowsInserted = pstmt.executeUpdate();
                            
                            if (rowsInserted > 0) {
                                out.println("<div class='alert alert-success alert-dismissible fade show' role='alert'><i class='bi bi-check-circle-fill me-2'></i>Student <strong>" + name + "</strong> added successfully!<button type='button' class='btn-close' data-bs-dismiss='alert' aria-label='Close'></button></div>");
                            }
                            
                            pstmt.close();
                            conn.close();
                        } catch (Exception e) {
                            out.println("<div class='alert alert-danger'><i class='bi bi-exclamation-triangle-fill me-2'></i>Error: " + e.getMessage() + "</div>");
                        }
                    }
                }
            %>

            <div class="card">
                <div class="card-header bg-success text-white">
                    <h5 class="mb-0"><i class="bi bi-person-plus-fill me-2"></i>Add New Student</h5>
                </div>
                <div class="card-body p-4">
                    <form method="POST" action="add.jsp">
                        <div class="mb-3">
                            <label for="name" class="form-label fw-bold">Full Name</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-person"></i></span>
                                <input type="text" class="form-control" id="name" name="name" placeholder="e.g. John Doe" required>
                            </div>
                        </div>
                        
                        <div class="mb-4">
                            <label for="age" class="form-label fw-bold">Age</label>
                            <div class="input-group">
                                <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                                <input type="number" class="form-control" id="age" name="age" placeholder="e.g. 20" min="1" max="120" required>
                            </div>
                        </div>
                        
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-success"><i class="bi bi-save me-1"></i> Save Student</button>
                            <a href="index.jsp" class="btn btn-outline-secondary"><i class="bi bi-arrow-left me-1"></i> Back to List</a>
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
