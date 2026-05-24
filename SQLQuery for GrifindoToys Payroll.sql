-- Create the database

USE GrifindoToysPayroll;

-- Admin Table
CREATE TABLE Admin (
    AdminID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    FullName VARCHAR(255),
    NIC VARCHAR(50),
    Email VARCHAR(255),
    Username VARCHAR(50),
    Password VARCHAR(255)
);

-- Setting Table
CREATE TABLE Setting (
    SettingID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    SalaryCycleStartDate DATE,
    SalaryCycleEndDate DATE,
    CycleDateRange INT,
    Tax FLOAT,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Employee Table
CREATE TABLE Employee (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    FullName VARCHAR(255),
    NIC VARCHAR(50),
    JoinDate DATE,
    MonthlySalary FLOAT,
    Allowance FLOAT,
    EmployeeTypeID INT,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Insurance Table 
CREATE TABLE Insurance (
    InsuranceID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    InsuranceType VARCHAR(100),
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Employee Insurance Table 
CREATE TABLE EmployeeInsurance (
    EmployeeInsuranceID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    StartDate DATE,
    EndDate DATE,
    InsuranceID INT,
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (InsuranceID) REFERENCES Insurance(InsuranceID),
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Leave Assign Table
CREATE TABLE LeaveAssign (
    LeaveAssignID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    NoOfAnnualLeave INT,
    NoOfCasualLeave INT,
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Employee Type Table
CREATE TABLE EmployeeType (
    EmployeeTypeID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    EmployeeType VARCHAR(100),
    OvertimeRatePerHour FLOAT,
    AnnualLeave INT,
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Holiday Table
CREATE TABLE Holiday (
    HolidayID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    HolidayDate DATE,
    TotalHolidayDays INT,
    Description VARCHAR(255),
    AdminID INT,
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Salary Table
CREATE TABLE Salary (
    SalaryID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    TotalAttendance INT,
    TotalLeaves INT,
	TotalAbsents INT,
	TotalHolidays INT,
	TotalWorkedHours FLOAT,
    TotalOvertimeHours FLOAT,
	OvertimeRatePerHour FLOAT,
    TotalOvertimePayment FLOAT,
	Tax FLOAT,
	MonthlySalary FLOAT,
	Allowance FLOAT,
	NoPayValue FLOAT,
    BasePayValue FLOAT,
    GrossPayValue FLOAT,
    SalaryCycleStartDate DATE,
    SalaryCycleEndDate DATE,
	SalaryCycleRange INT,
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Attendance Table
CREATE TABLE Attendance (
    AttendanceID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    Date DATE,
    InTime TIME,
    OutTime TIME,
    TotalWorkedHours FLOAT,
	OvertimeHours INT,
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Leave Table
CREATE TABLE Leave (
    LeaveID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    StartDate DATE,
    EndDate DATE,
    Reason VARCHAR(255),
    TotalLeave INT,
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);

-- Contact Details Table
CREATE TABLE ContactDetails (
    ContactDetailsID INT IDENTITY(1,1) PRIMARY KEY,  -- Auto-increment
    PhoneNumber VARCHAR(15),
    Email VARCHAR(255),
    Address VARCHAR(255),
    City VARCHAR(100),
    Country VARCHAR(100),
    EmployeeID INT,
    AdminID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID),
    FOREIGN KEY (AdminID) REFERENCES Admin(AdminID)
);




USE GrifindoToysPayroll;

-- Drop the incorrect Integer column
ALTER TABLE Employee
DROP COLUMN EmployeeTypeID;

-- Add the correct String column
ALTER TABLE Employee
ADD EmployeeType VARCHAR(100);