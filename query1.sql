with d as(
SELECT a.*,
		timestampdiff(minute, a.start_time, a.end_time) production_time,
        b.flavor,
		b.size,
		b.min_batch_time
FROM manufacturing.line_productivity a
Join products b
on a.product = b.product),
e as(
Select *,
		production_time - min_batch_time as excess_production_time,
        (min_batch_time/production_time)*100 production_efficiency
From d)
SELECT e.*,
		f.downtime_factor,
        f.downtime_minutes,
        f.factor,
        f.description,
        f.operator_error
From e
Join (Select a.*,
		b.*
FROM manufacturing.line_downtime_long a
Join downtime_factors b
on a.downtime_factor = b.factor) f
on e.batch = f.batch