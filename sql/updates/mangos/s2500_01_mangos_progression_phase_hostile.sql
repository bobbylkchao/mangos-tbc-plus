ALTER TABLE db_version CHANGE COLUMN required_s2499_01_mangos_progression_phase_neutral required_s2500_01_mangos_progression_phase_hostile bit;

-- Phase creatures become red and hostile so random bots will attack them.
-- Faction template 14 is hostile to players. Clear no-aggro-on-sight.
UPDATE creature_template
SET Faction = 14,
    ExtraFlags = ExtraFlags & ~2
WHERE Entry BETWEEN 910010 AND 910015;
