"""Import the de-identified analytical extract into MySQL."""
import csv
from pathlib import Path
from client import connect

path = Path(__file__).resolve().parents[1] / 'data' / 'LittleLemon_sales.csv'
with path.open(encoding='utf-8', newline='') as file:
    reader = csv.reader(file)
    columns = next(reader)
    rows = [tuple(row) for row in reader]

connection = connect()
try:
    cursor = connection.cursor()
    # The CSV has a fixed, trusted schema created for this exercise.
    names = ', '.join('`' + col + '`' for col in columns)
    placeholders = ', '.join(['%s'] * len(columns))
    # Replace existing analytical data atomically, without duplicating rows.
    cursor.execute('DELETE FROM SalesHistory')
    for offset in range(0, len(rows), 1000):
        cursor.executemany(f'INSERT INTO SalesHistory ({names}) VALUES ({placeholders})', rows[offset:offset + 1000])
    connection.commit()
    print(f'Imported {len(rows):,} sales rows.')
    cursor.close()
except Exception:
    connection.rollback()
    raise
finally:
    connection.close()
