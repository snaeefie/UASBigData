-- A3: Pola kecelakaan berdasarkan jam (Top 20)
SELECT
  Time,
  COUNT(*) AS jumlah
FROM
  `bigdata-515007.uk_road_safety.accident_analytics_final`
GROUP BY
  Time
ORDER BY
  jumlah DESC
LIMIT 20;

-- A3.2: Pola kecelakaan berdasarkan hari dalam seminggu
SELECT
  Day_of_Week,
  COUNT(*) AS jumlah_kecelakaan
FROM
  `bigdata-515007.uk_road_safety.accident_analytics_final`
GROUP BY
  Day_of_Week
ORDER BY
  jumlah_kecelakaan DESC;
