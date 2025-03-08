/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;


import com.components.models.RequeteMaintenance;
import com.components.models.Technicien;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Abdessamad
 */
public class RequeteMaintenanceService {

/**
 *
 * @author Abdessamad
 */

    
    // Get all maintenance requests
    public static List<RequeteMaintenance> getRequetes() throws SQLException {
        List<RequeteMaintenance> requetes = new ArrayList<>();
        ResultSet res = DataBaseServices.Selection("SELECT * FROM maintenance_requests;");
        
        while (res.next()) {
            RequeteMaintenance requete = new RequeteMaintenance();
            requete.setId(res.getInt("request_id"));
            requete.setDesc(res.getString("issue_description"));
            requete.setStatus(res.getString("status"));
            requete.setDateDeCreation(res.getTimestamp("created_at"));
            
            // Fetch the technician
            Technicien tech = new Technicien();
            tech.setId(res.getInt("idTechnicien"));
            requete.setTech(tech);
            
            requetes.add(requete);
        }
        return requetes;
    }

    // Get maintenance requests by status
    public static List<RequeteMaintenance> getRequetesByStatus(String status) throws SQLException {
        List<RequeteMaintenance> requetes = new ArrayList<>();
        String sql = "SELECT * FROM maintenance_requests WHERE status = '" + status + "';";
        ResultSet res = DataBaseServices.Selection(sql);
        
        while (res.next()) {
            RequeteMaintenance requete = new RequeteMaintenance();
            requete.setId(res.getInt("request_id"));
            requete.setDesc(res.getString("issue_description"));
            requete.setStatus(res.getString("status"));
            requete.setDateDeCreation(res.getTimestamp("created_at"));

            Technicien tech = TechnicienService.getTechById(res.getInt("idTechnicien"));
            requete.setTech(tech);

            requetes.add(requete);
        }
        return requetes;
    }

    // Add a new maintenance request
    public static void addRequete(RequeteMaintenance requete) throws SQLException {
        String sql = "INSERT INTO maintenance_requests (issue_description, status, idTechnicien, created_at) VALUES ("
                + "'" + requete.getDesc() + "',"
                + "'" + requete.getStatus() + "',"
                + requete.getTech().getId() + ","
                + "'" + new Timestamp(requete.getDateDeCreation().getTime()) + "');";
        
        DataBaseServices.update(sql);
    }

    // Update a maintenance request
    public static void updateRequete(RequeteMaintenance requete) throws SQLException {
        String sql = "UPDATE maintenance_requests SET "
                + "issue_description = '" + requete.getDesc() + "', "
                + "status = '" + requete.getStatus() + "', "
                + "idTechnicien = " + requete.getTech().getId() + " "
                + "WHERE request_id = " + requete.getId() + ";";
        
        DataBaseServices.update(sql);
    }

    // Get a maintenance request by ID
    public static RequeteMaintenance getRequeteById(int id) throws SQLException {
        String sql = "SELECT * FROM maintenance_requests WHERE request_id = " + id + ";";
        ResultSet res = DataBaseServices.Selection(sql);
        
        if (res.isBeforeFirst()) { 
            res.next(); 
            RequeteMaintenance requete = new RequeteMaintenance();
            requete.setId(res.getInt("request_id"));
            requete.setDesc(res.getString("issue_description"));
            requete.setStatus(res.getString("status"));
            requete.setDateDeCreation(res.getTimestamp("created_at"));

            Technicien tech = new Technicien();
            tech.setId(res.getInt("idTechnicien"));
            requete.setTech(tech);

            return requete;
        } else {
            System.out.println("No data found for the given query.");
            return null;
        }
    }

    // Delete a maintenance request
    public static void deleteRequete(int id) throws SQLException {
        String sql = "DELETE FROM maintenance_requests WHERE request_id = " + id + ";";
        DataBaseServices.update(sql);
    }
    public static List<RequeteMaintenance> getReqByEt(int id) throws SQLException{
        List<RequeteMaintenance> requetes = new ArrayList<>();
        ResultSet res = DataBaseServices.Selection("SELECT * FROM maintenance_requests where idEtudiant = "+id+";");
        
        while (res.next()) {
            RequeteMaintenance requete = new RequeteMaintenance();
            requete.setId(res.getInt("request_id"));
            requete.setDesc(res.getString("issue_description"));
            requete.setStatus(res.getString("status"));
            requete.setDateDeCreation(res.getTimestamp("created_at"));
            
            // Fetch the technician
            Technicien tech = new Technicien();
            tech.setId(res.getInt("idTechnicien"));
            requete.setTech(tech);
            
            requetes.add(requete);
        }
        return requetes;
    }
}

    
    
