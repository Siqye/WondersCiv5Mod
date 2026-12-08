-- smiles
INSERT INTO Belief_BuildingClassHappiness 

(BeliefType, BuildingClassType, Happiness)

VALUES 

('BELIEF_GOD_KING', 'BUILDINGCLASS_PALACE', 2);

UPDATE Belief_BuildingClassYieldChanges
-- food
SET YieldChange = 2

WHERE BeliefType = 'BELIEF_GOD_KING'

AND BuildingClassType = 'BUILDINGCLASS_PALACE'

AND YieldType = 'YIELD_FOOD';

INSERT INTO Belief_BuildingClassYieldChanges

(BeliefType, BuildingClassType, YieldType, YieldChange)

SELECT 

'BELIEF_GOD_KING', 'BUILDINGCLASS_PALACE', 'YIELD_FOOD', 2

WHERE NOT EXISTS (
SELECT 1 FROM Belief_BuildingClassYieldChanges
WHERE BeliefType = 'BELIEF_GOD_KING'
AND BuildingClassType = 'BUILDINGCLASS_PALACE'
AND YieldType = 'YIELD_FOOD'
);