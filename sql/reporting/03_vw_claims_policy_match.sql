
CREATE OR REPLACE VIEW reporting.vw_claims_policy_match AS

SELECT
    -- Claim information
    c.claim_id,
    c.policy_id,
    c.line AS claim_line,
    c.peril,
    c.loss_date,
    c.report_date,
    c.status,
    c.paid_to_date,
    c.incurred_to_date,
    c.recoveries,
    c.repairer_id,
    c.third_party_id,

    -- Matched policy information
    pp.customer_id,
    pp.product_line,

    -- Matched policy-period information
    pp.row_id AS policy_period_row_id,
    pp.address_id,
    pp.period_start,
    pp.period_end,
    pp.exposure,
    pp.written_premium,

    -- Matching status
    CASE
        WHEN pp.row_id IS NOT NULL THEN 'Matched'
        ELSE 'No matching period'
    END AS match_status

FROM core.claims c

LEFT JOIN reporting.vw_policy_periods pp
    ON c.policy_id = pp.policy_id
    AND c.loss_date BETWEEN pp.period_start AND pp.period_end;