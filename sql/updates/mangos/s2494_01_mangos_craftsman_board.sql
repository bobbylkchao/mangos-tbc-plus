ALTER TABLE db_version CHANGE COLUMN required_s2493_01_mangos_plainsrunning required_s2494_01_mangos_craftsman_board bit;

-- Craftsman Board NPC: paid PlayerBot enchanting for equipped gear.
-- Template and script only. Place copies in the world with `.npc add 910001`.
DELETE FROM `creature_template` WHERE `Entry` = 910001;

INSERT INTO `creature_template`
(`Entry`, `Name`, `SubName`, `MinLevel`, `MaxLevel`, `DisplayId1`, `DisplayIdProbability1`, `Faction`, `NpcFlags`, `UnitFlags`, `ExtraFlags`,
 `SpeedWalk`, `SpeedRun`, `Scale`, `CreatureType`, `InhabitType`, `RegenerateStats`, `UnitClass`, `Rank`,
 `HealthMultiplier`, `PowerMultiplier`, `DamageMultiplier`, `ArmorMultiplier`,
 `MinLevelHealth`, `MaxLevelHealth`, `MinLevelMana`, `MaxLevelMana`, `Armor`, `ScriptName`)
VALUES
(910001, 'Craftsman Board', 'Enchanting Services', 70, 70, 7163, 100, 35, 1, 768, 2,
 1, 1.14286, 1, 7, 3, 3, 1, 0,
 1, 1, 1, 1,
 5000, 5000, 0, 0, 0, 'npc_craftsman_board');
