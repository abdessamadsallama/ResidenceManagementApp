<%-- 
    Document   : AddChambre
    Created on : Jan 20, 2025, 4:38:01 PM
    Author     : Abdessamad
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%--<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>--%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Chambre</title>
</head>
<body>
    <h2>Add a New Room</h2>
    
    <form action="AddChambreServlet" method="post">
        <label for="equipement">Equipment:</label>
        <input type="text" id="equipement" name="equipement" required>
        <br><br>

        <label for="status">Status:</label>
        <select id="status" name="status" required>
            <option value="available">Available</option>
            <option value="occupied">Occupied</option>
            <option value="maintenance">Maintenance</option>
        </select>
        <br><br>

        <label for="size">Size (m²):</label>
        <input type="number" id="size" name="size" step="0.1" required>
        <br><br>

        <label for="price">Price (€):</label>
        <input type="number" id="price" name="price" step="0.01" required>
        <br><br>

        <input type="submit" value="Add Room">
    </form>
</body>
</html>
