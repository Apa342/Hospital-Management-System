CREATE DATABASE Hospital;

USE Hospital;

CREAT TABLE DEPARTMENT(
DEPARTMENT_ID INT PRIMARY KEY,
DEPARTMENT_NAME VARCHAR(100),
LOCATION VARCHAR(100)
);
INSERT INTO Department VALUES
(1, 'Cardiology', 'Hyderabad'),
(2, 'Neurology', 'Medchal'),
(3, 'Orthopedics', 'Kukatpally'),
(4, 'Pediatrics', 'Secunderabad'),
(5, 'Dental', 'Miyapur');
SELECT * FROM DEPARTMENT;

CREATE TABLE Doctor (
    DOCTOR_ID INT PRIMARY KEY,
    DEPARTMENT_ID INT,
    DOCTOR_NAME VARCHAR(50),
    SPECIALIZATION VARCHAR(50),
    PHONE VARCHAR(15),
    EXPERIENCE INT
);
INSERT INTO Doctor VALUES
(101, 1, 'Dr. Ravi', 'Heart Specialist', '9876543210', 10),
(102, 2, 'Dr. Priya', 'Brain Specialist', '9876543211', 8),
(103, 3, 'Dr. Kumar', 'Bone Specialist', '9876543212', 12),
(104, 4, 'Dr. Sneha', 'Child Specialist', '9876543213', 6),
(105, 5, 'Dr. Arun', 'Dentist', '9876543214', 5);
SELECT * FROM DOCTOR;

CREATE TABLE Patient (
    PATIENT_ID INT PRIMARY KEY,
    PATIENT_NAME VARCHAR(50),
    GENDER VARCHAR(10),
    AGE INT,
    PHONE VARCHAR(15),
    ADDRESS VARCHAR(50)
);
INSERT INTO Patient VALUES
(201, 'Rahul', 'Male', 25, '9000000001', 'Hyderabad'),
(202, 'Priya', 'Female', 30, '9000000002', 'Medchal'),
(203, 'Kiran', 'Male', 45, '9000000003', 'Kukatpally'),
(204, 'Sneha', 'Female', 22, '9000000004', 'Miyapur'),
(205, 'Arjun', 'Male', 35, '9000000005', 'Secunderabad');
SELECT * FROM Patient;

CREATE TABLE Staff (
    STAFF_ID INT PRIMARY KEY,
    DEPARTMENT_ID INT,
    STAFF_NAME VARCHAR(50),
    DESIGNATION VARCHAR(50),
    PHONE VARCHAR(15)
);
INSERT INTO Staff VALUES
(301, 1, 'Ramesh', 'Nurse', '8000000001'),
(302, 2, 'Suresh', 'Receptionist', '8000000002'),
(303, 3, 'Anitha', 'Lab Technician', '8000000003'),
(304, 4, 'Meena', 'Nurse', '8000000004'),
(305, 5, 'Rajesh', 'Manager', '8000000005');
SELECT * FROM Staff;

CREATE TABLE Appointment (
    APPOINTMENT_ID INT PRIMARY KEY,
    PATIENT_ID INT,
    DOCTOR_ID INT,
    APPOINTMENT_DATE DATE,
    APPOINTMENT_TIME TIME,
    STATUS VARCHAR(20)
);
INSERT INTO Appointment VALUES
(401, 201, 101, '2026-12-20', '10:00:00', 'Completed'),
(402, 202, 102, '2026-12-20', '11:00:00', 'Pending'),
(403, 203, 103, '2026-12-21', '12:00:00', 'Completed'),
(404, 204, 104, '2026-12-21', '02:00:00', 'Cancelled'),
(405, 205, 105, '2026-12-22', '03:00:00', 'Pending');
SELECT * FROM Appointment;

CREATE TABLE Bill (
    BILL_ID INT PRIMARY KEY,
    APPOINTMENT_ID INT,
    AMOUNT DECIMAL(10,2),
    PAYMENT_METHOD VARCHAR(20),
    PAYMENT_STATUS VARCHAR(20),
    FOREIGN KEY (APPOINTMENT_ID)
    REFERENCES Appointment(APPOINTMENT_ID)
);
INSERT INTO Bill VALUES
(501, 401, 5000, 'Cash', 'Paid'),
(502, 402, 3000, 'UPI', 'Pending'),
(503, 403, 7000, 'Card', 'Paid'),
(504, 404, 2000, 'Cash', 'Unpaid'),
(505, 405, 1500, 'UPI', 'Paid');
SELECT * FROM Bill;

