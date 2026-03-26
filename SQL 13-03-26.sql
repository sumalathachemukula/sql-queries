use excelr;
select * from myemp;
select * from myemp where salary between 10000 and 15000 order by salary desc;
select * from myemp where dep_id=30 or dep_id=50 or dep_id=90;
### group by
select count(salary),min(salary),max(salary),avg(salary)from myemp;
select dep_id,avg(salary) as avg_sal from myemp
group by dep_id
order by dep_id desc;
select dep_id,count(*) from myemp where salary>10000
group by dep_id;
select dep_id,avg(salary) as avg_sal from myemp where dep_id in(30,50,90)
group by dep_id
order by avg_sal;
####having
select dep_id,avg(salary) as avg_sal from myemp group by dep_id having dep_id in(30,50,90);
select dep_id from myemp;
select * from myemp;
select dep_id,mgr_id,avg(salary) as avg_sal from myemp where dep_id in (60,90)
group by dep_id , mgr_id;
###wildcard
select * from myemp where first_name like 'A______';
select * from myemp where first_name like 'A%';
select * from myemp where first_name like '_L%';
select * from myemp  where first_name not like '%J';
select * from myemp  where first_name not like '%J%';
select * from myemp where first_name like 'j______';
select * from myemp where first_name not like 'j______';
##constraints
##Domain
create table std (sid int unique,sname varchar(20)not null,age int check (age>20),course varchar(20) default 'Data Analyst');
desc std;
show tables;
insert into std (sid,sname,age) values(1,'Ajay',29);
select * from std;
insert into std (sid,sname,age) values(2,'Sanjay',23);
insert into std (sid,age) values(3,23);
delete from std where sid=3;
insert into std (sid,sname,age) values(3,'Ramya',23);
insert into std (sid,sname,age,course) values(4,'Sanjay',25,'Data Science');
create table std2 ( sid int primary key,sname varchar (20) not null,age int check(age>20));
desc std2;
insert into std2 values(1,'Ajay',23),(2,'Sanjay',25);
select * from std2;











