<%-- 
    Document   : Dashboard
    Created on : Jan 18, 2025, 7:24:14 PM
    Author     : Abdessamad
--%>

<%@page import="com.components.models.Paiment"%>
<%@page import="com.components.models.RequeteMaintenance"%>
<%@page import="java.util.List"%>
<%@page import="com.components.services.RequeteMaintenanceService"%>
<%@page import="com.components.services.ChambreService"%>
<%@page import="com.components.models.Admin"%>
<%@page import="com.components.models.Etudiant"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css?family=Inter:300,400,500,600,700,800" rel="stylesheet" />
    <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
    <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
    <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
<!--    <style>
        .card-stat {
            margin-bottom: 20px;
        }
        .card-stat .card-body {
            font-size: 1.5em;
        }
    </style>-->
</head>
<body>
    <!-- Navigation Bar -->
    <div class="container-fluid">
        <div class="row">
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
                        <li class="nav-item">
                            <a class="nav-link active" href="PaymentController.jsp">
                                Paiment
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

            <!-- Main Dashboard Content -->
            <main role="main" class="col-md-9 ms-sm-auto col-lg-10 px-4">
                <div class="d-flex justify-content-between flex-wrap flex-md-nowrap align-items-center pt-3 pb-2 mb-3 border-bottom">
                    <h1>Admin Dashboard</h1>
                </div>

                <!-- Quick Stats Cards -->
                <div class="row">
                    <div class="col-md-3">
                        <div class="card text-white bg-info card-stat">
                            <div class="card-header">Total Rooms</div>
                            <div class="card-body">
                                <h5 class="card-title"><%= ChambreService.getChambres().size() %></h5>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="card text-white bg-warning card-stat">
                            <div class="card-header">Occupied Rooms</div>
                            <div class="card-body">
                                <h5 class="card-title"><%= (ChambreService.getChambres().size() - ChambreService.getAvailableChambres().size()) %></h5>
                            </div>
                        </div>
                    </div>
<!--                    <div class="col-md-3">
                        <div class="card text-white bg-success card-stat">
                            <div class="card-header">Total Residents</div>
                            <div class="card-body">
                                <h5 class="card-title"><!%= ChambreService.getTotalResidents() %!></h5>
                            </div>
                        </div>
                    </div>-->
                    <div class="col-md-3">
                        <div class="card text-white bg-danger card-stat">
                            <div class="card-header">Pending Maintenance</div>
                            <div class="card-body">
                                <h5 class="card-title"><%= RequeteMaintenanceService.getRequetesByStatus("in_progress").size() %></h5>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Maintenance Requests Section -->
                <h3>Pending Maintenance Requests</h3>
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Description</th>
                            <th>Status</th>
                            <th>Technician Assigned</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% 
                            // Fetch pending maintenance requests
                            List<RequeteMaintenance> pendingRequests = RequeteMaintenanceService.getRequetesByStatus("in_progress");
                            for (RequeteMaintenance reqM : pendingRequests) {
                        %>
                        <tr>
                            <td><%= reqM.getId() %></td>
                            <td><%= reqM.getDesc() %></td>
                            <td><%= reqM.getStatus() %></td>
                            <td><%= (reqM.getTech() != null) ? reqM.getTech().getUsername() : "Unassigned" %></td>
                            <td>
                                <a href="AssignTechnicianServlet?id=<%= reqM.getId() %>" class="btn btn-success">Assign Technician</a>
                                <a href="updateMaintenanceRequest.jsp?id=<%= reqM.getId() %>" class="btn btn-primary">Update</a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>

                <!-- Recent Payments Section -->
<!--                <h3>Recent Payments</h3>
                <table class="table table-bordered">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Resident</th>
                            <th>Amount</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <!% 
                            // Fetch recent payments
                            List<Paiment> recentPayments = paymentService.getRecentPayments();
                            for (Paiment payment : recentPayments) {
                        %!>
                        <tr>
                            <td><!%= payment.getId() %></td>
                            <td><!%= payment.getEtudiant().getNom() %!></td>
                            <td><!%= payment.getMontant()%></td>
                            <td><!%= payment.getStatus() %!></td>
                        </tr>
                        <!% } %!>
                    </tbody>
                </table>-->

                <!-- Quick Action Buttons -->
<!--                <h3>Quick Actions</h3>
                <div class="row">
                    <div class="col-md-3">
                        <a href="addRoom.jsp" class="btn btn-primary btn-block">Add New Room</a>
                    </div>
                    <div class="col-md-3">
                        <a href="addResident.jsp" class="btn btn-primary btn-block">Add New Resident</a>
                    </div>
                    <div class="col-md-3">
                        <a href="addMaintenanceRequest.jsp" class="btn btn-primary btn-block">New Maintenance Request</a>
                    </div>-->
                </div>
            </main>
        </div>
    </div>
</body>
</html>

