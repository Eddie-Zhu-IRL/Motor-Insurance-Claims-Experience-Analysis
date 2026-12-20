-- 1. create view for policies_motor with new columns

DROP VIEW analysis.v_motor;

CREATE OR REPLACE VIEW analysis.v_motor AS
SELECT *,
	(period_end - period_start + 1) / 365.00 AS calc_expo,
	written_premium * (1 - discount_applied) AS net_premium,
	
    CASE
        WHEN years_licensed BETWEEN 0 AND 2 THEN '01. 0-2'
        WHEN years_licensed BETWEEN 3 AND 5 THEN '02. 3-5'
        WHEN years_licensed BETWEEN 6 AND 10 THEN '03. 6-10'
        WHEN years_licensed BETWEEN 11 AND 20 THEN '04. 11-20'
        WHEN years_licensed BETWEEN 21 AND 30 THEN '05. 21-30'
        WHEN years_licensed BETWEEN 31 AND 40 THEN '06. 31-40'
        WHEN years_licensed BETWEEN 41 AND 50 THEN '07. 41-50'
        WHEN years_licensed BETWEEN 51 AND 60 THEN '08. 51-60'
        WHEN years_licensed >= 61 THEN '09. 61+'
		ELSE 'Unkown'
    END AS experience_band,

    CASE
        WHEN driver_age BETWEEN 17 AND 24 THEN '01. 17-24'
        WHEN driver_age BETWEEN 25 AND 34 THEN '02. 25-34'
        WHEN driver_age BETWEEN 35 AND 44 THEN '03. 35-44'
        WHEN driver_age BETWEEN 45 AND 54 THEN '04. 45-54'
        WHEN driver_age BETWEEN 55 AND 64 THEN '05. 55-64'
        WHEN driver_age >= 65 THEN '06. 65+'
		ELSE 'Unkown'
    END AS age_band,

	CASE
		WHEN annual_mileage IS NULL THEN 'Missing'
		WHEN annual_mileage = 0 THEN '0 miles'
		WHEN annual_mileage <= 5000 THEN '01. 1-5,000'
		WHEN annual_mileage <= 10000 THEN '02. 5,001-10,000'
		WHEN annual_mileage <= 15000 THEN '03. 10,001-15,000'
		WHEN annual_mileage <= 20000 THEN '04. 15,001-20,000'
		WHEN annual_mileage <= 25000 THEN '05. 20,001-25,000'
		ELSE '06. Above 25,000'
	END AS mileage_band,

	CASE
	    WHEN vehicle_age IS NULL THEN '07. Missing'
	    WHEN vehicle_age BETWEEN 0 AND 2 THEN '00. 0-2 years'
	    WHEN vehicle_age BETWEEN 3 AND 5 THEN '01. 3-5 years'
	    WHEN vehicle_age BETWEEN 6 AND 10 THEN '02. 6-10 years'
	    WHEN vehicle_age BETWEEN 11 AND 15 THEN '03. 11-15 years'
	    WHEN vehicle_age BETWEEN 16 AND 20 THEN '04. 16-20 years'
	    WHEN vehicle_age BETWEEN 21 AND 25 THEN '05. 21-25 years'
	    ELSE '06. Above 25 years'
	END AS vehicle_age_band	
	
FROM policies_motor;

SELECT row_id, policy_id, period_start, period_end, exposure as original_expo, 
		discount_applied, written_premium, calc_expo, net_premium, experience_band, age_band
FROM analysis.v_motor
LIMIT 10;


-- 2. create policy & claim table for Individual claim analysis
DROP VIEW analysis.v_motor_policy_claim;

CREATE OR REPLACE VIEW analysis.v_motor_policy_claim AS

SELECT 
    -- Policy information
    m.row_id,
    m.policy_id,
    m.period_start,
    m.period_end,
    m.driver_age,
    m.years_licensed,
	m.ncb_years,
    m.age_band,
    m.experience_band,
	m.mileage_band,
	m.vehicle_age_band,
    m.calc_expo,
    m.net_premium,

    -- Claim information
    c.claim_id,
    c.loss_date,
	c.peril,
	c.status,
    c.incurred_to_date
	
FROM analysis.v_motor as m
INNER JOIN core.claims AS c
ON m.policy_id = c.policy_id AND c.loss_date BETWEEN m.period_start AND m.period_end;

-- total matching records 
SELECT count(*)
FROM analysis.v_motor_policy_claim;


SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT claim_id) AS distinct_claims
FROM analysis.v_motor_policy_claim;


-- 3. Create policy record - Pricing and claims experience
DROP VIEW analysis.v_motor_policy_experience;

CREATE OR REPLACE VIEW analysis.v_motor_policy_experience AS

WITH claims_by_policy AS (
	
	SELECT m.row_id, 
		   COUNT(c.claim_id) AS claim_count,
		   SUM(c.incurred_to_date) AS total_incurred
	
	FROM analysis.v_motor AS m
	INNER JOIN core.claims AS c
	ON m.policy_id = c.policy_id AND (c.loss_date BETWEEN m.period_start AND m.period_end)
	GROUP BY m.row_id
)

SELECT m.*, COALESCE(c.claim_count, 0) AS claim_count, COALESCE(c.total_incurred, 0) AS total_incurred
FROM analysis.v_motor AS m
LEFT JOIN claims_by_policy AS c
ON m.row_id = c.row_id;

-- Validation of resulted tables
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS distinct_policy_records,
    SUM(claim_count) AS total_claims,
    SUM(total_incurred) AS total_incurred,
    COUNT(*) FILTER (WHERE claim_count = 0) AS policies_without_claims
FROM analysis.v_motor_policy_experience;