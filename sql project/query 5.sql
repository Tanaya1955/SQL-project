use cabsystem;
show tables;
describe bookings;
describe cabs;
describe drivers;
describe feedback;
describe customers;

select* from customers;
select* from drivers;
 
 select 
   d.driver_id,
   CONCAT (first_name ,'', lastname) as drivername,
   d.total_trips,
   d.average_ratings
 from drivers d;
 