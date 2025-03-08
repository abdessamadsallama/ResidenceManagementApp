<%-- 
    Document   : AddPaiment
    Created on : Mar 7, 2025, 10:35:09 AM
    Author     : Abdessamad
--%>

<%@page import="com.components.models.Etudiant"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ajouter un Paiement</title>
    <style>
        body {
    font-family: Arial, sans-serif;
    background-color: #f4f4f4;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

h2 {
    text-align: center;
    color: #333;
}

form {
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
    width: 300px;
}

label {
    display: block;
    margin-top: 10px;
    font-weight: bold;
}

input, select {
    width: 100%;
    padding: 8px;
    margin-top: 5px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

button {
    width: 100%;
    padding: 10px;
    background-color: #28a745;
    color: white;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    margin-top: 15px;
}

button:hover {
    background-color: #218838;
}
    </style>
</head>
<body>
    <h2>Ajouter un Paiement</h2>
    <form action="AjouterPaiementServlet" method="post">
        <label for="montant">Montant :</label>
        <input type="number" step="0.01" id="montant" name="montant" required><br>

        <label for="datePaiment">Date de paiement :</label>
        <input type="date" id="datePaiment" name="datePaiment" required><br>

        <label for="status">Statut :</label>
        <select id="status" name="status" required>
            <option value="paid">Payé</option>
            <option value="pending">En attente</option>
            <option value="late">En retard</option>
        </select><br>
        
        <label for="etudiantId">ID de l'étudiant :</label>
        <input type="number" id="etudiantId" name="etudiantId" required><br>
        

        <button type="submit">Ajouter</button>
    </form>
</body>
</html>
