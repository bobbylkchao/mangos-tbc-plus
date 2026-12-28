ALTER TABLE character_db_version CHANGE COLUMN required_s2474_01_characters_progression_status required_s2475_01_characters_progression_gong_deadline bit;

ALTER TABLE `progression_status`
  ADD COLUMN `aq_gong_deadline` int(10) unsigned NOT NULL DEFAULT '0' AFTER `phase_start_time`;
