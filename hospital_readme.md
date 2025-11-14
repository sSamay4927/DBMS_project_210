# Hospital Management System (DBMS Project)

## Overview
This project is a **Hospital Management System** implemented using **MySQL**. It contains 9 interconnected tables designed to manage patients, doctors, appointments, visits, admissions, prescriptions, billing, and room allocation. The schema emphasizes simplicity while maintaining proper relationships and constraints.

This project is suitable for end-semester DBMS practical submissions and demonstrates core database concepts:
- Primary keys
- Foreign keys
- One-to-many and optional relationships
- ENUM fields
- Basic sample records

---

## Database Name
`hospital_db`

---

## List of Tables
### 1. **patients**
Stores basic information about each patient.
- Attributes: name, DOB, gender, phone, email, address
- `patient_id` is the primary key.

### 2. **departments**
Represents different hospital departments (e.g., General Medicine, Cardiology).
- Contains a unique department name.

### 3. **doctors**
Stores doctor information and links each doctor to a department.
- Foreign key: `dept_id → departments.dept_id`

### 4. **rooms**
Contains details about rooms available for patient admissions.
- Tracks room type and availability.

### 5. **appointments**
Represents scheduled appointments between patients and doctors.
- Foreign keys: `patient_id`, `doctor_id`

### 6. **admissions**
Stores in-patient admission details.
- Links to patient, room, and attending doctor.

### 7. **visits**
Stores actual consultation or checkup details.
- Links appointment, doctor, and patient.
- Can represent outpatient or inpatient visits.

### 8. **prescriptions**
Contains medicines prescribed during a visit.
- Foreign key: `visit_id`

### 9. **bills**
Represents billing details for visits or admissions.
- Calculates amount, tax, and payment status.

---

## Key Features
- Simple structure suitable for academic demonstrations.
- Properly defined relationships for data integrity.
- Uses `ENUM` fields for easy categorization.
- Includes sample data to help test queries.
- Avoids advanced MySQL-specific configurations for better portability.

---

## How to Use
1. Open MySQL CLI, phpMyAdmin, or MySQL Workbench.
2. Run the SQL file:
   ```sql
   SOURCE hospital_management.sql;
   ```
3. Start querying the tables, e.g.:
   ```sql
   SELECT * FROM patients;
   SELECT * FROM appointments WHERE doctor_id = 1;
   ```

---

## Example Queries
### Get patient visit history
```sql
SELECT v.visit_id, v.visit_datetime, v.diagnosis
FROM visits v
WHERE v.patient_id = 1;
```

### Check room availability
```sql
SELECT room_number, status FROM rooms;
```

### Get doctor appointments
```sql
SELECT a.appointment_datetime, p.first_name, p.last_name
FROM appointments a
JOIN patients p ON p.patient_id = a.patient_id
WHERE a.doctor_id = 1;
```

---

## Project Scope
This DBMS project demonstrates:
- Database creation and management
- Table design and normalization
- Realistic modeling of hospital operations
- Use of SQL constraints and relationships

You can also extend the project by adding:
- Triggers (e.g., auto-update room status)
- Views (e.g., daily appointments report)
- Stored procedures (e.g., billing generation)

---

## Conclusion
This simplified Hospital Management System provides a clean and well-structured MySQL database suitable for university DBMS project submissions. It is easy to extend and demonstrates practical, real-world database modeling concepts.

