CREATE DATABASE hospital
go
use hospital
go
CREATE TABLE Doctor (
    Doctor_id INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    Phone VARCHAR(50),
    Specialty VARCHAR(50),
    Years_experience INT
)


CREATE TABLE PATIENT (
UR_number INT PRIMARY KEY,
name VARCHAR(50),
Email VARCHAR(50),
Phone INT,
Address VARCHAR(50),
Medical_card_no INT,
Doctor_id INT,
 FOREIGN KEY (Doctor_iD) REFERENCES Doctor(Doctor_iD)
)
ALter table PATIENT
ADD COULMN Age Int
CREATE TABLE Company(
Company_name VARCHAR(50) not null,
Address VARCHAR(50),
Phone_no VARCHAR(50)
)


ALTER TABLE Company
ADD PRIMARY KEY (Company_name)

DROP TABLE Company
CREATE TABLE Company (
    Company_name VARCHAR(50) PRIMARY KEY,
    Address VARCHAR(50),
    Phone_no VARCHAR(50)
)
CREATE TABLE Drug(
Drug_id INT PRIMARY KEY,
Trade_name VARCHAR(50),
Drug_strength VARCHAR(50),
Company_name VARCHAR(50),
 FOREIGN KEY (Company_name) REFERENCES Company(Company_name)

) 
CREATE TABLE Prescription (
    Prescription_id INT PRIMARY KEY,
    Date DATE,
    Quantity INT,
    UR_number INT,
    Doctor_iD INT,
    Drug_iD INT,
    FOREIGN KEY (UR_number) REFERENCES Patient(UR_number),
    FOREIGN KEY (Doctor_id) REFERENCES Doctor(Doctor_iD),
    FOREIGN KEY (Drug_id) REFERENCES Drug(Drug_id)
)


--1.SELECT: Retrieve all columns from the Doctor table.
SELECT * 
FROM Doctor

--2.ORDER BY: List patients in the Patient table in ascending order of their ages.
SELECT * 
FROM Patient
ORDER BY Age 
--3.OFFSET FETCH: Retrieve the first 10 patients from the Patient table, starting from the 5th record.
SELECT * 
FROM Patient
ORDER BY UR_number
OFFSET 4 ROWS      
FETCH NEXT 10 ROWS ONLY
--4.SELECT TOP: Retrieve the top 5 doctors from the Doctor table.
SELECT TOP 5 * 
FROM Doctor
--5.SELECT DISTINCT: Get a list of unique address from the Patient table.
SELECT DISTINCT Address
FROM Patient
--6.WHERE: Retrieve patients from the Patient table who are aged 25.
SELECT * 
FROM Patient
WHERE Age = 25;
--7.NULL: Retrieve patients from the Patient table whose email is not provided.
SELECT * 
FROM Patient
WHERE Email IS NULL;
--8.AND: Retrieve doctors from the Doctor table who have experience greater than 5 years and specialize in 'Cardiology'.
SELECT * 
FROM Doctor
WHERE Years_experience > 5 AND Specialty = 'Cardiology';
---9.IN: Retrieve doctors from the Doctor table whose speciality is either 'Dermatology' or 'Oncology'.
SELECT * 
FROM Doctor
WHERE Specialty IN ('Dermatology', 'Oncology');
--10.BETWEEN: Retrieve patients from the Patient table whose ages are between 18 and 30.
SELECT * 
FROM Patient
WHERE Age BETWEEN 18 AND 30
--11.LIKE: Retrieve doctors from the Doctor table whose names start with 'Dr.'.
SELECT * 
FROM Doctor
WHERE Name LIKE 'Dr.%'
--12.Column & Table Aliases: Select the name and email of doctors, aliasing them as 'DoctorName' and 'DoctorEmail'.
SELECT 
    Name DoctorName,
    Email DoctorEmail
FROM Doctor
--13.Joins: Retrieve all prescriptions with corresponding patient names.

SELECT 
    p.Prescription_id,
    p.Date,
    p.Quantity,
    pt.Name AS PatientName
FROM Prescription p
JOIN Patient pt
    ON p.UR_number = pt.UR_number
	--14.GROUP BY: Retrieve the count of patients grouped by their cities.
	SELECT 
    Address AS City,
    COUNT(*) AS PatientCount
FROM Patient
GROUP BY Address;
--15.HAVING: Retrieve cities with more than 3 patients.
SELECT 
 Address AS City,
 COUNT(*) AS PatientCount
FROM Patient
GROUP BY Address
HAVING COUNT(*) > 3;
--16.EXISTS: Retrieve patients who have at least one prescription.
SELECT 
    pt.UR_number,
    pt.Name,
    pt.Email,
    pt.Phone
FROM Patient pt
WHERE EXISTS (
    SELECT 1
    FROM Prescription pr
    WHERE pr.UR_number = pt.UR_number
)
--17.UNION: Retrieve a combined list of doctors and patients.
SELECT 
    Name AS PersonName,Email AS PersonEmail
FROM Doctor
UNION
SELECT 
    Name, Email
FROM Patient
--18.INSERT: Insert a new doctor into the Doctor table.
INSERT INTO Doctor (Doctor_id, Name, Email, Phone, Specialty, Years_experience)
VALUES (1, 'DR.FELO', 'FELO@example.com', '0123456789', '', 8);
--19.INSERT Multiple Rows: Insert multiple patients into the Patient table.
INSERT INTO Patient (UR_number, Name, Email, Phone, Address, Medical_card_no, Doctor_id, Age)
VALUES(101, 'MFELO', 'FELO@example.com', 0101234567, 'Cairo')


--20.UPDATE: Update the phone number of a doctor.
UPDATE Doctor
SET Phone = '0123456789'
WHERE Doctor_id = 1;
--21.UPDATE JOIN: Update the city of patients who have a prescription from a specific doctor.
UPDATE p
SET p.Address = 'Cairo'
FROM Patient p
INNER JOIN Prescription pr ON p.UR_number = pr.UR_number
INNER JOIN Doctor d ON pr.Doctor_id = d.Doctor_id
WHERE d.Name = 'Dr. Ahmed';
--22.DELETE: Delete a patient from the Patient table.
DELETE FROM Patient
WHERE UR_number = 101;
--23.Transaction: Insert a new doctor and a patient, ensuring both operations succeed or fail together

