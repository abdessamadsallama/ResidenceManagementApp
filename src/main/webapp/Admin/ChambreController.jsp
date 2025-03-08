<%@page import="com.components.services.ChambreService"%>
<%@page import="java.util.List"%>
<%@page import="com.components.models.Chambre"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Chambres List</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css?family=Inter:300,400,500,600,700,800" rel="stylesheet" />
    <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
    <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
    <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
    <style>
        table {
            width: 100%;
            border-collapse: collapse;
        }
        table, th, td {
            border: 1px solid black;
        }
        th, td {
            padding: 10px;
            text-align: center;
        }
        button {
            padding: 5px 10px;
            margin: 5px;
            cursor: pointer;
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

<h2>Chambres List</h2>

<!-- Button to Add New Chambre -->
<a href="AddChambre.jsp"><button>Add New Chambre</button></a>

<br><br>

<!-- Table displaying Chambres -->
<table>
    <thead>
        <tr>
            <th>ID</th>
            <th>Equipement</th>
            <th>Status</th>
            <th>Size</th>
            <th>Price</th>
            <th>Actions</th>
        </tr>
    </thead>
    <tbody>
        <% 
            // Assuming ChambreServices.getAllChambres() returns a List<Chambre> 
            List<Chambre> chambres = ChambreService.getChambres(); 
            for (Chambre chambre : chambres) { 
        %>
        <tr>
            <td><%= chambre.getId() %></td>
            <td><%= chambre.getEquipement() %></td>
            <td><%= chambre.getStatus() %></td>
            <td><%= chambre.getSize() %></td>
            <td><%= chambre.getPrice() %></td>
            <td>
                <a href="UpdateChambre.jsp?id=<%= chambre.getId() %>"><button>Update</button></a>
                <a href="/DeleteChambre?id=<%= chambre.getId() %>" 
                   onclick="return confirm('Are you sure you want to delete this chambre?');">
                    <button>Delete</button>
                </a>
            </td>
        </tr>
        <% 
            } 
        %>
    </tbody>
</table>

</body>
</html>
