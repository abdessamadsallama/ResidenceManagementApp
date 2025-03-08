/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.components.controllers.Chambre;

import com.components.models.Chambre;
import com.components.models.Status;
import com.components.services.ChambreService;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import static java.lang.System.out;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Abdessamad
 */
public class UpdateChambreServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet UpdateChambreServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet UpdateChambreServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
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

        try {
            // Call the service method to update the chambre in the database
            ChambreService.updateChambre(updatedChambre);
        } catch (SQLException ex) {
            Logger.getLogger(UpdateChambreServlet.class.getName()).log(Level.SEVERE, null, ex);
        }

    // Redirect or provide feedback to the user
    response.sendRedirect("ChambreController.jsp"); // Redirect to the Chambres list page after update
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
