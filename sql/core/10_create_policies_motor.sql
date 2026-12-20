
-- Create the motor policy-period table

CREATE TABLE core.policies_motor (
    row_id TEXT PRIMARY KEY,
    policy_id TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    address_id TEXT NOT NULL,
    period_start DATE,
    period_end DATE,
    exposure DOUBLE PRECISION,
    driver_age BIGINT,
    years_licensed BIGINT,
    ncb_years BIGINT,
    vehicle_value_group BIGINT,
    vehicle_age DOUBLE PRECISION,
    make_model TEXT,
    engine_size_cc DOUBLE PRECISION,
    body_type TEXT,
    transmission TEXT,
    seats BIGINT,
    vehicle_colour TEXT,
    fuel_type TEXT,
    driver_assist BOOLEAN,
    cover_type TEXT,
    annual_mileage DOUBLE PRECISION,
    overnight_parking TEXT,
    vehicle_use TEXT,
    named_young_driver BOOLEAN,
    telematics_opt_in BOOLEAN,
    telematics_score DOUBLE PRECISION,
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

    CONSTRAINT fk_motor_policy
        FOREIGN KEY (policy_id)
        REFERENCES core.policies(policy_id),

    CONSTRAINT fk_motor_customer
        FOREIGN KEY (customer_id)
        REFERENCES core.customers(customer_id),

    CONSTRAINT fk_motor_address
        FOREIGN KEY (address_id)
        REFERENCES core.addresses(address_id)
);
