-- Name: Buadu Nana Yaw Gyimah
-- ID: 22459957
-- CPEN 211 Project 1, University Course Registration System
--
-- Script 03, the sample data
--
-- TA Dave, run this once, right after 02_create_tables.sql. All the people, emails
-- and scores are made up. I set up a few cases so the Task 4 queries have
-- something to find:
--   students 10900028 to 10900030 have not registered for anything
--   student 10900004 failed CPEN 203 and is taking it again a year later
--   two students share the highest score in CPEN 211

BEGIN;

-- Departments (5)
INSERT INTO department (department_id, department_code, department_name, office_location) VALUES
    (1, 'CPEN', 'Computer Engineering', 'Engineering Block A, Room 12'),
    (2, 'BMEN', 'Biomedical Engineering', 'Engineering Block A, Room 24'),
    (3, 'AGEN', 'Agricultural Engineering', 'Engineering Block B, Room 5'),
    (4, 'FPEN', 'Food Process Engineering', 'Engineering Block B, Room 17'),
    (5, 'MTEN', 'Materials Science and Engineering', 'Engineering Block C, Room 3');

-- Lecturers (10)
INSERT INTO lecturer (lecturer_id, staff_number, title, first_name, last_name, email, department_id) VALUES
    (1, 'UGS1001', 'Dr.', 'Kwabena', 'Owusu', 'kwabena.owusu@staff.example.edu', 1),
    (2, 'UGS1002', 'Prof.', 'Efua', 'Addo', 'efua.addo@staff.example.edu', 1),
    (3, 'UGS1003', 'Mr.', 'Selorm', 'Agbeko', 'selorm.agbeko@staff.example.edu', 1),
    (4, 'UGS1004', 'Dr.', 'Yaa', 'Boateng', 'yaa.boateng@staff.example.edu', 2),
    (5, 'UGS1005', 'Dr.', 'Ibrahim', 'Mahama', 'ibrahim.mahama@staff.example.edu', 2),
    (6, 'UGS1006', 'Prof.', 'Kofi', 'Asare', 'kofi.asare@staff.example.edu', 3),
    (7, 'UGS1007', 'Ms.', 'Dzifa', 'Kpodo', 'dzifa.kpodo@staff.example.edu', 3),
    (8, 'UGS1008', 'Dr.', 'Akua', 'Nyarko', 'akua.nyarko@staff.example.edu', 4),
    (9, 'UGS1009', 'Dr.', 'Emmanuel', 'Tetteh', 'emmanuel.tetteh@staff.example.edu', 5),
    (10, 'UGS1010', 'Prof.', 'Abena', 'Sarpong', 'abena.sarpong@staff.example.edu', 5);

-- The lecturers are in now, so I can set the heads of department.
UPDATE department SET head_lecturer_id = 2 WHERE department_id = 1;
UPDATE department SET head_lecturer_id = 4 WHERE department_id = 2;
UPDATE department SET head_lecturer_id = 6 WHERE department_id = 3;
UPDATE department SET head_lecturer_id = 8 WHERE department_id = 4;
UPDATE department SET head_lecturer_id = 10 WHERE department_id = 5;

-- Programmes (5)
INSERT INTO programme (programme_id, programme_name, duration_years, department_id) VALUES
    (1, 'BSc Computer Engineering', 4, 1),
    (2, 'BSc Biomedical Engineering', 4, 2),
    (3, 'BSc Agricultural Engineering', 4, 3),
    (4, 'BSc Food Process Engineering', 4, 4),
    (5, 'BSc Materials Science and Engineering', 4, 5);

