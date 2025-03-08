/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.models;

/**
 *
 * @author Abdessamad
 */
public class Admin {
    
    int id;
    String username;
    String email;

    public Admin(int id, String nom, String email) {
        this.id = id;
        this.username = nom;
        this.email = email;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNom() {
        return username;
    }

    public void setNom(String nom) {
        this.username = nom;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }
    
    
    
}
