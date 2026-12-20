
-- Create the common policy parent table

CREATE TABLE core.policies (
    policy_id TEXT NOT NULL,
    customer_id TEXT NOT NULL,
    product_line TEXT NOT NULL,

	CONSTRAINT pk_policy_cust
		PRIMARY KEY (policy_id),

    CONSTRAINT fk_policies_customer
        FOREIGN KEY (customer_id)
        REFERENCES core.customers(customer_id),

    CONSTRAINT chk_product_line
        CHECK (product_line IN ('motor', 'buildings', 'contents'))
);

-- test policies_motor
WITH test as (SELECT DISTINCT policy_id, customer_id FROM public.policies_motor)

SELECT policy_id, COUNT(customer_id) 
FROM test 
GROUP BY policy_id 
HAVING COUNT(customer_id)>1;

WITH test as (SELECT DISTINCT policy_id, customer_id FROM public.policies_buildings)

SELECT policy_id, COUNT(customer_id) 
FROM test 
GROUP BY policy_id 
HAVING COUNT(customer_id)>1;

WITH test as (SELECT DISTINCT policy_id, customer_id FROM public.policies_contents)

SELECT policy_id, COUNT(customer_id) 
FROM test 
GROUP BY policy_id 
HAVING COUNT(customer_id)>1;