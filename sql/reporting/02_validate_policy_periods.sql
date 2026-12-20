SELECT
    product_line,
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    SUM(exposure) AS total_exposure,
    SUM(written_premium) AS total_written_premium,
	MIN(exposure) AS min_expo,
	MAX(exposure) AS max_expo,
	MIN(written_premium) AS min_written_premium,
	MAX(written_premium) AS max_written_premium,
	MIN(calc_expo) AS min_calc_expo,
	MAX(calc_expo) AS max_calc_expo
FROM reporting.vw_policy_periods
GROUP BY product_line
ORDER BY product_line;