-- Students (30)
INSERT INTO student (student_id, first_name, last_name, gender, date_of_birth, email, level, admission_date, programme_id) VALUES
    ('10900001', 'Ama', 'Mensah', 'F', '2007-08-02', 'ama.mensah@students.example.edu', 200, '2025-08-18', 1),
    ('10900002', 'Kojo', 'Antwi', 'M', '2007-01-01', 'kojo.antwi@students.example.edu', 200, '2025-08-18', 2),
    ('10900003', 'Esi', 'Quaye', 'F', '2005-09-05', 'esi.quaye@students.example.edu', 300, '2024-08-19', 3),
    ('10900004', 'Yaw', 'Darko', 'M', '2006-01-22', 'yaw.darko@students.example.edu', 200, '2025-08-18', 4),
    ('10900005', 'Akosua', 'Frimpong', 'F', '2006-11-18', 'akosua.frimpong@students.example.edu', 200, '2025-08-18', 5),
    ('10900006', 'Kwame', 'Osei', 'M', '2006-07-16', 'kwame.osei@students.example.edu', 300, '2024-08-19', 1),
    ('10900007', 'Adwoa', 'Bonsu', 'F', '2006-12-18', 'adwoa.bonsu@students.example.edu', 200, '2025-08-18', 2),
    ('10900008', 'Nii', 'Lartey', 'M', '2007-08-06', 'nii.lartey@students.example.edu', 200, '2025-08-18', 3),
    ('10900009', 'Fatima', 'Alhassan', 'F', '2006-08-20', 'fatima.alhassan@students.example.edu', 300, '2024-08-19', 4),
    ('10900010', 'Edem', 'Dogbe', 'M', '2006-05-16', 'edem.dogbe@students.example.edu', 200, '2025-08-18', 5),
    ('10900011', 'Naa', 'Okailey', 'F', '2007-03-03', 'naa.okailey@students.example.edu', 200, '2025-08-18', 1),
    ('10900012', 'Kwesi', 'Ampofo', 'M', '2006-03-12', 'kwesi.ampofo@students.example.edu', 300, '2024-08-19', 2),
    ('10900013', 'Abla', 'Gavor', 'F', '2006-07-02', 'abla.gavor@students.example.edu', 200, '2025-08-18', 3),
    ('10900014', 'Musah', 'Yakubu', 'M', '2007-01-13', 'musah.yakubu@students.example.edu', 200, '2025-08-18', 4),
    ('10900015', 'Serwaa', 'Opoku', 'F', '2005-06-18', 'serwaa.opoku@students.example.edu', 300, '2024-08-19', 5),
    ('10900016', 'Fiifi', 'Eshun', 'M', '2007-06-12', 'fiifi.eshun@students.example.edu', 200, '2025-08-18', 1),
    ('10900017', 'Mawuli', 'Kudjo', 'M', '2006-08-08', 'mawuli.kudjo@students.example.edu', 200, '2025-08-18', 2),
    ('10900018', 'Gifty', 'Amoah', 'F', '2006-01-01', 'gifty.amoah@students.example.edu', 300, '2024-08-19', 3),
    ('10900019', 'Kwaku', 'Baidoo', 'M', '2007-07-07', 'kwaku.baidoo@students.example.edu', 200, '2025-08-18', 4),
    ('10900020', 'Rahinatu', 'Issah', 'F', '2006-09-09', 'rahinatu.issah@students.example.edu', 200, '2025-08-18', 5),
    ('10900021', 'Daniel', 'Ofori', 'M', '2006-04-03', 'daniel.ofori@students.example.edu', 300, '2024-08-19', 1),
    ('10900022', 'Priscilla', 'Teye', 'F', '2006-05-12', 'priscilla.teye@students.example.edu', 200, '2025-08-18', 2),
    ('10900023', 'Elikem', 'Dzokoto', 'M', '2006-09-05', 'elikem.dzokoto@students.example.edu', 200, '2025-08-18', 3),
    ('10900024', 'Maame', 'Acheampong', 'F', '2005-06-14', 'maame.acheampong@students.example.edu', 300, '2024-08-19', 4),
    ('10900025', 'Samuel', 'Aryee', 'M', '2008-04-28', 'samuel.aryee@students.example.edu', 100, '2026-08-17', 5),
    ('10900026', 'Zainab', 'Seidu', 'F', '2008-06-19', 'zainab.seidu@students.example.edu', 100, '2026-08-17', 1),
    ('10900027', 'Kwadwo', 'Gyasi', 'M', '2008-08-05', 'kwadwo.gyasi@students.example.edu', 100, '2026-08-17', 2),
    ('10900028', 'Lydia', 'Nartey', 'F', '2007-03-06', 'lydia.nartey@students.example.edu', 100, '2026-08-17', 3),
    ('10900029', 'Prince', 'Adjei', 'M', '2008-01-28', 'prince.adjei@students.example.edu', 100, '2026-08-17', 4),
    ('10900030', 'Hawa', 'Abubakari', 'F', '2007-12-08', 'hawa.abubakari@students.example.edu', 100, '2026-08-17', 5);

