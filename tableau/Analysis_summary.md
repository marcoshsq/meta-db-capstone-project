# Sales analysis

Source: supplied `LittleLemon_data.xlsx`, Orders worksheet (21,000 data rows).

- Sales: 4,631,847.03
- Cost: 3,087,898.02
- Gross profit (Sales minus Cost): 1,543,949.01
- Delivery cost: 1,070,484.66
- Profit after delivery cost, if delivery is an additional expense: 473,464.35
- Distinct source order IDs: 1,000; distinct source customer IDs: 1,000.
- Date coverage: 2019-06 to 2023-01.

The source contains repeated order IDs, so the grain is one source row. No currency is specified. Gross profit is defined as Sales - Cost; delivery costs are shown separately. Do not apply Discount again to Sales because its calculation is not documented. Delivery dates are excluded from analysis because 9,366 records have delivery dates earlier than order dates. Customer and order IDs are replaced with consistent aliases; customer names and postal addresses are omitted.

## Cuisine totals

| Cuisine | Sales | Gross profit | Quantity |
|---|---:|---:|---:|
| Italian | 2,315,556.21 | 771,852.07 | 18,375 |
| Greek | 1,173,605.33 | 391,201.78 | 10,500 |
| Turkish | 1,142,685.49 | 380,895.16 | 15,750 |
