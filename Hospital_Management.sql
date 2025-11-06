create database Hospital_Managament;
use Hospital_Managament;

create table Department(
DeptID int primary key auto_increment,
DeptName varchar(255));
alter table Department auto_increment=101;

create table Patient(
PatientID int primary key auto_increment,
PatientName varchar(255),
PatientAge int,
PatientGender char(1),
PatientContactNo bigint,
check(PatientGender in ("M","F")));
alter table Patient auto_increment=1;

create table Doctor(
DrID int primary key auto_increment,
DrName varchar(255),
DeptID int,
Exp int,
DrContactNo bigint,
foreign key (DeptID) references Department(DeptID));
alter table Doctor auto_increment=201;

create table Room(
RoomID int primary key auto_increment,
RoomType varchar(255),
DailyCharges bigint);
alter table Room auto_increment=1001;

create table Bed(
BedID int primary key auto_increment,
RoomID int,
BedStatus varchar(255),
foreign key (RoomID) references Room(RoomID),
check(BedStatus in ("Occupied","Not Occupied")));
alter table Bed auto_increment=901;

create table Diagnosis(
DiaID int primary key auto_increment,
DiaName varchar(255),
Treatment text,
Cost bigint);
alter table Diagnosis auto_increment=801;

create table Test(
TestID int primary key auto_increment,
DiaID int,
TestName varchar(255),
TestCost bigint,
foreign key (DiaID) References Diagnosis(DiaID));
alter table Test auto_increment=701;

create table Medicine(
MedID int primary key auto_increment,
MedName varchar(255),
DiaID int,
MedCost bigint,
foreign key (DiaID) references Diagnosis(DiaID));
alter table Medicine auto_increment=601;

create table Addmission(
AddmissionID int primary key auto_increment,
PatientID int,
DrID int,
BedID int,
DiaID int,
AddmissionDate datetime,
DischargeDate datetime,
foreign key (PatientID) references Patient(PatientID),
foreign key (DrID) references Doctor(DrID),
foreign key (BedID) references Bed(BedID),
foreign key (DiaID) references Diagnosis(DiaID));
alter table Addmission auto_increment=201;

create table Appointment(
AppID int primary key auto_increment,
PatientID int,
DrID int,
PatientType varchar(255),
AppDate datetime,
check(PatientType in ("New","Diagnosed")),
foreign key (PatientID) references Patient(PatientID),
foreign key (DrID) references Doctor(DrID));
alter table Appointment auto_increment=501;

create table Billing(
BillID int primary key auto_increment,
AddID int,
BillDate datetime,
TotalCost bigint,
foreign key (AddID) references Addmission(AddmissionID));
alter table Billing auto_increment=2001;
alter table Billing modify column TotalCost real;

create table Rating(
RateID int primary key auto_increment,
PatientID int,
DrID int,
DrRating int,
OverallRating int,
foreign key (PatientID) references Patient(PatientID),
foreign key (DrID) references Doctor(DrID));
alter table Rating auto_increment=301; 

insert into Department(DeptName) values ("Cardiology"),
("Neurology"),
("Orthopedics"),
("Pediatrics");

insert into Room(RoomType,DailyCharges) values ("General Ward",1000),
("Semi-Private Room",2500),
("Private Room",4000),
("ICU",7500), 
("Emergency Ward",3000),
("Pediatric Ward",3500),
("VIP Suite",10000);

insert into Diagnosis(DiaName,Treatment,Cost) values ('Hypertension', 'Medication & Lifestyle Management', 1500),
('Coronary Artery Disease', 'Angioplasty & Medication', 15000),
('Migraine', 'Pain Relief & Neurological Therapy', 2000),
('Epilepsy', 'Anti-Seizure Medication', 3000),
('Fractured Tibia', 'Casting & Physiotherapy', 8000),
('Osteoarthritis', 'Joint Therapy & Medication', 5000),
('Asthma', 'Inhaler Treatment', 1800),
('Chickenpox', 'Antiviral Medication', 1200);

insert into Test(DiaID,TestName,TestCost) values ('801', 'Blood Pressure Test', 500),
('802', 'Angiography', 5000),
('803', 'MRI Scan', 4000),
('804', 'CT Scan', 3500),
('805', 'X-Ray', 1000),
('806', 'MRI Scan', 4000),
('807', 'Spirometry', 1200),
('808', 'Blood Test', 700);

insert into Medicine(MedName,DiaID,MedCost) values
('Amlodipine', '801',120),
('Aspirin', '802',80),
('Sumatriptan', '803',150),
('Carbamazepine', '804',200),
('Painkillers', '805',100),
('Ibuprofen', '806',180),
('Salbutamol Inhaler', '807',350),
('Acyclovir', '808',250);

