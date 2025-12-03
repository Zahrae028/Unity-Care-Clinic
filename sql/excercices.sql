Exercice 1:
INSERT INTO patients 
(first_name, last_name, gender, date_of_birth, phone_number)
VALUES
('Alex', 'Johnson', 'Male', '1990-07-15', '1234567890');

Exercice 2:
SELECT department_name, location FROM departments;

Exercice 3:
SELECT * FROM patients ORDER BY date_of_birth;

Exercice 4:
SELECT * FROM patients WHERE gender='Female';

Exercice 5:
SELECT * FROM doctors LIMIT 3;

Exercice 6:
SELECT * FROM patients WHERE year(date_of_birth)>2000;

Exercice 7:
SELECT * FROM doctors WHERE department_id IN (SELECT department_id FROM departments WHERE department_name IN ('Neurologie' , 'Cardiologie'));

Exercice 8:
SELECT * FROM admissions WHERE YEAR(admission_date) =2024 AND MONTH(admission_date) = 12 AND DAY(admission_date) BETWEEN 1 AND 7;

Exercice 9:
SELECT date_of_birth, CASE WHEN (2025 - YEAR(date_of_birth)) < 18 THEN 'Minor' WHEN (2025 - YEAR(date_of_birth)) BETWEEN 18 AND 60 THEN 'Adult' WHEN (2025 - YEAR(date_of_birth)) > 60 THEN 'Senior' END AS category FROM patients;

Exercice 10:
SELECT COUNT(*) FROM appointments;

Exercice 11:
SELECT dep.department_name, COUNT(d.doctor_id) as counter FROM departments AS dep JOIN doctors as d ON d.department_id = dep.department_id GROUP BY dep.department_name ;

Exercice 12:
SELECT AVG(timestampdiff(year ,date_of_birth , CURDATE())) FROM patients

Exercice 13:
SELECT MAX(appointment_date) FROM appointments;

Exercice 14:
SELECT room_id ,COUNT(*) FROM admissions GROUP BY room_id;

Exercice 15:
SELECT * FROM patients WHERE email is NULL;

Exercice 16:
SELECT appointments.appointment_date, patients.first_name ,patients.last_name , doctors.first_name , doctors.last_name FROM appointments INNER JOIN patients ON appointments.patient_id = patients.patient_id INNER JOIN doctors ON appointments.doctor_id = doctors.doctor_id;

Exercice 17:
DELETE FROM appointments WHERE YEAR(appointment_date) <2024; 

Exercice 18:
UPDATE departments SET department_name = 'Cancer Treatment' WHERE department_name = 'Oncology';

Exercice 19:
SELECT gender, COUNT(*) AS num_patients FROM patients GROUP BY gender HAVING COUNT(*) >= 2;

Exercice 20:
CREATE VIEW active_admissions AS SELECT * FROM admissions WHERE discharge_date IS NULL;
