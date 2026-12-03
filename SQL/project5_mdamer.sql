
--learning create:
create table professors (
pname nvarchar(20) not null ,
age int ,
deptid nvarchar (20) );
----------
-- learning  insert :
insert into professors (Pid, pname,age ,deptid )
values ('p1','josh','27','d1');

insert into professors  (Pid, pname ,deptid )
values ( 'p2','josh','d1');

insert into professors 
values ('p3','mosh','29','d2'),
('p4','don','30','d3'),
('p5','pyunga','34','d4');
--
--practise

/**1.  Write a query to get total number of Cafes in Hyderabad and Bangalore
2.  Write a query to get the List of hotels which provide Samosa
3.  Write a query to get the List of hotels that ends with 'Day'
4.  Write a query to get the Total Number of Bakeries in Hyderabad
5.  Write a query to get the Average cost of Biryani in Hyderabd
6.  Write a query to get the Number of Hotels in hyderabad which opens at 10 AM
7.  Write a query to get the Number of Karachi Bakery branches in hyderabad
8.  Write a query to get the Hotels providing Samosa and French fries in Kolkata
9.	Write a query to get the Maximum Cost of an Item in Bangalore
10.	Write a query to get all the details of hotels in Kolkata**/
 select * from hotel

 --1.  Write a query to get total number of Cafes in Hyderabad and Bangalore
 select COUNT(hotel_name) hotels_hb from hotel where City in  ('bangalore','hyderabad')

-- 2.  Write a query to get the List of hotels which provide Samosa
  select hotel_name from hotel where Item='samosa'
--3.  Write a query to get the List of hotels that ends with 'Day'
select  Hotel_Name from hotel  where Hotel_Name like '%day'

--4.  Write a query to get the Total Number of Bakeries in Hyderabad
select COUNT(hotel_name) bakery from hotel where Hotel_Name like '%bakery'

--5.  Write a query to get the Average cost of Biryani in Hyderabd
select AVG(cost) average_cost from hotel where City='hyderabad' and Htype='biryani'
--6.  Write a query to get the Number of Hotels in hyderabad which opens at 10 AM
select COUNT(hotel_name) from hotel where Timings like '10 am %'
select * from hotel

--7.  Write a query to get the Number of Karachi Bakery branches in hyderabad
select COUNT(hotel_name) from hotel where City='hyderabad' and Hotel_Name='karachi bakery'
--8.  Write a query to get the Hotels providing Samosa and French fries in Kolkata
select Hotel_Name from hotel where Item in ('samosa','french fries')

--9.	Write a query to get the Maximum Cost of an Item in Bangalore
select MAX(cost) from hotel where City= 'bangalore'
--10.	Write a query to get all the details of hotels in Kolkata**/
select * from hotel where City ='kolkata'

------------------------
--1.  Write a query to get number of chicken biryani orders in Bangalore
select * from orders_csv 
select COUNT(item) as chicken  from orders_csv where Item ='chicken biryani' and City= 'bangalore'
--2.  Write a query to get list of customer names who ordered Mutton Biryani
select cname from orders_csv where Item='mutton biryani'
--3.  Write a query to fetch the items ordered by Geetha
select item from orders_csv where Cname='geetha'
--4.  Write a query to fetch the details of Customer who paid using Phonepe or gpay
select * from orders_csv where Payment_Type= 'phonepe' or Payment_Type='gpay'
select * from orders_csv where Payment_Type in ( 'phonepe', 'gpay')
--5.  Write a query to get the customer names starts with any character followed by hn and ends
--with any number of characters
select cname from orders_csv where Cname  like '%hn%'
--6.  Extract the Number of Biryani Orders (Any Kind of Biryani)
select COUNT(item) from orders_csv where Item  like'% biryani'
--7.  Write a query to get the total Amount on Orders in Kolkata,
select SUM(Amount) from orders_csv where City='kolkata' 
--8.  Write a query to get the customer names with three letters
select cname from orders_csv where Cname like '___'
--9.  Write a query to get Number of unique items ordered.
select COUNT( distinct Item) unique_items from orders_csv 
--10. Write a query to get the total orders in Hyderabad and Kolkata
select * from orders_csv where City in ('hyderabad','kolkata')

--next ill be practicing insert and create 
-- then ill be practicing update and alter
/** practising insert and create **/
create table ahmedspractise (
id  nvarchar (30) not null,
name nvarchar (40) ,
place nvarchar (30),
tingtong nvarchar(20))

select * from ahmedspractise

/**so the syntax for creating tables is  : create table (TABLENAME )(
COLUMN1 DATATYPE , ##CONSTRAINTS MAY BE USED IF NEEDED
COLUMN2 DATATYPE ,
COLUMN3 DATATYPE ,
.....
)  **/
INSERT INTO ahmedspractise 
values(
01,'ahmed', 'hyderabad','pingpong')
 
 -- the above method is used without the column name , here the number of supplied values should match the number of columns 

 insert into ahmedspractise ( id,name,place,tingtong)
 values (02 ,'virus', 'ny','linglong'),
        ( 03 ,'paji ','heggu', 'ls'),
         (04 ,'ningi','','hedge');

         select * from ahmedspractise

insert into  ahmedspractise 
values ( 09 , 'khan ','tolichowki',null)
-- u can type ''null'' if a cell has no input value

-- practise update and alter 
update ahmedspractise set place = null where tingtong='hedge'

alter table ahmedspractise add  father_name  nvarchar (30)
select * from ahmedspractise
alter table ahmedspractise 
ALTER COLUMN FATHER_NAME VARCHAR(20)




