-- Hospital Management System (MySQL)
-- Database: hospital_db
-- Simplified version without advanced engine or charset specifications.

CREATE DATABASE IF NOT EXISTS hospital_db;
USE hospital_db;

-- Drop tables if they exist
DROP TABLE IF EXISTS prescriptions;
DROP TABLE IF EXISTS bills;
DROP TABLE IF EXISTS visits;
DROP TABLE IF EXISTS admissions;
DROP TABLE IF EXISTS appointments;
DROP TABLE IF EXISTS rooms;
DROP TABLE IF EXISTS doctors;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS patients;

-- Patients table
CREATE TABLE patients (
  patient_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60),
  dob DATE NOT NULL,
  gender ENUM('M','F','O') NOT NULL,
  phone VARCHAR(20),
  email VARCHAR(120) UNIQUE,
  address VARCHAR(255)
);

-- Departments
CREATE TABLE departments (
  dept_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(80) NOT NULL UNIQUE,
  floor INT
);

-- Doctors table
CREATE TABLE doctors (
  doctor_id INT AUTO_INCREMENT PRIMARY KEY,
  first_name VARCHAR(60) NOT NULL,
  last_name VARCHAR(60),
  dept_id INT NOT NULL,
  specialization VARCHAR(100),
  phone VARCHAR(20),
  email VARCHAR(120) UNIQUE,
  hire_date DATE,
  FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);

-- Rooms table
CREATE TABLE rooms (
  room_id INT AUTO_INCREMENT PRIMARY KEY,
  room_number VARCHAR(20) NOT NULL UNIQUE,
  type ENUM('General','Private','ICU') NOT NULL,
  floor INT,
  status ENUM('Available','Occupied') NOT NULL
);

-- Appointments table
CREATE TABLE appointments (
  appointment_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_datetime DATETIME NOT NULL,
  status ENUM('Scheduled','Completed','Cancelled') DEFAULT 'Scheduled',
  reason VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id)
);

-- Admissions table
CREATE TABLE admissions (
  admission_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  room_id INT NOT NULL,
  admit_datetime DATETIME NOT NULL,
  discharge_datetime DATETIME,
  attending_doctor_id INT,
  reason VARCHAR(255),
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (room_id) REFERENCES rooms(room_id),
  FOREIGN KEY (attending_doctor_id) REFERENCES doctors(doctor_id)
);

-- Visits table
CREATE TABLE visits (
  visit_id INT AUTO_INCREMENT PRIMARY KEY,
  patient_id INT NOT NULL,
  doctor_id INT NOT NULL,
  appointment_id INT,
  visit_datetime DATETIME NOT NULL,
  visit_type ENUM('Outpatient','Inpatient') NOT NULL,
  diagnosis VARCHAR(255),
  notes TEXT,
  FOREIGN KEY (patient_id) REFERENCES patients(patient_id),
  FOREIGN KEY (doctor_id) REFERENCES doctors(doctor_id),
  FOREIGN KEY (appointment_id) REFERENCES appointments(appointment_id)
);

-- Prescriptions
CREATE TABLE prescriptions (
  prescription_id INT AUTO_INCREMENT PRIMARY KEY,
  visit_id INT NOT NULL,
  medicine_name VARCHAR(200) NOT NULL,
  dosage VARCHAR(100),
  frequency VARCHAR(100),
  duration_days INT,
  instructions VARCHAR(255),
  FOREIGN KEY (visit_id) REFERENCES visits(visit_id)
);

-- Bills table
CREATE TABLE bills (
  bill_id INT AUTO_INCREMENT PRIMARY KEY,
  visit_id INT,
  admission_id INT,
  amount DECIMAL(10,2) NOT NULL,
  tax DECIMAL(10,2) NOT NULL,
  status ENUM('Unpaid','Paid') DEFAULT 'Unpaid',
  payment_method ENUM('Cash','Card','UPI'),
  FOREIGN KEY (visit_id) REFERENCES visits(visit_id),
  FOREIGN KEY (admission_id) REFERENCES admissions(admission_id)
);

-- Sample data
INSERT INTO departments (name, floor) VALUES ('General Medicine', 2), ('Cardiology', 3);

INSERT INTO doctors (first_name, last_name, dept_id, specialization, phone, email, hire_date)
VALUES ('Amit', 'Kumar', 1, 'General Physician', '9876543210', 'amit@example.com', '2018-05-10');

INSERT INTO patients (first_name, last_name, dob, gender, phone, email, address)
VALUES ('Ravi', 'Verma', '1990-02-15', 'M', '9123456789', 'ravi@example.com', '12 MG Road');

INSERT INTO rooms (room_number, type, floor, status)
VALUES ('101', 'General', 1, 'Available');

INSERT INTO appointments (patient_id, doctor_id, appointment_datetime, reason)
VALUES (1, 1, '2025-11-20 10:30:00', 'Fever and cough');

INSERT INTO visits (patient_id, doctor_id, appointment_id, visit_datetime, visit_type, diagnosis, notes)
VALUES (1, 1, 1, '2025-11-20 10:40:00', 'Outpatient', 'Viral Fever', 'Prescribed rest and paracetamol');

INSERT INTO prescriptions (visit_id, medicine_name, dosage, frequency, duration_days, instructions)
VALUES (1, 'Paracetamol 500mg', '500 mg', 'Twice a day', 5, 'After food');

INSERT INTO bills (visit_id, amount, tax, status, payment_method)
VALUES (1, 200.00, 18.00, 'Unpaid', 'Cash');
