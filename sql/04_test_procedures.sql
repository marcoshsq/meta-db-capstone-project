-- Run only against the exercise database. Test booking 9001 is removed at the end.
USE LittleLemonDB;
CALL GetMaxQuantity(); -- Expected: 4
CALL ManageBooking('CHECK',NULL,NULL,5,'2022-10-10'); -- already booked
CALL ManageBooking('CHECK',NULL,NULL,7,'2022-12-30'); -- available
CALL AddBooking(9001,1,7,'2022-12-30');
SELECT * FROM Bookings WHERE BookingID=9001;
CALL AddBooking(9002,2,7,'2022-12-30'); -- rejected: double booking
CALL UpdateBooking(9001,'2022-12-31');
SELECT * FROM Bookings WHERE BookingID=9001;
CALL CancelBooking(9001);
SELECT COUNT(*) AS RemainingTestBookings FROM Bookings WHERE BookingID IN (9001,9002); -- 0
CALL ManageBooking('ADD',9001,1,7,'2022-12-30');
CALL ManageBooking('UPDATE',9001,NULL,NULL,'2022-12-31');
CALL ManageBooking('CANCEL',9001,NULL,NULL,NULL);
