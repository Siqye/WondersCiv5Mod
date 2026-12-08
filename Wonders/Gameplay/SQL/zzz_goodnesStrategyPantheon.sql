UPDATE Beliefs
SET CityRangeStrikeModifier = 0
WHERE Type = 'BELIEF_GODDESS_STRATEGY';

INSERT INTO Belief_BuildingClassHappiness (BeliefType, BuildingClassType, Happiness)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_WALLS', 1
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassHappiness WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_WALLS');
INSERT INTO Belief_BuildingClassHappiness (BeliefType, BuildingClassType, Happiness)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_CASTLE', 1
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassHappiness WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_CASTLE');
INSERT INTO Belief_BuildingClassHappiness (BeliefType, BuildingClassType, Happiness)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_ARSENAL', 1
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassHappiness WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_ARSENAL');
INSERT INTO Belief_BuildingClassHappiness (BeliefType, BuildingClassType, Happiness)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_MILITARY_BASE', 1
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassHappiness WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_MILITARY_BASE');

INSERT INTO Belief_BuildingClassYieldChanges (BeliefType, BuildingClassType, YieldType, YieldChange)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_WALLS', 'YIELD_GOLD', 3
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassYieldChanges WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_WALLS' AND YieldType = 'YIELD_GOLD');
INSERT INTO Belief_BuildingClassYieldChanges (BeliefType, BuildingClassType, YieldType, YieldChange)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_CASTLE', 'YIELD_GOLD', 3
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassYieldChanges WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_CASTLE' AND YieldType = 'YIELD_GOLD');
INSERT INTO Belief_BuildingClassYieldChanges (BeliefType, BuildingClassType, YieldType, YieldChange)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_ARSENAL', 'YIELD_GOLD', 3
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassYieldChanges WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_ARSENAL' AND YieldType = 'YIELD_GOLD');
INSERT INTO Belief_BuildingClassYieldChanges (BeliefType, BuildingClassType, YieldType, YieldChange)
SELECT 'BELIEF_GODDESS_STRATEGY', 'BUILDINGCLASS_MILITARY_BASE', 'YIELD_GOLD', 3
WHERE NOT EXISTS (SELECT 1 FROM Belief_BuildingClassYieldChanges WHERE BeliefType = 'BELIEF_GODDESS_STRATEGY' AND BuildingClassType = 'BUILDINGCLASS_MILITARY_BASE' AND YieldType = 'YIELD_GOLD');
