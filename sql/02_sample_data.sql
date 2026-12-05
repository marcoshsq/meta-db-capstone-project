-- Fictional records for testing the booking procedures only.
USE LittleLemonDB;
INSERT IGNORE INTO Customers VALUES
(1,'Alex Green','alex@example.invalid','555-0101'),
(2,'Jamie Brown','jamie@example.invalid','555-0102'),
(3,'Taylor Smith','taylor@example.invalid','555-0103');
INSERT IGNORE INTO Staff VALUES (1,'Sam White','Manager',4000),(2,'Casey Hall','Chef',3000);
INSERT IGNORE INTO MenuItems VALUES (1,'Greek salad','Greek',15),(2,'Pasta','Italian',20),(3,'Hummus','Middle Eastern',10);
INSERT IGNORE INTO Bookings VALUES (1,'2022-10-10',5,1),(2,'2022-11-12',3,2),(3,'2022-10-11',2,3),(4,'2022-10-13',2,1);
INSERT IGNORE INTO Orders VALUES (1,'2022-10-10',1,1,1,30,2),(2,'2022-11-12',2,2,2,80,4),(3,'2022-10-11',3,2,3,10,1);
INSERT IGNORE INTO OrderItems VALUES (1,1,2,15),(2,2,4,20),(3,3,1,10);
INSERT IGNORE INTO Delivery VALUES (1,1,'2022-10-10','Delivered',5.00);
COMMIT;
