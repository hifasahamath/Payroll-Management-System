USE GrifindoToysPayroll;

-- 1. Insert Admin (For logging in)
INSERT INTO Admin (FullName, NIC, Email, Username, Password) 
VALUES ('System Admin', '901234567V', 'admin@grifindotoys.com', 'admin', 'admin123');

-- 2. Insert Settings (Tax rate and Salary Cycle)
INSERT INTO Setting (Tax, SalaryCycleStartDate, SalaryCycleEndDate, CycleDateRange)
VALUES (10.0, '2026-05-01', '2026-05-31', 31);

-- 3. Insert Employee Types
INSERT INTO EmployeeType (EmployeeType, OvertimeRatePerHour, AnnualLeave)
VALUES 
('Manager', 1000.0, 14),
('Clerk', 500.0, 14),
('Factory Worker', 300.0, 21);

-- 4. Insert Employees
INSERT INTO Employee (FullName, NIC, JoinDate, MonthlySalary, Allowance, EmployeeType)
VALUES 
('John Doe', '951234567V', '2024-01-15', 150000.0, 25000.0, 'Manager'),
('Jane Smith', '981234567V', '2025-03-10', 80000.0, 10000.0, 'Clerk'),
('Saman Kumara', '991234567V', '2025-06-01', 45000.0, 5000.0, 'Factory Worker');

-- 5. Insert Contact Details
INSERT INTO ContactDetails (PhoneNumber, Email, Address, City, Country, EmployeeID)
VALUES 
('0712345678', 'john.doe@email.com', '123 Main St', 'Colombo', 'Sri Lanka', 1),
('0771234567', 'jane.s@email.com', '456 Galle Rd', 'Kandy', 'Sri Lanka', 2),
('0721234567', 'saman.k@email.com', '789 Kandy Rd', 'Galle', 'Sri Lanka', 3);

-- 6. Insert Insurance Types
INSERT INTO Insurance (InsuranceType)
VALUES 
('Health Insurance'),
('Life Insurance'),
('Workplace Accident Insurance');

-- 7. Assign Insurance to Employees
INSERT INTO EmployeeInsurance (StartDate, EndDate, InsuranceID, EmployeeID)
VALUES 
('2026-01-01', '2026-12-31', 1, 1), -- John gets Health Insurance
('2026-01-01', '2026-12-31', 2, 1), -- John also gets Life Insurance
('2026-01-01', '2026-12-31', 1, 2), -- Jane gets Health Insurance
('2026-01-01', '2026-12-31', 3, 3); -- Saman gets Accident Insurance

-- 8. Insert Holidays for the month
INSERT INTO Holiday (Description, HolidayDate, TotalHolidayDays)
VALUES 
('May Day', '2026-05-01', 1),
('Vesak Full Moon Poya Day', '2026-05-23', 1);

-- 9. Assign Leave Quotas
INSERT INTO LeaveAssign (NoOfAnnualLeave, NoOfCasualLeave, EmployeeID)
VALUES 
(14, 7, 1),
(14, 7, 2),
(21, 7, 3);

-- 10. Insert Leaves Taken
INSERT INTO Leave (StartDate, EndDate, Reason, TotalLeave, EmployeeID)
VALUES 
('2026-05-15', '2026-05-16', 'Fever', 2, 2); -- Jane took 2 days off

-- 11. Insert Attendance (Sample for 2 days)
INSERT INTO Attendance (Date, InTime, OutTime, TotalWorkedHours, OvertimeHours, EmployeeID)
VALUES 
('2026-05-02', '08:00:00', '17:00:00', 9.0, 0, 1), -- John (No OT)
('2026-05-02', '08:00:00', '18:00:00', 10.0, 1, 2), -- Jane (1 hr OT)
('2026-05-02', '08:00:00', '19:00:00', 11.0, 2, 3), -- Saman (2 hrs OT)
('2026-05-03', '08:00:00', '17:00:00', 9.0, 0, 1), -- John (No OT)
('2026-05-03', '08:00:00', '17:00:00', 9.0, 0, 2), -- Jane (No OT)
('2026-05-03', '08:00:00', '17:30:00', 9.5, 0.5, 3); -- Saman (0.5 hrs OT)