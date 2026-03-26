use excelr;
show tables;
select * from t5;
drop  table t5;
rename table t4 to t5;
create table t4 ( sid int primary key,std_name varchar(20) not null ,age int check(age>18),cid int ,foreign key(cid) references t5(cid));
insert into t4 values (1,'Ajay',20,101),(2,'sanjay',22,102),(3,'Suman',24,101),(4,'Rajesh',25,102);
insert into t4 values (2,'sanjay',22,102);
select * from t4;
delete from t5 where sid =4;
delete from t5 where cid in (1,2,3,4);
select * from t5;
insert into t5 values (102,'Data Science','40k','4.5month');
delete from t5 where cid=102;
update t5 set cfee='50k' where cid=101;
update t4 set age=40 where sid=3;
select * from t5;
drop table t4;
create table t4 ( sid int primary key,std_name varchar(20) not null ,age int check(age>18),cid int ,foreign key(cid) references t5(cid) on delete cascade on update cascade);
insert into t4 values (1,'Ajay',20,101),(2,'sanjay',22,102),(3,'Suman',24,101),(4,'Rajesh',25,102);
select * from t4;
delete from t5 where cid =102; 
select * from t5;
update t5 set cid=105 where cid=101;