-- Courses (15)
INSERT INTO course (course_id, course_code, course_title, credit_hours, department_id) VALUES
    (1, 'CPEN 203', 'Digital Systems', 3, 1),
    (2, 'CPEN 206', 'Data Structures and Algorithms', 3, 1),
    (3, 'CPEN 211', 'Database System Design', 3, 1),
    (4, 'CPEN 212', 'Computer Architecture', 3, 1),
    (5, 'CPEN 301', 'Signals and Systems', 3, 1),
    (6, 'BMEN 201', 'Human Anatomy for Engineers', 3, 2),
    (7, 'BMEN 204', 'Biomaterials', 2, 2),
    (8, 'BMEN 303', 'Medical Instrumentation', 3, 2),
    (9, 'AGEN 205', 'Soil and Water Engineering', 3, 3),
    (10, 'AGEN 208', 'Farm Machinery', 3, 3),
    (11, 'FPEN 201', 'Food Chemistry', 3, 4),
    (12, 'FPEN 204', 'Heat and Mass Transfer', 3, 4),
    (13, 'MTEN 201', 'Introduction to Materials Science', 2, 5),
    (14, 'MTEN 206', 'Mechanical Behaviour of Materials', 3, 5),
    (15, 'MTEN 305', 'Ceramics Engineering', 3, 5);

-- Semesters (3)
INSERT INTO semester (semester_id, academic_year, semester_number, start_date, end_date) VALUES
    (1, '2025/2026', 1, '2025-08-18', '2025-12-19'),
    (2, '2025/2026', 2, '2026-01-26', '2026-05-29'),
    (3, '2026/2027', 1, '2026-08-17', '2026-12-18');

-- Course offerings (25)
INSERT INTO course_offering (offering_id, course_id, semester_id, section, lecturer_id) VALUES
    (1, 1, 1, 'A', 2),
    (2, 3, 1, 'A', 1),
    (3, 5, 1, 'A', 3),
    (4, 6, 1, 'A', 4),
    (5, 8, 1, 'A', 5),
    (6, 9, 1, 'A', 6),
    (7, 11, 1, 'A', 8),
    (8, 13, 1, 'A', 9),
    (9, 15, 1, 'A', 9),
    (10, 2, 2, 'A', 3),
    (11, 4, 2, 'A', 2),
    (12, 7, 2, 'A', 4),
    (13, 10, 2, 'A', 6),
    (14, 12, 2, 'A', 8),
    (15, 14, 2, 'A', 9),
    (16, 1, 3, 'A', 2),
    (17, 3, 3, 'A', 1),
    (18, 3, 3, 'B', 3),
    (19, 5, 3, 'A', 3),
    (20, 6, 3, 'A', 4),
    (21, 8, 3, 'A', 5),
    (22, 9, 3, 'A', 6),
    (23, 11, 3, 'A', 8),
    (24, 13, 3, 'A', 9),
    (25, 15, 3, 'A', 9);

