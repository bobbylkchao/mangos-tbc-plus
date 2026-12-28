ALTER TABLE character_db_version CHANGE COLUMN required_s2475_01_characters_progression_gong_deadline required_s2476_01_characters_progression_gong_remaining bit;

ALTER TABLE `progression_status`
  CHANGE COLUMN `aq_gong_deadline` `aq_gong_remaining_ms` int(10) unsigned NOT NULL DEFAULT '0';

UPDATE `progression_status` SET `aq_gong_remaining_ms` = 0 WHERE `id` = 1;
