# Tableau Desktop — Little Lemon sales report

The supplied PNGs are Python-generated reference charts, not Tableau screenshots. Create and save the native Tableau workbook locally using these steps.

## 1. Connect to MySQL

1. Run the SQL setup scripts and `python python/import_sales.py` from the project folder.
2. Open Tableau Desktop and select **MySQL** under Connect > To a Server. Install the MySQL driver if prompted.
3. Enter your local server credentials, select `LittleLemonDB`, and drag `SalesReport` into the data source canvas.
4. Verify that `OrderDate` is a Date, CustomerID and CuisineName are dimensions, and Sales, Cost, Profit, Quantity and DeliveryCost are measures.
5. Alternatively, use Text File and select `data/LittleLemon_sales.csv`. Create the calculated field `Profit` with `[Sales] - [Cost]`. This alternative does not demonstrate the MySQL connection requirement.

## 2. Customers Sales

- Drag CustomerID to Rows and SUM(Sales) to Columns. Choose Bar marks and sort descending.
- Filter CustomerID to Top 10 by SUM(Sales). Add Sales and SUM(Profit) to Tooltip.
- Name the worksheet **Customers Sales**.

## 3. Profit Chart

- Drag OrderDate to Columns; select continuous MONTH(OrderDate).
- Drag SUM(Profit) to Rows and choose Line marks.
- Name the worksheet **Profit Chart**.

## 4. Sales Bubble Chart

- Convert Quantity to a discrete dimension. Drag it to Detail and Label.
- Drag SUM(Sales) to Size and Color. Select Packed Bubbles in Show Me.
- Add SUM(Sales) and SUM(Profit) to Tooltip; name it **Sales Bubble Chart**.

## 5. Cuisine Sales and Profits

- Drag CuisineName to Rows, Measure Values to Columns and Measure Names to Color.
- Keep only SUM(Sales) and SUM(Profit) in Measure Values; choose bars and arrange side by side.
- Name the worksheet **Cuisine Sales and Profits**.

## 6. Dashboard

- New Dashboard > size 1100 x 800 (or Automatic).
- Place the four worksheets on the dashboard. Name it **Little Lemon Sales Dashboard**.
- Dashboard > Actions > Add Action > Filter. Use Cuisine Sales and Profits as the source and the other three charts as targets. Run action on Select; clearing selection shows all values.
- Test selecting a cuisine and clearing the selection. Confirm that all targeted sheets update.
- Save as `LittleLemonDashboard.twbx` (Tableau Packaged Workbook). If using MySQL live connection, create an extract before packaging so reviewers can open the workbook without your server. Remove saved database credentials.
- Export each worksheet and dashboard using Worksheet/Dashboard > Export Image. Save PNGs to this folder.

The example images use the full source date range. The original data spans partial years 2019 and 2023. No currency is specified. Refer to Analysis_summary.md for metric definitions and source limitations.
