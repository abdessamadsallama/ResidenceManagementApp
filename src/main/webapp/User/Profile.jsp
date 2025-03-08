<%-- 
    Document   : Profile
    Created on : Jan 21, 2025, 9:59:02 PM
    Author     : Abdessamad
--%>

<%@page import="com.components.services.RequeteMaintenanceService"%>
<%@page import="com.components.models.RequeteMaintenance"%>
<%@page import="java.util.List"%>
<%@page import="com.components.models.Etudiant"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
<head>
    <title>Student Profile</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>

<div class="container mt-4">
    <h2>Student Profile</h2>
    <%
        HttpSession s = request.getSession();
        Etudiant etudiant = (Etudiant) s.getAttribute((String)s.getAttribute("role"));
        %>
    <!-- Student Information Form -->
    <form action="UpdateStudentProfileServlet" method="POST">
        <div class="mb-3">
            <label for="name" class="form-label">Full Name</label>
            <input type="text" class="form-control" id="name" name="name" value="<%= etudiant.getNom() + " " + etudiant.getPrenom() %>" disabled />
        </div>
        <div class="mb-3">
            <label for="userName" class="form-label">Username</label>
            <input type="text" class="form-control" id="userName" name="userName" value="<%= etudiant.getUserName() %>" disabled />
        </div>
        <div class="mb-3">
            <label for="email" class="form-label">Email</label>
            <input type="email" class="form-control" id="email" name="email" value="<%= etudiant.getEmail() %>" />
        </div>
        <div class="mb-3">
            <label for="telephone" class="form-label">Phone Number</label>
            <input type="text" class="form-control" id="telephone" name="telephone" value="<%= etudiant.getTelephone() %>" />
        </div>
        <div class="mb-3">
            <label for="address" class="form-label">Address</label>
            <input type="text" class="form-control" id="address" name="address" value="<%= etudiant.getAdress() %>" />
        </div>
        <button type="submit" class="btn btn-primary">Update Profile</button>
        
    </form>

    <hr />

    <!-- Room Information Section -->
    <h3>Assigned Room</h3>
    <p>
        <strong>Room ID:</strong> <%= (etudiant.getChambre() != null) ? etudiant.getChambre().getId() : "Not Assigned" %><br />
        <strong>Room Equipment:</strong> <%= (etudiant.getChambre() != null) ? etudiant.getChambre().getEquipement() : "Not Assigned" %><br />
        <strong>Room Status:</strong> <%= (etudiant.getChambre() != null) ? etudiant.getChambre().getStatus() : "Not Assigned" %><br />
    </p>

    <hr />

    <!-- Maintenance Requests Section -->
    <h3>Maintenance Requests</h3>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th>
                <th>Description</th>
                <th>Status</th>
                <th>Date Created</th>
            </tr>
        </thead>
        <tbody>
            <% 
                // Retrieve maintenance requests for the student
                List<RequeteMaintenance> requests = RequeteMaintenanceService.getReqByEt(etudiant.getId());
                if (requests != null && !requests.isEmpty()) {
                    for (RequeteMaintenance reqM : requests) {
            %>
            <tr>
                <td><%= reqM.getId() %></td>
                <td><%= reqM.getDesc() %></td>
                <td><%= reqM.getStatus() %></td>
                <td><%= reqM.getDateDeCreation() %></td>
            </tr>
            <% 
                    }
                } else {
            %>
            <tr>
                <td colspan="4">No maintenance requests found.</td>
            </tr>
            <% } %>
        </tbody>
    </table>

</div>

</body>
</html>
