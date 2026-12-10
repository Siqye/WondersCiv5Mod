
UPDATE Belief_ResourceYieldChanges
SET Yield = 1
WHERE BeliefType = 'BELIEF_GOD_OF_THE_SUN'
AND ResourceType = 'RESOURCE_COCOA'
AND YieldType = 'YIELD_FOOD';

INSERT INTO Belief_ResourceYieldChanges
(BeliefType, ResourceType, YieldType, Yield)

SELECT 'BELIEF_GOD_OF_THE_SUN', 'RESOURCE_COCOA', 'YIELD_FOOD', 1
WHERE NOT EXISTS (
SELECT 1 FROM Belief_ResourceYieldChanges
WHERE BeliefType = 'BELIEF_GOD_OF_THE_SUN'
AND ResourceType = 'RESOURCE_COCOA'
AND YieldType = 'YIELD_FOOD');