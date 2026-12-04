CREATE OR REPLACE TABLE
`bigdata-515007.uk_road_safety.accident_clean` AS
SELECT
  * REPLACE (
    NULLIF(TRIM(Time), '') AS Time,
    NULLIF(TRIM(Latitude), '') AS Latitude,
    NULLIF(TRIM(Longitude), '') AS Longitude
  )
FROM `bigdata-515007.uk_road_safety.accident_raw`;
