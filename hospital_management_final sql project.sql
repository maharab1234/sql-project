-- =====================================================================
-- HOSPITAL MANAGEMENT SYSTEM (v5) — OUTPATIENT CONSULTATION PLATFORM
-- Database: 364_Project_Summer26
-- Naming: PascalCase tables, camelCase columns
-- 13 entities, ~17 relationships (2 many-to-many junctions)
-- No pharmacy/medicine sales, no admission wards, no billing.
-- =====================================================================

-- ---------------------------------------------------------------------
-- SECTION 8: DATABASE + TABLE CREATION
-- ---------------------------------------------------------------------

CREATE DATABASE IF NOT EXISTS `364_Project_Summer26`;
USE `364_Project_Summer26`;

DROP TABLE IF EXISTS Feedback;
DROP TABLE IF EXISTS TestOrder;
DROP TABLE IF EXISTS LabTest;
DROP TABLE IF EXISTS MedicalRecord;
DROP TABLE IF EXISTS NurseAssignment;
DROP TABLE IF EXISTS Appointment;
DROP TABLE IF EXISTS Room;
DROP TABLE IF EXISTS DoctorAvailability;
DROP TABLE IF EXISTS Nurse;
DROP TABLE IF EXISTS Staff;
DROP TABLE IF EXISTS Patient;
DROP TABLE IF EXISTS Doctor;
DROP TABLE IF EXISTS DoctorCategory;

CREATE TABLE DoctorCategory (
    categoryId    INT PRIMARY KEY AUTO_INCREMENT,
    categoryName  VARCHAR(50) NOT NULL UNIQUE
);

-- Doctor.categoryId NOT NULL + FK: a doctor cannot exist under a
-- category that is not already in DoctorCategory.
CREATE TABLE Doctor (
    doctorId    INT PRIMARY KEY AUTO_INCREMENT,
    firstName   VARCHAR(50) NOT NULL,
    lastName    VARCHAR(50) NOT NULL,
    categoryId  INT NOT NULL,
    phone       VARCHAR(15),
    email       VARCHAR(100),
    FOREIGN KEY (categoryId) REFERENCES DoctorCategory(categoryId)
);

CREATE TABLE DoctorAvailability (
    availabilityId  INT PRIMARY KEY AUTO_INCREMENT,
    doctorId        INT NOT NULL,
    availableDate   DATE NOT NULL,
    startTime       TIME NOT NULL,
    endTime         TIME NOT NULL,
    slotStatus      VARCHAR(20) DEFAULT 'Available',
    FOREIGN KEY (doctorId) REFERENCES Doctor(doctorId)
);

CREATE TABLE Nurse (
    nurseId     INT PRIMARY KEY AUTO_INCREMENT,
    firstName   VARCHAR(50) NOT NULL,
    lastName    VARCHAR(50) NOT NULL,
    phone       VARCHAR(15)
);

CREATE TABLE Staff (
    staffId    INT PRIMARY KEY AUTO_INCREMENT,
    firstName  VARCHAR(50) NOT NULL,
    lastName   VARCHAR(50) NOT NULL,
    role       VARCHAR(50),
    phone      VARCHAR(15)
);

CREATE TABLE Patient (
    patientId   INT PRIMARY KEY AUTO_INCREMENT,
    firstName   VARCHAR(50) NOT NULL,
    lastName    VARCHAR(50) NOT NULL,
    dob         DATE,
    gender      VARCHAR(10),
    phone       VARCHAR(15),
    address     VARCHAR(150),
    bloodGroup  VARCHAR(5)
);

CREATE TABLE Room (
    roomId      INT PRIMARY KEY AUTO_INCREMENT,
    roomNumber  VARCHAR(10) NOT NULL,
    roomType    VARCHAR(30),
    floor       INT,
    status      VARCHAR(20)
);

