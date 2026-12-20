
-- Load claims from the public schema

INSERT INTO core.claims (
    claim_id,
    policy_id,
    line,
    peril,
    loss_date,
    report_date,
    status,
    paid_to_date,
    incurred_to_date,
    recoveries,
    repairer_id,
    third_party_id
)
SELECT
    claim_id,
    policy_id,
    line,
    peril,
    loss_date,
    report_date,
    status,
    paid_to_date,
    incurred_to_date,
    recoveries,
    repairer_id,
    third_party_id
FROM public.claims;
