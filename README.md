# Society SQL Project

## Project Overview
This project is based on a fictional housing society. It uses Python and MySQL to generate and analyze electricity meter readings for 50 flats during the year 2025.

## Database Details

**Database Name:** society_db

### Tables

**1. flats**
- flat_id
- tower
- bhk

Total Records: 50

**2. meter_readings**
- reading_id
- flat_id
- reading_month
- units_kwh
- bill_inr

Total Records: 600

## Tasks Completed

1. Created 50 flats across Towers A to D.
2. Generated 600 monthly electricity meter readings using Python.
3. Used WHERE Subquery to find readings above average electricity consumption.
4. Used Nested Subqueries with IN, GROUP BY and HAVING to find flats with above-average yearly bills.
5. Used a Correlated Subquery in the SELECT list to calculate yearly electricity units for each flat.
6. Verified that the total units from both calculations are equal.

## Technologies Used
- Python
- MySQL
- SQL
- phpMyAdmin
- VS Code

## Project Files
- `make_society_seed.py` – Generates society data.
- `society_seed.sql` – Creates database and inserts records.
- `society_subqueries.sql` – Contains SQL subquery tasks.

## Final Results

| Task | Result |
| Total Flats | 50 |
| Total Meter Readings | 600 |
| Above Average Readings | 232 |
| Above Average Bill Flats | 25 |
| Flat-wise Unit Records | 50 |
| Verified Total Units | 138281 |


## CTE (Common Table Expressions)

### Tasks Completed

1. Created a CTE named `flat_totals` to calculate total units and total bill for each flat. Retrieved flats having bills above the average bill.

2. Used two CTEs, `tower_totals` and `grand_total`, to calculate tower-wise electricity units and percentage share.

3. Used a Recursive CTE to generate month numbers from 1 to 12 and calculate monthly total units and bills.

4. Created a CTE-based report to find the top 5 flats with the highest electricity consumption share in their respective towers.

### Concepts Used

- Common Table Expressions (CTE)
- Multiple CTEs
- Recursive CTE
- INNER JOIN
- CROSS JOIN
- GROUP BY
- Aggregate Functions (SUM, AVG)
- ROUND()
- ORDER BY and LIMIT

