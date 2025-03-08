/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.models;

import java.sql.Date;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.ZoneId;

/**
 *
 * @author Abdessamad
 */
public class RequeteMaintenance {
    int id ;
    String desc;
    String status;
    Technicien tech;
    Date DateDeCreation;

    public int getId() {
        return id;
    }

    public RequeteMaintenance() {
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getDesc() {
        return desc;
    }

    public void setDesc(String desc) {
        this.desc = desc;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Technicien getTech() {
        return tech;
    }

    public void setTech(Technicien tech) {
        this.tech = tech;
    }

    public Date getDateDeCreation() {
        return DateDeCreation;
    }

    public void setDateDeCreation() {
        this.DateDeCreation = (Date) Date.from(LocalDateTime.now().atZone(ZoneId.systemDefault()).toInstant());
    }
    public void setDateDeCreation(Timestamp t) {
        this.DateDeCreation = new Date(t.getTime());
        
    }

    public RequeteMaintenance(int id, String desc, String status, Technicien tech) {
        this.id = id;
        this.desc = desc;
        this.status = status;
        this.tech = tech;
        this.DateDeCreation = (Date) Date.from(LocalDateTime.now().atZone(ZoneId.systemDefault()).toInstant());
    }
    
    public void SuivreReq(){
        
    }
    public void updateStatus(){
        
    }
    
    
}
