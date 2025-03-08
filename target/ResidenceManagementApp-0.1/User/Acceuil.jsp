<%-- 
    Document   : Acceuil
    Created on : Feb 2, 2025, 2:19:05 PM
    Author     : Abdessamad
--%>

<%@page import="com.components.services.ChambreService"%>
<%@page import="java.util.List"%>
<%@page import="com.components.models.Chambre"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Accueil</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-color: #f4f4f4;
        }
        nav {
            background-color: #333;
            padding: 10px;
        }
        nav ul {
            list-style: none;
            margin: 0;
            padding: 0;
            display: flex;
        }
        nav ul li {
            margin-right: 20px;
        }
        nav ul li a {
            color: white;
            text-decoration: none;
        }
        h1 {
            text-align: center;
            margin-top: 20px;
        }
        .chambres-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 20px;
        }
        .chambre {
            background-color: white;
            padding: 15px;
            margin: 10px;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            text-align: center;
            width: 200px;
        }
    </style>
</head>
<body>
    <nav>
        <ul>
            <li><a href="InspectMyChambre.jsp">Votre Chambre</a></li>
            <li><a href="Profile.jsp">Profil</a></li>
            <li><a href="<%= request.getContextPath() %>/Logout">Déconnexion</a></li>

        </ul>
    </nav>
    
    <h1>Liste des Chambres</h1>
    <div class="chambres-container">
        
        <% List<Chambre> chambres = ChambreService.getAvailableChambres(); %>
        <% if (chambres != null) { %>
            <% for (Chambre chambre : chambres) { %>
                <div class="chambre">
                    <a href="InspectChambre.jsp?idChambre=<%= chambre.getId() %>">
                        <h2>Chambre <%= chambre.getId() %></h2>
                        <p>Status: <%= chambre.getStatus() %></p>
                    </a>
                </div>
            <% } %>
        <% } else { %>
            <p>Aucune chambre disponible.</p>
        <% } %>
    </div>
</body>
</html>
