
-- 1. Compare source and destination row counts

SELECT
    (SELECT COUNT(*) FROM public.policies_buildings) AS source_count,
    (SELECT COUNT(*) FROM core.policies_buildings) AS core_count;


-- 2. Check row_id uniqueness and missing values

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT row_id) AS unique_row_ids,
    COUNT(*) FILTER (
        WHERE row_id IS NULL
    ) AS missing_row_ids
FROM core.policies_buildings;


-- 3. Check policy foreign keys

SELECT COUNT(*) AS unmatched_policies
FROM core.policies_buildings b
LEFT JOIN core.policies p
    ON b.policy_id = p.policy_id
WHERE p.policy_id IS NULL;


-- 4. Check customer foreign keys

SELECT COUNT(*) AS unmatched_customers
FROM core.policies_buildings b
LEFT JOIN core.customers c
    ON b.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- 5. Check address foreign keys

SELECT COUNT(*) AS unmatched_addresses
FROM core.policies_buildings b
LEFT JOIN core.addresses a
    ON b.address_id = a.address_id
WHERE a.address_id IS NULL;


-- 6. Check customer consistency with parent policy

SELECT COUNT(*) AS inconsistent_policy_customers
FROM core.policies_buildings b
JOIN core.policies p
    ON b.policy_id = p.policy_id
WHERE b.customer_id <> p.customer_id;
