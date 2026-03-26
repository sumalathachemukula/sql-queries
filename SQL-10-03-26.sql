show databases;
create database excelr;
use excelr;
create table S1(
S_ID INT,
SNAME VARCHAR(15),
COURSE CHAR(30));
DESC S1;
insert into S1 VALUES('1','Ajay','My SQL');
insert into S1 VALUES('2','Sanjay','My SQL');
insert into S1 VALUES('3','Ramesh','Tableau');
select * from S1;
DROP TABLE S1;
create table S1(
S_ID INT,
SNAME VARCHAR(15),
COURSE CHAR(30));
DESC S1;
insert into S1 VALUES('1','Ajay','My SQL');
insert into S1 VALUES('2','Sanjay','My SQL');
insert into S1 VALUES('3','Ramesh','Tableau');
select * from S1;
## TABLE WITH DATE ,DATETIME
CREATE TABLE P1(PID INT,PNAME VARCHAR(20),DOB DATE,DOA DATETIME);
DESC P1;
insert into P1 values('1','Ajay','2000-11-26','2024-03-12 10:24:30');
insert into P1 values('2','Sanjay','2001-12-22','2025-02-11 12:25:12');
select * from P1;
CREATE TABLE P1(PID INT,PNAME VARCHAR(20),DOB DATE,DOA DATETIME);
DESC P1;
insert into P1 values('1','Ajay','2000-11-26','2024-03-12 10:24:30');
insert into P1 values('2','Sanjay','2001-12-22','2025-02-11 12:25:12');
select * from P1;
DROP TABLE P1;
CREATE TABLE P1(PID INT,PNAME VARCHAR(20),DOB DATE,DOA DATETIME);
DESC P1;
insert into P1 values('1','Ajay','2000-11-26','2024-03-12 10:24:30');
insert into P1 values('2','Sanjay','2001-12-22','2025-02-11 12:25:12');
select * from P1;
SHOW TABLES;
RENAME table P1 TO Patient;
select * from S1;
ALTER TABLE S1 ADD GENDER VARCHAR (10);
SELECT *FROM S1;
ALTER TABLE S1 DROP COLUMN GENDER;
ALTER TABLE S1 CHANGE COLUMN SNAME STUDENT_NAME VARCHAR(20);
SELECT*FROM S1;
desc S1;
ALTER TABLE S1 MODIFY COLUMN COURSE VARCHAR (20);
DESC S1;
ALTER TABLE S1 RENAME COLUMN COURSE TO BRANCH;
SELECT * FROM S1;








