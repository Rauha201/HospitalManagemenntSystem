package dao;
import model.Patient;
import db.DBConnection;
import java.sql.*;
import java.util.*;

public class PatientDAO {

    public void addPatient(Patient p) {
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(
                     "INSERT INTO patients(name, age, gender, contact, address) VALUES (?, ?, ?, ?, ?)")) {
            pst.setString(1, p.getName());
            pst.setInt(2, p.getAge());
            pst.setString(3, p.getGender());
            pst.setString(4, p.getContact());
            pst.setString(5, p.getAddress());
            pst.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Patient> getAllPatients() {
        List<Patient> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery("SELECT * FROM patients")) {
            while (rs.next()) {
                list.add(new Patient(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getInt("age"),
                    rs.getString("gender"),
                    rs.getString("contact"),
                    rs.getString("address")
                ));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}

