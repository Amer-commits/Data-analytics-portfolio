select * from hotel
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

select  hotel_name from hotel where City in ('hyderabad','bangalore')

select hotel_name from hotel where Item='samosa'

select hotel_name from hotel where Hotel_Name like '% day'

select COUNT(*) as no_of_bakery from hotel where htype='bakery' and City = 'hyderabad'

select  AVG (cost) as average from hotel where City='hyderabad' and Item='mutton biryani';

select * from hotel where City ='hyderabad' and Timings like'10 am%'

select COUNT(*) as no_of_karachi from hotel where Hotel_Name ='karachi bakery' and City = 'hyderabad'

select Hotel_Name from hotel where Item ='samosa'or item ='french fries' and City='kolkata'

select MAX(cost) as max_cost from hotel where City = 'bangalore'

select *  from hotel where city='kolkata'

-- from here orders table--
select * from orders_csv;

/**1.  Write a query to get number of chicken biryani orders in Bangalore
2.  Write a query to get list of customer names who ordered Mutton Biryani
3.  Write a query to fetch the items ordered by Geetha
4.  Write a query to fetch the details of Customer who paid using Phonepe or gpay
5.  Write a query to get the customer names starts with any character followed by hn and ends
with any number of characters
6.  Extract the Number of Biryani Orders (Any Kind of Biryani)
7.  Write a query to get the total Amount on Orders in Kolkata
8.  Write a query to get the customer names with three letters
9.  Write a query to get Number of unique items ordered.
10. Write a query to get the total orders in Hyderabad and Kolkata
**/

select * from orders_csv 
--1.  Write a query to get number of chicken biryani orders in Bangalore
select COUNT(*) as no_of_orders from orders_csv where city='bangalore' and item ='chicken biryani'

--2. write a query to get list of customer names who ordered Mutton Biryani

select cname from orders_csv where item = 'mutton biryani'
--3.Write a query to fetch the items ordered by Geetha

select item from orders_csv where cname ='geetha';

--4. write a query to get the details of Customer who paid using Phonepe or gpay
select * from orders_csv where  payment_type in ('gpay','phonepe')

 /**5.the customer names starts with any character followed by hn and ends
with any number of characters**/
select cname from orders_csv where cname like '_hn%'

--6.  Extract the Number of Biryani Orders (Any Kind of Biryani)
select COUNT(*) from orders_csv where item like '% biryani'

--7.  Write a query to get the total Amount on Orders in Kolkata
select SUM(amount) from orders_csv where city='kolkata';

--8.  Write a query to get the customer names with three letters
select cname from orders_csv where cname like '___'

--9.  Write a query to get Number of unique items ordered.

select COUNT ( distinct item) from orders_csv 
--10. Write a query to get the total orders in Hyderabad and Kolkata
select COUNT(*) from orders_csv where city in ('hyderabad','kolkata');

--** from here registrations --
/**1.  Extract the number of veg preferrers
2.  Write a query to get theTotal Registrations in Kolkata
3.  Write q query get the unique list of cities
4.  Write a query to get Whose names ends with "a"
5.  Write a query to get the names that starts with any 2 characters and ends with "na"
6.  Write query to find the details of the customers whose age is between 30 to 50
7.  Write a query to get the details of customers from kolkata whose age is above 50
8.  Write a query to fetch the number of customer in location ‘hyd’.
9.  Extract theTotal Number of Non veg preferrers in Hyderabad
10. Extract the details of customers from Hyderabad and Bangalore**/

select * from registration

--1.  Extract the number of veg preferrers
select COUNT(*) from registration where foodpreference = 'veg'

--2.  Write a query to get theTotal Registrations in Kolkata
select COUNT(*) from registration where location ='kolkata'

--3.  Write q query get the unique list of cities
select distinct location from registration 

--4.  Write a query to get Whose names ends with "a"
select Cname from registration where Cname like '%a'

--5.  Write a query to get the names that starts with any 2 characters and ends with "na"
select cname from registration where cname like'__%na'

--6.  Write query to find the details of the customers whose age is between 30 to 50
select * from registration where age between 30 and 50

--7.  Write a query to get the details of customers from kolkata whose age is above 50
select * from registration where location = 'kolkata' and age>50

--8.  Write a query to fetch the number of customer in location ‘hyd’.
select COUNT(cname) from registration where location ='hyderabad'

--9.  Extract theTotal Number of Non veg preferrers in Hyderabad
select COUNT(*) from registration where foodpreference = 'non veg' and location = 'hyderabad'
 -- or we can use 'not'
select COUNT(*) from registration where not foodpreference ='veg'
 
 --10. Extract the details of customers from Hyderabad and Bangalore
 select * from registration where location = 'hyderabad' or location= 'bangalore'
