
-- Create the contents policy-period table

CREATE TABLE core.policies_contents (
    row_id TEXT PRIMARY KEY,
    policy_id TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    address_id TEXT NOT NULL,
    period_start DATE,
    period_end DATE,
    exposure DOUBLE PRECISION,
    policyholder_age BIGINT,
    sum_insured DOUBLE PRECISION,
    tenure TEXT,
    security_level TEXT,
    high_value_items DOUBLE PRECISION,
    accidental_damage_cover BOOLEAN,
    works_from_home BOOLEAN,
    lodgers BOOLEAN,
    bicycle_cover BOOLEAN,
    voluntary_excess BIGINT,
    compulsory_excess BIGINT,
    channel TEXT,
    payment_method TEXT,
    missed_payments_12m BIGINT,
    new_business BOOLEAN,
    renewal_count BIGINT,
    days_quote_to_inception BIGINT,
    discount_applied DOUBLE PRECISION,
    written_premium DOUBLE PRECISION,
    customer_service_contacts BIGINT,
    renewal_decision TEXT,

    CONSTRAINT fk_contents_policy
        FOREIGN KEY (policy_id)
        REFERENCES core.policies(policy_id),

    CONSTRAINT fk_contents_customer
        FOREIGN KEY (customer_id)
        REFERENCES core.customers(customer_id),

    CONSTRAINT fk_contents_address
        FOREIGN KEY (address_id)
        REFERENCES core.addresses(address_id)
);