CREATE TABLE Appointment (
    appointmentId       INT PRIMARY KEY AUTO_INCREMENT,
    patientId           INT NOT NULL,
    doctorId            INT NOT NULL,
    availabilityId      INT NOT NULL UNIQUE,
    roomId              INT NULL,
    requestDate         DATE NOT NULL,
    status              VARCHAR(20) DEFAULT 'Pending',
    approvedByStaffId   INT NULL,
    FOREIGN KEY (patientId) REFERENCES Patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES Doctor(doctorId),
    FOREIGN KEY (availabilityId) REFERENCES DoctorAvailability(availabilityId),
    FOREIGN KEY (roomId) REFERENCES Room(roomId),
    FOREIGN KEY (approvedByStaffId) REFERENCES Staff(staffId)
);

-- JUNCTION 1: Nurse <-> Appointment (many-to-many)
CREATE TABLE NurseAssignment (
    assignmentId   INT PRIMARY KEY AUTO_INCREMENT,
    nurseId        INT NOT NULL,
    appointmentId  INT NOT NULL,
    dutyRole       VARCHAR(50),
    FOREIGN KEY (nurseId) REFERENCES Nurse(nurseId),
    FOREIGN KEY (appointmentId) REFERENCES Appointment(appointmentId)
);

CREATE TABLE MedicalRecord (
    recordId       INT PRIMARY KEY AUTO_INCREMENT,
    patientId      INT NOT NULL,
    doctorId       INT NOT NULL,
    appointmentId  INT,
    visitDate      DATE,
    diagnosis      VARCHAR(200),
    notes          VARCHAR(300),
    FOREIGN KEY (patientId) REFERENCES Patient(patientId),
    FOREIGN KEY (doctorId) REFERENCES Doctor(doctorId),
    FOREIGN KEY (appointmentId) REFERENCES Appointment(appointmentId)
);

CREATE TABLE LabTest (
    labTestId    INT PRIMARY KEY AUTO_INCREMENT,
    testName     VARCHAR(100) NOT NULL,
    description  VARCHAR(200),
    standardFee  DECIMAL(8,2)
);

-- JUNCTION 2: MedicalRecord <-> LabTest (many-to-many)
CREATE TABLE TestOrder (
    orderId          INT PRIMARY KEY AUTO_INCREMENT,
    recordId         INT NOT NULL,
    labTestId        INT NOT NULL,
    orderDate        DATE,
    resultStatus     VARCHAR(20) DEFAULT 'Pending',
    FOREIGN KEY (recordId) REFERENCES MedicalRecord(recordId),
    FOREIGN KEY (labTestId) REFERENCES LabTest(labTestId)
);

CREATE TABLE Feedback (
    feedbackId     INT PRIMARY KEY AUTO_INCREMENT,
    appointmentId  INT NOT NULL,
    patientId      INT NOT NULL,
    rating         INT,
    comments       VARCHAR(300),
    feedbackDate   DATE,
    FOREIGN KEY (appointmentId) REFERENCES Appointment(appointmentId),
    FOREIGN KEY (patientId) REFERENCES Patient(patientId)
);

-- ---------------------------------------------------------------------
-- SAMPLE DATA
-- ---------------------------------------------------------------------

INSERT INTO DoctorCategory (categoryName) VALUES
('Cardiology'), ('Neurology'), ('Orthopedics'), ('Pediatrics'),
('General Medicine'), ('Dermatology'), ('ENT'), ('Psychiatry');

INSERT INTO Doctor (firstName, lastName, categoryId, phone, email) VALUES
('Rahim', 'Uddin', 1, '01811000001', 'rahim.uddin@hms.com'),
('Karim', 'Hossain', 1, '01811000002', 'karim.hossain@hms.com'),
('Nusrat', 'Jahan', 2, '01811000003', 'nusrat.jahan@hms.com'),
('Farhan', 'Ahmed', 2, '01811000004', 'farhan.ahmed@hms.com'),
('Sadia', 'Islam', 3, '01811000005', 'sadia.islam@hms.com'),
('Tanvir', 'Rahman', 3, '01811000006', 'tanvir.rahman@hms.com'),
('Mehreen', 'Akter', 4, '01811000007', 'mehreen.akter@hms.com'),
('Imran', 'Kabir', 4, '01811000008', 'imran.kabir@hms.com'),
('Shirin', 'Sultana', 5, '01811000009', 'shirin.sultana@hms.com'),
('Anwar', 'Hossain', 5, '01811000010', 'anwar.hossain@hms.com'),
('Rumana', 'Islam', 6, '01811000011', 'rumana.islam@hms.com'),
('Zahid', 'Khan', 7, '01811000012', 'zahid.khan@hms.com');

