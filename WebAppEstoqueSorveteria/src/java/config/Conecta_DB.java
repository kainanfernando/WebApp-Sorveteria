package config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/*@author Kainan Fernando Dantas Pegoraro
 * data: 01/11/2025 
 */

public class Conecta_DB {
    public static Connection conectar() throws ClassNotFoundException{
        Connection conn = null;
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/sorveterias","root","");
        }
        catch(SQLException ex){
            System.out.println("Erro - SQL: " + ex);
        }
        return conn;
    }
}
