--Loob Andmebaasi
Create Database HospitalDB
go
Use HospitalDB

--Loob tabeli Sector
CREATE TABLE Sector
(
SectorID INT NOT NULL PRIMARY KEY,
Name NVARCHAR(50) NOT NULL,
Location NVARCHAR(50) NOT NULL,
Phone INT NOT NULL,
DoctorId INT NOT NULL
)
go
--Sisestab andmed tabelisse Sector
INSERT INTO Sector Values (1, 'Kirurgia', 'Sector1', 001, 1)
INSERT INTO Sector Values (2, 'Pediaatria', 'Sector2', 002, 2)
INSERT INTO Sector Values (3, 'Kardioogia', 'Sector3', 003, 3)
go
Select * from Sector

--Loob tabeli Doctor
CREATE TABLE Doctor
(
DoctorID INT NOT NULL PRIMARY KEY,
FirstName NVARCHAR(20) NOT NULL,
LastName NVARCHAR(20) NOT NULL,
Occupation NVARCHAR(50) NOT NULL,
Phone INT NOT NULL
)
go
--Sisestab andmed tabelisse Doctor
INSERT INTO Doctor Values (1, 'Raivo', 'Kivi', 'Kirurg', 63931129)
INSERT INTO Doctor Values (2, 'Tuuli', 'Räim', 'Pediaater', 43667832)
INSERT INTO Doctor Values (3, 'Tiiu', 'Siil', 'Kardioog', 13243546)
go
select * from Doctor
--Loob tabeli Patient
CREATE TABLE Patient
(
PatientID INT NOT NULL PRIMARY KEY,
FirstName NVARCHAR(20) NOT NULL,
LastName NVARCHAR(20) NOT NULL,
DateOfBirth NVARCHAR(50) NOT NULL,
Phone INT NOT NULL,
Aadress NVARCHAR(50) NOT NULL
)

--Sisestab andmed tabelisse Patient
INSERT INTO Patient Values (1, 'Riho', 'Säär', '05/06/1992', 63932229, '12 Spooner St.')
INSERT INTO Patient Values (2, 'Sam', 'Sung', '01/14/1990', 54678854, '121 Privet Drive')
INSERT INTO Patient Values (3, 'Ama', 'Zon', '12/07/2000', 23215422, '43 Heeringa tänav')

Select * from Patient

--Loob tabeli Medication
CREATE TABLE Medication
(
MedicationID INT NOT NULL PRIMARY KEY,
Name NVARCHAR(50) NOT NULL,
Substance NVARCHAR(50) NOT NULL,
Dosage INT NOT NULL,
PatientId INT NOT NULL
)

--Sisestab andmed tabelisse Medication
INSERT INTO Medication Values (1, 'Ravim1', 'Asperiin', 1, 1)
INSERT INTO Medication Values (2, 'Ravim2', 'Topamiin', 3, 2)
INSERT INTO Medication Values (3, 'Ravim3', 'Melatiin', 2, 3)

Select * from Medication

--Loob tabeli Visit
CREATE TABLE Visit
(
VisitID INT NOT NULL PRIMARY KEY,
Date NVARCHAR(50) NOT NULL,
Description NVARCHAR(50) NOT NULL,
DoctorId INT NOT NULL,
PatientId INT NOT NULL
)

--Sisestab andmed tabelisse Visit
INSERT INTO Visit Values (1, '15/04/2026', 'Ülevaatus', 1, 1)
INSERT INTO Visit Values (2, '22/05/2026', 'Hambaarst', 2, 2)
INSERT INTO Visit Values (3, '01/04/2026', 'Ülevaatus', 3, 3)

Select * from Visit

--Stored Procedure
---Loob SP mis annab nimekirja Doktoritest
CREATE PROC spDoctors
AS BEGIN
Select * from Doctor
end

exec spDoctors

--JOIN Päringud
---Left Join
SELECT FirstName, LastName, DateOfBirth, Phone, Aadress MedicationId, M.Name as MedicationName
from Patient
left join Medication as M
on Patient.PatientID = M.PatientId
---Right Join
SELECT FirstName, LastName, Occupation, S.Name as Sector
from Doctor
right join Sector as S
on Doctor.DoctorID = S.DoctorId
---Full Join
SELECT FirstName, LastName, DateOfBirth, Aadress, V.Date as VisitDate, V.Description as VisitDescription
from Patient
Full join Visit as V
on Patient.PatientID = V.PatientId