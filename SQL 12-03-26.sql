use excelr;
### DELETE 
SHOW TABLES;
SELECT * FROM STD1;
set sql_safe_updates=0;
DELETE FROM STD1 WHERE sid=7;
select * from std1;
delete from std1;
select * from std1;

select * from  student;
truncate student;
select * from student;
select * from myemp;
select FIRST_NAME,LAST_NAME FROM MYEMP;
select emp_id,dep_id from myemp;
select emp_id,dep_id from myemp where dep_id=90;
####
select 2+3 as result;
select 2!=20 as result;
select 2<>20 as result;
select 10=10 as result;
select 20>=20 as result;
select 20/2 as result;
select 10*3 as  result;
###count
select count(*) as count1 from myemp;
select count(dep_id) as count1 from myemp;
select distinct(dep_id) as count1 from myemp;
select count(distinct dep_id) as count1 from myemp;
select distinct(dep_id),mgr_id,emp_id from myemp;
select * from myemp limit 5;
##order by
select dep_id,emp_id from myemp order by  dep_id desc limit 10;
select first_name,dep_id,emp_id from myemp order by dep_id,emp_id desc;
select* from myemp order by hire_date desc;
select* from myemp  order by salary desc limit 20;
###where
select first_name,dep_id,salary from myemp where salary>10000 order by salary desc;
select first_name,dep_id,salary from myemp where dep_id=50 order by salary desc limit 10;
select first_name,dep_id,salary from myemp where  dep_id in (50,30,30) order by dep_id desc;
select first_name,dep_id,salary from myemp where  dep_id not in (50,30,30) order by dep_id desc ;
select first_name,dep_id,salary from myemp where salary<5000 and dep_id=50 order by salary;
select first_name,dep_id,salary from myemp where salary<5000 or dep_id=50 order by salary;