insert into Patient(PatientName,PatientAge,PatientGender,PatientContactNo) values ('Aarav Mehta', 45, 'M', '9876543210'),
('Siya Sharma', 52, 'F', '9823456781'),
('Rohan Patel', 33, 'M', '9867541230'),
('Isha Nair', 28, 'F', '9812345678'),
('Rahul Verma', 40, 'M', '9890123456'),
('Kavya Singh', 55, 'F', '9834567890'),
('Dev Joshi', 24, 'M', '9876504321'),
('Mira Desai', 12, 'F', '9823456712'),
('Ananya Gupta', 49, 'F', '9898989898'),
('Harsh Malhotra', 61, 'M', '9811122233'),
('Priya Rao', 36, 'F', '9822223344'),
('Yash Dubey', 27, 'M', '9833334455'),
('Ritika Jain', 31, 'F', '9844445566'),
('Arjun Kapoor', 42, 'M', '9855556677'),
('Sneha Iyer', 26, 'F', '9866667788'),
('Nikhil Shah', 37, 'M', '9877778899'),
('Tanya Bhat', 30, 'F', '9888889900'),
('Karan Soni', 46, 'M', '9899990011'),
('Pooja Reddy', 34, 'F', '9800001122'),
('Aditya Menon', 39, 'M', '9811112233'),
('Divya Pillai', 29, 'F', '9822223344'),
('Ravi Deshmukh', 48, 'M', '9833334455'),
('Neha Khanna', 32, 'F', '9844445566'),
('Sahil Arora', 50, 'M', '9855556677'),
('Aditi Joshi', 41, 'F', '9866667788'),
('Vikram Chauhan', 38, 'M', '9877778899'),
('Riya Mukherjee', 25, 'F', '9888889900'),
('Manish Gupta', 56, 'M', '9899990011'),
('Shreya Patil', 22, 'F', '9800001122'),
('Varun Bansal', 44, 'M', '9811112233');

insert into Doctor (DrName, DeptID, Exp, DrContactNo) values
('Dr. Rajesh Kumar', 101, 12, '9876543210'),
('Dr. Priya Mehta', 101, 8, '9823456789'),
('Dr. Arjun Patel', 102, 15, '9812345670'),
('Dr. Sneha Sharma', 102, 10, '9898765432'),
('Dr. Rakesh Nair', 103, 9, '9776543210'),
('Dr. Kavita Joshi', 103, 6, '9765432109'),
('Dr. Neha Verma', 104, 7, '9754321098'),
('Dr. Amit Deshmukh', 104, 11, '9743210987'),
('Dr. Manish Gupta', 101, 13, '9732109876'),
('Dr. Shalini Singh', 102, 5, '9721098765'),
('Dr. Ajay Trivedi', 103, 10, '9710987654'),
('Dr. Pooja Reddy', 104, 9, '9709876543'),
('Dr. Vivek Jain', 101, 14, '9698765432'),
('Dr. Ritu Kapoor', 102, 12, '9687654321'),
('Dr. Sandeep Rao', 103, 8, '9676543210');

INSERT INTO Bed (RoomID, BedStatus) VALUES
(1001, 'Occupied'),
(1001, 'Occupied'),
(1001, 'Occupied'),
(1001, 'Occupied'),
(1001, 'Occupied'),
(1001, 'Not Occupied'),
(1002, 'Occupied'),
(1002, 'Occupied'),
(1002, 'Occupied'),
(1002, 'Not Occupied'),
(1003, 'Occupied'),
(1004, 'Not Occupied'),
(1005, 'Occupied'),
(1005, 'Occupied'),
(1006, 'Occupied'),
(1006, 'Occupied'),
(1006, 'Not Occupied'),
(1006, 'Occupied'),
(1006, 'Occupied');

INSERT INTO Appointment (PatientID, DrID, PatientType, AppDate) VALUES
(1, 201, 'New', '2025-10-01 10:00:00'),
(2, 203, 'Diagnosed', '2025-10-02 11:30:00'),
(3, 204, 'New', '2025-10-03 09:15:00'),
(4, 202, 'New', '2025-10-04 14:00:00'),
(5, 205, 'New', '2025-10-05 10:45:00'),
(6, 201, 'New', '2025-10-06 13:30:00'),
(7, 207, 'Diagnosed', '2025-10-07 15:15:00'),
(8, 208, 'New', '2025-10-08 09:45:00'),
(9, 209, 'Diagnosed', '2025-10-09 10:00:00'),
(10,210, 'New', '2025-10-10 11:00:00'),
(11, 206, 'New', '2025-10-11 12:30:00'),
(12, 203, 'New', '2025-10-12 14:15:00'),
(13, 204, 'Diagnosed', '2025-10-13 15:45:00'),
(14, 202, 'New', '2025-10-14 09:00:00'),
(15, 205, 'Diagnosed', '2025-10-15 10:30:00'),
(1, 207, 'Diagnosed', '2025-10-16 11:15:00'),
(2, 208, 'New', '2025-10-17 10:45:00'),
(3, 202, 'Diagnosed', '2025-10-18 12:00:00'),
(4, 203, 'New', '2025-10-19 09:30:00'),
(5, 201, 'New', '2025-10-20 14:00:00'),
(6, 209, 'Diagnosed', '2025-10-21 10:15:00'),
(7, 210, 'New', '2025-10-22 13:45:00'),
(8, 204, 'Diagnosed', '2025-10-23 11:30:00'),
(9, 205, 'New', '2025-10-24 15:00:00'),
(10,206, 'New', '2025-10-25 09:00:00');

