SELECT
    (SELECT COUNT(*) FROM core.claims) AS source_claims,
    COUNT(*) AS view_claims,
    COUNT(DISTINCT claim_id) AS unique_claims
FROM reporting.vw_claims_policy_match;

SELECT
    match_status,
    COUNT(*) AS total_claims
FROM reporting.vw_claims_policy_match
GROUP BY match_status
ORDER BY match_status;

SELECT *
FROM reporting.vw_claims_policy_match
WHERE match_status = 'No matching period';