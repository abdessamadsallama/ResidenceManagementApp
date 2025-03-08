/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;

import com.components.models.Paiment;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Abdessamad
 */
public class PaimentService {
    public static List<Paiment> getAllPaiments() throws SQLException{
        List<Paiment> paiments = new ArrayList<>();
        String sql = "select * from payments;";
        ResultSet res = DataBaseServices.Selection(sql);
        while(res.next()){
            Paiment p = new Paiment();
            p.setId(res.getInt("payment_id"));
            p.setEtudiant(EtudiantService.getEtudiantById(res.getInt("resident_id")));
            p.setMontant(res.getDouble("amount"));
            p.setStatus(res.getString("status"));
            p.setDatePaiment(res.getDate("payment_date"));
            paiments.add(p);
        }

        return paiments;
    }
    public static List<Paiment> getEtudiantPaiments(int id) throws SQLException{
        List<Paiment> paiments = new ArrayList<>();
        
        String sql = "select * from payments where resident_id = " +id+";";
        ResultSet res = DataBaseServices.Selection(sql);
        while(res.next()){
            Paiment p = new Paiment();
            p.setId(res.getInt("payment_id"));
            p.setEtudiant(EtudiantService.getEtudiantById(res.getInt("resident_id")));
            p.setMontant(res.getDouble("amount"));
            p.setStatus(res.getString("status"));
            p.setDatePaiment(res.getDate("payment_date"));
            paiments.add(p);
        }
        
        
        return paiments;
    }
    
    public static void addPaiment(Paiment p) throws SQLException{
        String  sql = null;
        if("paid".equals(p.getStatus())){
            sql = "insert into payments (resident_id,amount,status,payment_date) values (";
            sql += p.getEtudiant().getId()+","+p.getMontant()+",'"+p.getStatus()+",'"+p.getDatePaiment()+");"; 
            DataBaseServices.update(sql);
        }else{
            sql = "insert into payments (resident_id,amount,status) values (";
            sql += p.getEtudiant().getId()+","+p.getMontant()+",'"+p.getStatus()+"');"; 
            DataBaseServices.update(sql);
        }
        
    }
    public static void deletePaiment(Paiment p) throws SQLException{
        String sql = "delete from payments where payments_id="+p.getId()+";";
        DataBaseServices.update(sql);
    }
    public static Paiment getPaimentById(int id) throws SQLException{
        Paiment p = null;
        String sql = "select * from payments where Payment_id = " +id+";";
        ResultSet res = DataBaseServices.Selection(sql);
        if(res.next()){
            p = new Paiment();
            p.setId(res.getInt("payment_id"));
            p.setEtudiant(EtudiantService.getEtudiantById(res.getInt("resident_id")));
            p.setMontant(res.getDouble("amount"));
            p.setStatus(res.getString("status"));
            p.setDatePaiment(res.getDate("payment_date")); 
        }
        return p;
    }
    public static void updatePaiment(Paiment p) throws SQLException{
        String sql = "update payments set status='"+p.getStatus()+"' where payment_id = "+p.getId()+";";
        DataBaseServices.update(sql);
    }
}
