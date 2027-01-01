-- RailConnect / Railway Reservation System (IRCTC)
-- MySQL 8.x | Run this file before sample_data.sql
CREATE DATABASE IF NOT EXISTS IRCTC;
USE IRCTC;

CREATE TABLE Users (
  User_ID INT PRIMARY KEY,
  User_Name VARCHAR(50) NOT NULL,
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(15) UNIQUE,
  Password VARCHAR(255) NOT NULL
);
CREATE TABLE Stations (
  Station_ID INT PRIMARY KEY,
  Station_Name VARCHAR(50) NOT NULL,
  City VARCHAR(50),
  State VARCHAR(50)
);
CREATE TABLE Trains (
  Train_ID INT PRIMARY KEY,
  Train_Name VARCHAR(100) NOT NULL,
  Train_Type VARCHAR(30),
  Source_Station INT,
  Destination_Station INT,
  FOREIGN KEY (Source_Station) REFERENCES Stations(Station_ID),
  FOREIGN KEY (Destination_Station) REFERENCES Stations(Station_ID)
);
CREATE TABLE Train_Schedules (
  Schedule_ID INT PRIMARY KEY,
  Train_ID INT,
  Departure_Time TIME,
  Arrival_Time TIME,
  Journey_Date DATE,
  FOREIGN KEY (Train_ID) REFERENCES Trains(Train_ID)
);
CREATE TABLE Passengers (
  Passenger_ID INT PRIMARY KEY,
  User_ID INT,
  Passenger_Name VARCHAR(50) NOT NULL,
  Age INT CHECK (Age > 0),
  Gender VARCHAR(10),
  FOREIGN KEY (User_ID) REFERENCES Users(User_ID)
);
CREATE TABLE Reservations (
  PNR INT PRIMARY KEY,
  User_ID INT,
  Schedule_ID INT,
  Booking_Date DATE,
  Seat_Class VARCHAR(20),
  Total_Fare DECIMAL(10,2),
  Booking_Status VARCHAR(20),
  FOREIGN KEY (User_ID) REFERENCES Users(User_ID),
  FOREIGN KEY (Schedule_ID) REFERENCES Train_Schedules(Schedule_ID)
);
CREATE TABLE Reservation_Passengers (
  PNR INT,
  Passenger_ID INT,
  Seat_Number VARCHAR(10),
  PRIMARY KEY (PNR, Passenger_ID),
  FOREIGN KEY (PNR) REFERENCES Reservations(PNR),
  FOREIGN KEY (Passenger_ID) REFERENCES Passengers(Passenger_ID)
);
CREATE TABLE Payments (
  Payment_ID INT PRIMARY KEY,
  PNR INT,
  Payment_Date DATE,
  Payment_Mode VARCHAR(20),
  Amount DECIMAL(10,2),
  Payment_Status VARCHAR(20),
  FOREIGN KEY (PNR) REFERENCES Reservations(PNR)
);
CREATE TABLE Cancellations (
  Cancellation_ID INT PRIMARY KEY,
  PNR INT,
  Cancellation_Date DATE,
  Refund_Amount DECIMAL(10,2),
  FOREIGN KEY (PNR) REFERENCES Reservations(PNR)
);