INSERT INTO DoctorAvailability (doctorId, availableDate, startTime, endTime, slotStatus) VALUES
(1, '2026-02-01', '09:00:00', '09:30:00', 'Booked'),
(1, '2026-02-01', '09:30:00', '10:00:00', 'Available'),
(2, '2026-02-01', '10:00:00', '10:30:00', 'Booked'),
(2, '2026-02-02', '10:00:00', '10:30:00', 'Available'),
(3, '2026-02-01', '11:00:00', '11:30:00', 'Booked'),
(3, '2026-02-03', '11:00:00', '11:30:00', 'Available'),
(4, '2026-02-02', '09:00:00', '09:30:00', 'Booked'),
(5, '2026-02-02', '14:00:00', '14:30:00', 'Booked'),
(6, '2026-02-03', '14:00:00', '14:30:00', 'Booked'),
(7, '2026-02-01', '15:00:00', '15:30:00', 'Booked'),
(7, '2026-02-04', '15:00:00', '15:30:00', 'Available'),
(8, '2026-02-02', '15:30:00', '16:00:00', 'Booked'),
(9, '2026-02-01', '13:00:00', '13:30:00', 'Booked'),
(9, '2026-02-04', '13:00:00', '13:30:00', 'Available'),
(10, '2026-02-03', '09:00:00', '09:30:00', 'Available'),
(11, '2026-02-02', '11:00:00', '11:30:00', 'Booked'),
(11, '2026-02-05', '11:00:00', '11:30:00', 'Available'),
(12, '2026-02-03', '10:00:00', '10:30:00', 'Booked'),
(12, '2026-02-06', '10:00:00', '10:30:00', 'Available');

INSERT INTO Nurse (firstName, lastName, phone) VALUES
('Nadia', 'Chowdhury', '01911000001'),
('Rima', 'Sultana', '01911000002'),
('Jannat', 'Ara', '01911000003'),
('Sultana', 'Begum', '01911000004'),
('Farida', 'Yasmin', '01911000005'),
('Ruma', 'Akter', '01911000006'),
('Salma', 'Khatun', '01911000007'),
('Poppy', 'Rani', '01911000008');

INSERT INTO Staff (firstName, lastName, role, phone) VALUES
('Jahid', 'Molla', 'Receptionist', '01511000001'),
('Rina', 'Aktar', 'Receptionist', '01511000002'),
('Suman', 'Chowdhury', 'Admin Coordinator', '01511000003'),
('Priya', 'Das', 'Admin Coordinator', '01511000004'),
('Kamal', 'Hasan', 'Front Desk', '01511000005'),
('Tania', 'Ferdous', 'Front Desk', '01511000006');

