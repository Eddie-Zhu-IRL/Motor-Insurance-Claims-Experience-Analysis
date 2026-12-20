-- 1. Policy Analysis by Driver_Age

WITH exposure_summary AS (

	SELECT driver_age, 
		   SUM((period_end - period_start + 1)/365.00) AS total_exposure
	FROM policies_motor
	GROUP BY driver_age
	ORDER BY driver_age
	
	),

	claims_summary AS (

	SELECT p.driver_age, 
		   COUNT(c.claim_id) AS total_claims
	FROM policies_motor AS p
	INNER JOIN claims AS c
	ON p.policy_id = c.policy_id AND c.loss_date BETWEEN p.period_start AND p.period_end
	GROUP BY p.driver_age
	ORDER BY p.driver_age
	),

	age_experience AS (
	SELECT c.*, e.total_exposure
	FROM claims_summary AS c
	LEFT JOIN exposure_summary AS e
	ON c.driver_age = e.driver_age
	)

SELECT * FROM age_experience


-- 2. Policy Analysis By Driver_Age_Band
WITH exposure_summary AS (
	SELECT age_band, SUM(calc_expo) AS total_exposure
	FROM analysis.v_motor
	GROUP BY age_band
	ORDER BY age_band
),
	 claims_summary AS (
	SELECT age_band, 
		   COUNT(claim_id) AS total_claims,
		   SUM(incurred_to_date) AS total_incurred
	FROM analysis.v_motor_policy_claim
	GROUP BY age_band
	 )
SELECT e.*, 
	   c.total_claims, 
	   c.total_incurred,
	   (c.total_claims / e.total_exposure * 100) AS claim_frequency,
	   c.total_incurred / c.total_claims AS avg_claim_severity,
	   c.total_incurred / e.total_exposure AS pure_premium
FROM exposure_summary AS e
LEFT JOIN claims_summary AS c
ON e.age_band = c.age_band

