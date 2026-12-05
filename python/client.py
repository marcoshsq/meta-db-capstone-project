"""Connect to Little Lemon and demonstrate the stored procedures."""
import os
from getpass import getpass
import mysql.connector

def connect():
    return mysql.connector.connect(
        host=os.getenv('MYSQL_HOST', 'localhost'),
        user=os.getenv('MYSQL_USER', 'root'),
        password=os.getenv('MYSQL_PASSWORD') or getpass('MySQL password: '),
        database='LittleLemonDB',
    )

def call(cursor, name, args=()):
    cursor.callproc(name, args)
    for result in cursor.stored_results():
        for row in result.fetchall():
            print(*row)

if __name__ == '__main__':
    connection = connect()
    try:
        cursor = connection.cursor()
        print('Connected to LittleLemonDB')
        call(cursor, 'GetMaxQuantity')
        call(cursor, 'ManageBooking', ('CHECK', None, None, 7, '2022-12-30'))
        call(cursor, 'ManageBooking', ('ADD', 9001, 1, 7, '2022-12-30'))
        call(cursor, 'UpdateBooking', (9001, '2022-12-31'))
        call(cursor, 'CancelBooking', (9001,))
        cursor.execute('SELECT BookingID, BookingDate, TableNumber FROM Bookings ORDER BY BookingDate')
        print('Current bookings:')
        for row in cursor.fetchall():
            print(row)
        cursor.close()
    finally:
        connection.close()
        print('Connection closed')
