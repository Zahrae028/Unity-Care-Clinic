CREATE DATABASE health_care_clinic;

USE health_care_clinic;

CREATE TABLE patients (
  patient_id integer(11) PRIMARY KEY AUTO_INCREMENT,
  first_name varchar(50),
  last_name varchar(50),
  gender enum('Male','Female','Other'),
  date_of_birth date,
  phone_number varchar(10),
  email varchar(100),
  address varchar(255)
);

CREATE TABLE rooms (
  room_id integer(11) PRIMARY KEY AUTO_INCREMENT ,
  room_number varchar(10),
  room_type enum('General','Private','ICU'),
  availability tinyint(1)
);

CREATE TABLE admissions (
  admission_id integer(11) PRIMARY KEY AUTO_INCREMENT,
  patient_id integer ,
  FOREIGN KEY (patient_id) references patients(patient_id),
  room_id integer(11),
  FOREIGN KEY (room_id) references rooms(room_id),
  admission_date date,
  discharge_date date
  
);

CREATE TABLE departments (
  department_id integer(11) PRIMARY KEY AUTO_INCREMENT ,
  department_name varchar(50),
  location varchar(100)
);

CREATE TABLE doctors (
  doctor_id integer(11) PRIMARY KEY AUTO_INCREMENT,
  first_name varchar(50),
  last_name varchar(50),
  specialization varchar(50),
  phone_number varchar(10),
  email varchar(100),
  department_id integer(11),
  FOREIGN KEY (department_id) references departments(department_id)

);

CREATE TABLE staff (
  staff_id integer(11) PRIMARY KEY AUTO_INCREMENT ,
  first_name varchar(50),
  last_name varchar(50),
  job_title varchar(50),
  phone_number varchar(10),
  email varchar(100),
  department_id integer(11),
  FOREIGN KEY (department_id) references departments(department_id)
);
CREATE TABLE appointments (
    appointment_id integer(11) PRIMARY KEY AUTO_INCREMENT,
    appointment_date date,
    appointment_time time,
    doctor_id integer(11),
    FOREIGN KEY (doctor_id) references doctors(doctor_id),
    patient_id integer(11),
    FOREIGN KEY (patient_id) references patients(patient_id),
    reason varchar(255)
);

CREATE TABLE medications (
  medication_id integer(11) PRIMARY KEY AUTO_INCREMENT ,
  medication_name varchar(100),
  dosage varchar(50)
);

CREATE TABLE prescriptions (
  prescription_id integer(11) PRIMARY KEY AUTO_INCREMENT,
  patient_id integer(11),
  FOREIGN KEY (patient_id) references patients(patient_id),
  doctor_id integer(11),
  FOREIGN KEY (doctor_id) references doctors(doctor_id),
  prescription_date date,
  medication_id integer(11),
  FOREIGN KEY (medication_id) references medications(medication_id),
  dosage_instructions varchar(255)
);





INSERT INTO patients 
(first_name, last_name, gender, date_of_birth, phone_number)
VALUES
('Alex', 'Johnson', 'Male', '1990-07-15', '1234567890');



SELECT department_name, location FROM departments;

SELECT * FROM patients ORDER BY date_of_birth;

SELECT * FROM patients WHERE gender='Female';

SELECT * FROM doctors LIMIT 3;

SELECT * FROM patients WHERE year(date_of_birth)>2000;

SELECT * FROM doctors WHERE department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Neurologie' , 'Cardiologie'));