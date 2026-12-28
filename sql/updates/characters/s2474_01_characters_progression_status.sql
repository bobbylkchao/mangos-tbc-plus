ALTER TABLE character_db_version CHANGE COLUMN required_s2473_01_characters_item_instance_text_id_fix required_s2474_01_characters_progression_status bit;

-- Readable progressive unlock state for in-game tracking and external queries.
CREATE TABLE IF NOT EXISTS `progression_status` (
  `id` tinyint(3) unsigned NOT NULL,
  `phase` tinyint(3) unsigned NOT NULL DEFAULT '1',
  `phase_name` varchar(64) NOT NULL DEFAULT '',
  `goal_text` varchar(255) NOT NULL DEFAULT '',
  `kill_count` int(10) unsigned NOT NULL DEFAULT '0',
  `kill_goal` int(10) unsigned NOT NULL DEFAULT '0',
  `max_level` tinyint(3) unsigned NOT NULL DEFAULT '60',
  `aq_phase` tinyint(3) unsigned NOT NULL DEFAULT '0',
  `aq_timer_ms` bigint(20) unsigned NOT NULL DEFAULT '0',
  `auto_advance` tinyint(3) unsigned NOT NULL DEFAULT '1',
  `phase_start_time` int(10) unsigned NOT NULL DEFAULT '0',
  `updated_at` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `progression_aq` (
  `resource_id` tinyint(3) unsigned NOT NULL,
  `resource_name` varchar(64) NOT NULL DEFAULT '',
  `current_count` int(10) unsigned NOT NULL DEFAULT '0',
  `required_count` int(10) unsigned NOT NULL DEFAULT '0',
  `updated_at` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`resource_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

INSERT INTO `progression_status`
(`id`, `phase`, `phase_name`, `goal_text`, `kill_count`, `kill_goal`, `max_level`, `aq_phase`, `aq_timer_ms`, `auto_advance`, `phase_start_time`, `updated_at`)
VALUES
(1, 1, 'Phase 1: Molten Front', 'Kill Blackrock orcs and Dark Iron dwarves', 0, 50000, 60, 0, 0, 1, UNIX_TIMESTAMP(), UNIX_TIMESTAMP())
ON DUPLICATE KEY UPDATE `id` = `id`;
