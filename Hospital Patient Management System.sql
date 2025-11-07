CREATE DATABASE Hospital;
USE Hospital;


CREATE TABLE Patients (
    patient_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    phone VARCHAR(20)
);

CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    specialty VARCHAR(100)
);

CREATE TABLE Appointments (
    appointment_id INT PRIMARY KEY AUTO_INCREMENT,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);

CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY AUTO_INCREMENT,
    appointment_id INT,
    treatment_name VARCHAR(150),
    treatment_date DATE,
    FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id)
);

CREATE TABLE Bills (
    bill_id INT PRIMARY KEY AUTO_INCREMENT,
    treatment_id INT,
    amount DECIMAL(10,2),
    billing_date DATE,
    FOREIGN KEY (treatment_id) REFERENCES Treatments(treatment_id)
);

INSERT INTO Patients (name, age, gender, phone) VALUES
('Ali Ahmad', 30, 'Male', '0301-1234567'),
('Sara Khan', 25, 'Female', '0312-7654321');

INSERT INTO Doctors (name, specialty) VALUES
('Dr. Hamid Raza', 'Cardiology'),
('Dr. Ayesha Noor', 'Dermatology');

INSERT INTO Appointments (patient_id, doctor_id, appointment_date) VALUES
(1, 1, '2025-01-10'),
(2, 2, '2025-01-11');

INSERT INTO Treatments (appointment_id, treatment_name, treatment_date) VALUES
(1, 'Heart Checkup', '2025-01-10'),
(2, 'Skin Allergy Test', '2025-01-11');

INSERT INTO Bills (treatment_id, amount, billing_date) VALUES
(1, 5500, '2025-01-10'),
(2, 3200, '2025-01-11');


-- List all patients with their doctors
SELECT p.name AS Patient, d.name AS Doctor, a.appointment_date
FROM Appointments a
JOIN Patients p ON a.patient_id = p.patient_id
JOIN Doctors d ON a.doctor_id = d.doctor_id;

-- Total revenue generated
SELECT SUM(amount) AS Total_Revenue FROM Bills;
