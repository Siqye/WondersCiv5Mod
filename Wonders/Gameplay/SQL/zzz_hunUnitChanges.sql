UPDATE Units
SET Cost = 60,
    RangedCombat = 8
WHERE Type = 'UNIT_HUN_HORSE_ARCHER';

INSERT INTO Unit_FreePromotions (UnitType, PromotionType)
SELECT 'UNIT_HUN_HORSE_ARCHER', 'PROMOTION_CAN_MOVE_AFTER_ATTACKING'
WHERE NOT EXISTS (
    SELECT 1 FROM Unit_FreePromotions
    WHERE UnitType = 'UNIT_HUN_HORSE_ARCHER'
      AND PromotionType = 'PROMOTION_CAN_MOVE_AFTER_ATTACKING'
);

UPDATE Units
SET Class = 'UNITCLASS_CATAPULT',
    Combat = 11,
    RangedCombat = 0,
    Range = 0
WHERE Type = 'UNIT_HUN_BATTERING_RAM';

UPDATE Civilization_UnitClassOverrides
SET UnitClassType = 'UNITCLASS_CATAPULT'
WHERE CivilizationType = 'CIVILIZATION_HUNS'
  AND UnitType = 'UNIT_HUN_BATTERING_RAM';
