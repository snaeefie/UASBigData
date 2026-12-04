WITH kondisi AS (
  SELECT
    'Light Conditions' AS aspek,
    Light_Conditions AS kategori,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) AS jumlah_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    Light_Conditions

  UNION ALL

  SELECT
    'Weather Conditions' AS aspek,
    Weather_Conditions AS kategori,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) AS jumlah_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    Weather_Conditions

  UNION ALL

  SELECT
    'Road Surface Conditions' AS aspek,
    Road_Surface_Conditions AS kategori,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) AS jumlah_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    Road_Surface_Conditions
),
rata_rata AS (
  SELECT
    COUNTIF(Accident_Severity IN ('Fatal', 'Serious')) * 100.0 / COUNT(*) AS rata_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
)
SELECT
  aspek,
  kategori,
  total_kecelakaan,
  jumlah_ksi,
  ROUND(
    jumlah_ksi * 100.0 / total_kecelakaan,
    2
  ) AS persentase_ksi,
  ROUND(
    (jumlah_ksi * 100.0 / total_kecelakaan) - rata_ksi,
    2
  ) AS selisih_rata_rata
FROM
  kondisi
CROSS JOIN
  rata_rata
ORDER BY
  aspek,
  persentase_ksi DESC;
