create database Hospital;
use Hospital;
create table [Patients]
(
    [Id] INT PRIMARY KEY IDENTITY(1,1),
    [Name] VARCHAR(50)not null,
    [Age] INT not null,
    [Gender] VARCHAR(10)not null,
    [department] varchar(20) not null,
    [ttime] date not null,
    [Disease] varchar(100),
    [Doctor] varchar(50),
    [MobileOperator] VARCHAR(50)
)
insert into Patients(Name, Age, Gender, department,ttime,Disease,doctor,MobileOperator) 
values ('Dima', 18, 'male','depart 1','2023-10-27', 'stomacheache','B.R.','lifecell')
insert into Patients(Name, Age, Gender, department,ttime,Disease,doctor,MobileOperator) 
values ('Viktor', 28, 'male','depart 2','2024-4-05', 'headache','A.R.','lifecell')
insert into Patients(Name, Age, Gender, department,ttime,Disease,doctor,MobileOperator) 
values ('Tanya', 67, 'female','depart 1','2021-9-02', 'stomacheache','B.R.','vodafone')
insert into Patients(Name, Age, Gender, department,ttime,Disease,doctor,MobileOperator) 
values ('Katya', 35, 'female','depart 3','2026-05-01', 'headache','A.A.','unknown')
select * from Patients where department = 'depart 1'
SELECT department
FROM Patients;

SELECT *
FROM Patients
WHERE [ttime] < DATEADD(DAY, -30, GETDATE())

SELECT Name ,DATEDIFF(YEAR, ttime, GETDATE()) AS AgeNow FROM Patients;

SELECT *
FROM Patients
WHERE [Doctor] = 'B.R.'


SELECT *
FROM Patients
WHERE [Disease] = 'headache'

SELECT *
FROM Patients
WHERE [MobileOperator] = 'lifecell'

DELETE FROM Patients
WHERE [ttime] < DATEADD(DAY, -180, GETDATE())

select * from Patients
truncate table Patients
drop table Patients