UPDATE Traits
SET NaturalWonderYieldModifier = 0, NaturalWonderFirstFinderGold = 100
WHERE Type = 'TRAIT_SEVEN_CITIES';

DELETE FROM Trait_YieldChangesNaturalWonder
WHERE TraitType = 'TRAIT_SEVEN_CITIES';

INSERT INTO Trait_YieldChangesNaturalWonder
(TraitType, YieldType, Yield)
VALUES
('TRAIT_SEVEN_CITIES', 'YIELD_FOOD', 2),
('TRAIT_SEVEN_CITIES', 'YIELD_GOLD', 2),
('TRAIT_SEVEN_CITIES', 'YIELD_CULTURE', 2);