CREATE TABLE Medicine (
    MEDICINE_ID INT PRIMARY KEY,
    MEDICINE_NAME VARCHAR(50),
    MANUFACTURER VARCHAR(50),
    STOCK INT
);
INSERT INTO Medicine VALUES
(601, 'Paracetamol', 'ABC Pharma', 20),
(602, 'Amoxicillin', 'XYZ Pharma', 50),
(603, 'Cetirizine', 'MedPlus', 30),
(604, 'Ibuprofen', 'HealthCare', 40),
(605, 'Vitamin C', 'ABC Pharma', 60);
SELECT * FROM Medicine;

CREATE TABLE Prescription (
    PRESCRIPTION_ID INT PRIMARY KEY,
    APPOINTMENT_ID INT,
    MEDICINE_ID INT,
    DOSAGE VARCHAR(50),
    DURATION VARCHAR(20),
    FOREIGN KEY (APPOINTMENT_ID)
    REFERENCES Appointment(APPOINTMENT_ID),
    FOREIGN KEY (MEDICINE_ID)
    REFERENCES Medicine(MEDICINE_ID)
);
INSERT INTO Prescription VALUES
(701, 401, 601, '500mg twice daily', '5 Days'),
(702, 401, 602, '250mg twice daily', '7 Days'),
(703, 402, 603, '10mg once daily', '3 Days'),
(704, 403, 604, '400mg twice daily', '5 Days'),
(705, 404, 605, 'One tablet daily', '10 Days'),
(706, 405, 601, '500mg once daily', '3 Days');
SELECT * FROM Prescription;


SHOW DATABASES;
USE hospital;
SHOW TABLES;
SELECT * FROM DOCTOR;


Quries

1.Display doctor names, specializations and department locations.
SELECT 
    d.DOCTOR_NAME,
    d.SPECIALIZATION,
    dep.LOCATION
FROM Doctor d
JOIN Department dep
ON d.DEPARTMENT_ID = dep.DEPARTMENT_ID;

2. Display patient names with their appointment dates and times.
SELECT 
    p.PATIENT_NAME,
    a.APPOINTMENT_DATE,
    a.APPOINTMENT_TIME
FROM Patient p
JOIN Appointment a
ON p.PATIENT_ID = a.PATIENT_ID;

3.. Display staff names with their designations and department names.
SELECT 
    s.STAFF_NAME,
    s.DESIGNATION,
    d.DEPARTMENT_NAME
FROM Staff s
JOIN Department d
ON s.DEPARTMENT_ID = d.DEPARTMENT_ID;

4.Display doctor names with patient names and appointment status.
SELECT 
    d.DOCTOR_NAME,
    p.PATIENT_NAME,
    a.STATUS
FROM Appointment a
JOIN Doctor d
ON a.DOCTOR_ID = d.DOCTOR_ID
JOIN Patient p
ON a.PATIENT_ID = p.PATIENT_ID;

5.Display patient names with their bill amounts and payment modes.
SELECT 
    p.PATIENT_NAME,
    b.BILL_AMOUNT,
    b.PAYMENT_MODE
FROM Patient p
JOIN Billing b
ON p.PATIENT_ID = b.PATIENT_ID;

6.Display medicine names with prescription dosage and duration.
SELECT 
    m.MEDICINE_NAME,
    pi.DOSAGE,
    pi.DURATION
FROM Medicine m
JOIN Prescription_Item pi
ON m.MEDICINE_ID = pi.MEDICINE_ID;

7.Display doctors who have treated patients from the Cardiology department
SELECT DISTINCT
    d.DOCTOR_NAME
FROM Doctor d
JOIN Department dep
ON d.DEPARTMENT_ID = dep.DEPARTMENT_ID
JOIN Appointment a
ON d.DOCTOR_ID = a.DOCTOR_ID
WHERE dep.DEPARTMENT_NAME = 'Cardiology';

8.Display all patients and their bill details, including patients without bills.
SELECT
    p.PATIENT_NAME,
    b.BILL_ID,
    b.BILL_AMOUNT,
    b.PAYMENT_MODE
FROM Patient p
LEFT JOIN Billing b
ON p.PATIENT_ID = b.PATIENT_ID;

9.Display appointment IDs, doctor names and prescribed medicine names.
SELECT
    a.APPOINTMENT_ID,
    d.DOCTOR_NAME,
    m.MEDICINE_NAME
