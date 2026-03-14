create table Users(
 UserID int primary key ,
 Name varchar (50),
 Age int ,
 Country varchar (50),
 Email varchar (100)

);
insert into Users (UserID,Name,Age,Country,Email) values(1,'kholoud', 19,'egypt','kholoud@.gimail.com'),
(2,'MAYAN', 59,'USE','MAYAN@.gimail.com');
update Users SET Age =10 where UserID  =1;
select*from Users where Age>50;
select Country from  Users;
select distinct Country from  Users;
select count(*) AS Number from  Users where Country ='egypt';

create table Hotels (
    HotelID INT PRIMARY KEY,
    HotelName VARCHAR(100),
    City VARCHAR(50)
);
CREATE TABLE Rooms (
    RoomID INT PRIMARY KEY,
    HotelID INT,
    RoomType VARCHAR(50),
    Price DECIMAL(10,2),

    FOREIGN KEY (HotelID) REFERENCES Hotels(HotelID)
);
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(20)
);
CREATE TABLE Reservations (
    ReservationID INT PRIMARY KEY,
    CustomerID INT,
    ReservationDate DATE,

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
CREATE TABLE ReservationRooms (
    ReservationID INT,
    RoomID INT,
    CheckIn DATE,
    CheckOut DATE,


    FOREIGN KEY (ReservationID) REFERENCES Reservations(ReservationID),
    FOREIGN KEY (RoomID) REFERENCES Rooms(RoomID)
);
