WITH kategori_jalan AS (
  SELECT
    'Road Type' AS aspek,
    Road_Type AS kategori,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) AS jumlah_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    Road_Type

  UNION ALL

  SELECT
    'Speed Limit' AS aspek,
    Speed_limit AS kategori,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) AS jumlah_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    Speed_limit
)
SELECT
  aspek,
  kategori,
  total_kecelakaan,
  jumlah_ksi,
  ROUND(
    jumlah_ksi * 100.0 / total_kecelakaan,
    2
  ) AS persentase_ksi
FROM
  kategori_jalan
ORDER BY
  aspek,
  persentase_ksi DESC;
