<%@page import="com.components.services.ChambreService"%>
<%@page import="com.components.models.Chambre"%>
<%@page import="com.components.models.Status"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Update Chambre</title>
    <style>
        form {
            width: 50%;
            margin: 20px auto;
            padding: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }
        label {
            display: block;
            margin: 5px 0;
        }
        input[type="text"], input[type="number"], select, input[type="submit"] {
            width: 100%;
            padding: 10px;
            margin: 5px 0;
            border-radius: 5px;
            border: 1px solid #ccc;
        }
        input[type="submit"] {
            background-color: #4CAF50;
            color: white;
            cursor: pointer;
        }
        input[type="submit"]:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>

<h2>Update Chambre</h2>

<% 
    // Retrieve the ID from the request
    String idStr = request.getParameter("id");
    int id = Integer.parseInt(idStr);
    
    // Fetch the Chambre object using the ID
    Chambre chambre = ChambreService.getChambreById(id);
%>

<!-- Form to update Chambre -->
<form action="updateChambreAction.jsp" method="post">
    <input type="hidden" name="id" value="<%= chambre.getId() %>" />
    
    <label for="equipement">Equipement:</label>
    <input type="text" id="equipement" name="equipement" value="<%= chambre.getEquipement() %>" required />
    
    <label for="stat">Status:</label>
    <select id="stat" name="stat" required>
        <option value="available" <%= chambre.getStatus() == Status.available ? "selected" : "" %>>available</option>
        <option value="occupied" <%= chambre.getStatus() == Status.occupied ? "selected" : "" %>>occupied</option>
        <option value="maintenance" <%= chambre.getStatus() == Status.maintenance ? "selected" : "" %>>maintenance</option>
    </select>
    
    <label for="size">Size:</label>
    <input type="number" id="size" name="size" value="<%= chambre.getSize() %>" required />
    
    <label for="price">Price:</label>
    <input type="number" id="price" name="price" value="<%= chambre.getPrice() %>" required />
    
    <input type="submit" value="Update Chambre" />
</form>

</body>
</html>
