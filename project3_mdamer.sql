use sqlcourse 
create table professors (
PID nvarchar (30),
FULLNAME  nvarchar (20),
age int ,
deptID nvarchar (20));

create table department (
deptid nvarchar(20),
deptname nvarchar(20))

 alter table professors alter column PID nvarchar (20) not null ;
 --PK_professors  is the primary key name
 alter table professors 
 add constraint pk_professors primary key (PID);


 alter table department alter column deptid nvarchar (20) not null;

 alter table department 
 add constraint pk_department primary key (deptid);

 --adding foreign key in professors table and taking reference from department table 
 alter table professors add constraint fk_professors foreign key 
 (deptid) references department (deptid);

 --check constraint 
 alter table professors add check (age>18);

 insert into department values ('d1','biochem')

 insert into professors
 insert into professors values ('p1','ravi',19,'d1')

