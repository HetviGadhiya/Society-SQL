-- Task 2: WHERE Subquery
SELECT * FROM meter_readings
WHERE units_kwh > (
SELECT AVG(units_kwh)
FROM meter_readings
);
-- Row count: 232

-- Task 3: Nested Subquery
SELECT flat_id, tower, bhk
FROM flats
WHERE flat_id IN (
SELECT flat_id
FROM meter_readings
GROUP BY flat_id
HAVING SUM(bill_inr) > (
SELECT SUM(bill_inr) / COUNT(DISTINCT flat_id)
FROM meter_readings
)
);
-- Flat count: 25


-- Task 4: Subquery in SELECT List
SELECT f.flat_id,f.tower,
(
SELECT SUM(m.units_kwh)
FROM meter_readings m
WHERE m.flat_id = f.flat_id
) AS total_units
FROM flats f
ORDER BY f.flat_id;

-- Total of 50 total_units values: 138281
-- Total units from meter_readings: 138281
-- Both totals are equal: 138281