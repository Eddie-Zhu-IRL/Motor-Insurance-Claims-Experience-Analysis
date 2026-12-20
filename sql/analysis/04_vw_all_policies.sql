-- 1. summary by Line of Product: buildings, contents, and motor

SELECT 
	product_line,
	COUNT(*) AS total_records,
	COUNT(DISTINCT policy_id) AS total_policies,
	SUM(calc_expo) AS total_exposure,
	SUM(written_premium) AS total_written_premium,
	SUM(net_written_premium) AS total_net_written_premium
FROM reporting.vw_policy_periods
GROUP BY product_line
ORDER BY product_line


-- 2. Quality check: 1 policy may have multiple claims

WITH policy_records AS (
	SELECT product_line, policy_id, COUNT(*) AS num_of_records
	FROM reporting.vw_policy_periods
	GROUP BY product_line, policy_id
)
SELECT product_line, num_of_records, COUNT(*) AS num_of_policies
FROM policy_records
GROUP BY product_line, num_of_records
ORDER BY product_line, num_of_records

-- 3. Quick check: policy has 5 records

SELECT *
FROM reporting.vw_policy_periods
WHERE policy_id in (SELECT policy_id 
					FROM reporting.vw_policy_periods
					WHERE product_line = 'motor'
					GROUP BY policy_id 
					HAVING COUNT(*) = 5
					LIMIT 1)
ORDER BY period_start ASC, period_end