INSERT INTO Addmission (PatientID, DrID, BedID, DiaID, AddmissionDate, DischargeDate) VALUES
(5, 211, 905, 806, '2025-09-20 08:45:00', '2025-09-26 16:15:00'),
(8, 207, 918, 807, '2025-09-25 14:00:00', '2025-09-28 09:00:00'),
(9, 201, 902, 801, '2025-10-02 08:00:00', '2025-10-04 12:00:00'),
(4, 211, 908, 806, '2025-10-01 11:30:00', '2025-10-07 09:45:00'),
(3, 205, 916, 806, '2025-10-07 13:00:00', '2025-10-13 10:00:00'),
(2, 208, 906, 808, '2025-10-10 10:15:00', '2025-10-22 14:00:00'),
(6, 208, 919, 807, '2025-10-15 10:00:00', '2025-10-18 11:00:00'),
(7, 208, 921, 808, '2025-10-16 09:30:00', '2025-10-29 13:00:00'),
(10, 212, 915, 807, '2025-10-20 09:15:00', '2025-10-23 10:45:00'),
(14, 201, 904, 801, '2025-10-29 11:15:00', '2025-10-31 09:45:00'),
(13, 209, 901, 801, '2025-10-31 10:00:00', '2025-11-02 10:30:00'),
(11, 203, 907, 803, '2025-10-25 10:00:00', '2025-10-26 11:30:00'),
(12, 209, 903, 801, '2025-10-28 09:45:00', '2025-10-30 08:15:00'),
(15, 203, 909, 803, '2025-11-01 08:30:00', '2025-11-02 10:00:00'),
(1, 213, 911, 802, '2025-09-15 09:00:00', '2025-10-30 11:00:00'),
(29, 213, 911, 802, '2025-08-01 10:30:00', NULL),
(18, 208, 906, 808, '2025-10-28 09:45:00', NULL),
(19, 205, 916, 806, '2025-10-30 10:15:00', NULL),
(26, 211, 908, 806, '2025-10-30 11:00:00', NULL),
(30, 211, 905, 806, '2025-10-30 11:00:00', NULL),
(21, 208, 919, 807, '2025-10-31 08:30:00', NULL),
(27, 208, 921, 808, '2025-11-02 08:45:00', NULL),
(28, 207, 918, 807, '2025-11-03 09:15:00', NULL),
(24, 201, 902, 801, '2025-11-03 10:00:00', NULL),
(20, 212, 915, 807, '2025-11-03 11:00:00', NULL),
(22, 203, 907, 803, '2025-11-05 09:00:00', NULL),
(25, 209, 903, 801, '2025-11-05 09:45:00', NULL),
(16, 209, 901, 801, '2025-11-05 10:00:00', NULL),
(17, 201, 904, 801, '2025-11-05 12:30:00', NULL),
(23, 203, 909, 803, '2025-11-06 11:30:00', NULL);

delimiter //
create procedure Biller(in ID int)
begin
    declare BedCost bigint;
    declare DiaCost bigint;
    declare TestCost bigint;
    declare recovery int;
    declare TBedCost bigint;
    declare Service real;
    declare Amount bigint;
    declare Bill real;
    declare Billdate datetime;
    set Billdate = (select DischargeDate from Addmission 
					where AddmissionID = ID);
	set BedCost = (select r.DailyCharges from Room r
					inner join Bed b on r.RoomID = b.RoomID
                    inner join Addmission a on b.BedID = a.BedID
                    where a.AddmissionID = ID);
	set DiaCost = (select d.Cost from Diagnosis d
					inner join Addmission a on d.DiaID = a.DiaID
                    where a.AddmissionID = ID);
    set TestCost = (select t.TestCost from Test t
					inner join Diagnosis d on t.DiaID = d.DiaID
                    inner join Addmission a on a.DiaID = d.DiaID
                    where a.AddmissionID = ID);
	set recovery = (select timestampdiff(DAY,AddmissionDate,DischargeDate) 
					from Addmission where AddmissionID = ID);
	set TBedCost = BedCost*recovery;
    set Amount = TBedCost+TestCost+DiaCost;
    set Service = Amount*0.5;
    set Bill = Amount+Service;
    
    insert into Billing(AddID,BillDate,TotalCost) values (ID,Billdate,Bill);
    end //
    delimiter ;
    
select * from Addmission;
call Biller(215);
select * from Billing;

insert into Rating(PatientID,DrID,DrRating,OverallRating) values (5, 211, 3, 4),
(8, 207, 5, 3),
(9, 201, 3, 4),
(4, 211, 5, 5),
(3, 205, 4, 3),
(2, 208, 3, 2),
(6, 208, 5, 4),
(7, 208, 1, 3),
(10, 212, 4, 2),
(14, 201, 2, 5),
(13, 209, 5, 3),
(11, 203, 3, 1),
(12, 209, 2, 4),
(15, 203, 1, 2),
(1, 213, 4, 5);
