package ui;
import javax.swing.*;
import dao.PatientDAO;
import model.Patient;
import java.awt.*;
import java.util.List;

public class PatientPanel extends JFrame {
    private JTable table;
    private PatientDAO dao = new PatientDAO();

    public PatientPanel() {
        setTitle("Patient Management");
        setSize(600, 400);
        setLocationRelativeTo(null);
        setLayout(new BorderLayout());

        JButton loadBtn = new JButton("Load Patients");
        loadBtn.addActionListener(e -> loadPatients());
        add(loadBtn, BorderLayout.NORTH);

        table = new JTable();
        add(new JScrollPane(table), BorderLayout.CENTER);
    }

    private void loadPatients() {
        List<Patient> patients = dao.getAllPatients();
        String[] cols = {"ID", "Name", "Age", "Gender", "Contact", "Address"};
        String[][] data = new String[patients.size()][6];
        for (int i = 0; i < patients.size(); i++) {
            Patient p = patients.get(i);
            data[i][0] = String.valueOf(p.getId());
            data[i][1] = p.getName();
            data[i][2] = String.valueOf(p.getAge());
            data[i][3] = p.getGender();
            data[i][4] = p.getContact();
            data[i][5] = p.getAddress();
        }
        table.setModel(new javax.swing.table.DefaultTableModel(data, cols));
    }
}

