UPDATE Policy_UnitCombatProductionModifiers
SET ProductionModifier = 5
WHERE PolicyType = 'POLICY_WARRIOR_CODE'
  AND UnitCombatType = 'UNITCOMBAT_MELEE';

DELETE FROM Policy_FreeUnitClasses
WHERE PolicyType = 'POLICY_WARRIOR_CODE'
  AND UnitClassType = 'UNITCLASS_GREAT_GENERAL';

UPDATE Policies
SET IncludesOneShotFreeUnits = 0
WHERE Type = 'POLICY_WARRIOR_CODE';
