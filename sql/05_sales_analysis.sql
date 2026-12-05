-- Historical course data, separate from the fictional operational records.
-- RowNumber, not OrderID, is the unique row identifier in the supplied Excel file.
USE LittleLemonDB;
CREATE TABLE IF NOT EXISTS SalesHistory (
    RowNumber INT PRIMARY KEY,
    SourceOrderID VARCHAR(30) NOT NULL,
    OrderDate DATE NOT NULL,
    CustomerID VARCHAR(30) NOT NULL,
    Country VARCHAR(100),
    Cost DECIMAL(18,6), Sales DECIMAL(18,6), Quantity INT,
    Discount DECIMAL(18,6), DeliveryCost DECIMAL(18,6),
    CourseName VARCHAR(100), CuisineName VARCHAR(100),
    StarterName VARCHAR(100), DessertName VARCHAR(100),
    Drink VARCHAR(100), Sides VARCHAR(100)
) ENGINE=InnoDB;
CREATE OR REPLACE VIEW SalesReport AS
SELECT *, Sales - Cost AS Profit FROM SalesHistory;
CREATE OR REPLACE VIEW CustomerSales AS
SELECT CustomerID, SUM(Sales) AS TotalSales, SUM(Profit) AS TotalProfit
FROM SalesReport GROUP BY CustomerID;
