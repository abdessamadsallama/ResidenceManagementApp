/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.components.services;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Abdessamad
 */
public class DataBaseServices {
    public static Statement DataBaseConnection(){
        
        Connection connection;
        
        Statement statement = null;
        

        try {
            // Load MySQL driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Connect to the database
            connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/appJee", "root", "Abdessamad");

            // Execute the query
            statement = connection.createStatement();
        } catch (SQLException | ClassNotFoundException ex) {
            Logger.getLogger(ChambreService.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return statement;
    }
    public static void update(String sql) throws SQLException{
        Statement statement = DataBaseServices.DataBaseConnection();
        statement.executeUpdate(sql);
    }
    public static ResultSet Selection(String sql) throws SQLException{
        Statement statement = DataBaseServices.DataBaseConnection();
        ResultSet res = statement.executeQuery(sql);
        return res ;
    }
//    public static void insert(String sql) throws SQLException{
//        Statement statement = DataBaseServices.DataBaseConnection();
//        statement.executeUpdate(sql);
//    }
    
    
    
}
