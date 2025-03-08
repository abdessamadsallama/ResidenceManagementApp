<%-- 
    Document   : EtudiantController
    Created on : Jan 21, 2025, 9:14:39 PM
    Author     : Abdessamad
--%>

<%@page import="java.util.List"%>
<%@page import="com.components.services.EtudiantService"%>
<%@page import="com.components.models.Etudiant"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>List of Etudiants</title>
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
    <h2>List of Etudiants</h2>
    <table class="table table-bordered">
        <thead>
            <tr>
                <th>ID</th>
                <th>Nom</th>
                <th>Prenom</th>
                <th>User Name</th>
                <th>Email</th>
                <th>Telephone</th>
                <th>Adresse</th>
<!--                <th>Chambre</th>-->
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <% 
                List<Etudiant> etudiants = EtudiantService.getEtudiants();
                for (Etudiant etudiant : etudiants) {
            %>
            <tr>
                <td><%= etudiant.getId() %></td>
                <td><%= etudiant.getNom() %></td>
                <td><%= etudiant.getPrenom() %></td>
                <td><%= etudiant.getUserName() %></td>
                <td><%= etudiant.getEmail() %></td>
                <td><%= etudiant.getTelephone() %></td>
                <td><%= etudiant.getAdress() %></td>
<!--                <td><!%= etudiant.getChambre().getId() %!></td>-->
                <td>
<!--                    <a href="updateEtudiant.jsp?id=<!%= etudiant.getId() %!>" class="btn btn-primary">Update</a>-->
                    <button onclick="showDeleteModal('<%= etudiant.getId() %>')" class="btn btn-danger">Delete</button>
                </td>
            </tr>
            <% } %>
        </tbody>
    </table>
</div>

<!-- DELETE MODAL -->
<div id="deleteModal" class="modal fade" tabindex="-1" role="dialog">
    <div class="modal-dialog" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Confirm Deletion</h5>
                <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                    <span aria-hidden="true">&times;</span>
                </button>
            </div>
            <div class="modal-body">
                <p>Are you sure you want to delete this etudiant?</p>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                <a id="confirmDeleteBtn" class="btn btn-danger">Delete</a>
            </div>
        </div>
    </div>
</div>

<script>
    function showDeleteModal(id) {
        document.getElementById('confirmDeleteBtn').href = 'DeleteEtudiantServlet?id=' + id;
        $('#deleteModal').modal('show'); // Show the modal
    }
</script>

</body>
</html>
