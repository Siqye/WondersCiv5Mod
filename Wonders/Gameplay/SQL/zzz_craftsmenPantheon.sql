UPDATE Beliefs
SET MinPopulation = 0
WHERE Type = 'BELIEF_GOD_CRAFTSMEN';

DELETE FROM Belief_CityYieldChanges
WHERE BeliefType = 'BELIEF_GOD_CRAFTSMEN';

INSERT INTO Belief_CityYieldChanges (BeliefType, YieldType, Yield)
SELECT 'BELIEF_GOD_CRAFTSMEN', 'YIELD_FOOD', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Belief_CityYieldChanges
    WHERE BeliefType = 'BELIEF_GOD_CRAFTSMEN'
      AND YieldType = 'YIELD_FOOD'
);
