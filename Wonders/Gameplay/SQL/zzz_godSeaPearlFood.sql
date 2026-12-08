INSERT INTO Belief_ResourceYieldChanges (BeliefType, ResourceType, YieldType, Yield)
SELECT 'BELIEF_GOD_SEA', 'RESOURCE_PEARLS', 'YIELD_FOOD', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Belief_ResourceYieldChanges
    WHERE BeliefType = 'BELIEF_GOD_SEA'
      AND ResourceType = 'RESOURCE_PEARLS'
      AND YieldType = 'YIELD_FOOD'
);
