INSERT INTO Belief_ResourceYieldChanges (BeliefType, ResourceType, YieldType, Yield)
SELECT 'BELIEF_OPEN_SKY', 'RESOURCE_HORSE', 'YIELD_FAITH', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Belief_ResourceYieldChanges
    WHERE BeliefType = 'BELIEF_OPEN_SKY'
      AND ResourceType = 'RESOURCE_HORSE'
      AND YieldType = 'YIELD_FAITH'
);
