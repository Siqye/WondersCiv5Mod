DELETE FROM Belief_ImprovementYieldChanges
WHERE BeliefType = 'BELIEF_STONE_CIRCLES';

DELETE FROM Belief_BuildingClassYieldChanges
WHERE BeliefType = 'BELIEF_STONE_CIRCLES';

DELETE FROM Belief_ResourceYieldChanges
WHERE BeliefType = 'BELIEF_STONE_CIRCLES';

INSERT INTO Belief_ImprovementYieldChanges
(BeliefType, ImprovementType, YieldType, Yield)
VALUES
('BELIEF_STONE_CIRCLES', 'IMPROVEMENT_QUARRY', 'YIELD_FAITH', 2);

INSERT INTO Belief_BuildingClassYieldChanges
(BeliefType, BuildingClassType, YieldType, YieldChange)
VALUES
('BELIEF_STONE_CIRCLES', 'BUILDINGCLASS_STONE_WORKS', 'YIELD_GOLD', 1);

INSERT INTO Belief_ResourceYieldChanges
(BeliefType, ResourceType, YieldType, Yield)
VALUES
('BELIEF_STONE_CIRCLES', 'RESOURCE_STONE', 'YIELD_GOLD', 1);