-- Course registrations (152)
INSERT INTO course_registration (registration_id, student_id, offering_id, registered_on) VALUES
    (1, '10900001', 1, '2025-08-24'),
    (2, '10900001', 2, '2025-08-22'),
    (3, '10900001', 10, '2026-02-03'),
    (4, '10900001', 11, '2026-02-04'),
    (5, '10900001', 19, '2026-08-25'),
    (6, '10900001', 25, '2026-08-17'),
    (7, '10900001', 23, '2026-08-21'),
    (8, '10900001', 22, '2026-08-25'),
    (9, '10900002', 4, '2025-08-21'),
    (10, '10900002', 5, '2025-08-29'),
    (11, '10900002', 12, '2026-02-05'),
    (12, '10900002', 14, '2026-01-27'),
    (13, '10900002', 22, '2026-08-28'),
    (14, '10900002', 18, '2026-08-25'),
    (15, '10900003', 6, '2025-08-25'),
    (16, '10900003', 4, '2025-08-24'),
    (17, '10900003', 13, '2026-02-03'),
    (18, '10900003', 15, '2026-02-04'),
    (19, '10900003', 19, '2026-08-18'),
    (20, '10900003', 23, '2026-08-23'),
    (21, '10900004', 1, '2025-08-28'),
    (22, '10900004', 2, '2025-08-29'),
    (23, '10900004', 14, '2026-02-02'),
    (24, '10900004', 11, '2026-01-30'),
    (25, '10900004', 16, '2026-08-20'),
    (26, '10900004', 19, '2026-08-20'),
    (27, '10900005', 8, '2025-08-25'),
    (28, '10900005', 9, '2025-08-25'),
    (29, '10900005', 15, '2026-02-01'),
    (30, '10900005', 14, '2026-01-30'),
    (31, '10900005', 23, '2026-08-27'),
    (32, '10900005', 21, '2026-08-17'),
    (33, '10900006', 1, '2025-08-20'),
    (34, '10900006', 2, '2025-08-24'),
    (35, '10900006', 10, '2026-01-30'),
    (36, '10900006', 11, '2026-02-02'),
    (37, '10900006', 19, '2026-08-19'),
    (38, '10900006', 24, '2026-08-26'),
    (39, '10900006', 23, '2026-08-24'),
    (40, '10900006', 21, '2026-08-23'),
    (41, '10900007', 4, '2025-08-21'),
    (42, '10900007', 5, '2025-08-24'),
    (43, '10900007', 12, '2026-01-27'),
    (44, '10900007', 11, '2026-02-03'),
    (45, '10900007', 16, '2026-08-17'),
    (46, '10900007', 24, '2026-08-26'),
    (47, '10900008', 6, '2025-08-25'),
    (48, '10900008', 13, '2026-01-29'),
    (49, '10900008', 21, '2026-08-24'),
    (50, '10900008', 16, '2026-08-24'),
    (51, '10900009', 7, '2025-08-29'),
    (52, '10900009', 8, '2025-08-29'),
    (53, '10900009', 14, '2026-02-01'),
    (54, '10900009', 15, '2026-01-26'),
    (55, '10900009', 17, '2026-08-20'),
    (56, '10900009', 16, '2026-08-25'),
    (57, '10900010', 8, '2025-08-29'),
    (58, '10900010', 9, '2025-08-27'),
    (59, '10900010', 15, '2026-01-29'),
    (60, '10900010', 12, '2026-01-29'),
    (61, '10900010', 22, '2026-08-23'),
    (62, '10900010', 19, '2026-08-18'),
    (63, '10900011', 1, '2025-08-27'),
    (64, '10900011', 2, '2025-08-24'),
    (65, '10900011', 10, '2026-02-02'),
    (66, '10900011', 11, '2026-01-30'),
    (67, '10900011', 19, '2026-08-23'),
    (68, '10900011', 25, '2026-08-23'),
    (69, '10900011', 23, '2026-08-19'),
    (70, '10900011', 22, '2026-08-27'),
    (71, '10900012', 4, '2025-08-18'),
    (72, '10900012', 5, '2025-08-18'),
    (73, '10900012', 12, '2026-01-30'),
    (74, '10900012', 15, '2026-01-27'),
    (75, '10900012', 18, '2026-08-26'),
    (76, '10900012', 25, '2026-08-22'),
    (77, '10900013', 6, '2025-08-21'),
    (78, '10900013', 3, '2025-08-28'),
    (79, '10900013', 13, '2026-02-04'),
    (80, '10900013', 10, '2026-01-27'),
    (81, '10900013', 25, '2026-08-24'),
    (82, '10900013', 17, '2026-08-22'),
    (83, '10900014', 7, '2025-08-28'),
    (84, '10900014', 14, '2026-02-06'),
    (85, '10900014', 16, '2026-08-26'),
    (86, '10900014', 20, '2026-08-19'),
    (87, '10900015', 8, '2025-08-26'),
    (88, '10900015', 9, '2025-08-25'),
    (89, '10900015', 15, '2026-02-02'),
    (90, '10900015', 14, '2026-02-04'),
    (91, '10900015', 17, '2026-08-18'),
    (92, '10900015', 22, '2026-08-19'),
    (93, '10900016', 1, '2025-08-24'),
    (94, '10900016', 2, '2025-08-26'),
    (95, '10900016', 10, '2026-01-27'),
    (96, '10900016', 11, '2026-02-05'),
    (97, '10900016', 19, '2026-08-28'),
    (98, '10900016', 21, '2026-08-24'),
    (99, '10900017', 4, '2025-08-25'),
    (100, '10900017', 5, '2025-08-20'),
    (101, '10900017', 12, '2026-02-01'),
    (102, '10900017', 14, '2026-02-03'),
    (103, '10900017', 19, '2026-08-19'),
    (104, '10900017', 16, '2026-08-22'),
    (105, '10900018', 6, '2025-08-21'),
    (106, '10900018', 4, '2025-08-19'),
    (107, '10900018', 13, '2026-02-05'),
    (108, '10900018', 11, '2026-01-29'),
    (109, '10900018', 16, '2026-08-20'),
    (110, '10900018', 19, '2026-08-23'),
    (111, '10900019', 7, '2025-08-21'),
    (112, '10900019', 6, '2025-08-22'),
    (113, '10900019', 14, '2026-01-29'),
    (114, '10900019', 10, '2026-01-27'),
    (115, '10900019', 21, '2026-08-20'),
    (116, '10900019', 24, '2026-08-21'),
    (117, '10900020', 8, '2025-08-18'),
    (118, '10900020', 9, '2025-08-25'),
    (119, '10900020', 15, '2026-02-05'),
    (120, '10900020', 12, '2026-02-06'),
    (121, '10900020', 23, '2026-08-18'),
    (122, '10900020', 16, '2026-08-26'),
    (123, '10900021', 1, '2025-08-29'),
    (124, '10900021', 2, '2025-08-24'),
    (125, '10900021', 10, '2026-01-29'),
    (126, '10900021', 11, '2026-02-01'),
    (127, '10900021', 19, '2026-08-17'),
    (128, '10900021', 25, '2026-08-21'),
    (129, '10900022', 4, '2025-08-23'),
    (130, '10900022', 5, '2025-08-19'),
    (131, '10900022', 12, '2026-01-26'),
    (132, '10900022', 10, '2026-01-29'),
    (133, '10900022', 25, '2026-08-26'),
    (134, '10900022', 19, '2026-08-27'),
    (135, '10900023', 6, '2025-08-22'),
    (136, '10900023', 9, '2025-08-18'),
    (137, '10900023', 13, '2026-02-04'),
    (138, '10900023', 14, '2026-02-01'),
    (139, '10900023', 19, '2026-08-26'),
    (140, '10900023', 23, '2026-08-26'),
    (141, '10900024', 7, '2025-08-29'),
    (142, '10900024', 4, '2025-08-29'),
    (143, '10900024', 14, '2026-01-30'),
    (144, '10900024', 13, '2026-01-28'),
    (145, '10900024', 24, '2026-08-17'),
    (146, '10900024', 19, '2026-08-28'),
    (147, '10900025', 24, '2026-08-27'),
    (148, '10900025', 25, '2026-08-22'),
    (149, '10900026', 16, '2026-08-26'),
    (150, '10900026', 18, '2026-08-25'),
    (151, '10900027', 20, '2026-08-25'),
    (152, '10900027', 21, '2026-08-25');

