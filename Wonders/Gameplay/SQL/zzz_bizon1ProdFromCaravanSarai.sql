INSERT INTO Building_ResourceYieldChanges (BuildingType, ResourceType, YieldType, Yield)
SELECT 'BUILDING_CARAVANSARY', 'RESOURCE_BISON', 'YIELD_PRODUCTION', 1
WHERE NOT EXISTS (
    SELECT 1 FROM Building_ResourceYieldChanges
    WHERE BuildingType = 'BUILDING_CARAVANSARY'
      AND ResourceType = 'RESOURCE_BISON'
      AND YieldType = 'YIELD_PRODUCTION'
);
