/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package login;

import com.components.models.Admin;
import com.components.models.Etudiant;
import com.components.services.ChambreService;
import com.components.services.DataBaseServices;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author Abdessamad
 */
public class UserConnection {
    public static Etudiant getUserByPE(String email, String password) throws SQLException {
    Etudiant e = null;
    
    // Debugging: Print query before execution
    String query = "SELECT * FROM Etudiant WHERE email = '" + email + "' AND password_hash = SHA2('" + password + "',256);";
    System.out.println("Executing query: " + query);
    
    try (ResultSet res = DataBaseServices.Selection(query)) {
        if (res.next()) {  // Use res.next() instead of res.first()
            e = new Etudiant();
            e.setEmail(res.getString("email"));
            e.setUserName(res.getString("username"));
            e.setTelephone(res.getString("phone"));
            e.setAdress(res.getString("address"));
            e.setId(res.getInt("idEtudiant"));
            e.setNom(res.getString("last_name")); // Ensure column name matches
            e.setPrenom(res.getString("first_name"));
            
            // Check if ChambreService.getChambreById() is working
            int chambreId = res.getInt("idChambre");
            if (!res.wasNull()) { // Prevent null errors
                e.setChambre(ChambreService.getChambreById(chambreId));
            }
        } else {
            System.out.println("No user found with given email and password.");
        }
    } catch (SQLException ex) {
        ex.printStackTrace();
    }
    
    return e;
}

    public static Admin getAdminByPe(String email,String password) throws SQLException{
        Admin a =null;
        try (ResultSet res = DataBaseServices.Selection("select * from Admins where email = '"+email+"' and password_hash = SHA2('"+password+"',256);");){
        if (res.next()) {
            a = new Admin(res.getInt("admin_id"),res.getString("username"),res.getString("email"));
            return a;
        }
        }catch (Exception e){
            System.out.print("error");
        }
        
        
        
        return a;
    }
    
}
