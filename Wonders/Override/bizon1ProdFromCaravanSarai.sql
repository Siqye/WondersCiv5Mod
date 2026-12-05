INSERT INTO Building_ResourceYieldChanges (BuildingType, ResourceType, YieldType, Yield)
VALUES ('BUILDING_CARAVANSARY', 'RESOURCE_BISON', 'YIELD_PRODUCTION', 1)

UPDATE Language_ru_RU
SET Text = 'Увеличивает дальность сухопутных торговых путей на 50%, а доход от них — на 2 [ICON_GOLD] золота. Каждый источник [ICON_RES_BISON] бизонов, обрабатываемый этим городом, приносит +1 [ICON_PRODUCTION] производства.'
WHERE Tag = 'TXT_KEY_BUILDING_CARAVANSARY_HELP';