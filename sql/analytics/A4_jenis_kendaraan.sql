-- Proporsi keterlibatan semua jenis kendaraan
SELECT
  Vehicle_Type,
  COUNT(*) AS jumlah_keterlibatan,
  ROUND(
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER(),
    2
  ) AS persentase
FROM
  `bigdata-515007.uk_road_safety.vehicle_raw`
GROUP BY
  Vehicle_Type
ORDER BY
  jumlah_keterlibatan DESC;

-- Pengecekan khusus kode Vehicle_Type 106, 108, 109
SELECT
  Vehicle_Type,
  COUNT(*) AS jumlah
FROM
  `bigdata-515007.uk_road_safety.vehicle_raw`
WHERE
  Vehicle_Type IN ('109', '106', '108')
GROUP BY
  Vehicle_Type
ORDER BY
  Vehicle_Type;
