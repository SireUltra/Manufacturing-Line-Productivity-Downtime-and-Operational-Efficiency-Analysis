SELECT a.*,
		b.*
FROM manufacturing.line_downtime_long a
Join downtime_factors b
on a.downtime_factor = b.factor