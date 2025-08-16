-- create databse
create database if not exists Lab2DB;
USE Lab2DB;

-- check if foleder already exits
drop table if exists WatchHistory;
drop table if exists Shows;
drop table if exists Subscribers;

-- Creating Tables Shows
create table Shows ( 
    ShowID INT PRIMARY KEY, 
    Title VARCHAR(100), 
    Genre VARCHAR(50), 
    ReleaseYear INT 
); 
 
 -- Creating Tables Subscribers
create table Subscribers ( 
    SubscriberID INT PRIMARY KEY, 
    SubscriberName VARCHAR(100), 
    SubscriptionDate DATE 
); 
 
 
-- Creating Tables WatchHistory
create table WatchHistory ( 
    HistoryID INT PRIMARY KEY, 
    ShowID INT, 
    SubscriberID INT, 
    WatchTime INT, -- in min 
    FOREIGN KEY (ShowID) REFERENCES Shows(ShowID), 
    FOREIGN KEY (SubscriberID) REFERENCES Subscribers(SubscriberID) 
); 

-- Inserting Data
insert into Shows (ShowID, Title, Genre, ReleaseYear) VALUES 
(1, 'Stranger Things', 'Sci-Fi', 2016), 
(2, 'The Crown', 'Drama', 2016), 
(3, 'The Witcher', 'Fantasy', 2019),
(4, 'Breaking Bad', 'Crime', 2008),
(5, 'Money Heist', 'Thriller', 2017),
(6, 'Dark', 'Sci-Fi', 2017),
(7, 'Friends', 'Comedy', 1994),
(8, 'Game of Thrones', 'Fantasy', 2011);

--  Insert Subscribers
insert into Subscribers (SubscriberID, SubscriberName, SubscriptionDate) VALUES 
(1, 'Emily Clark', '2023-01-10'), 
(2, 'Chris Adams', '2023-02-15'), 
(3, 'Jordan Smith', '2023-03-05'),
(4, 'Sophia Lee', '2023-04-12'),
(5, 'Michael Brown', '2023-05-20'),
(6, 'Olivia Taylor', '2023-06-11'),
(7, 'Daniel Wilson', '2023-07-01'),
(8, 'Emma Johnson', '2023-08-03'),
(9, 'Liam Martinez', '2023-09-15');

--  Insert Watch History
insert into WatchHistory (HistoryID, SubscriberID, ShowID, WatchTime) VALUES
(1, 1, 1, 100), 
(2, 1, 2, 10), 
(3, 2, 1, 20), 
(4, 2, 2, 40), 
(5, 2, 3, 10), 
(6, 3, 2, 10), 
(7, 3, 1, 10),
(8, 4, 4, 300),  
(9, 4, 6, 120),  
(10, 5, 5, 200), 
(11, 5, 7, 150), 
(12, 6, 3, 180), 
(13, 6, 8, 400), 
(14, 7, 7, 250), 
(15, 7, 1, 90),  
(16, 2, 8, 350), 
(17, 1, 5, 220), 
(18, 8, 2, 60),  
(19, 8, 6, 140), 
(20, 9, 4, 310), 
(21, 9, 8, 500), 
(22, 9, 7, 200);
