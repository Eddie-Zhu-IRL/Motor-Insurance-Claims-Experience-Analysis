-- 1. Policy Analysis By Mileage_Band

SELECT mileage_band, 
	   COUNT(*) AS total_policies, 
	   SUM(calc_expo) AS total_exposure,
	   SUM(net_premium) AS total_net_premium
FROM analysis.v_motor
GROUP BY mileage_band

SELECT mileage_band, count(*) AS total_policies, SUM(calc_expo) AS total_exposure,
	   SUM(net_premium) AS total_net_premium
FROM analysis.v_motor_policy_experience
GROUP BY mileage_band

WITH exposure_summary AS (
	
	SELECT mileage_band, 
		   COUNT(*) AS total_policies, 
		   SUM(calc_expo) AS total_exposure,
		   SUM(net_premium) AS total_net_premium
	FROM analysis.v_motor
	GROUP BY mileage_band
),

	claims_summary AS (

	SELECT mileage_band, 
		   COUNT(claim_id) AS total_claims,
		   SUM(incurred_to_date) AS total_incurred
	FROM analysis.v_motor_policy_claim
	GROUP BY mileage_band
	)

SELECT e.*, c.total_claims, c.total_incurred,
	   100 * c.total_claims / e.total_exposure AS freq,
	   c.total_incurred / c.total_claims AS avg_claim_sev,
	   c.total_incurred / e.total_exposure AS pure_premium,
	   c.total_incurred / e.total_net_premium AS loss_ratio
FROM exposure_summary AS e
LEFT JOIN claims_summary AS c
ON e.mileage_band = c.mileage_band



SELECT
    mileage_band,
    COUNT(*) AS total_policies,
    SUM(calc_expo) AS total_exposure,
    SUM(claim_count) AS total_claims,
    SUM(total_incurred) AS total_incurred,
    SUM(net_premium) AS total_net_premium,
    100.0 * SUM(claim_count)
        / NULLIF(SUM(calc_expo), 0) AS frequency,
    SUM(total_incurred)
        / NULLIF(SUM(claim_count), 0) AS avg_severity,
    SUM(total_incurred)
        / NULLIF(SUM(calc_expo), 0) AS pure_premium,
    SUM(total_incurred)
        / NULLIF(SUM(net_premium), 0) AS loss_ratio
FROM analysis.v_motor_policy_experience
GROUP BY mileage_band
ORDER BY mileage_band;