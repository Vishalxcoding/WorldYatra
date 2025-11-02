package KSS_Tour.World_Yatra.modules;

import java.sql.*;

public class DBManager {
    private Connection con;

    public DBManager() {
        try {
            String db_url = "jdbc:mysql://localhost:3306/tourweb";
            String userid = "root";
            String pass = "";

            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection(db_url, userid, pass);

            if (con != null)
                System.out.println("Database connection established successfully.");
            else 
                System.out.println("Unable to establish DB Connection.");

        } catch(Exception ex) {
            System.out.println("Database connection Failed. Error: " + ex.getMessage());
        }
    }

    public boolean executeMyInsertUpdateOrDelete(String query) {
        try (Statement st = con.createStatement()) {
            int r = st.executeUpdate(query);
            return r > 0;
        } catch (Exception ex) {
            System.out.println("Command Not Executed. Error: " + ex.getMessage());
            return false;
        }
    }

    public ResultSet executeMySelect(String query) {
        try {
            Statement st = con.createStatement();
            return st.executeQuery(query);
        } catch (Exception ex) {
            System.out.println("Error in Executing Select Command: " + ex.getMessage());
            return null;
        }
    }

    public void close() {
        try {
            if (con != null) con.close();
        } catch (Exception ex) {
            System.out.println("Error closing connection: " + ex.getMessage());
        }
    }
}
