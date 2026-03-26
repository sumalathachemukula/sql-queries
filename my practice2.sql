use companydb;
create table SpaceFlights ( FlightID int primary Key,Destination varchar(10) not null,LaunchDate date,TricketPrice decimal(5,2),Status varchar(20) default 'scheduled');
alter table spaceflights add column SpaceshipModel varchar(20);
alter table spaceflights Rename column Status to FlightStatus;
alter table spaceflights Rename column TricketPrice to TicketPrice;
alter table spaceflights modify column TicketPrice decimal(5,2) not null;
alter table spaceflights modify column destination varchar(20);
select * from spaceflights;
insert into spaceflights (flightid,destination,launchdate,ticketprice,flightstatus) values(101,'Mars Alpha','2026-12-01',500.00,'Scheduled'),(102,'Europa Ice Hub','2027-05-15',850.00,'Scheduled'),(103,'Moon Base Z','2026-07-20',120.00,'Scheduled');
update spaceflights set TicketPrice=TicketPrice*1.10;
update spaceflights set flightstatus='Confirmed' where flightid=103;
delete from spaceflights where flightid=102;
set sql_safe_updates=0;
select Destination,SpaceShipmodel from spaceflights;
select * from spaceflights where ticketprice between 200 and 1000;
select destination,launchdate,ticketprice from spaceflights order by ticketprice desc;
select * from spaceflights where destination like 'M%';
select count(flightid) as total_no_of_flights from  spaceflights;
truncate table spaceflights;
INSERT INTO spaceflights (FlightID, Destination, LaunchDate, TicketPrice, FlightStatus, SpaceshipModel) VALUES
(301, 'Mars Alpha', '2026-05-10', 450.00, 'Confirmed', 'Falcon-X'),
(302, 'Mars Alpha', '2026-06-15', 475.00, 'Scheduled', 'Falcon-X'),
(303, 'Mars Alpha', '2026-07-20', 500.00, 'Scheduled', 'Starship-3'),
(304, 'Venus Cloud City', '2026-08-05', 300.00, 'Confirmed', 'Vesta-7'),
(305, 'Venus Cloud City', '2026-09-12', 310.00, 'Scheduled', 'Vesta-7'),
(306, 'Europa Ice Hub', '2026-10-01', 850.00, 'Scheduled', 'Starship-3'),
(307, 'Europa Ice Hub', '2026-11-15', 900.00, 'Confirmed', 'Starship-3'),
(308, 'Europa Ice Hub', '2026-12-05', 875.00, 'Cancelled', 'Starship-3'),
(309, 'Moon Base Z', '2026-04-10', 120.00, 'Confirmed', 'Apollo-26'),
(310, 'Moon Base Z', '2026-04-25', 120.00, 'Scheduled', 'Apollo-26'),
(311, 'Moon Base Z', '2026-05-15', 130.00, 'Scheduled', 'Apollo-26'),
(312, 'Titan Outpost', '2027-01-10', 950.00, 'Scheduled', 'Falcon-X'),
(313, 'Titan Outpost', '2027-02-20', 980.00, 'Confirmed', 'Falcon-X'),
(314, 'Jupiter Ring View', '2027-03-05', 120.00, 'Scheduled', 'Galactic-9'),
(315, 'Jupiter Ring View', '2027-04-12', 125.00, 'Confirmed', 'Galactic-9'),
(316, 'Mars Alpha', '2026-12-25', 550.00, 'Confirmed', 'Starship-3'),
(317, 'Venus Cloud City', '2026-11-20', 290.00, 'Cancelled', 'Vesta-7'),
(318, 'Saturn Station', '2027-05-18', 110.00, 'Scheduled', 'Galactic-9'),
(319, 'Saturn Station', '2027-06-22', 115.00, 'Confirmed', 'Galactic-9'),
(320, 'Asteroid Belt-A', '2026-09-30', 400.00, 'Scheduled', 'Vesta-7');
select spaceshipmodel,count(flightid) as total_no_flights from spaceflights
group by spaceshipmodel
order by total_no_flights desc;
select destination,sum(ticketprice) as Total_Revenue from spaceflights group by destination;
select destination,avg(ticketprice) as Average_Price from spaceflights group by destination having Average_Price>500 order by Average_Price;
CREATE TABLE Passengers (
    PassengerID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Nationality VARCHAR(30),
    FlightID INT -- This connects to spaceflights.FlightID
);
INSERT INTO Passengers (PassengerID, FirstName, LastName, Nationality, FlightID) VALUES
(1, 'Aarav', 'Sharma', 'Indian', 301),
(2, 'Elena', 'Petrov', 'Russian', 301),
(3, 'John', 'Doe', 'American', 304),
(4, 'Yuki', 'Tanaka', 'Japanese', 309),
(5, 'Zoe', 'Walker', 'British', 309),
(6, 'Omar', 'Farooq', 'Egyptian', 312),
(7, 'Chen', 'Wei', 'Chinese', 312),
(8, 'Sita', 'Kumari', 'Indian', 301),
(9, 'Mateo', 'Garcia', 'Mexican', 315),
(10, 'Sofia', 'Rossi', 'Italian', 315),
(11, 'Liam', 'Smith', 'Australian', 318),
(12, 'Amara', 'Okonkwo', 'Nigerian', 318),
(13, 'Lucas', 'Müller', 'German', 320),
(14, 'Ananya', 'Iyer', 'Indian', 304),
(15, 'Diego', 'Silva', 'Brazilian', 306),
(16, 'Fatima', 'Zahra', 'Moroccan', 306),
(17, 'Emma', 'Brown', 'Canadian', NULL), -- Passenger with no flight yet!
(18, 'Hans', 'Schmidt', 'Austrian', NULL); -- Passenger with no flight yet!
select p.firstname,p.lastname,s.destination,s.launchdate from spaceflights s inner join passengers p 
on s.flightid=p.flightid where FlightStatus="confirmed";
select s.flightid,s.destination ,p.passengerid
from spaceflights s  left join passengers p on s.flightid=p.flightid where passengerid is null ;
select s.destination, count(p.passengerid) as no_of_passengers from spaceflights s join passengers p on s.flightid=p.flightid
group by destination order by  no_of_passengers desc;
select firstname,lastname,passengerid from passengers where flightid is Null;
select case when ticketprice>500 then 'Luxury'
			when ticketprice between 500 and 200 then 'Premium'
            else 'Economy' end as PriceCategory from spaceflights;
alter table spaceflights add column Pricecategory varchar(20);
update spaceflights set pricecategory= case when ticketprice>500 then 'Luxury'
			when ticketprice between 500 and 200 then 'Premium'
            else 'Economy' end ;
select * from spaceflights;
select case when flightstatus='confirmed' then 'Ready for Launch'
			when flightstatus='scheduled' then 'In Preparation'
            when flightstatus='cancelled' then 'refund in Prograss' end as OperationalStatus from spaceflights;
select pricecategory,count(flightid) as no_of_flights from spaceflights 
group by pricecategory;
select pricecategory from spaceflights;
alter table spaceflights drop column pricecategory ;
select case when ticketprice>500 then 'Luxury'
			when ticketprice between 500 and 300 then 'Premium'
            else 'Economy'end as PriceCategory ,count(*) as total_flights from spaceflights
group by pricecategory;