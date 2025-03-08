<%@page import="com.components.models.Status"%>
<%@page import="com.components.models.Chambre"%>
<%@page import="com.components.services.ChambreService"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Update Chambre Action</title>
</head>
<body>

<% 
    // Retrieve updated data from the form
    int id = Integer.parseInt(request.getParameter("id"));
    String equipement = request.getParameter("equipement");
    
    // Get the stat enum value from the request and convert it to the Status enum
    String statStr = request.getParameter("stat");
    Status stat = Status.valueOf(statStr);  // Correctly convert the String to the Status enum
    
    double size = Double.parseDouble(request.getParameter("size"));
    double price = Double.parseDouble(request.getParameter("price"));

    // Create a Chambre object with updated details
    Chambre updatedChambre = new Chambre();
    updatedChambre.setId(id);  // Correct setter for ID
    updatedChambre.setEquipement(equipement);
    updatedChambre.setStatus(stat);  // Correct setter for Status enum
    updatedChambre.setSize(size);
    updatedChambre.setPrice(price);

    // Call the service method to update the chambre in the database
    ChambreService.updateChambre(updatedChambre);

    // Redirect or provide feedback to the user
    out.println("Chambre updated successfully!");
    response.sendRedirect("ChambreController.jsp"); // Redirect to the Chambres list page after update
%>

</body>
</html>
