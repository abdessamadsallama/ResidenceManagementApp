<%-- 
    Document   : AddRequeteMaintenance
    Created on : Jan 20, 2025, 5:18:11 PM
    Author     : Abdessamad
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Report a Maintenance Issue</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
    <link href="https://fonts.googleapis.com/css?family=Inter:300,400,500,600,700,800" rel="stylesheet" />
    <link href="assets/css/nucleo-icons.css" rel="stylesheet" />
    <link href="assets/css/nucleo-svg.css" rel="stylesheet" />
    <script src="https://kit.fontawesome.com/42d5adcbca.js" crossorigin="anonymous"></script>
</head>
<body>
    <h2>Report a Maintenance Issue</h2>
    
    <form action="AddRequeteMaintenanceServlet" method="post">
        <label for="chambreId">Room ID:</label>
        <input type="number" id="chambreId" name="chambreId" required>
        <br><br>

        <label for="desc">Issue Description:</label>
        <textarea id="desc" name="desc" rows="4" cols="50" required></textarea>
        <br><br>

        <input type="submit" value="Submit Request">
    </form>
</body>
</html>
