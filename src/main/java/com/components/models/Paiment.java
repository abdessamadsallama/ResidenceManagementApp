/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.models;

import java.util.Date;

/**
 *
 * @author Abdessamad
 */
public class Paiment {
    int id ;
    double montant;
    Date datePaiment;
    String status;
    Etudiant etudiant ;
    
    public Paiment(){
        
    }

    public Etudiant getEtudiant() {
        return etudiant;
    }

    public void setEtudiant(Etudiant etudiant) {
        this.etudiant = etudiant;
    }

    public Paiment(int id, double montant, Date datePaiment, String status,Etudiant et) {
        this.id = id;
        this.montant = montant;
        this.datePaiment = datePaiment;
        this.status = status;
        if(et!=null){
        this.etudiant = et;
        }
    }

    
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public double getMontant() {
        return montant;
    }

    public void setMontant(double montant) {
        this.montant = montant;
    }

    public Date getDatePaiment() {
        return datePaiment;
    }

    public void setDatePaiment(Date datePaiment) {
        this.datePaiment = datePaiment;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }
    
    public void generateRecus(){
        
    }
    
}
