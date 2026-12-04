-- Cek struktur kolom tabel accident_analytics_final
SELECT
  column_name,
  data_type
FROM
  `bigdata-515007.uk_road_safety.INFORMATION_SCHEMA.COLUMNS`
WHERE
  table_name = 'accident_analytics_final'
ORDER BY
  ordinal_position;

-- Persentase tingkat keparahan kecelakaan per tahun
SELECT
  tahun_kecelakaan,
  Accident_Severity,
  COUNT(*) AS jumlah_kecelakaan,
  ROUND(
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY tahun_kecelakaan),
    2
  ) AS persentase
FROM
  `bigdata-515007.uk_road_safety.accident_analytics_final`
GROUP BY
  tahun_kecelakaan,
  Accident_Severity
ORDER BY
  tahun_kecelakaan,
  Accident_Severity;
