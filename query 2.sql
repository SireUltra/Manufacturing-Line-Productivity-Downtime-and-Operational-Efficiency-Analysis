UPDATE manufacturing.line_productivity
SET end_time = '2024-09-04 01:05:00'
WHERE `Batch` = 422148;

with d as(
SELECT a.*,
		timestampdiff(minute, a.start_time, a.end_time) production_time,
        b.flavor,
		b.size,
		b.min_batch_time
FROM manufacturing.line_productivity a
Join products b
on a.product = b.product)
Select *,
		production_time - min_batch_time as excess_production_time,
        (min_batch_time/production_time)*100 production_efficiency
From d