
UPDATE Beliefs
SET 
HappinessPerCity = 1,
MinPopulation = 4
WHERE Type = 'BELIEF_GODDESS_OF_LOVE';

DELETE FROM Belief_BuildingClassYieldChanges
WHERE BeliefType = 'BELIEF_GODDESS_OF_LOVE';

DELETE FROM Belief_BuildingClassHappiness
WHERE BeliefType = 'BELIEF_GODDESS_OF_LOVE';

INSERT INTO Belief_BuildingClassYieldChanges
(BeliefType, BuildingClassType, YieldType, YieldChange)
VALUES
('BELIEF_GODDESS_OF_LOVE', 'BUILDINGCLASS_CIRCUS', 'YIELD_CULTURE', 2);