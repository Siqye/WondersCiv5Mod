UPDATE Policy_UnitCombatProductionModifiers
SET ProductionModifier = 5
WHERE PolicyType = 'POLICY_WARRIOR_CODE'
  AND UnitCombatType = 'UNITCOMBAT_MELEE';

DELETE FROM Policy_FreeUnitClasses
WHERE PolicyType = 'POLICY_WARRIOR_CODE'
  AND UnitClassType = 'UNITCLASS_GREAT_GENERAL';

UPDATE Policies
SET IncludesOneShotFreeUnits = 1
WHERE Type = 'POLICY_WARRIOR_CODE';

INSERT OR REPLACE INTO Policy_FreeUnitClasses (PolicyType, UnitClassType, Count)
VALUES ('POLICY_WARRIOR_CODE', 'UNITCLASS_SPEARMAN', 1);

INSERT OR REPLACE INTO Policy_FreeUnitClasses (PolicyType, UnitClassType, Count)
VALUES ('POLICY_WARRIOR_CODE', 'UNITCLASS_ARCHER', 1);
