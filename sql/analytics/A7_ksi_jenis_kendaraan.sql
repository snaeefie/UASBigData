SELECT
  v.Vehicle_Type,
  COUNT(*) AS jumlah_keterlibatan,
  COUNTIF(
    a.Accident_Severity IN ('Fatal', 'Serious')
  ) AS jumlah_keterlibatan_ksi,
  ROUND(
    COUNTIF(
      a.Accident_Severity IN ('Fatal', 'Serious')
    ) * 100.0 / COUNT(*),
    2
  ) AS persentase_ksi
FROM
  `bigdata-515007.uk_road_safety.vehicle_raw` AS v
JOIN
  `bigdata-515007.uk_road_safety.accident_analytics_final` AS a
ON
  v.Accident_Index = a.Accident_Index
GROUP BY
  v.Vehicle_Type
ORDER BY
  persentase_ksi DESC;