INSERT INTO Patient (firstName, lastName, dob, gender, phone, address, bloodGroup) VALUES
('Abdul', 'Kader', '1985-03-12', 'Male', '01611000001', 'Mirpur, Dhaka', 'O+'),
('Ayesha', 'Siddika', '1992-07-25', 'Female', '01611000002', 'Dhanmondi, Dhaka', 'A+'),
('Bashir', 'Ahmed', '1978-11-02', 'Male', '01611000003', 'Uttara, Dhaka', 'B+'),
('Champa', 'Rani', '2001-01-15', 'Female', '01611000004', 'Mohammadpur, Dhaka', 'O-'),
('Delwar', 'Hossain', '1965-05-30', 'Male', '01611000005', 'Gulshan, Dhaka', 'AB+'),
('Eshita', 'Karim', '1998-09-09', 'Female', '01611000006', 'Banani, Dhaka', 'A-'),
('Faruk', 'Mia', '1955-12-20', 'Male', '01611000007', 'Jatrabari, Dhaka', 'B-'),
('Golapi', 'Begum', '1988-04-18', 'Female', '01611000008', 'Badda, Dhaka', 'O+'),
('Habib', 'Rahman', '1970-06-06', 'Male', '01611000009', 'Tejgaon, Dhaka', 'AB-'),
('Ishrat', 'Jahan', '1995-02-28', 'Female', '01611000010', 'Rampura, Dhaka', 'A+'),
('Jalal', 'Uddin', '1982-08-14', 'Male', '01611000011', 'Wari, Dhaka', 'B+'),
('Kulsum', 'Akter', '2003-10-01', 'Female', '01611000012', 'Khilgaon, Dhaka', 'O+'),
('Liton', 'Chandra', '1960-01-01', 'Male', '01611000013', 'Shyamoli, Dhaka', 'A+'),
('Moushumi', 'Alam', '1990-03-03', 'Female', '01611000014', 'Lalbagh, Dhaka', 'B-'),
('Nazmul', 'Haque', '1975-07-07', 'Male', '01611000015', 'Kafrul, Dhaka', 'O-');

INSERT INTO Room (roomNumber, roomType, floor, status) VALUES
('C-101', 'Consultation', 1, 'Active'),
('C-102', 'Consultation', 1, 'Active'),
('C-103', 'Consultation', 1, 'Active'),
('E-201', 'Examination', 2, 'Active'),
('E-202', 'Examination', 2, 'Active'),
('D-301', 'Diagnostic', 3, 'Active'),
('D-302', 'Diagnostic', 3, 'Maintenance'),
('C-104', 'Consultation', 1, 'Active');

INSERT INTO Appointment (patientId, doctorId, availabilityId, roomId, requestDate, status, approvedByStaffId) VALUES
(1, 1, 1, 1, '2026-01-28', 'Completed', 1),
(2, 2, 3, 2, '2026-01-28', 'Completed', 2),
(3, 3, 5, 1, '2026-01-29', 'Completed', 1),
(4, 4, 7, 3, '2026-01-29', 'Approved', 3),
(5, 5, 8, 4, '2026-01-29', 'Completed', 2),
(6, 6, 9, 5, '2026-01-30', 'Completed', 4),
(7, 7, 10, 3, '2026-01-30', 'Approved', 3),
(8, 8, 12, 8, '2026-01-30', 'Completed', 1),
(9, 9, 13, 1, '2026-01-31', 'Completed', 2),
(10, 11, 16, 2, '2026-01-31', 'Completed', 4),
(11, 12, 18, 8, '2026-01-31', 'Rejected', 2),
(12, 1, 2, 1, '2026-02-01', 'Pending', NULL),
(13, 2, 4, NULL, '2026-02-01', 'Pending', NULL),
(14, 7, 11, 3, '2026-02-01', 'Cancelled', 3),
(15, 9, 14, 4, '2026-02-02', 'Approved', 1);

INSERT INTO NurseAssignment (nurseId, appointmentId, dutyRole) VALUES
(1, 1, 'Vitals'),
(2, 1, 'Assisting'),
(1, 3, 'Triage'),
(3, 2, 'Vitals'),
(4, 5, 'Assisting'),
(5, 6, 'Vitals'),
(5, 8, 'Triage'),
(6, 9, 'Assisting'),
(7, 10, 'Vitals'),
(2, 5, 'Assisting'),
(8, 4, 'Triage'),
(1, 15, 'Vitals');

INSERT INTO MedicalRecord (patientId, doctorId, appointmentId, visitDate, diagnosis, notes) VALUES
(1, 1, 1, '2026-02-01', 'Hypertension', 'Follow-up advised in 2 weeks'),
(2, 2, 2, '2026-02-01', 'Arrhythmia', 'ECG ordered'),
(3, 3, 3, '2026-02-01', 'Migraine', 'Advised rest and hydration'),
(5, 5, 5, '2026-02-01', 'Fractured Arm', 'X-ray ordered, cast applied'),
(6, 6, 6, '2026-02-01', 'Skin Allergy', 'Topical care advised'),
(8, 8, 8, '2026-02-02', 'Fever', 'Blood test ordered'),
(9, 9, 9, '2026-02-02', 'Gastritis', 'Diet counseling given'),
(10, 11, 10, '2026-02-02', 'Eczema', 'Follow-up in 3 weeks'),
(1, 1, NULL, '2025-11-05', 'Hypertension', 'Earlier unrelated visit'),
(3, 3, NULL, '2025-12-10', 'Tension Headache', 'Resolved without medication');

