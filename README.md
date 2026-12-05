# Little Lemon — Database Engineer Capstone

A simple MySQL restaurant booking system, Python client and sales analysis built for the Meta Database Engineer capstone project.

![Little Lemon ER diagram](diagrams/ER_diagram.png)

## Project contents

| File | Purpose |
|---|---|
| `sql/01_schema.sql` | Relational schema (customers, staff, menu items, bookings, orders, order items, delivery) |
| `sql/02_sample_data.sql` | Fictional records for testing |
| `sql/03_procedures.sql` | Five required stored procedures and CheckBooking |
| `sql/04_test_procedures.sql` | Test calls and expected results |
| `sql/05_sales_analysis.sql` | Historical sales table and reporting views |
| `python/client.py` | Python/MySQL connector demonstration |
| `python/import_sales.py` | Import sales extract into MySQL |
| `data/LittleLemon_sales.csv` | Pseudonymized course data, 21,000 rows |
| `tableau/` | Sales analysis, reference charts and workbook creation steps |

## Getting started

Requirements: MySQL Server 8, MySQL Workbench, Python 3, Tableau Desktop.

1. In MySQL Workbench, open and run `sql/01_schema.sql`, `02_sample_data.sql`, `03_procedures.sql`, `04_test_procedures.sql` and `05_sales_analysis.sql`, in that order. Use a dedicated exercise database; the import script replaces the contents of SalesHistory.
2. To save the native Workbench model, select Database > Reverse Engineer, connect to your server, select `LittleLemonDB` and complete the wizard. Arrange the EER diagram, save as `diagrams/LittleLemonDM.mwb`, and export a PNG. The existing ER diagram was generated from the schema, not captured in Workbench.
3. In a terminal opened in this project folder, run:

```bash
python -m pip install -r requirements.txt
python python/client.py
python python/import_sales.py
```

The default database user is root on localhost. Set MYSQL_USER and MYSQL_HOST if needed; the scripts prompt for the password unless MYSQL_PASSWORD is configured. No password is included in this repository.

4. Follow [the Tableau instructions](tableau/Tableau_instructions.md) to connect to the database, build the worksheets, create the interactive dashboard and save the native `.twbx` file.

## Stored procedures

| Procedure | Example | Purpose |
|---|---|---|
| GetMaxQuantity | `CALL GetMaxQuantity();` | Maximum quantity in the test orders |
| ManageBooking | `CALL ManageBooking('CHECK',NULL,NULL,5,'2022-10-10');` | Dispatch booking operations (CHECK, ADD, UPDATE, CANCEL) |
| AddBooking | `CALL AddBooking(9001,1,7,'2022-12-30');` | Insert a booking and prevent duplicate table/date bookings |
| UpdateBooking | `CALL UpdateBooking(9001,'2022-12-31');` | Update the date of a booking |
| CancelBooking | `CALL CancelBooking(9001);` | Cancel a booking by ID |

`ManageBooking` is implemented as a simple dispatcher because the brief does not specify its signature. `CheckBooking` is also available separately. A unique constraint on (BookingDate, TableNumber) protects against duplicate bookings; the exercise assumes one booking per table per day. Transactions are committed on success and rolled back on SQL errors.

## Sales analysis

The original course workbook contains 21,000 sales rows. Its repeated order IDs are not unique row keys, so the historical data is stored independently of the fictional booking records. `SalesHistory.RowNumber` is the source row key. The CSV excludes direct customer identifiers (names and addresses) and replaces customer/order IDs with consistent aliases. Gross profit is Sales minus Cost; delivery costs are separate. See [analysis summary](tableau/Analysis_summary.md).

## Validation and remaining work

Python syntax, source data totals, row uniqueness and ZIP integrity are checked. No MySQL Server, MySQL Workbench or Tableau Desktop was available in the creation environment, so the SQL procedures and native models must be run and validated locally. The supplied chart PNGs are references, not screenshots of Tableau. The native `.mwb` and `.twbx` files must be created locally before final submission.

## GitHub submission

After creating the native files, create a repository named `db-capstone-project` on GitHub (empty repository). Run these commands in the extracted project directory, replacing YOUR_USERNAME with your GitHub username:

```bash
git init
git add .
git commit -m "Complete Little Lemon database capstone"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/db-capstone-project.git
git push -u origin main
```

Review the files before pushing. The original Excel file is ignored by Git because it includes names and location information. Only publish the pseudonymized course extract if course terms permit sharing it. Do not publish local database credentials. Ensure the reviewer has access to the repository, and submit its URL on Coursera.
