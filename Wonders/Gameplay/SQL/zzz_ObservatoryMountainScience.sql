DELETE FROM Building_YieldModifiers
WHERE BuildingType = 'BUILDING_OBSERVATORY'
  AND YieldType = 'YIELD_SCIENCE';

UPDATE Building_YieldChanges
SET Yield = 4
WHERE BuildingType = 'BUILDING_OBSERVATORY'
  AND YieldType = 'YIELD_SCIENCE';

INSERT INTO Building_YieldChanges (BuildingType, YieldType, Yield)
SELECT 'BUILDING_OBSERVATORY', 'YIELD_SCIENCE', 4
WHERE NOT EXISTS (
    SELECT 1 FROM Building_YieldChanges
    WHERE BuildingType = 'BUILDING_OBSERVATORY'
      AND YieldType = 'YIELD_SCIENCE'
);
