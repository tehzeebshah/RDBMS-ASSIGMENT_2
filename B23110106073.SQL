
CREATE TABLE Customers (
 CustomerID SERIAL PRIMARY KEY, 
 CustomerName VARCHAR(50) NOT NULL, 
 City VARCHAR(50), 
 State VARCHAR(50), 
 JoinDate DATE);
INSERT INTO Customers (CustomerName, City, State, JoinDate) VALUES
('Ahmed Khan', 'Karachi', 'Sindh', '2023-01-10'),
('Fatima Ali', 'Lahore', 'Punjab', '2023-02-14'),
('Mohammad Usman', 'Islamabad', 'Capital', '2023-03-18'),
('Ayesha Siddiqui', 'Rawalpindi', 'Punjab', '2023-04-22'),
('Bilal Qureshi', 'Peshawar', 'KPK', '2023-05-05'),
('Zainab Malik', 'Multan', 'Punjab', '2023-06-09'),
('Hassan Raza', 'Faisalabad', 'Punjab', '2023-07-13'),
('Maryam Javed', 'Quetta', 'Balochistan', '2023-08-17'),
('Omar Farooq', 'Hyderabad', 'Sindh', '2023-09-21'),
('Nadia Hussain', 'Sialkot', 'Punjab', '2023-10-25'),
('Yusuf Kamal', 'Bahawalpur', 'Punjab', '2023-11-29'),
('Rabia Noor', 'Gujranwala', 'Punjab', '2023-12-03'),
('Imran Haider', 'Sukkur', 'Sindh', '2024-01-07'),
('Hina Tariq', 'Abbottabad', 'KPK', '2024-02-11'),
('Saad Anwar', 'Mardan', 'KPK', '2024-03-16'),
('Sana Iqbal', 'Mirpur', 'AJK', '2024-04-20'),
('Tariq Mehmood', 'Gwadar', 'Balochistan', '2024-05-24'),
('Lubna Shah', 'Nawabshah', 'Sindh', '2024-06-28'),
('Fahad Saleem', 'Dera Ghazi Khan', 'Punjab', '2024-07-02'),
('Asma Rafiq', 'Chitral', 'KPK', '2024-08-06');
SELECT * FROM Customers ;


 CREATE TABLE Cars (
    CarID SERIAL PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Brand VARCHAR(50) NOT NULL,
    Year_ INT NOT NULL,
    Price DECIMAL(10,3),
    Color VARCHAR(50),
    InventoryCount INT NOT NULL
);
INSERT INTO Cars (Model, Brand, Year_, Price, Color, InventoryCount) VALUES
('Corolla', 'Toyota', 2020, 18000.000, 'White', 5),
('Civic', 'Honda', 2021, 20000.000, 'Black', 3),
('Model S', 'Tesla', 2022, 75000.000, 'Red', 2),
('Elantra', 'Hyundai', 2019, 17000.000, 'Blue', 4),
('Accord', 'Honda', 2020, 22000.000, 'Silver', 6),
('Camry', 'Toyota', 2021, 24000.000, 'Gray', 2),
('Mustang', 'Ford', 2022, 30000.000, 'Yellow', 1),
('CX-5', 'Mazda', 2020, 26000.000, 'Green', 3),
('Altima', 'Nissan', 2019, 19000.000, 'White', 4),
('A4', 'Audi', 2021, 35000.000, 'Black', 2),
('3 Series', 'BMW', 2022, 42000.000, 'Blue', 1),
('Tucson', 'Hyundai', 2020, 23000.000, 'Silver', 5),
('Explorer', 'Ford', 2021, 32000.000, 'Gray', 2),
('Rogue', 'Nissan', 2022, 28000.000, 'Red', 3),
('CX-9', 'Mazda', 2021, 29000.000, 'Black', 2),
('Q5', 'Audi', 2020, 37000.000, 'White', 1),
('X5', 'BMW', 2022, 60000.000, 'Blue', 2),
('Sonata', 'Hyundai', 2019, 21000.000, 'Green', 4),
('Fusion', 'Ford', 2020, 22000.000, 'Silver', 3),
('Sentra', 'Nissan', 2021, 18000.000, 'Gray', 5);
SELECT * FROM Cars;
 
CREATE TABLE Sales (
    SaleID SERIAL PRIMARY KEY,
    CustomerID INT NOT NULL,
    CarID INT NOT NULL,
    SaleDate DATE,
    SalePrice DECIMAL(20,2),
    SalespersonID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
    -- You can add FOREIGN KEY for SalespersonID if you have a Salespersons table
);
INSERT INTO Sales (CustomerID, CarID, SaleDate, SalePrice, SalespersonID) VALUES
(1, 3, '2023-01-15', 74000.00, 101),
(2, 5, '2023-02-20', 22000.00, 102),
(3, 1, '2023-03-10', 18000.00, 103),
(4, 7, '2023-04-05', 30000.00, 104),
(5, 2, '2023-05-12', 20000.00, 105),
(6, 10, '2023-06-18', 35000.00, 106),
(7, 4, '2023-07-22', 17000.00, 107),
(8, 6, '2023-08-30', 24000.00, 108),
(9, 8, '2023-09-14', 26000.00, 109),
(10, 9, '2023-10-01', 19000.00, 110);
 SELECT * FROM Sales;