INSERT INTO LabTest (testName, description, standardFee) VALUES
('Complete Blood Count', 'Full blood panel', 500.00),
('X-Ray', 'Bone and chest imaging', 800.00),
('ECG', 'Electrocardiogram', 1200.00),
('MRI Brain', 'Magnetic resonance imaging', 6000.00),
('Blood Sugar', 'Fasting glucose test', 300.00),
('Lipid Profile', 'Cholesterol panel', 900.00),
('Urine Analysis', 'Routine urine test', 250.00),
('Allergy Panel', 'Common allergen screening', 2500.00);

INSERT INTO TestOrder (recordId, labTestId, orderDate, resultStatus) VALUES
(1, 3, '2026-02-01', 'Completed'),
(1, 6, '2026-02-01', 'Completed'),
(2, 3, '2026-02-01', 'Completed'),
(4, 2, '2026-02-01', 'Completed'),
(6, 1, '2026-02-02', 'Pending'),
(6, 5, '2026-02-02', 'Completed'),
(7, 7, '2026-02-02', 'Completed'),
(5, 8, '2026-02-01', 'Pending'),
(3, 4, '2026-02-01', 'Pending'),
(1, 1, '2026-02-01', 'Completed');

INSERT INTO Feedback (appointmentId, patientId, rating, comments, feedbackDate) VALUES
(1, 1, 5, 'Very attentive doctor', '2026-02-02'),
(2, 2, 4, 'Good but long wait', '2026-02-02'),
(3, 3, 5, 'Explained everything clearly', '2026-02-02'),
(5, 5, 3, 'Average experience', '2026-02-02'),
(6, 6, 4, 'Helpful staff', '2026-02-02'),
(8, 8, 2, 'Rushed consultation', '2026-02-03'),
(9, 9, 5, 'Excellent service', '2026-02-03'),
(10, 10, 4, 'Satisfied overall', '2026-02-03');

-- =====================================================================

-- =====================================================================
-- SECTION 9: SQL QUERIES
-- 30 queries total | 8 subqueries | 7 JOINs | covers all semester topics
-- Topics: SELECT, WHERE, DISTINCT, LIKE, BETWEEN, IN, IS NULL,
--         ORDER BY, LIMIT, string/date functions, GROUP BY, HAVING,
--         INNER JOIN, LEFT JOIN, multi-table JOIN, subquery (scalar /
--         IN / NOT IN / EXISTS / correlated / derived table),
--         aggregate functions, set operation
-- =====================================================================

-- -----------------------------------------------------------------------
-- A. BASIC SELECT, WHERE, DISTINCT, LIKE, BETWEEN, IN, IS NULL  (Q1–Q6)
-- -----------------------------------------------------------------------

-- Q1. All patients with blood group O+ (basic SELECT + WHERE)
SELECT firstName, lastName, bloodGroup
FROM Patient
WHERE bloodGroup = 'O+';

-- Q2. Appointments still waiting for staff approval (WHERE + enum filter)
SELECT appointmentId, patientId, doctorId, requestDate, status
FROM Appointment
WHERE status = 'Pending';

-- Q3. Distinct appointment statuses currently in the system (DISTINCT)
SELECT DISTINCT status
FROM Appointment;

-- Q4. Doctors whose first name starts with 'R' (LIKE)
SELECT firstName, lastName, email
FROM Doctor
WHERE firstName LIKE 'R%';

-- Q5. Lab tests with fees between 500 and 1500 (BETWEEN)
SELECT testName, standardFee
FROM LabTest
WHERE standardFee BETWEEN 500 AND 1500;

