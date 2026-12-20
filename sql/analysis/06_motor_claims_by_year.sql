-- 1. Policy Analysis on policy year

WITH exposure_summary AS (
    SELECT
        EXTRACT(YEAR FROM period_start) AS policy_year,
        SUM((period_end - period_start + 1) / 365.0) AS total_expo
    FROM core.policies_motor
    GROUP BY EXTRACT(YEAR FROM period_start)
),
claims_summary AS (
    SELECT
        EXTRACT(YEAR FROM c.loss_date) AS accident_year,
        COUNT(c.claim_id) AS total_claims,
        SUM(c.incurred_to_date) AS total_incurred
    FROM core.claims c
    INNER JOIN core.policies_motor p
        ON c.policy_id = p.policy_id
        AND c.loss_date BETWEEN p.period_start AND p.period_end
    GROUP BY EXTRACT(YEAR FROM c.loss_date)
)
SELECT
    c.accident_year,
    c.total_claims,
    e.total_expo,
    c.total_claims / e.total_expo AS claim_frequency,
    c.total_incurred / c.total_claims AS avg_claim_severity,
    c.total_incurred / e.total_expo AS pure_premium
FROM claims_summary c
INNER JOIN exposure_summary e
    ON c.accident_year = e.policy_year
ORDER BY c.accident_year;


-- 2. Check if policy starts and ends in the same year
SELECT
    COUNT(*) AS total_records,
    COUNT(*) FILTER (
        WHERE EXTRACT(YEAR FROM period_start)
           <> EXTRACT(YEAR FROM period_end)
    ) AS cross_year_records
FROM core.policies_motor;

-- 3. Check claims were made between period_start and period_end
WITH claims_policy AS(
	SELECT c.*, p.row_id,
		CASE 
			WHEN p.row_id IS NOT NULL THEN 'In Policy Period'
			ELSE 'Out of Policy Period'
		END AS matching_ind
	FROM core.claims AS c
	LEFT JOIN core.policies_motor AS p
	ON c.policy_id = p.policy_id AND c.loss_date BETWEEN p.period_start AND p.period_end
	WHERE c.line = 'motor'
)

SELECT matching_ind, COUNT(*) AS cnt
FROM claims_policy
GROUP BY matching_ind


-- 4. Check Duplicate claim_id
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT claim_id) AS unique_claims,
    COUNT(*) - COUNT(DISTINCT claim_id) AS duplicate_rows
FROM core.claims;


-- 5. Check incurred_to_date Zeros & NonZeros, Min Max
SELECT
    COUNT(*) AS total_claims,
    COUNT(*) FILTER (WHERE incurred_to_date = 0) AS zero_incurred,
    COUNT(*) FILTER (WHERE incurred_to_date < 0) AS negative_incurred,
    MIN(incurred_to_date) AS min_incurred,
    MAX(incurred_to_date) AS max_incurred
FROM core.claims
WHERE line = 'motor';