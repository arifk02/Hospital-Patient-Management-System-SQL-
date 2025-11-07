Hospital Patient Management System (SQL Database Project)

This project is a relational database designed in MySQL Workbench to manage a hospital environment. It stores information about Patients, Doctors, Appointments, Treatments, and Billing Records while ensuring data consistency and reliable medical record tracking.

Database Relationships

One Doctor can handle multiple Appointments.
One Patient can have multiple Appointments.
One Appointment can have multiple Treatments.
One Treatment generates one Billing record.

These relationships are implemented using Primary Keys and Foreign Keys to maintain data integrity.

Features
Organized and normalized table structure
Secure relational mapping using foreign keys
Insert, update, delete, and join operations
Retrieval of appointment and treatment history
Clear billing record tracking
ERD diagram included for structural understanding


Sample Queries:
SELECT patients.name AS patient_name, doctors.name AS doctor_name, appointments.appointment_date
FROM appointments
JOIN patients ON appointments.patient_id = patients.patient_id
JOIN doctors ON appointments.doctor_id = doctors.doctor_id;

SELECT patients.name AS patient_name, treatments.treatment_name, bills.amount, bills.billing_date
FROM bills
JOIN treatments ON bills.treatment_id = treatments.treatment_id
JOIN appointments ON treatments.appointment_id = appointments.appointment_id
JOIN patients ON appointments.patient_id = patients.patient_id;