USE LittleLemonDB;
DROP PROCEDURE IF EXISTS ManageBooking;
DROP PROCEDURE IF EXISTS AddBooking;
DROP PROCEDURE IF EXISTS UpdateBooking;
DROP PROCEDURE IF EXISTS CancelBooking;
DROP PROCEDURE IF EXISTS GetMaxQuantity;
DROP PROCEDURE IF EXISTS CheckBooking;
DELIMITER $$
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS `Max Quantity in Order` FROM Orders;
END$$
CREATE PROCEDURE CheckBooking(IN p_date DATE, IN p_table INT)
BEGIN
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingDate=p_date AND TableNumber=p_table) THEN
        SELECT CONCAT('Table ', p_table, ' is already booked') AS BookingStatus;
    ELSE
        SELECT CONCAT('Table ', p_table, ' is available') AS BookingStatus;
    END IF;
END$$
CREATE PROCEDURE AddBooking(IN p_id INT, IN p_customer INT, IN p_table INT, IN p_date DATE)
BEGIN
    -- The unique constraint also prevents concurrent double bookings.
    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SELECT 'Booking declined: ID or table/date already exists' AS Confirmation;
    END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    INSERT INTO Bookings (BookingID, CustomerID, TableNumber, BookingDate)
    VALUES (p_id, p_customer, p_table, p_date);
    COMMIT;
    SELECT CONCAT('New booking ', p_id, ' added') AS Confirmation;
END$$
CREATE PROCEDURE UpdateBooking(IN p_id INT, IN p_date DATE)
BEGIN
    DECLARE EXIT HANDLER FOR 1062
    BEGIN
        ROLLBACK;
        SELECT 'Update declined: table is already booked on that date' AS Confirmation;
    END;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingID=p_id) THEN
        UPDATE Bookings SET BookingDate=p_date WHERE BookingID=p_id;
        COMMIT;
        SELECT CONCAT('Booking ', p_id, ' updated') AS Confirmation;
    ELSE
        ROLLBACK;
        SELECT 'Booking not found' AS Confirmation;
    END IF;
END$$
CREATE PROCEDURE CancelBooking(IN p_id INT)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;
    START TRANSACTION;
    DELETE FROM Bookings WHERE BookingID=p_id;
    IF ROW_COUNT() = 1 THEN
        COMMIT;
        SELECT CONCAT('Booking ', p_id, ' cancelled') AS Confirmation;
    ELSE
        ROLLBACK;
        SELECT 'Booking not found' AS Confirmation;
    END IF;
END$$
-- One entry point for all booking operations, including availability checks.
CREATE PROCEDURE ManageBooking(IN p_action VARCHAR(10), IN p_id INT,
    IN p_customer INT, IN p_table INT, IN p_date DATE)
BEGIN
    CASE UPPER(p_action)
        WHEN 'ADD' THEN CALL AddBooking(p_id,p_customer,p_table,p_date);
        WHEN 'UPDATE' THEN CALL UpdateBooking(p_id,p_date);
        WHEN 'CANCEL' THEN CALL CancelBooking(p_id);
        WHEN 'CHECK' THEN CALL CheckBooking(p_date,p_table);
        ELSE SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT='Unknown booking action';
    END CASE;
END$$
DELIMITER ;
