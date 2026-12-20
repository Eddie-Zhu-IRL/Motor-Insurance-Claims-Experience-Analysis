-- 1. create view for policies_buildings with new columns

CREATE OR REPLACE VIEW analysis.v_buildings AS
SELECT *,
	(period_end - period_start + 1) / 365.00 AS calc_expo,
	written_premium * (1 - discount_applied) AS net_premium
FROM policies_buildings;

SELECT row_id, policy_id, period_start, period_end, exposure as original_expo, discount_applied, written_premium, calc_expo, net_premium
FROM analysis.v_buildings
LIMIT 10;


