<%-- 
    Document   : maintenanceRequestsList
    Created on : Jan 21, 2025, 9:34:50 PM
    Author     : Abdessamad
--%>

<%@page import="com.components.services.TechnicienService"%>
<%@page import="com.components.models.Technicien"%>
<%@page import="java.util.List"%>
<%@page import="com.components.services.RequeteMaintenanceService"%>
<%@page import="com.components.models.RequeteMaintenance"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<html>
<head>
    <title>List of Maintenance Requests</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css?family=Inter:300,400,500,600,700,800" rel="stylesheet" />
    <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
    <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
    <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</head>
<body>
    
            <nav class="col-md-3 col-lg-2 d-md-block bg-light sidebar">
                <div class="sidebar-sticky">
                    <ul class="nav flex-column">
                        <li class="nav-item">
                            <a class="nav-link active" href="Dashboard.jsp">
                                Dashboard
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="ChambreController.jsp">
                                Manage Rooms
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="EtudiantController.jsp">
                                Manage Residents
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="maintenanceRequestsList.jsp">
                                Maintenance Requests
                            </a>
                        </li>
<!--                        <li class="nav-item">
                            <a class="nav-link" href="paymentsList.jsp">
                                Payments
                            </a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="statistics.jsp">
                                Statistics
                            </a>
                        </li>-->
                        <li class="nav-item">
                            <a class="nav-link" href="logout.jsp">
                                Logout
                            </a>
                        </li>
                    </ul>
                </div>
            </nav>

<div class="container mt-4">
    <h2>List of Maintenance Requests</h2>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th>
                <th>Description</th>
                <th>Status</th>
                <th>Technician</th>
                <th>Date Created</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <% 
                // Retrieve the list of maintenance requests from the service
                List<RequeteMaintenance> maintenanceRequests = RequeteMaintenanceService.getRequetes();
                for (RequeteMaintenance reqM : maintenanceRequests) {
                    // Get the list of technicians to populate the dropdown
                    List<Technicien> technicians = TechnicienService.getAllTech();
            %>
            <tr>
                <td><%= reqM.getId() %></td>
                <td><%= reqM.getDesc() %></td>
                <td><%= reqM.getStatus() %></td>
                <td><%= (reqM.getTech() != null) ? reqM.getTech().getUsername() + " "  : "No Technician Assigned" %></td>
                <td><%= reqM.getDateDeCreation() %></td>
                <td>
                    <form action="AssignTechnicianServlet" method="POST">
                        <input type="hidden" name="reqId" value="<%= reqM.getId() %>" />
                        <select name="techId" class="form-select">
                            <option value="">Select Technician</option>
                            <% for (Technicien tech : technicians) { %>
                                <option value="<%= tech.getId() %>">
                                    <%= tech.getUsername() + " " +"Speciality" +tech.getSpecialite() %>
                                </option>
                            <% } %>
                        </select>
                        <button type="submit" class="btn btn-success mt-2">Assign Technician</button>
                    </form>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

</body>
</html>
