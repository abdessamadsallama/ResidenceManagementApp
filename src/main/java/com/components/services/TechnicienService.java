/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;

import com.components.models.Technicien;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Abdessamad
 */
public class TechnicienService {
    
    public static List<Technicien> getAllTech() throws SQLException{
        List<Technicien> techs = new ArrayList<>();
        
        
        String sql = "select * from Technicien;";
        ResultSet res = DataBaseServices.Selection(sql);
        
        while(res.next()){
            Technicien t = new Technicien();
            t.setEmail(res.getString("email"));
            t.setId(res.getInt("id"));
            t.setSpecialite(res.getString("speciality"));
            t.setUsername(res.getString("username"));
            techs.add(t);
        }
        
        
        
        return techs;
    }
    
    
    public static Technicien getTechById(int id ) throws SQLException{
        Technicien t =null;
        String sql = "select * from Technicien where id = "+id+ ";";
        ResultSet res = DataBaseServices.Selection(sql);
        if(res.next()){
            t = new Technicien();
            t.setEmail(res.getString("email"));
            t.setId(res.getInt("id"));
            t.setSpecialite(res.getString("speciality"));
            t.setUsername(res.getString("username"));
        }
        
        return t;
        
    }
    
    
    public static void insertTech(Technicien t,String password) throws SQLException{
        String sql = "insert into technicien ( username,email,speciality,password) values('"
                +t.getUsername()+"','"+t.getEmail()+"','"+t.getSpecialite()+"',SHA2('"+password+"',256));";
        DataBaseServices.update(sql);
    }
    public static void DeleteTech (Technicien t) throws SQLException{
        String sql = "delete from technicien where id = "+t.getId()+";";
        DataBaseServices.update(sql);
    }
}
