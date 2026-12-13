ALTER TABLE Traits ADD COLUMN CityStateAllyBonusOnSeaTrade BOOLEAN DEFAULT 0;
UPDATE Traits
SET CityStateAllyBonusOnSeaTrade = 1,
    FreeBuilding = NULL,
    CrossesMountainsAfterGreatGeneral = 0
WHERE Type = 'TRAIT_PHOENICIAN_HERITAGE';
