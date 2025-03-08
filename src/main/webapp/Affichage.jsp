<%-- 
    Document   : Affichage
    Created on : Jan 3, 2025, 6:00:16 PM
    Author     : Abdessamad
--%>


<%@page import="java.util.ArrayList"%>
<%@page import="login.UserConnection"%>
<%@page import="com.components.services.EtudiantService"%>
<%@page import="com.components.models.Etudiant"%>
<%@page import="java.util.List"%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Affichage JSP</title>
    <style>
        table {
            width: 80%;
            margin: 20px auto;
            border-collapse: collapse;
        }
        th, td {
            padding: 10px;
            text-align: left;
            border: 1px solid #ddd;
        }
        th {
            background-color: #f4f4f4;
        }
        tr:nth-child(even) {
            background-color: #f9f9f9;
        }
    </style>
</head>
<body>
    <h2 style="text-align: center;">Liste des Etudiants Inscrits</h2>
    <%
        List<Etudiant> etudiants = null;
        try {
//            etudiants = EtudiantService.getEtudiants();
                etudiants = new ArrayList<>();
            etudiants.add(UserConnection.getUserByPE("resident1@residencemanagement.com", "resident123"));
        } catch (Exception ex) {
            out.println("<p style='color:red; text-align:center;'>Erreur lors de la récupération des étudiants : " + ex.getMessage() + "</p>");
        }
    %>
    <table>
        <thead>
            <tr>
                <th>Nom</th>
                <th>Prénom</th>
                <th>Email</th>
                
            </tr>
        </thead>
        <tbody>
            <% if (etudiants != null && !etudiants.isEmpty()) { 
                   for (Etudiant e : etudiants) { %>
                <tr>
                    <td><%= e.getNom() %></td>
                    <td><%= e.getPrenom() %></td>
                    <td><%= e.getEmail() %></td>
                </tr>
            <%   }
               } else { %>
                <tr>
                    <td colspan="4" style="text-align: center;">Aucun étudiant inscrit</td>
                </tr>
            <% } %>
        </tbody>
    </table>
        <table title = "by availabilte">
            <tr>
                <td></td>
            </tr>
        </table>
</body>
</html>
