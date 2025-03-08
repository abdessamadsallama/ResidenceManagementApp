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
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Abdessamad
 */
@WebServlet(name = "AddChambre", urlPatterns = {"/AddChambre"})
public class AddChambreServlet extends HttpServlet {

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
            throws ServletException, IOException, SQLException {
        response.setContentType("text/html;charset=UTF-8");
        HttpSession s = request.getSession();
        Chambre c = (Chambre)s.getAttribute("chambre");
        ChambreService.addChambre(c);
        
        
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
//        processRequest(request, response);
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
//        processRequest(request, response);
        String equipement = request.getParameter("equipement");
        String statusStr = request.getParameter("status");
        double size = Double.parseDouble(request.getParameter("size"));
        double price = Double.parseDouble(request.getParameter("price"));

        // Convert status string to enum
        Status status = Status.valueOf(statusStr);
//        String equipement, Status stat, double size, double price
        Chambre c = new Chambre(equipement,status,size,price);
        HttpSession s = request.getSession();
        s.setAttribute("chambre", c);
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(AddChambreServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        response.sendRedirect("ChambreController.jsp"); 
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
