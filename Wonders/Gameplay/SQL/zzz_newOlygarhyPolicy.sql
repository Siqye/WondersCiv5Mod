UPDATE Policy_CapitalYieldChanges
SET Yield = 1
WHERE PolicyType = 'POLICY_OLIGARCHY'
AND YieldType IN ('YIELD_FOOD', 'YIELD_PRODUCTION');

INSERT INTO Policy_CapitalYieldChanges (PolicyType, YieldType, Yield)
SELECT 'POLICY_OLIGARCHY', 'YIELD_FOOD', 1
WHERE NOT EXISTS (

SELECT 1 FROM Policy_CapitalYieldChanges
WHERE PolicyType = 'POLICY_OLIGARCHY' AND YieldType = 'YIELD_FOOD');

INSERT INTO Policy_CapitalYieldChanges (PolicyType, YieldType, Yield)
SELECT 'POLICY_OLIGARCHY', 'YIELD_PRODUCTION', 1
WHERE NOT EXISTS (
    
SELECT 1 FROM Policy_CapitalYieldChanges
WHERE PolicyType = 'POLICY_OLIGARCHY' AND YieldType = 'YIELD_PRODUCTION');