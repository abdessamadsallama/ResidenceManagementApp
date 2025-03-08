/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;

import com.components.models.Chambre;
import com.components.models.Status;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;


/**
 *
 * @author Abdessamad
 */
public class ChambreService {
    
    public static List<Chambre> getChambres() throws SQLException{
        List<Chambre> chambres = new ArrayList<>();
        ResultSet res = DataBaseServices.Selection("select * from chambre;");
        while(res.next()){
            Chambre chambre = new Chambre();
            chambre.setEquipement(res.getString("equipment"));
            chambre.setId(res.getInt("idChambre"));
            chambre.setPrice(res.getFloat("price"));
            chambre.setSize(res.getFloat("size"));
            chambre.setStatus(Status.valueOf(res.getString("status")));
            chambres.add(chambre);
        }
        
        
        
        return chambres;
    }
//    int idChambre;
//    String equipement ;
//    Status stat;
//    double size;
//    double price ;
    public static List<Chambre> getAvailableChambres() throws SQLException{
        List<Chambre> chambres = new ArrayList<>();
        ResultSet res = DataBaseServices.Selection("select * from chambre where status = 'available';");
        while(res.next()){
            Chambre chambre = new Chambre();
            chambre.setEquipement(res.getString("equipment"));
            chambre.setId(res.getInt("idChambre"));
            chambre.setPrice(res.getFloat("price"));
            chambre.setSize(res.getFloat("size"));
            chambre.setStatus(Status.valueOf(res.getString("status")));
            chambres.add(chambre);
        }
        return chambres;
    }
    public static List<Chambre> getChambresunderMaintenance() throws SQLException{
        List<Chambre> chambres = new ArrayList<>();
        ResultSet res = DataBaseServices.Selection("select * from chambre where status = 'maintenance';");
        while(res.next()){
            Chambre chambre = new Chambre();
            chambre.setEquipement(res.getString("equipment"));
            chambre.setId(res.getInt("idChambre"));
            chambre.setPrice(res.getFloat("price"));
            chambre.setSize(res.getFloat("size"));
            chambre.setStatus(Status.valueOf(res.getString("status")));
            chambres.add(chambre);
        }
        return chambres;
    }
    public static void addChambre(Chambre chambre) throws SQLException{
        
        String sql = "insert into chambre(size,equipment,status,price) values (";
        sql += chambre.getSize() +","+"'"+chambre.getEquipement()+"'"+","+"'"+chambre.getStatus()+"'"+","+chambre.getPrice()+");";
        DataBaseServices.update(sql);
    }
    
    public static  void updateChambre(Chambre chambre ) throws SQLException{
        
        String sql = "UPDATE Chambre " +
             "SET size = " + chambre.getSize() +
             ", equipment = '" + chambre.getEquipement() + "'" +
             ", status = '" + chambre.getStatus() + "'" +
             ", price = " + chambre.getPrice() +
             " WHERE idChambre = " + chambre.getId() + ";";
        DataBaseServices.update(sql);
        
    }
    public static Chambre getChambreById(int id ) throws SQLException{
        String sql = "select * from chambre where idChambre = "+id+";";
        
        ResultSet res = DataBaseServices.Selection(sql);
        Chambre chambre = null;

        if (res.isBeforeFirst()) { 
            res.next(); 
            chambre = new Chambre(); 
            chambre.setEquipement(res.getString("equipment"));
            chambre.setId(res.getInt("idChambre"));
            chambre.setPrice(res.getFloat("price"));
            chambre.setSize(res.getFloat("size"));
            chambre.setStatus(Status.valueOf(res.getString("status")));
        } else {
            System.out.println("No data found for the given query.");
        }

        return chambre;

        
         
    } 
    public static void deleteChambre(int id) throws SQLException{
       String sql = "Delete from chambre where id = "+id+";";
       DataBaseServices.update(sql);
    }
    public static int getTotalRooms(){
        int res = 0;
        
        
        return res;
    }
    
    
    
}