-- Q6. Appointments that have no room assigned yet (IS NULL)
SELECT appointmentId, patientId, doctorId, status
FROM Appointment
WHERE roomId IS NULL;

-- -----------------------------------------------------------------------
-- B. ORDER BY, LIMIT, STRING & DATE FUNCTIONS               (Q7–Q11)
-- -----------------------------------------------------------------------

-- Q7. Patients ordered by date of birth, youngest first (ORDER BY)
SELECT firstName, lastName, dob
FROM Patient
ORDER BY dob DESC;

-- Q8. Top 5 most recently requested appointments (ORDER BY + LIMIT)
SELECT appointmentId, patientId, doctorId, requestDate, status
FROM Appointment
ORDER BY requestDate DESC
LIMIT 5;

-- Q9. Doctor full names built with CONCAT + their email (string function)
SELECT CONCAT(firstName, ' ', lastName) AS doctorName, email
FROM Doctor;

-- Q10. Patients older than 40 — age calculated from dob (date function)
SELECT firstName, lastName,
       TIMESTAMPDIFF(YEAR, dob, CURDATE()) AS age
FROM Patient
WHERE TIMESTAMPDIFF(YEAR, dob, CURDATE()) > 40;

-- Q11. All feedback sorted by rating lowest first, with comment preview
--      using LEFT() to trim long text (string function)
SELECT feedbackId, appointmentId, rating,
       LEFT(comments, 40) AS commentPreview
FROM Feedback
ORDER BY rating ASC;

-- -----------------------------------------------------------------------
-- C. AGGREGATE FUNCTIONS, GROUP BY, HAVING                  (Q12–Q16)
-- -----------------------------------------------------------------------

-- Q12. Total number of registered patients (COUNT)
SELECT COUNT(*) AS totalPatients
FROM Patient;

-- Q13. Number of appointments per status (GROUP BY)
SELECT status, COUNT(*) AS total
FROM Appointment
GROUP BY status;

-- Q14. Average, minimum, and maximum feedback rating (multiple aggregates)
SELECT AVG(rating)  AS averageRating,
       MIN(rating)  AS lowestRating,
       MAX(rating)  AS highestRating
FROM Feedback;

-- Q15. Number of doctors per category (GROUP BY with COUNT)
SELECT categoryId, COUNT(*) AS doctorCount
FROM Doctor
GROUP BY categoryId;

-- Q16. Categories with more than one doctor (GROUP BY + HAVING)
SELECT categoryId, COUNT(*) AS doctorCount
FROM Doctor
GROUP BY categoryId
HAVING COUNT(*) > 1;

-- -----------------------------------------------------------------------
-- D. JOIN QUERIES (INNER JOIN, LEFT JOIN, multi-table)      (Q17–Q23)
-- -----------------------------------------------------------------------

-- Q17. Doctors with their category name (INNER JOIN — 2 tables)
SELECT CONCAT(doc.firstName, ' ', doc.lastName) AS doctorName,
       c.categoryName
FROM Doctor doc
JOIN DoctorCategory c ON doc.categoryId = c.categoryId;

-- Q18. Nurses assigned to each appointment with their duty role
--      (INNER JOIN through junction table)
SELECT na.appointmentId,
       CONCAT(n.firstName, ' ', n.lastName) AS nurseName,
       na.dutyRole
FROM NurseAssignment na
JOIN Nurse n ON na.nurseId = n.nurseId
ORDER BY na.appointmentId;

-- Q19. All patients and any appointments they have made (LEFT JOIN)
SELECT CONCAT(p.firstName, ' ', p.lastName) AS patientName,
       a.appointmentId,
       a.status
FROM Patient p
LEFT JOIN Appointment a ON p.patientId = a.patientId;

-- Q20. Lab tests ordered for each diagnosis (JOIN through junction table)
SELECT mr.diagnosis,
       lt.testName,
       lt.standardFee,
       t.resultStatus
