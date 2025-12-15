package ui;
import javax.swing.*;
import java.awt.*;

public class MainDashboard extends JFrame {
    public MainDashboard() {
        setTitle("Hospital Management System");
        setSize(400, 300);
        setDefaultCloseOperation(EXIT_ON_CLOSE);
        setLocationRelativeTo(null);

        JButton patientBtn = new JButton("Manage Patients");
        JButton doctorBtn = new JButton("Manage Doctors");
        JButton appointBtn = new JButton("Appointments");
        JButton billingBtn = new JButton("Billing");
        JButton reportBtn = new JButton("Reports");

        setLayout(new GridLayout(5, 1, 10, 10));
        add(patientBtn);
        add(doctorBtn);
        add(appointBtn);
        add(billingBtn);
        add(reportBtn);

        patientBtn.addActionListener(e -> new PatientPanel().setVisible(true));
    }
}

