<%@page import="com.components.services.ChambreService"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.components.models.Chambre"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inspect Chambre</title>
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
        .buy-button {
            display: block;
            width: 100%;
            padding: 15px;
            margin-top: 20px;
            background-color: #4CAF50;
            color: white;
            text-align: center;
            text-decoration: none;
            border-radius: 5px;
            font-size: 18px;
        }
        .buy-button:hover {
            background-color: #45a049;
        }
        .back-button {
            display: block;
            margin-top: 20px;
            text-align: center;
            padding: 10px;
            background-color: #f44336;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            font-size: 16px;
        }
        .back-button:hover {
            background-color: #e53935;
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
            // Retrieve the chambre object from request attributes
            int id = Integer.parseInt(request.getParameter("idChambre"));
            Chambre chambre = ChambreService.getChambreById(id);
            if (chambre != null) {
        %>
        <h1>Détails de la Chambre <%= chambre.getId() %></h1>
        
        <div class="chambre-details">
            <p><strong>Chambre ID:</strong> <%= chambre.getId() %></p>
            <p><strong>Status:</strong> <%= chambre.getStatus() %></p>
            <p><strong>Equipement:</strong> <%= chambre.getEquipement() %></p>
            <p><strong>Size:</strong> <%= chambre.getSize() %> m²</p>
            <p><strong>Price:</strong> <%= chambre.getPrice() %> EUR</p>
        </div>
        
        <a href="buyChambre.jsp?idChambre=<%= chambre.getId() %>" class="buy-button">Acheter / Réserver</a>
        
        <% } else { %>
            <p>Chambre non trouvée.</p>
        <% } %>

        <a href="acceuil.jsp" class="back-button">Retour à la liste des chambres</a>
    </div>
</body>
</html>
