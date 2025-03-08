<%-- 
    Document   : InspectMyChambre
    Created on : Feb 2, 2025, 5:31:11 PM
    Author     : Abdessamad
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%--<%@page contentType="text/html" pageEncoding="UTF-8"%>--%>
<%@page import="com.components.models.Chambre"%>
<%@page import="com.components.models.RequeteMaintenance"%>
<%@page import="com.components.services.ChambreService"%>
<%@page import="com.components.services.RequeteMaintenanceService"%>
<%@page import="com.components.models.Etudiant"%>
<%--<%@page import="jackarta.servlet.http.HttpSession"%>--%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inspect Your Chambre</title>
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
        .container {
            max-width: 800px;
            margin: 0 auto;
            padding: 20px;
            background-color: white;
            border-radius: 5px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }
        h1 {
            text-align: center;
        }
        .chambre-details {
            margin: 20px 0;
        }
        .chambre-details p {
            font-size: 18px;
            margin: 10px 0;
        }
        .maintenance-form {
            margin-top: 30px;
        }
        .maintenance-form textarea {
            width: 100%;
            height: 100px;
            margin-bottom: 15px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        .maintenance-form button {
            padding: 10px 20px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .maintenance-form button:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <nav>
        <ul>
            <li><a href="acceuil.jsp">Retour à la liste des chambres</a></li>
            <li><a href="profile.jsp">Profil</a></li>
            <li><a href="<%= request.getContextPath() %>/Logout">Déconnexion</a></li>
        </ul>
    </nav>
    
    <div class="container">
        <% 
            // Get the current user's session
            Etudiant currentUser = (Etudiant)session.getAttribute("user");
            
            if (currentUser != null) {
                // Fetch the chambre assigned to the current user
                Chambre chambre = currentUser.getChambre();
                
                if (chambre != null) {
        %>
        <h1>Détails de votre Chambre</h1>
        
        <div class="chambre-details">
            <p><strong>Chambre ID:</strong> <%= chambre.getId() %></p>
            <p><strong>Status:</strong> <%= chambre.getStatus() %></p>
            <p><strong>Equipement:</strong> <%= chambre.getEquipement() %></p>
            <p><strong>Size:</strong> <%= chambre.getSize() %> m²</p>
            <p><strong>Price:</strong> <%= chambre.getPrice() %> EUR</p>
        </div>

        <!-- Maintenance Request Form -->
        <div class="maintenance-form">
            <h2>Lancer une demande de maintenance?</h2>
            <form action="submitMaintenanceRequest.jsp" method="post">
                <input type="hidden" name="chambreId" value="<%= chambre.getId() %>">
                <textarea name="description" placeholder="Décrivez le problème de maintenance..." required></textarea>
                <button type="submit">Envoyer la demande</button>
            </form>
        </div>

        <% 
                } else {
                    out.println("<p>Vous n'avez pas de chambre assignée.</p>");
                }
            } else {
                out.println("<p>Vous devez vous connecter pour voir votre chambre.</p>");
            }
        %>
        
    </div>
</body>
</html>
