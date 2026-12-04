WITH tahunan AS (
  SELECT
    tahun_kecelakaan,
    COUNT(*) AS total_kecelakaan,
    COUNTIF(
      Accident_Severity IN ('Fatal', 'Serious')
    ) AS jumlah_ksi,
    ROUND(
      COUNTIF(
        Accident_Severity IN ('Fatal', 'Serious')
      ) * 100.0 / COUNT(*),
      2
    ) AS persentase_ksi
  FROM
    `bigdata-515007.uk_road_safety.accident_analytics_final`
  GROUP BY
    tahun_kecelakaan
),
perubahan AS (
  SELECT
    *,
    LAG(persentase_ksi) OVER (
      ORDER BY tahun_kecelakaan
    ) AS ksi_tahun_sebelumnya
  FROM
    tahunan
)
SELECT
  tahun_kecelakaan,
  total_kecelakaan,
  jumlah_ksi,
  persentase_ksi,
  ksi_tahun_sebelumnya,
  ROUND(
    persentase_ksi - ksi_tahun_sebelumnya,
    2
  ) AS perubahan_persentase,
  ROUND(
    AVG(persentase_ksi) OVER (
      ORDER BY tahun_kecelakaan
      ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ),
    2
  ) AS rata_rata_bergerak_3_tahun
FROM
  perubahan
ORDER BY
  tahun_kecelakaan;
