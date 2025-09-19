📘 README — Clinic Booking System Database
🏥 Project Overview
This project implements a Clinic Booking System using MySQL. It models real-world operations of a medical clinic, including patient management, doctor scheduling, room assignments, appointments, prescriptions, and medical records.

📂 File Contents
clinic_booking_system.sql contains:

Database creation

Table definitions with constraints

Relationship mappings (1:1, 1:N, M:N)

Common operations (e.g., booking appointments)

Advanced queries for reporting and filtering

🧱 Database Schema
1. Entities
Patients: Stores patient details

Doctors: Stores doctor profiles and specialties

Appointments: Links patients and doctors with scheduled visits

Rooms: Defines clinic rooms by type

DoctorRoomAssignment: Maps doctors to rooms (many-to-many)

Prescriptions: Records medications prescribed during appointments

MedicalRecords: Stores patient health data (one-to-one)

2. Constraints
PRIMARY KEY: Ensures unique identification

FOREIGN KEY: Enforces referential integrity

NOT NULL: Prevents missing critical data

UNIQUE: Avoids duplicate entries (e.g., emails, room numbers)

⚙️ Common Operations
Book Appointment: Insert new appointment with doctor and patient

View Medical History: Retrieve patient records, appointments, and prescriptions

Doctor Schedule: List all appointments for a specific doctor

Room Assignment: Assign doctors to rooms on specific dates

Add Prescription: Record medication details for an appointment

Available Rooms: Find unassigned rooms by type and date

📈 Advanced Queries
Appointments by Date Range: Filter appointments within a given period

Doctor Workload Report: Count appointments per doctor

Top Medications Report: Rank medications by prescription frequency

Chronic Conditions Report: Identify patients with chronic illnesses

🚀 Getting Started
Open MySQL Workbench or any compatible SQL environment.

Run the clinic_booking_system.sql file.

Use the provided queries to interact with and analyze the data.

📌 Notes
Ensure MySQL is installed and running.

Modify sample INSERT statements to match your data.

Extend the schema with views, stored procedures, or triggers for more functionality.
