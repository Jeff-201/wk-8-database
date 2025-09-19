-- Create the database
CREATE DATABASE ClinicBookingSystem;
USE ClinicBookingSystem;

-- Patients table
CREATE TABLE Patients (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    date_of_birth DATE NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Doctors table
CREATE TABLE Doctors (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    specialty VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(15)
);

-- Appointments table
CREATE TABLE Appointments (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATETIME NOT NULL,
    reason TEXT,
    status ENUM('Scheduled', 'Completed', 'Cancelled') DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

-- Rooms table
CREATE TABLE Rooms (
    room_id INT AUTO_INCREMENT PRIMARY KEY,
    room_number VARCHAR(10) NOT NULL UNIQUE,
    room_type ENUM('Consultation', 'Surgery', 'Recovery') NOT NULL
);

-- DoctorRoomAssignment table
CREATE TABLE DoctorRoomAssignment (
    doctor_id INT NOT NULL,
    room_id INT NOT NULL,
    assignment_date DATE NOT NULL,
    PRIMARY KEY (doctor_id, room_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id),
    FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
);

-- Prescriptions table
CREATE TABLE Prescriptions (
    prescription_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT NOT NULL,
    medication_name VARCHAR(100) NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    instructions TEXT,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

-- MedicalRecords table
CREATE TABLE MedicalRecords (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT UNIQUE NOT NULL,
    blood_type VARCHAR(3),
    allergies TEXT,
    chronic_conditions TEXT,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
);

-- ----------------------------------------
-- Common Operations
-- ----------------------------------------

-- Book a new appointment
INSERT INTO Appointments (patient_id, doctor_id, appointment_date, reason, status)
VALUES (1, 3, '2025-09-20 10:30:00', 'Routine check-up', 'Scheduled');

-- Retrieve a patient’s medical history
SELECT 
    p.first_name, p.last_name,
    mr.blood_type, mr.allergies, mr.chronic_conditions,
    a.appointment_date, a.reason, a.status,
    pr.medication_name, pr.dosage, pr.instructions
FROM Patients p
LEFT JOIN MedicalRecords mr ON p.patient_id = mr.patient_id
LEFT JOIN Appointments a ON p.patient_id = a.patient_id
LEFT JOIN Prescriptions pr ON a.appointment_id = pr.appointment_id
WHERE p.patient_id = 1;

-- List all appointments for a specific doctor
SELECT 
    a.appointment_id, a.appointment_date, a.status,
    p.first_name AS patient_first_name, p.last_name AS patient_last_name
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
WHERE a.doctor_id = 3
ORDER BY a.appointment_date;

-- Assign a doctor to a room
INSERT INTO DoctorRoomAssignment (doctor_id, room_id, assignment_date)
VALUES (3, 2, '2025-09-17');

-- Add a prescription after an appointment
INSERT INTO Prescriptions (appointment_id, medication_name, dosage, instructions)
VALUES (101, 'Amoxicillin', '500mg', 'Take twice daily for 7 days');

-- Find available consultation rooms on a specific date
SELECT room_id, room_number, room_type
FROM Rooms
WHERE room_type = 'Consultation'
AND room_id NOT IN (
    SELECT room_id FROM DoctorRoomAssignment WHERE assignment_date = '2025-09-17'
);

-- ----------------------------------------
-- Advanced Queries
-- ----------------------------------------

-- Filter appointments within a date range
SELECT 
    a.appointment_id, a.appointment_date, a.status,
    p.first_name AS patient_name, d.first_name AS doctor_name
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id
WHERE a.appointment_date BETWEEN '2025-09-01' AND '2025-09-30'
ORDER BY a.appointment_date;

-- Generate report: Number of appointments per doctor
SELECT 
    d.doctor_id, d.first_name, d.last_name,
    COUNT(a.appointment_id) AS total_appointments
FROM Doctors d
LEFT JOIN Appointments a ON d.doctor_id = a.doctor_id
GROUP BY d.doctor_id;

-- Generate report: Most prescribed medications
SELECT 
    medication_name,
    COUNT(*) AS prescription_count
FROM Prescriptions
GROUP BY medication_name
ORDER BY prescription_count DESC;

-- Generate report: Patients with chronic conditions
SELECT 
    p.patient_id, p.first_name, p.last_name,
    mr.chronic_conditions
FROM Patients p
JOIN MedicalRecords mr ON p.patient_id = mr.patient_id
WHERE mr.chronic_conditions IS NOT NULL AND mr.chronic_conditions != '';
