
-- 1. Compare source and destination row counts

SELECT
    (SELECT COUNT(*) FROM public.claims) AS source_count,
    (SELECT COUNT(*) FROM core.claims) AS core_count;


-- 2. Check claim_id uniqueness and missing values

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT claim_id) AS unique_claim_ids,
    COUNT(*) FILTER (
        WHERE claim_id IS NULL
    ) AS missing_claim_ids
FROM core.claims;


-- 3. Check policy foreign keys

SELECT COUNT(*) AS unmatched_policies
FROM core.claims c
LEFT JOIN core.policies p
    ON c.policy_id = p.policy_id
WHERE p.policy_id IS NULL;


-- 4. Check claim product-line consistency

SELECT
    c.line,
    p.product_line,
    COUNT(*) AS claim_count
FROM core.claims c
JOIN core.policies p
    ON c.policy_id = p.policy_id
WHERE c.line <> p.product_line
GROUP BY c.line, p.product_line;
