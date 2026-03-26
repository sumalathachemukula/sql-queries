###joins
use excelr;
show tables;
select * from movies;
select * from members;
### inner join
select * from movies mo inner join members mem on mo.id=mem.movieid;
select mo.id,mo.title,mem.first_name,mem.last_name from movies mo inner join members mem on mo.id=mem.movieid;
### left join
select mo.id,mo.title,mem.first_name,mem.last_name from movies mo left join members mem on mo.id=mem.movieid;
select mo.id,mo.title,ifnull(mem.first_name,'-') as first_name,ifnull(mem.last_name,'-') as last_name from movies mo left join members mem on mo.id=mem.movieid;
### right join
select ifnull(id,'-') as  id ,ifnull(title,'_') as title,first_name,last_name from movies right join members on movies.id=members.movieid;
####cross join-we dont require common column
show tables;
select * from drinks;
select * from meals;
select * from drinks cross join meals;
select d.drinkname,d.rate,m.mealname,m.rate from drinks d cross join meals m;
#### enum
create table e1 (sid int primary key auto_increment,sname varchar(20),gender enum ('male','female'));