FROM TestOrder t
JOIN MedicalRecord mr ON t.recordId = mr.recordId
JOIN LabTest lt        ON t.labTestId = lt.labTestId;

-- Q21. Full appointment details — patient, doctor, slot, room
--      (4-table JOIN including LEFT JOIN for optional room)
SELECT a.appointmentId,
       CONCAT(p.firstName,   ' ', p.lastName)   AS patientName,
       CONCAT(doc.firstName, ' ', doc.lastName)  AS doctorName,
       da.availableDate,
       da.startTime,
       r.roomNumber,
       a.status
FROM Appointment a
JOIN Patient             p   ON a.patientId      = p.patientId
JOIN Doctor              doc ON a.doctorId       = doc.doctorId
JOIN DoctorAvailability  da  ON a.availabilityId = da.availabilityId
LEFT JOIN Room           r   ON a.roomId         = r.roomId;

-- Q22. Feedback with the patient's name and the attending doctor's name
--      (multi-table JOIN via Appointment as bridge)
SELECT CONCAT(p.firstName,   ' ', p.lastName)   AS patientName,
       CONCAT(doc.firstName, ' ', doc.lastName)  AS doctorName,
       f.rating,
       f.comments
FROM Feedback f
JOIN Appointment a   ON f.appointmentId = a.appointmentId
JOIN Patient     p   ON f.patientId     = p.patientId
JOIN Doctor      doc ON a.doctorId      = doc.doctorId;

-- Q23. Approved or completed appointments showing the staff who approved
--      (INNER JOIN — staff approval workflow)
SELECT a.appointmentId,
       a.status,
       CONCAT(s.firstName, ' ', s.lastName) AS approvedBy,
       s.role
FROM Appointment a
JOIN Staff s ON a.approvedByStaffId = s.staffId;

-- -----------------------------------------------------------------------
-- E. SUBQUERIES (scalar, IN, NOT IN, EXISTS, derived table) (Q24–Q30)
-- -----------------------------------------------------------------------

-- Q24. The most expensive lab test (scalar subquery in WHERE)
SELECT testName, standardFee
FROM LabTest
WHERE standardFee = (SELECT MAX(standardFee) FROM LabTest);

-- Q25. Patients who have never booked any appointment (NOT IN subquery)
SELECT firstName, lastName
FROM Patient
WHERE patientId NOT IN (SELECT patientId FROM Appointment);

-- Q26. Availability slots that have never been booked (NOT IN subquery)
SELECT availabilityId, doctorId, availableDate, startTime
FROM DoctorAvailability
WHERE availabilityId NOT IN (SELECT availabilityId FROM Appointment);

-- Q27. Nurses who have never been assigned to any appointment
--      (NOT IN subquery)
SELECT CONCAT(firstName, ' ', lastName) AS nurseName
FROM Nurse
WHERE nurseId NOT IN (SELECT nurseId FROM NurseAssignment);

-- Q28. Appointments that received a below-average rating (scalar subquery)
SELECT appointmentId, rating, comments
FROM Feedback
WHERE rating < (SELECT AVG(rating) FROM Feedback);

-- Q29. Doctors in the same category as Dr. Rahim Uddin
--      (correlated/nested scalar subquery)
SELECT CONCAT(firstName, ' ', lastName) AS doctorName
FROM Doctor
WHERE categoryId = (
    SELECT categoryId FROM Doctor
    WHERE firstName = 'Rahim' AND lastName = 'Uddin'
)
AND NOT (firstName = 'Rahim' AND lastName = 'Uddin');

-- Q30. Patients with the highest number of appointments
--      (derived table subquery + scalar subquery)
SELECT CONCAT(p.firstName, ' ', p.lastName) AS patientName,
       counts.apptCount
FROM Patient p
JOIN (
    SELECT patientId, COUNT(*) AS apptCount
    FROM Appointment
    GROUP BY patientId
) AS counts ON p.patientId = counts.patientId
WHERE counts.apptCount = (
    SELECT MAX(apptCount)
    FROM (
        SELECT COUNT(*) AS apptCount
        FROM Appointment
        GROUP BY patientId
    ) AS m
);