FROM Appointment a
JOIN Doctor d
ON a.DOCTOR_ID = d.DOCTOR_ID
JOIN Prescription pr
ON a.APPOINTMENT_ID = pr.APPOINTMENT_ID
JOIN Prescription_Item pi
ON pr.PRESCRIPTION_ID = pi.PRESCRIPTION_ID
JOIN Medicine m
ON pi.MEDICINE_ID = m.MEDICINE_ID;

10.Display department names with doctor names and staff names.
SELECT
    dep.DEPARTMENT_NAME,
    d.DOCTOR_NAME,
    s.STAFF_NAME
FROM Department dep
LEFT JOIN Doctor d
ON dep.DEPARTMENT_ID = d.DEPARTMENT_ID
LEFT JOIN Staff s
ON dep.DEPARTMENT_ID = s.DEPARTMENT_ID;


11.Find doctors whose experience is greater than the average experience of all doctors.
SELECT
    DOCTOR_NAME,
    EXPERIENCE
FROM Doctor
WHERE EXPERIENCE > (
    SELECT AVG(EXPERIENCE)
    FROM Doctor
);

12.Find medicines whose price is greater than the average medicine price.
SELECT
    MEDICINE_NAME,
    PRICE
FROM Medicine
WHERE PRICE > (
    SELECT AVG(PRICE)
    FROM Medicine
);

13.Display patients who have booked appointments with doctors from the Neurology department.
SELECT DISTINCT
    p.PATIENT_NAME
FROM Patient p
JOIN Appointment a
ON p.PATIENT_ID = a.PATIENT_ID
JOIN Doctor d
ON a.DOCTOR_ID = d.DOCTOR_ID
JOIN Department dep
ON d.DEPARTMENT_ID = dep.DEPARTMENT_ID
WHERE dep.DEPARTMENT_NAME = 'Neurology';

14.Find the doctor with the minimum experience.
SELECT
    DOCTOR_NAME,
    EXPERIENCE
FROM Doctor
WHERE EXPERIENCE = (
    SELECT MIN(EXPERIENCE)
    FROM Doctor
);

15.Display patients who have bills greater than the average bill amount.
SELECT
    p.PATIENT_NAME,
    b.BILL_AMOUNT
FROM Patient p
JOIN Billing b
ON p.PATIENT_ID = b.PATIENT_ID
WHERE b.BILL_AMOUNT > (
    SELECT AVG(BILL_AMOUNT)
    FROM Billing
);

16.Find departments that have more doctors than the average number of doctors per department.
SELECT 
    D.DEPARTMENT_ID,
    D.DEPARTMENT_NAME,
    COUNT(DR.DOCTOR_ID) AS TOTAL_DOCTORS
FROM Department D
LEFT JOIN Doctor DR
ON D.DEPARTMENT_ID = DR.DEPARTMENT_ID
GROUP BY D.DEPARTMENT_ID, D.DEPARTMENT_NAME
HAVING COUNT(DR.DOCTOR_ID) >
(
    SELECT AVG(DOCTOR_COUNT)
    FROM
    (
        SELECT COUNT(DR2.DOCTOR_ID) AS DOCTOR_COUNT
        FROM Department D2
        LEFT JOIN Doctor DR2
        ON D2.DEPARTMENT_ID = DR2.DEPARTMENT_ID
        GROUP BY D2.DEPARTMENT_ID
    ) AS TEMP
);

17.Display medicines that have never been prescribed.
SELECT *
FROM Medicine M
WHERE NOT EXISTS
(
    SELECT 1
    FROM Prescription_Item PI
    WHERE PI.MEDICINE_ID = M.MEDICINE_ID
);

18.Find patients who have appointments with more than one doctor.
SELECT 
    P.PATIENT_ID,
    P.PATIENT_NAME,
    COUNT(DISTINCT A.DOCTOR_ID) AS TOTAL_DOCTORS
FROM Patient P
JOIN Appointment A
ON P.PATIENT_ID = A.PATIENT_ID
GROUP BY P.PATIENT_ID, P.PATIENT_NAME
HAVING COUNT(DISTINCT A.DOCTOR_ID) > 1;

19.Create a procedure to display doctors from a particular department.
DELIMITER //

CREATE PROCEDURE GetDoctorsByDepartment(
    IN P_DEPARTMENT_ID INT
)
BEGIN
    SELECT *
    FROM Doctor
    WHERE DEPARTMENT_ID = P_DEPARTMENT_ID;
