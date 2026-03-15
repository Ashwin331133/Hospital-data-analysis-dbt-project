CREATE SCHEMA raw;
CREATE SCHEMA staging;
CREATE SCHEMA marts;

DROP TABLE IF EXISTS raw.patients CASCADE;
DROP TABLE IF EXISTS raw.doctors CASCADE;
DROP TABLE IF EXISTS raw.departments CASCADE;
DROP TABLE IF EXISTS raw.appointments CASCADE;
DROP TABLE IF EXISTS raw.treatments CASCADE;

CREATE TABLE raw.patients (
patient_id INT PRIMARY KEY,
first_name TEXT,
last_name TEXT,
gender TEXT,
date_of_birth DATE,
city TEXT,
registration_date DATE
);

CREATE TABLE raw.departments (
department_id INT PRIMARY KEY,
department_name TEXT,
hospital_branch TEXT
);

CREATE TABLE raw.doctors (
doctor_id INT PRIMARY KEY,
doctor_name TEXT,
specialization TEXT,
department_id INT,
joining_date DATE,
FOREIGN KEY (department_id) REFERENCES raw.departments(department_id)
);

CREATE TABLE raw. appointments (
appointment_id INT PRIMARY KEY,
patient_id INT,
doctor_id INT,
department_id INT,
appointment_date DATE,
status TEXT,
wait_time_minutes INT,
FOREIGN KEY (patient_id) REFERENCES raw.patients(patient_id),
FOREIGN KEY (doctor_id) REFERENCES raw.doctors(doctor_id),
FOREIGN KEY (department_id) REFERENCES raw.departments(department_id)
);

CREATE TABLE raw.treatments (
treatment_id INT PRIMARY KEY,
appointment_id INT,
treatment_type TEXT,
treatment_cost INT,
treatment_date DATE,
FOREIGN KEY (appointment_id) REFERENCES raw.appointments(appointment_id)
);

SELECT * FROM raw.doctors;
