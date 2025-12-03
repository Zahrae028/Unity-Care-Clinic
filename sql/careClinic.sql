INSERT INTO departments (department_name, location) VALUES
('Dermatologie', 'Bâtiment F, 1er étage'),
('Psychiatrie', 'Bâtiment G, Rez-de-chaussée'),
('ORL', 'Bâtiment H, 2ème étage'),
('Endocrinologie', 'Bâtiment I, 1er étage'),
('Gastro-entérologie', 'Bâtiment J, Rez-de-chaussée');

INSERT INTO doctors (first_name, last_name, specialization, phone_number, email, department_id) VALUES
('Hassan', 'El Khattabi', 'Dermatologue', '0522111222', 'h.elkhattabi@clinique-maroc.ma', 1),
('Sara', 'El Amrani', 'Psychiatre', '0522333444', 's.elamrani@clinique-maroc.ma', 2),
('Rachid', 'Bougrine', 'ORL', '0522555666', 'r.bougrine@clinique-maroc.ma', 3),
('Leila', 'Benjelloun', 'Endocrinologue', '0522777888', 'l.benjelloun@clinique-maroc.ma', 4),
('Yassine', 'Chakiri', 'Gastro-entérologue', '0522999000', 'y.chakiri@clinique-maroc.ma', 5);

INSERT INTO patients (first_name, last_name, gender, date_of_birth, phone_number, email, address) VALUES
('Khalid', 'Bennis', 'Male', '1985-03-12', '0612-345678', 'k.bennis@gmail.com', 'Rue Ibn Sina, 22, Casablanca'),
('Salma', 'El Fassi', 'Female', '1990-07-25', '0613-456789', 's.elfassi@hotmail.com', 'Avenue Hassan II, 10, Rabat'),
('Omar', 'Zeroual', 'Male', '2002-11-30', '0614-567890', NULL, 'Derb Sultan, 44, Marrakech'),
('Nora', 'Hamdouch', 'Female', '1995-05-05', '0615-678901', 'n.hamdouch@gmail.com', 'Boulevard Mohammed V, 88, Fès'),
('Youssef', 'Tazi', 'Male', '1978-09-19', '0616-789012', 'y.tazi@outlook.com', 'Hay Hassani, 33, Casablanca');

INSERT INTO rooms (room_number, room_type, availability) VALUES
('105', 'General', 1),
('106', 'General', 0),
('205', 'Private', 1),
('206', 'Private', 0),
('305', 'ICU', 1);

INSERT INTO appointments (appointment_date, appointment_time, doctor_id, patient_id, reason) VALUES
('2024-11-20', '09:00:00', 1, 1, 'Examen de la peau'),
('2024-11-21', '10:30:00', 2, 2, 'Consultation psychiatrique'),
('2024-11-22', '14:00:00', 3, 3, 'Contrôle ORL'),
('2024-11-23', '16:30:00', 4, 4, 'Suivi diabète'),
('2024-11-24', '08:45:00', 5, 5, 'Examen gastro-intestinal');
