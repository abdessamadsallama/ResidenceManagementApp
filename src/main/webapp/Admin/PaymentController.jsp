<%@page import="com.components.services.PaimentService"%>
<%@page import="com.components.models.Paiment"%>
<%@page import="com.components.services.ChambreService"%>
<%@page import="java.util.List"%>
<%@page import="com.components.models.Chambre"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Payment List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css?family=Inter:300,400,500,600,700,800" rel="stylesheet" />
    <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
    <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
    <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
    <style>
table {
    width: 80%;
    border-collapse: collapse;
    margin: 20px auto;
    background: white;
    box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
    border-radius: 8px;
    overflow: hidden;
}

th, td {
    padding: 10px;
    text-align: center;
    border-bottom: 1px solid #ddd;
}

th {
    background-color: #28a745;
    color: white;
}

tr:hover {
    background-color: #f1f1f1;
}

a button {
    display: block;
    margin: 20px auto;
    text-align: center;
}

    </style>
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

<h2>Payment List</h2>

<!-- Button to Add New Chambre -->
<a href="AddPaiment.jsp"><button>Add New paiment</button></a>

<br><br>

<!-- Table displaying Chambres -->
<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Montant</th>
            <th>Status</th>
            <th>date de paiment</th>
            <th>etudiant id</th>
            
        </tr>
    </thead>
    <tbody>
        <% 
            // Assuming ChambreServices.getAllChambres() returns a List<Chambre> 
            List<Paiment> ps = PaimentService.getAllPaiments();
            for (Paiment p : ps) { 
        %>
        <tr>
            <td><%= p.getId() %></td>
            <td><%= p.getMontant() %></td>
            <td><%= p.getStatus() %></td>
            <td><%= p.getDatePaiment() %></td>
            <td><%= p.getEtudiant().getId() %></td>
        </tr>
        <% 
            } 
        %>
    </tbody>
</table>

</body>
</html>
