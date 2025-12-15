-- Create Database
CREATE DATABASE hospital_management_system;
USE hospital_management_system;

-- Users Table for Login
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin','Doctor','Receptionist') NOT NULL,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Patients Table
CREATE TABLE patients (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    email VARCHAR(100),
    age INT,
    gender ENUM('Male','Female','Other'),
    blood_group VARCHAR(5),
    address TEXT,
    emergency_contact VARCHAR(15),
    created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Doctors Table
CREATE TABLE doctors (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    phone VARCHAR(15),
    email VARCHAR(100),
    consultation_fee DECIMAL(10,2),
    status ENUM('Available','Busy') DEFAULT 'Available'
);

-- Appointments Table
CREATE TABLE appointments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
    notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (doctor_id) REFERENCES doctors(id)
);

-- Bills Table
CREATE TABLE bills (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    appointment_id INT,
    total_amount DECIMAL(10,2),
    paid_amount DECIMAL(10,2),
    payment_status ENUM('Paid','Unpaid','Partial') DEFAULT 'Unpaid',
    bill_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (appointment_id) REFERENCES appointments(id)
);

-- Insert Sample Data
INSERT INTO users (username, password, role, name, email) VALUES
('admin', 'admin123', 'Admin', 'System Administrator', 'admin@hospital.com'),
('doctor1', 'doctor123', 'Doctor', 'Dr. Sarah Wilson', 'sarah@hospital.com'),
('reception', 'reception123', 'Receptionist', 'John Smith', 'john@hospital.com');

INSERT INTO doctors (name, specialization, phone, email, consultation_fee, status) VALUES
('Dr. Sarah Wilson', 'Cardiology', '1234567890', 'sarah@hospital.com', 500.00, 'Available'),
('Dr. Mike Johnson', 'Neurology', '1234567891', 'mike@hospital.com', 600.00, 'Available'),
('Dr. Emily Davis', 'Pediatrics', '1234567892', 'emily@hospital.com', 450.00, 'Busy');

INSERT INTO patients (name, phone, email, age, gender, blood_group, address, emergency_contact) VALUES
('John Doe', '9876543210', 'john@email.com', 35, 'Male', 'O+', '123 Main St, City', '9876543211'),
('Jane Smith', '9876543212', 'jane@email.com', 28, 'Female', 'A+', '456 Oak Ave, Town', '9876543213');

-- Add a trigger to auto-create bill when appointment is completed
DELIMITER $$

CREATE TRIGGER after_appointment_completed
AFTER UPDATE ON appointments
FOR EACH ROW
BEGIN
    IF NEW.status = 'Completed' AND OLD.status != 'Completed' THEN
        -- Get doctor's consultation fee
        DECLARE consultation_fee DECIMAL(10,2);
        SELECT consultation_fee INTO consultation_fee
        FROM doctors WHERE id = NEW.doctor_id;

        -- Insert a bill for the completed appointment
        INSERT INTO bills (patient_id, appointment_id, total_amount, paid_amount, payment_status)
        VALUES (NEW.patient_id, NEW.id, consultation_fee, 0.00, 'Unpaid');
    END IF;
END$$

DELIMITER ;