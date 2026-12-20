
-- Insert motor policies
INSERT INTO core.policies (
    policy_id,
    customer_id,
    product_line
)
SELECT DISTINCT
    policy_id,
    LPAD(customer_id, 8 , '0') AS customer_id,
    'motor'
FROM public.policies_motor;


-- Insert buildings policies
INSERT INTO core.policies (
    policy_id,
    customer_id,
    product_line
)
SELECT DISTINCT
    policy_id,
    customer_id,
    'buildings'
FROM public.policies_buildings;


-- Insert contents policies
INSERT INTO core.policies (
    policy_id,
    customer_id,
    product_line
)
SELECT DISTINCT
    policy_id,
    customer_id,
    'contents'
FROM public.policies_contents;
