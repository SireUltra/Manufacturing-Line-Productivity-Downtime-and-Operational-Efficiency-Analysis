CREATE TABLE manufacturing.line_downtime_long AS
SELECT `Batch`, 1 AS downtime_factor, `1` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `1` IS NOT NULL AND `1` <> 0

UNION ALL
SELECT `Batch`, 2 AS downtime_factor, `2` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `2` IS NOT NULL AND `2` <> 0

UNION ALL
SELECT `Batch`, 3 AS downtime_factor, `3` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `3` IS NOT NULL AND `3` <> 0

UNION ALL
SELECT `Batch`, 4 AS downtime_factor, `4` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `4` IS NOT NULL AND `4` <> 0

UNION ALL
SELECT `Batch`, 5 AS downtime_factor, `5` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `5` IS NOT NULL AND `5` <> 0

UNION ALL
SELECT `Batch`, 6 AS downtime_factor, `6` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `6` IS NOT NULL AND `6` <> 0

UNION ALL
SELECT `Batch`, 7 AS downtime_factor, `7` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `7` IS NOT NULL AND `7` <> 0

UNION ALL
SELECT `Batch`, 8 AS downtime_factor, `8` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `8` IS NOT NULL AND `8` <> 0

UNION ALL
SELECT `Batch`, 9 AS downtime_factor, `9` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `9` IS NOT NULL AND `9` <> 0

UNION ALL
SELECT `Batch`, 10 AS downtime_factor, `10` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `10` IS NOT NULL AND `10` <> 0

UNION ALL
SELECT `Batch`, 11 AS downtime_factor, `11` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `11` IS NOT NULL AND `11` <> 0

UNION ALL
SELECT `Batch`, 12 AS downtime_factor, `12` AS downtime_minutes
FROM manufacturing.line_downtime
WHERE `12` IS NOT NULL AND `12` <> 0;