-- Academic results (92)
INSERT INTO academic_result (registration_id, score) VALUES
    (1, 62.0),
    (2, 69.0),
    (3, 76.5),
    (4, 91.0),
    (9, 66.0),
    (10, 75.5),
    (11, 94.5),
    (12, 64.0),
    (15, 97.0),
    (16, 74.5),
    (17, 65.5),
    (18, 84.5),
    (21, 38),
    (22, 59.5),
    (23, 66.5),
    (24, 78.0),
    (27, 90.0),
    (28, 61.5),
    (29, 61.5),
    (30, 78.5),
    (33, 85.0),
    (34, 59.5),
    (35, 60.5),
    (36, 69.5),
    (41, 80.0),
    (42, 70.5),
    (43, 67.5),
    (44, 78.5),
    (47, 73.5),
    (48, 64.0),
    (51, 81.0),
    (52, 70.5),
    (53, 80.0),
    (54, 60.5),
    (57, 71.5),
    (58, 51.5),
    (59, 97.0),
    (60, 97.0),
    (63, 75.0),
    (64, 93.0),
    (65, 57.5),
    (66, 68.5),
    (71, 77.0),
    (72, 84.0),
    (73, 94.5),
    (74, 32.0),
    (77, 92.5),
    (78, 64.5),
    (79, 55.0),
    (80, 69.5),
    (83, 82.0),
    (84, 73.5),
    (87, 85.0),
    (88, 85.5),
    (89, 73.5),
    (90, 67.5),
    (93, 77.0),
    (94, 93.0),
    (95, 60.5),
    (96, 64.0),
    (99, 73.0),
    (100, 77.0),
    (101, 75.0),
    (102, 73.0),
    (105, 80.5),
    (106, 87.5),
    (107, 68.0),
    (108, 61.0),
    (111, 80.5),
    (112, 56.5),
    (113, 67.5),
    (114, 69.5),
    (117, 85.5),
    (118, 83.0),
    (119, 85.5),
    (120, 97.0),
    (123, 73.0),
    (124, 45.0),
    (125, 68.0),
    (126, 77.0),
    (129, 90.0),
    (130, 55.5),
    (131, 74.5),
    (132, 76.0),
    (135, 69.5),
    (136, 50.0),
    (137, 55.0),
    (138, 69.5),
    (141, 87.0),
    (142, 71.5),
    (143, 64.0),
    (144, 52.5);

