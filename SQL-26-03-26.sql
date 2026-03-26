use excelr;

select * from adult where fnlwgt=42924;
select * from adult where fnlwgt=209899;
create index ind on adult(fnlwgt);
select * from adult where fnlwgt=209899;
### unique index
create table std4(sid int primary key auto_increment,sname VARCHAR(20),mobile varchar(20));
insert into std4(sname,mobile) values ('ajay','9999977777'),('sanjay',8888866666);
select * from std4;
insert into std4(sname,mobile) values ('ajay','9999977777');
delete from std4 where sid=3;
create table std5(sid int primary key auto_increment,sname varchar(20),marks int);
insert into std5(sname,marks) values('ajay',90),('sanjay',90),('suman',100),('rajesh',80),('john',75),('sam',75),('tom',70);
###rank
select * ,rank() over(order by marks desc) as rnk from std5;
select* ,dense_rank() over (order by marks desc) as rnk from std5;
select * from sales;
select * , dense_rank()over(partition by fiscal_year order by sale desc) as rnk1  from sales;
### CTE
WITH S AS(select * , dense_rank()over(partition by fiscal_year order by sale desc) as rnk1  from sales ) SELECT * FROM S WHERE rnk1 in(1,2) ORDER BY FISCAL_YEAR DESC ;
select * from trains;
select  *,lead(time)over (partition by train_id) as next_station_time from trains;
with s as (select  *,lead(time)over (partition by train_id) as next_station_time from trains);





