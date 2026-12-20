-- 1. Policy Analysis By NCB_years

WITH exposure_summary AS (
	
	SELECT ncb_years, count(*) AS total_policies, SUM(calc_expo) AS total_exposure,
		   SUM(net_premium) AS total_net_premium
	FROM analysis.v_motor
	GROUP BY ncb_years
),

	claims_summary AS (

	SELECT ncb_years, COUNT(claim_id) AS total_claims,
		SUM(incurred_to_date) AS total_incurred
	FROM analysis.v_motor_policy_claim
	GROUP BY ncb_years
	)

SELECT e.*, c.total_claims, c.total_incurred,
	   100 * c.total_claims / e.total_exposure AS freq,
	   c.total_incurred / c.total_claims AS avg_claim_sev,
	   c.total_incurred / e.total_exposure AS pure_premium,
	   c.total_incurred / e.total_net_premium AS loss_ratio
FROM exposure_summary AS e
LEFT JOIN claims_summary AS c
ON e.ncb_years = c.ncb_years
ORDER BY e.ncb_years;


-- 2. policy analysis by ncb_years and experience_band

SELECT
    ncb_years,
    experience_band,
    COUNT(*) AS total_policies,
    SUM(calc_expo) AS total_exposure,
    SUM(claim_count) AS total_claims,
    SUM(total_incurred) AS total_incurred,

    100.0 * SUM(claim_count)
        / NULLIF(SUM(calc_expo), 0) AS frequency,

    SUM(total_incurred)
        / NULLIF(SUM(claim_count), 0) AS avg_severity,

    SUM(total_incurred)
        / NULLIF(SUM(calc_expo), 0) AS pure_premium

FROM analysis.v_motor_policy_experience
GROUP BY ncb_years, experience_band
ORDER BY ncb_years, experience_band;

-- 3. Analysis: Extreme Severity & Pure Premium
SELECT
    e.ncb_years,
    e.experience_band,
    pc.claim_id,
    pc.loss_date,
    pc.incurred_to_date
FROM analysis.v_motor_policy_claim AS pc
INNER JOIN analysis.v_motor_policy_experience AS e
    ON pc.row_id = e.row_id
WHERE e.ncb_years = 4
  AND e.experience_band = '04. 11-20'
ORDER BY pc.incurred_to_date DESC
LIMIT 10;

SELECT * from core.claims where claim_id = 'CL30973963'