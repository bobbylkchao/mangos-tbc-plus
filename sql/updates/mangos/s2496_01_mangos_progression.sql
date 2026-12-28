ALTER TABLE db_version CHANGE COLUMN required_s2495_01_mangos_vessel_of_the_naaru required_s2496_01_mangos_progression bit;

-- Progression Herald NPC: shows current world unlock phase.
-- Template and script only. Place copies in the world with `.npc add 910002`.
DELETE FROM `creature_template` WHERE `Entry` = 910002;

INSERT INTO `creature_template`
(`Entry`, `Name`, `SubName`, `MinLevel`, `MaxLevel`, `DisplayId1`, `DisplayIdProbability1`, `Faction`, `NpcFlags`, `UnitFlags`, `ExtraFlags`,
 `SpeedWalk`, `SpeedRun`, `Scale`, `CreatureType`, `InhabitType`, `RegenerateStats`, `UnitClass`, `Rank`,
 `HealthMultiplier`, `PowerMultiplier`, `DamageMultiplier`, `ArmorMultiplier`,
 `MinLevelHealth`, `MaxLevelHealth`, `MinLevelMana`, `MaxLevelMana`, `Armor`, `ScriptName`)
VALUES
(910002, 'World Herald', 'Progression', 60, 60, 7163, 100, 35, 1, 768, 2,
 1, 1.14286, 1, 7, 3, 3, 1, 0,
 1, 1, 1, 1,
 5000, 5000, 0, 0, 0, 'npc_progression_herald');
