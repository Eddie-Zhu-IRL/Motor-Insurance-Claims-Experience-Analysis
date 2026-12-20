-- Policy Analysis on Vehicle_Age & Vehicle_Value_Group

SELECT
    vehicle_age,
    COUNT(*) AS policy_records,
    AVG(net_premium) AS avg_net_premium,
    AVG(calc_expo) AS avg_exposure
FROM analysis.v_motor
GROUP BY vehicle_age
ORDER BY vehicle_age;

SELECT
    vehicle_age,
    COUNT(*) AS policy_records,
    SUM(net_premium) / SUM(calc_expo) AS net_premium_per_exposure,
    AVG(calc_expo) AS avg_exposure
FROM analysis.v_motor
WHERE vehicle_age IS NOT NULL
GROUP BY vehicle_age
ORDER BY vehicle_age;

SELECT
    vehicle_value_group,
    COUNT(*) AS policy_records,
    SUM(net_premium) / SUM(calc_expo) AS net_premium_per_exposure,
    AVG(calc_expo) AS avg_exposure
FROM analysis.v_motor
WHERE vehicle_value_group IS NOT NULL
GROUP BY vehicle_value_group
ORDER BY vehicle_value_group;


-- Summary of Expo, Freq, Sev, Pure Premiums

WITH exposure_summary AS (
    SELECT
        vehicle_value_group,
        SUM((period_end - period_start + 1) / 365.0) AS total_expo
    FROM policies_motor
    GROUP BY vehicle_value_group
),
	
claims_summary AS (
    SELECT
        p.vehicle_value_group,
        COUNT(c.claim_id) AS total_claims,
        SUM(c.incurred_to_date) AS total_incurred
    FROM claims c
    INNER JOIN policies_motor p
        ON c.policy_id = p.policy_id
        AND c.loss_date BETWEEN p.period_start AND p.period_end
    GROUP BY p.vehicle_value_group
)

SELECT
    e.vehicle_value_group,
    COALESCE(c.total_claims, 0) AS total_claims,
    e.total_expo,
    c.total_claims / e.total_expo AS claim_frequency,
    c.total_incurred / NULLIF(c.total_claims, 0) AS avg_claim_severity,
    c.total_incurred / e.total_expo AS pure_premium
FROM exposure_summary e
LEFT JOIN claims_summary c
    ON e.vehicle_value_group = c.vehicle_value_group
ORDER BY e.vehicle_value_group;

-- Outputs with Vehicle_Value_Group = 12
SELECT
    c.claim_id,
    c.policy_id,
    c.loss_date,
    c.incurred_to_date
FROM claims c
INNER JOIN policies_motor p
    ON c.policy_id = p.policy_id
    AND c.loss_date BETWEEN p.period_start AND p.period_end
WHERE p.vehicle_value_group = 12
ORDER BY c.incurred_to_date DESC
LIMIT 10;

-- Claim_id CL30973963 has the largest incurred_to_date loss
SELECT
    COUNT(*) AS total_claims,
    SUM(incurred_to_date) AS total_incurred,
    AVG(incurred_to_date) AS avg_severity
FROM claims c
INNER JOIN policies_motor p
    ON c.policy_id = p.policy_id
    AND c.loss_date BETWEEN p.period_start AND p.period_end
WHERE p.vehicle_value_group = 12
  AND c.claim_id <> 'CL30973963';