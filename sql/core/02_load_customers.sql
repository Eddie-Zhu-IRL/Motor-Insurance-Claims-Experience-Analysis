
INSERT INTO core.customers (
    customer_id,
    surname,
    date_of_birth,
    occupation,
    marital_status,
    household_size,
    credit_band,
    prior_claims_5y,
    licence_points,
    years_at_address,
    customer_since_year,
    email_domain,
    marketing_consent,
    document_preference,
    previous_insurer,
    campaign_code,
    branch_id,
    marketing_segment
)
SELECT
    customer_id,
    surname,
    date_of_birth,
    occupation,
    marital_status,
    household_size,
    credit_band,
    prior_claims_5y,
    licence_points,
    years_at_address,
    customer_since_year,
    email_domain,
    marketing_consent,
    document_preference,
    previous_insurer,
    campaign_code,
    branch_id,
    marketing_segment
FROM public.customers;