END //

DELIMITER ;
CALL GetDoctorsByDepartment(1);

20.Create a procedure to display appointments of a particular patient.
DELIMITER //

CREATE PROCEDURE GetAppointmentsByPatient(
    IN P_PATIENT_ID INT
)
BEGIN
    SELECT *
    FROM Appointment
    WHERE PATIENT_ID = P_PATIENT_ID;
END //

DELIMITER ;
CALL GetAppointmentsByPatient(1);

21.Create a procedure to display bills based on payment status.
DELIMITER //

CREATE PROCEDURE GetBillsByPaymentStatus(
    IN P_PAYMENT_MODE VARCHAR(30)
)
BEGIN
    SELECT *
    FROM Billing
    WHERE PAYMENT_MODE = P_PAYMENT_MODE;
END //

DELIMITER ;
CALL GetBillsByPaymentStatus('Cash');

22.Create a procedure to display medicines below a given price.
DELIMITER //

CREATE PROCEDURE GetMedicinesBelowPrice(
    IN P_PRICE DECIMAL(10,2)
)
BEGIN
    SELECT *
    FROM Medicine
    WHERE PRICE < P_PRICE;
END //

DELIMITER ;
CALL GetMedicinesBelowPrice(500);

23.Create a procedure to count appointments of a particular doctor.
DELIMITER //

CREATE PROCEDURE CountDoctorAppointments(
    IN P_DOCTOR_ID INT
)
BEGIN
    SELECT COUNT(*) AS TOTAL_APPOINTMENTS
    FROM Appointment
    WHERE DOCTOR_ID = P_DOCTOR_ID;
END //

DELIMITER ;
CALL CountDoctorAppointments(1);

24.Create a procedure to calculate the total bill amount of a patient.
DELIMITER //

CREATE PROCEDURE GetTotalBillAmount(
    IN P_PATIENT_ID INT
)
BEGIN
    SELECT 
        PATIENT_ID,
        SUM(BILL_AMOUNT) AS TOTAL_BILL_AMOUNT
    FROM Billing
    WHERE PATIENT_ID = P_PATIENT_ID
    GROUP BY PATIENT_ID;
END //

DELIMITER ;
CALL GetTotalBillAmount(1);

25.Create a trigger to prevent negative patient age.
DELIMITER //

CREATE TRIGGER CheckPatientAge
BEFORE INSERT ON Patient
FOR EACH ROW
BEGIN
    IF NEW.AGE < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Patient age cannot be negative';
    END IF;
END //

DELIMITER ;

26.Create a trigger to prevent negative doctor experience.
DELIMITER //

CREATE TRIGGER CheckDoctorExperience
BEFORE INSERT ON Doctor
FOR EACH ROW
BEGIN
    IF NEW.EXPERIENCE < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Doctor experience cannot be negative';
    END IF;
END //

DELIMITER ;

27.Create a trigger to prevent negative medicine prices.
DELIMITER //

CREATE TRIGGER CheckMedicinePrice
BEFORE INSERT ON Medicine
FOR EACH ROW
BEGIN
    IF NEW.PRICE < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Medicine price cannot be negative';
    END IF;
END //

DELIMITER ;

28.Create a trigger to prevent negative bill amounts.
DELIMITER //

CREATE TRIGGER CheckBillAmount
BEFORE INSERT ON Billing
FOR EACH ROW
BEGIN
    IF NEW.BILL_AMOUNT < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bill amount cannot be negative';
    END IF;
END //

DELIMITER ;

29.Create a trigger to automatically set appointment status as Scheduled if it is NULL.
DELIMITER //

CREATE TRIGGER SetAppointmentStatus
BEFORE INSERT ON Appointment
FOR EACH ROW
BEGIN
    IF NEW.STATUS IS NULL THEN
        SET NEW.STATUS = 'Scheduled';
    END IF;
END //

DELIMITER ;

30.Create a trigger to check prescription duration before inserting a prescription.
DELIMITER //

CREATE TRIGGER CheckPrescriptionDuration
BEFORE INSERT ON Prescription
FOR EACH ROW
BEGIN
    IF NEW.DURATION <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Prescription duration must be greater than zero';
    END IF;
END //

DELIMITER ;
INSERT INTO Prescription
(PRESCRIPTION_ID, PATIENT_ID, DOCTOR_ID, DURATION)
VALUES
(101, 1, 1, 30);