CREATE TABLE Salespersons (
    SalespersonID SERIAL PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Department VARCHAR(50),
    HireDate DATE
);
INSERT INTO Salespersons (Name, Department, HireDate) VALUES
('Ali Raza', 'Sales', '2020-03-15'),
('Fatima Noor', 'Sales', '2019-07-22'),
('Usman Tariq', 'Marketing', '2021-01-10'),
('Ayesha Khan', 'Sales', '2022-05-05'),
('Bilal Ahmed', 'Support', '2018-11-30'),
('Zainab Shah', 'Sales', '2020-08-18'),
('Hassan Javed', 'Marketing', '2021-09-12'),
('Maryam Iqbal', 'Sales', '2019-04-25'),
('Omar Siddiqui', 'Support', '2022-02-14'),
('Nadia Farooq', 'Sales', '2023-06-01');
 SELECT * FROM Salespersons;

 CREATE TABLE ServiceRecords (
    RecordID SERIAL PRIMARY KEY,
    CarID INT NOT NULL,
    ServiceDate DATE,
    ServiceType VARCHAR(50),
    Cost DECIMAL(10,2),
    TechnicianID INT NOT NULL,
    FOREIGN KEY (CarID) REFERENCES Cars(CarID)
   );
INSERT INTO ServiceRecords (CarID, ServiceDate, ServiceType, Cost, TechnicianID) VALUES
(1, '2023-01-10', 'Oil Change', 50.00, 201),
(2, '2023-02-15', 'Brake Inspection', 75.00, 202),
(3, '2023-03-20', 'Tire Rotation', 40.00, 203),
(4, '2023-04-25', 'Battery Replacement', 120.00, 204),
(5, '2023-05-30', 'Engine Tune-Up', 250.00, 205),
(6, '2023-06-05', 'Transmission Check', 180.00, 206),
(7, '2023-07-10', 'Air Filter Replacement', 35.00, 207),
(8, '2023-08-15', 'Coolant Flush', 90.00, 208),
(9, '2023-09-20', 'Wheel Alignment', 60.00, 209),
(10, '2023-10-25', 'AC Service', 110.00, 210),
(11, '2023-11-30', 'Spark Plug Replacement', 70.00, 211),
(12, '2023-12-05', 'Oil Change', 50.00, 212),
(13, '2024-01-10', 'Brake Pad Replacement', 130.00, 213),
(14, '2024-02-15', 'Fuel System Cleaning', 95.00, 214),
(15, '2024-03-20', 'Suspension Check', 85.00, 215),
(16, '2024-04-25', 'Timing Belt Replacement', 300.00, 216),
(17, '2024-05-30', 'Radiator Repair', 150.00, 217),
(18, '2024-06-05', 'Headlight Replacement', 45.00, 218),
(19, '2024-07-10', 'Exhaust System Repair', 220.00, 219),
(20, '2024-08-15', 'Windshield Replacement', 275.00, 220);
SELECT * FROM ServiceRecords;

--Part 1: Basic Aggregate Functions
 SELECT COUNT(*) AS Total_numberofCustomers FROM Customers;
 SELECT AVG(SalePrice) AS Average_amount FROM Sales; 
 SELECT MAX(SalePrice) AS  Expansive_carSold FROM Sales;
 SELECT SUM(InventoryCount) AS TotalInventory FROM Cars;
 SELECT MIN(SaleDate) AS EarliestSale, MAX(SaleDate) AS LatestSale FROM Sales;

--Part 2: GROUP BY Exercises
SELECT Brand, COUNT(Model) AS ModelCount FROM Cars GROUP BY Brand;
SELECT SalespersonID, SUM(SalePrice) AS TotalSales FROM Sales GROUP BY SalespersonID;
SELECT Model , AVG(Price) AS Average_salesPrice FROM Cars GROUP BY  Model;
SELECT ServiceType, AVG(Cost) AS AverageCost FROM ServiceRecords  GROUP BY ServiceType;
SELECT Brand, Color, COUNT(*) AS CarCount FROM Cars GROUP BY Brand, Color;

--Part 3: HAVING Clause Exercises
SELECT Brand, COUNT(DISTINCT Model) AS model_count FROM Cars GROUP BY Brand HAVING COUNT(DISTINCT Model) > 5;
--SELECT Brand, COUNT(DISTINCT Model) AS model_count FROM Cars GROUP BY Brand HAVING COUNT(DISTINCT Model) > 2;
SELECT Model, COUNT(*) AS saleCount FROM Cars GROUP BY Model HAVING COUNT(*) > 10;
--SELECT Model, COUNT(*) AS saleCount FROM Cars GROUP BY Model HAVING COUNT(*) > 1;
SELECT SalesPersonID, AVG(SalePrice) AS avg_price FROM Sales GROUP BY SalesPersonID HAVING AVG(SalePrice) > 50000;
SELECT SaleDate AS sale_month, COUNT(*) AS total_sales FROM Sales GROUP BY (SaleDate) HAVING COUNT(*) > 20;
--SELECT SaleDate AS sale_month, COUNT(*) AS total_sales FROM Sales GROUP BY (SaleDate) HAVING COUNT(*) < 20;
SELECT ServiceType, AVG(Cost) AS avg_cost FROM ServiceRecords  GROUP BY ServiceType HAVING AVG(Cost) > 500;
--SELECT ServiceType, AVG(Cost) AS avg_cost FROM ServiceRecords  GROUP BY ServiceType HAVING AVG(Cost) > 100;


 
