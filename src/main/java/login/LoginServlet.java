/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package login;

import com.components.models.Admin;
import com.components.models.Etudiant;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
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
public class LoginServlet extends HttpServlet {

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

    PrintWriter out = response.getWriter();
    
    // Retrieve email & password
    String email = request.getParameter("email"); // Hardcoded for testing
    String pass = request.getParameter("password");

    System.out.println("Email: " + email);
    System.out.println("Password: " + pass);

    // Retrieve user/admin
    Etudiant e = UserConnection.getUserByPE(email, pass);
    System.out.println("Etudiant retrieved: " + (e != null ? e.getEmail() : "null"));

    Admin a = UserConnection.getAdminByPe(email, pass);
    System.out.println("Admin retrieved: " + (a != null ? a.getEmail() : "null"));

    

    if (e != null) {
        HttpSession s = request.getSession();
        s.setAttribute("role", "user");
        s.setAttribute("user", e);
//        request.getRequestDispatcher("User/Acceuil.jsp").forward(request, response);
        response.sendRedirect("User/Acceuil.jsp");
    } else if (a != null) {
        HttpSession s = request.getSession();
        s.setAttribute("role", "Admin");
        s.setAttribute("Admin", a);
//        request.getRequestDispatcher("Admin/Dashboard.jsp").forward(request, response);
        response.sendRedirect("Admin/Dashboard.jsp");
    } else {
        request.setAttribute("errorMessage", "invalid user credentials ");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
//        response.sendRedirect("login.jsp"); // Redirect to login page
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
        try {
            processRequest(request, response);
        } catch (SQLException ex) {
            Logger.getLogger(LoginServlet.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        
        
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
