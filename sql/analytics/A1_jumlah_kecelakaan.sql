SELECT
  tahun_kecelakaan,
  COUNT(*) AS jumlah_kecelakaan
FROM
  `bigdata-515007.uk_road_safety.accident_analytics_final`
GROUP BY
  tahun_kecelakaan
ORDER BY
  tahun_kecelakaan;
