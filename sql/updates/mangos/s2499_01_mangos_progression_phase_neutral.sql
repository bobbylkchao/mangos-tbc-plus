ALTER TABLE db_version CHANGE COLUMN required_s2498_01_mangos_progression_phase_contrib required_s2499_01_mangos_progression_phase_neutral bit;

-- Phase creatures stay level 60, but become yellow and neutral.
-- Faction template 7 is neutral to players, so they do not attack on sight.
-- Players and bots can still attack them. CallForHelp 0 keeps nearby Phase creatures from joining.
UPDATE creature_template
SET Faction = 7,
    CallForHelp = 0,
    ExtraFlags = ExtraFlags | 2
WHERE Entry BETWEEN 910010 AND 910015;
