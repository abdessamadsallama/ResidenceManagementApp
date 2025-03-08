/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;

import com.components.models.Chambre;
import com.components.models.Etudiant;
import com.components.models.Status;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 *
 * @author Abdessamad
 */

public class EtudiantService {
    public static void Update(Etudiant e){
        String sql = "update Etudiant "
                + "set username =  "+e.getUserName()+","
                +"set email"+e.getEmail()+","
                + "set phone ="+e.getTelephone()+"where id = "+e.getId()+";";
    }
    public static void deleteEtudiant(int id) throws SQLException{
        String sql = "DELETE FROM Etudiant WHERE id = " + id;
        DataBaseServices.update(sql);
    }
    public static List<Etudiant> getEtudiants() {
        List<Etudiant> etudiants = new ArrayList<>();
        String query = "SELECT * FROM Etudiant;";
        try  {ResultSet res = DataBaseServices.Selection(query);
            if (!res.isBeforeFirst()) {
    System.out.println("No data in ResultSet.");
}

            
            while (res.next()) { // Move cursor to the next row
                Etudiant e = new Etudiant();
                e.setEmail(res.getString("email"));
                e.setUserName(res.getString("username"));
                e.setTelephone(res.getString("phone"));
                e.setAdress(res.getString("address"));
                e.setId(res.getInt("idEtudiant"));
                e.setNom(res.getString("Last_name"));
                e.setPrenom(res.getString("first_name"));
//                e.setChambre(ChambreService.getChambreById(res.getInt("idChambre")));
                etudiants.add(e);
                System.out.print(etudiants.size());
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("Error while fetching etudiants: " + e.getMessage());
        }
        return etudiants;
    }


    public static Etudiant getEtudiantById(int id ) throws SQLException{
        Etudiant e = null;
        
        ResultSet res = DataBaseServices.Selection("select * from Etudiant where idEtudiant = "+id+";");
        if (!res.isBeforeFirst()) {
        e = new Etudiant();
        e.setEmail(res.getString("email"));
        e.setUserName(res.getString("username"));
        e.setTelephone(res.getString("phone"));
        e.setAdress(res.getString("adress"));
        e.setId(res.getInt("idEtudiant"));
        e.setNom(res.getString("Last_name"));
        e.setPrenom(res.getString("first_name"));
        e.setChambre(ChambreService.getChambreById(res.getInt("idChambre")));
       }
        return e;
    } 
    public static void addEtudiant(Etudiant e,String password) throws SQLException{
    
        
        String sql = "insert into Etudiant(email,username,phone,adress,password_hash,last_name,first_name,idChambre) values (";
        sql += "'"+e.getEmail()+"','"+e.getUserName()+"','"+e.getTelephone()+"','"+e.getAdress()+"',SHA2('"+password+"', 256),'"+e.getNom()+"','"+e.getPrenom()+"',"+e.getChambre().getId()+");";
        DataBaseServices.update(sql);
    }
    
    public static void delEtudiantbyid(int id) throws SQLException{
        String sql = "delete from etudiant where idEtudiant = "+id+";";
        DataBaseServices.update(sql);
    }
    
}
