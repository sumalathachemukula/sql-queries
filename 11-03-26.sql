use excelr;
show tables;
drop table patient;
rename table S1 TO Student;
drop table student;
select*from student;
create table t1 ( eid int,ename varchar(20),salary float (10,6),bonus decimal(10,6));
insert into t1 values(1,'Ajay',998.878974,998.878974);
insert into t1 values(1,'Ajay',998.776689,998.776689);
select * from t1;
set sql_safe_updates=0;
create table std1(sId int,sname varchar(20),Age int,Course varchar(20));
desc std1;
alter table std1 rename column sId to sid;
insert into std1 values(1,'Ajay',22,'MY SQL');
insert into std1 values(2,'Sanjay',23,'Tableu'),(3,'Ramesh',25,'Tableau');
select *from std1;
update std1
set Course='Tableau'
where sid=2;
insert into std1 values(4,'Ramya',25,'Tableau');
INSERT INTO std1(sid,sname,Age)values(5,'John',24),(7,'Tom',26);### Specific Column inserting
select * from std1;

set sql_safe_updates=0;
create table std1(sId int,sname varchar(20),Age int,Course varchar(20));
desc std1;
alter table std1 rename column sId to sid;
insert into std1 values(1,'Ajay',22,'MY SQL');
insert into std1 values(2,'Sanjay',23,'Tableu'),(3,'Ramesh',25,'Tableau');
select *from std1;
update std1
set Course='Tableau'
where sid=2;
insert into std1 values(4,'Ramya',25,'Tableau');
INSERT INTO std1(sid,sname,Age)values(5,'John',24),(7,'Tom',26);### Specific Column inserting
select * from std1;
drop table std1;
set sql_safe_updates=0;
create table std1(sId int,sname varchar(20),Age int,Course varchar(20));
desc std1;
alter table std1 rename column sId to sid;
insert into std1 values(1,'Ajay',22,'MY SQL');
insert into std1 values(2,'Sanjay',23,'Tableu'),(3,'Ramesh',25,'Tableau');
select *from std1;
update std1
set Course='Tableau'
where sid=2;
insert into std1 values(4,'Ramya',25,'Tableau');
INSERT INTO std1(sid,sname,Age)values(5,'John',24),(7,'Tom',26);### Specific Column inserting
select * from std1;
update std1 set Course="Tableau"
where sid=5;
update std1 set Course= "MY SQL"
WHERE sid=5;
update std1 set Course="Tableau"where course is null ;
select 2<1 as result;
select 2 is not null as result;



