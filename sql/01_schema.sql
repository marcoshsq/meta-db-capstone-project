-- Little Lemon: transactional booking and order database (MySQL 8).
CREATE DATABASE IF NOT EXISTS LittleLemonDB;
USE LittleLemonDB;
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150), Phone VARCHAR(30)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS Staff (
    StaffID INT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Role VARCHAR(60) NOT NULL,
    Salary DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS MenuItems (
    MenuItemID INT PRIMARY KEY,
    ItemName VARCHAR(100) NOT NULL,
    Cuisine VARCHAR(60) NOT NULL,
    Price DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS Bookings (
    BookingID INT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT NOT NULL,
    CONSTRAINT uq_booking_slot UNIQUE (BookingDate, TableNumber),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    CustomerID INT NOT NULL,
    StaffID INT NOT NULL,
    BookingID INT NULL,
    TotalCost DECIMAL(10,2) NOT NULL,
    Quantity INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS OrderItems (
    OrderID INT NOT NULL,
    MenuItemID INT NOT NULL,
    Quantity INT NOT NULL,
    UnitPrice DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (OrderID, MenuItemID),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID)
) ENGINE=InnoDB;
CREATE TABLE IF NOT EXISTS Delivery (
    DeliveryID INT PRIMARY KEY,
    OrderID INT NOT NULL UNIQUE,
    DeliveryDate DATE,
    Status VARCHAR(30) NOT NULL,
    DeliveryCost DECIMAL(10,2),
    FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
) ENGINE=InnoDB;
