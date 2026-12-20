
-- Create the claims table

CREATE TABLE core.claims (
    claim_id TEXT PRIMARY KEY,
    policy_id TEXT NOT NULL,
    line TEXT,
    peril TEXT,
    loss_date DATE,
    report_date DATE,
    status TEXT,
    paid_to_date DOUBLE PRECISION,
    incurred_to_date DOUBLE PRECISION,
    recoveries DOUBLE PRECISION,
    repairer_id TEXT,
    third_party_id TEXT,

    CONSTRAINT fk_claims_policy
        FOREIGN KEY (policy_id)
        REFERENCES core.policies(policy_id)
);
