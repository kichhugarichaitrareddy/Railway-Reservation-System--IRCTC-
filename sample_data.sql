USE IRCTC;
INSERT INTO Users VALUES
(1,'Chaitra','chaitra@example.com','9000000001','demo_hash_1'),
(2,'Harsha','harsha@example.com','9000000002','demo_hash_2'),
(3,'Ananya','ananya@example.com','9000000003','demo_hash_3'),
(4,'Rahul','rahul@example.com','9000000004','demo_hash_4'),
(5,'Priya','priya@example.com','9000000005','demo_hash_5');

INSERT INTO Stations VALUES
(101,'Hyderabad','Hyderabad','Telangana'),
(102,'Chennai','Chennai','Tamil Nadu'),
(103,'Bangalore','Bangalore','Karnataka'),
(104,'Delhi','New Delhi','Delhi'),
(105,'Mumbai','Mumbai','Maharashtra');

INSERT INTO Trains VALUES
(1001,'Charminar Express','Express',101,102),
(1002,'Rajdhani Express','Superfast',101,104),
(1003,'Shatabdi Express','Superfast',103,105),
(1004,'Duronto Express','Express',101,105),
(1005,'Vande Bharat Express','Semi High-Speed',101,103);

INSERT INTO Train_Schedules VALUES
(1,1001,'18:30:00','08:30:00','2027-01-10'),
(2,1002,'16:00:00','10:00:00','2027-01-10'),
(3,1003,'06:00:00','14:00:00','2027-01-11'),
(4,1004,'20:00:00','12:00:00','2027-01-12'),
(5,1005,'07:00:00','13:00:00','2027-01-13');

INSERT INTO Passengers VALUES
(201,1,'Chaitra',19,'Female'),
(202,2,'Harsha',20,'Male'),
(203,3,'Ananya',18,'Female'),
(204,4,'Rahul',21,'Male'),
(205,5,'Priya',22,'Female');

INSERT INTO Reservations VALUES
(5001,1,1,'2027-01-01','Sleeper',750.00,'Confirmed'),
(5002,2,2,'2027-01-01','AC 2 Tier',1800.00,'Confirmed'),
(5003,3,3,'2027-01-01','AC Chair Car',1200.00,'Confirmed'),
(5004,4,4,'2027-01-01','Sleeper',950.00,'Cancelled'),
(5005,5,5,'2027-01-01','AC 3 Tier',1500.00,'Confirmed');

INSERT INTO Reservation_Passengers VALUES
(5001,201,'S1-25'),(5002,202,'A2-10'),(5003,203,'C1-15'),
(5004,204,'S2-30'),(5005,205,'B1-20');

INSERT INTO Payments VALUES
(601,5001,'2027-01-01','UPI',750.00,'Successful'),
(602,5002,'2027-01-01','Credit Card',1800.00,'Successful'),
(603,5003,'2027-01-01','Net Banking',1200.00,'Successful'),
(604,5004,'2027-01-01','UPI',950.00,'Refunded'),
(605,5005,'2027-01-01','Debit Card',1500.00,'Successful');

INSERT INTO Cancellations VALUES
(701,5004,'2027-01-01',800.00);
