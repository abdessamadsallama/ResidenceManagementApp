/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.models;

import com.components.services.ChambreService;
import java.sql.SQLException;

/**
 *
 * @author Abdessamad
 */
public class Chambre {
    int idChambre;
    String equipement ;
    Status stat;
    double size;
    double price ;

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }
    

    public int getId() {
        return idChambre;
    }

    public void setId(int id) {
        this.idChambre = id;
    }

    public String getEquipement() {
        return equipement;
    }

    public void setEquipement(String equipement) {
        this.equipement = equipement;
    }


    public Status getStatus() {
        return stat;
    }

    public void setStatus(Status status) {
        this.stat = status;
    }

    public double getSize() {
        return size;
    }

    public void setSize(double size) {
        this.size = size;
    }

    public Chambre(int id, String equipement, Status status, double size,double price) {
        this.idChambre = id;
        this.equipement = equipement;
        this.stat = status;
        this.size = size;
        this.price = price;
    }

    public Chambre() {
        idChambre = -1;
        equipement = "";
        
        stat = Status.available;
        size = 0;
        price = 0;
        
    }
    public boolean isavailable(){
        return Status.available==this.stat;
    }
    public void changeStatus(Status stat) throws SQLException{
        this.stat = stat;
        ChambreService.updateChambre(this);
    }

    public Chambre(String equipement, Status stat, double size, double price) {
        this.equipement = equipement;
        this.stat = stat;
        this.size = size;
        this.price = price;
    }
    
}
