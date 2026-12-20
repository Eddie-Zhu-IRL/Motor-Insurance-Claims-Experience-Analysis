-- create a view with unioning all lines of products and their common columns
DROP VIEW reporting.vw_policy_periods;
CREATE OR REPLACE VIEW reporting.vw_policy_periods AS

SELECT
    pm.row_id,
    pm.policy_id,
    p.customer_id,
    pm.address_id,
    p.product_line,
    pm.period_start,
    pm.period_end,
    pm.exposure,
	(pm.period_end - pm.period_start + 1) / 365.00 AS calc_expo,
    pm.written_premium,
    pm.voluntary_excess,
    pm.compulsory_excess,
    pm.channel,
    pm.payment_method,
    pm.new_business,
    pm.renewal_count,
    pm.discount_applied,
    pm.renewal_decision,
	((1 - pm.discount_applied) * pm.written_premium) AS net_written_premium
FROM core.policies_motor pm
JOIN core.policies p
    ON pm.policy_id = p.policy_id

UNION ALL

SELECT
    pb.row_id,
    pb.policy_id,
    p.customer_id,
    pb.address_id,
    p.product_line,
    pb.period_start,
    pb.period_end,
    pb.exposure,
	(pb.period_end - pb.period_start + 1) / 365.00 AS calc_expo,
    pb.written_premium,
    pb.voluntary_excess,
    pb.compulsory_excess,
    pb.channel,
    pb.payment_method,
    pb.new_business,
    pb.renewal_count,
    pb.discount_applied,
    pb.renewal_decision,
	((1 - pb.discount_applied) * pb.written_premium) AS net_written_premium
FROM core.policies_buildings pb
JOIN core.policies p
    ON pb.policy_id = p.policy_id

UNION ALL

SELECT
    pc.row_id,
    pc.policy_id,
    p.customer_id,
    pc.address_id,
    p.product_line,
    pc.period_start,
    pc.period_end,
    pc.exposure,
	(pc.period_end - pc.period_start + 1) / 365.00 AS calc_expo,
    pc.written_premium,
    pc.voluntary_excess,
    pc.compulsory_excess,
    pc.channel,
    pc.payment_method,
    pc.new_business,
    pc.renewal_count,
    pc.discount_applied,
    pc.renewal_decision,
	((1 - pc.discount_applied) * pc.written_premium) AS net_written_premium
FROM core.policies_contents pc
JOIN core.policies p
    ON pc.policy_id = p.policy_id;