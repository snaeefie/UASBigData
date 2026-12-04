CREATE OR REPLACE TABLE
`bigdata-515007.uk_road_safety.vehicle_clean` AS

SELECT
  * REPLACE (
    NULLIF(TRIM(model), '') AS model,
    NULLIF(TRIM(make), '') AS make
  )
FROM `bigdata-515007.uk_road_safety.vehicle_raw`;