-- Grade scale (9)
INSERT INTO grade_scale (grade, min_score, max_score, grade_point) VALUES
    ('A', 80, 100, 4.0),
    ('B+', 75, 79.99, 3.5),
    ('B', 70, 74.99, 3.0),
    ('C+', 65, 69.99, 2.5),
    ('C', 60, 64.99, 2.0),
    ('D+', 55, 59.99, 1.5),
    ('D', 50, 54.99, 1.0),
    ('E', 45, 49.99, 0.5),
    ('F', 0, 44.99, 0.0);

-- I typed the IDs myself above, so the counters have to be moved past them.
-- Without this the next insert would try to use ID 1 again.
DO $$
BEGIN
    PERFORM setval(pg_get_serial_sequence('department', 'department_id'), (SELECT MAX(department_id) FROM department));
    PERFORM setval(pg_get_serial_sequence('lecturer', 'lecturer_id'), (SELECT MAX(lecturer_id) FROM lecturer));
    PERFORM setval(pg_get_serial_sequence('programme', 'programme_id'), (SELECT MAX(programme_id) FROM programme));
    PERFORM setval(pg_get_serial_sequence('course', 'course_id'), (SELECT MAX(course_id) FROM course));
    PERFORM setval(pg_get_serial_sequence('semester', 'semester_id'), (SELECT MAX(semester_id) FROM semester));
    PERFORM setval(pg_get_serial_sequence('course_offering', 'offering_id'), (SELECT MAX(offering_id) FROM course_offering));
    PERFORM setval(pg_get_serial_sequence('course_registration', 'registration_id'), (SELECT MAX(registration_id) FROM course_registration));
END;
$$;

COMMIT;

-- How many records I have against the minimum in the question
SELECT 'Departments' AS entity, COUNT(*) AS records, 5 AS minimum FROM department
UNION ALL SELECT 'Students', COUNT(*), 30 FROM student
UNION ALL SELECT 'Lecturers', COUNT(*), 10 FROM lecturer
UNION ALL SELECT 'Courses', COUNT(*), 15 FROM course
UNION ALL SELECT 'Semesters', COUNT(*), 3 FROM semester
UNION ALL SELECT 'Course registrations', COUNT(*), 60 FROM course_registration
UNION ALL SELECT 'Academic results', COUNT(*), 40 FROM academic_result;
