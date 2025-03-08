/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.models;

/**
 *
 * @author Abdessamad
 */
public class Technicien {
    int id ;
    String Specialite;
    String username;
    String email;

    public Technicien() {
    }
    

    public Technicien(int id, String name, String Specialite,String email ) {
        this.id = id;
        this.username = name;
        this.Specialite = Specialite;
        this.email = email;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
    

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    

    public String getSpecialite() {
        return Specialite;
    }

    public void setSpecialite(String Specialite) {
        this.Specialite = Specialite;
    }
    
    
    public void gererReq(){
    
    }
}
