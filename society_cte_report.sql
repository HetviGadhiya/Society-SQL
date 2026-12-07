-- Calculate total units for each flat
WITH flat_totals AS
(
SELECT flat_id,
SUM(units_kwh) AS total_units
FROM meter_readings
GROUP BY flat_id
),

-- Calculate total units for each tower
tower_totals AS
(
SELECT flats.tower,
SUM(flat_totals.total_units) AS tower_units
FROM flats
INNER JOIN flat_totals
ON flats.flat_id = flat_totals.flat_id
GROUP BY flats.tower
)

-- Show top 5 flats by tower electricity share
SELECT flat_totals.flat_id,flats.tower,flat_totals.total_units,
ROUND((flat_totals.total_units / tower_totals.tower_units) * 100,1) AS flat_share_pct
FROM flat_totals
INNER JOIN flats
ON flat_totals.flat_id = flats.flat_id
INNER JOIN tower_totals
ON flats.tower = tower_totals.tower
ORDER BY flat_share_pct DESC
LIMIT 5;