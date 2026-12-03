use sqlcourse
/** using "and" , "or" **/
select age,pname from professors where age>= 30
select  pname,age from professors where age = 30 or age =100
select * from professors
select * from professors where pname= 'josh' and age >25
select distinct * from professors where  not deptid = 'd4'

-- using update --
update professors set age = 29 where pname= 'josh'

update professors set age = 27 where pname='Josh' and Pid='p2'

update professors set age = null where pname='Josh' and Pid='p2'


-- delete command practise --

delete from professors where age is null and Pid='p2'

select * from professors
-- if we do not use "where" along with delete ,update ,all the records will be updated--
--🔁 . ALTER Statement
--✅ Definition:
--Used to modify the structure of an existing table.
--✅ Syntax:
--ALTER TABLE table_name ADD column_name datatype;
--ALTER TABLE table_name DROP COLUMN column_name;--
alter table professors add email nvarchar(50) 
update professors set email = 'demo@gmail.com' where age < 30

alter table professors add address nvarchar(50) 
update professors set address = 'hyderabad ' where Pid= 'p4' or Pid = 'p5'
-- alter can = columns : add,drop(delete), modify or rename 
--constraints: add, drop 
--index:add, drop

alter table professors drop column address 
--altering datatype 
alter table professors 
alter column age nvarchar(10)
select * from professors

--altering (renaming ) column name --
exec sp_rename 'professors.pname', 'first name' ,'column'

alter table professors add address nvarchar (50)

update professors set address = 'hyderabad' where Pid='p1' and email is not null; 
update professors set address = 'mumbai' where age >25 and not Pid='p1'

alter table professors alter column age int not null 
drop table professors
drop table department
--learning orderby 
select * from orders_csv
select * from orders_csv order by amount,quantity desc ;
insert into orders_csv 
values ( 'O184','rina','french fries',100,'2','hyderabad ','paytm') ;
--learning top 
select top 200 * from orders_csv ;
select top 1000 * from Sales.Customer where  TerritoryID in  (1,3)
-----------------------------
select * from Sales.SalesOrderDetail
--learning 'between'--
select * from Sales.SalesOrderDetail where OrderQty between 10 and 20
select * from Sales.SalesOrderDetail where OrderQty not between 10 and 20
--truncate deletes all data present in tables--
truncate table professors
select * from professors
insert into professors ( PID,FULLNAME,age)
values ('s1', 'josh','19'),
('s2','amer','20')











