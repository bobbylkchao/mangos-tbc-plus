# mangos-tbc-plus

[![Windows](../../actions/workflows/windows.yml/badge.svg)](../../actions/workflows/windows.yml) [![Ubuntu](../../actions/workflows/ubuntu.yml/badge.svg)](../../actions/workflows/ubuntu.yml) [![MacOS](../../actions/workflows/macos.yml/badge.svg)](../../actions/workflows/macos.yml)

This repository is a modified version of WoW CMaNGOS TBC, that adds interesting features—such as Hardcore, Plainsrunning, Craftsman Board enchanting, progressive content unlocks and smarter PlayerBot grouping etc. —while preserving the original gameplay.

It is a fork of [cmangos/mangos-tbc](https://github.com/cmangos/mangos-tbc). The working tree for this project lives at [github.com/bobbylkchao/mangos-tbc-plus](https://github.com/bobbylkchao/mangos-tbc-plus).

```text
git clone https://github.com/bobbylkchao/mangos-tbc-plus.git
```

This file is part of the CMaNGOS Project. See [AUTHORS](AUTHORS.md) and [COPYRIGHT](COPYRIGHT.md) files for Copyright information.

LLM agents should read [`AGENTS.md`](AGENTS.md) first for architecture, custom features, and local build/server constraints.

## Custom features

Game-mode switches live at the end of `mangosd.conf` (see [`src/mangosd/mangosd.conf.dist.in`](src/mangosd/mangosd.conf.dist.in)). Most default to `0` (off). Set the value to `1` to turn a feature on. Progression defaults to `1` in this fork.

| Feature | What it does | How to enable |
| --- | --- | --- |
| Plainsrunning | Gains one visible stack (+1% run speed) every 5 seconds of continuous eligible movement, up to 30 stacks after 2.5 minutes. Stopping, mounting, swimming, flying, entering combat, going indoors, or entering an instance immediately resets all stacks. | Apply [`sql/updates/mangos/s2493_01_mangos_plainsrunning.sql`](sql/updates/mangos/s2493_01_mangos_plainsrunning.sql), then set `OutdoorRunSpeed.Enabled = 1`. Reload with `.reload config` or restart `mangosd`. |
| Hardcore | Permadeath: dead characters stay ghosts and cannot be resurrected by normal gameplay (GM `.revive` still works). Forces PVE rules and appends ` Hardcore` to the realm-list name. On login, players see a red greeting. Permanent deaths are announced server-wide with name, level and zone. PlayerBots are excluded from Hardcore death rules so they can still be resurrected. | Set `Hardcore.Enabled = 1` and **restart** `mangosd` (not reloadable). The realm list updates after `realmd` refreshes, usually within ~20 seconds. |
| Craftsman Board | Talk to the Craftsman Board NPC in each major city (and Shattrath) to pay **200 gold** for a permanent enchant on an **equipped** item. A PlayerBot performs the service, is treated as max Enchanting with all recipes, and materials are auto-provided. | Apply [`sql/updates/mangos/s2494_01_mangos_craftsman_board.sql`](sql/updates/mangos/s2494_01_mangos_craftsman_board.sql), build with `-DBUILD_PLAYERBOTS=ON`, then set `CraftsmanBoard.Enabled = 1`. Reload with `.reload config` or restart `mangosd`. |
| PlayerBot LFG | Bots answering `lfg` match the player's exact level and rebuild gear. Below 60 only `lfg 5` / `lfg 10`; 60+ also allows 20 / 25 / 40. Battleground fill bots also match a queued real player's level and gear. In dungeons and raids, bots do not pull or grind on their own; they still fight back and assist once combat starts. Outdoor grinding is unchanged. | Build with `-DBUILD_PLAYERBOTS=ON`. CMake applies [`patches/playerbots-lfg-level-sync.patch`](patches/playerbots-lfg-level-sync.patch) automatically. |
| PlayerBot portal and summon | Whisper a mage bot `portal` to open a capital portal, or whisper a warlock bot `summon` to start a summoning ritual. See [PlayerBot portal and summon](#playerbot-portal-and-summon). | Build with `-DBUILD_PLAYERBOTS=ON`. |
| Progression | Unlocks content in eight world phases, starting at level 60 with Molten Core and Onyxia. Later phases open Blackwing Lair and Zul'Gurub, the Ahn'Qiraj war effort, Naxxramas, Outland and level 70, then the later Burning Crusade raids and Quel'Danas. Progress is tracked in-game with `.progress`, a World Herald NPC, a Phase Envoy NPC, and server-wide announcements, and is also written to the characters database. A Game Master confirms each next phase at the Phase Envoy. | Apply [`sql/updates/mangos/s2496_01_mangos_progression.sql`](sql/updates/mangos/s2496_01_mangos_progression.sql), [`sql/updates/mangos/s2497_01_mangos_progression_phase_creatures.sql`](sql/updates/mangos/s2497_01_mangos_progression_phase_creatures.sql), [`sql/updates/mangos/s2498_01_mangos_progression_phase_contrib.sql`](sql/updates/mangos/s2498_01_mangos_progression_phase_contrib.sql), [`sql/updates/mangos/s2499_01_mangos_progression_phase_neutral.sql`](sql/updates/mangos/s2499_01_mangos_progression_phase_neutral.sql), [`sql/updates/mangos/s2500_01_mangos_progression_phase_hostile.sql`](sql/updates/mangos/s2500_01_mangos_progression_phase_hostile.sql), [`sql/updates/mangos/s2501_01_mangos_progression_outland_phases.sql`](sql/updates/mangos/s2501_01_mangos_progression_outland_phases.sql), [`sql/updates/characters/s2474_01_characters_progression_status.sql`](sql/updates/characters/s2474_01_characters_progression_status.sql), [`sql/updates/characters/s2475_01_characters_progression_gong_deadline.sql`](sql/updates/characters/s2475_01_characters_progression_gong_deadline.sql) and [`sql/updates/characters/s2476_01_characters_progression_gong_remaining.sql`](sql/updates/characters/s2476_01_characters_progression_gong_remaining.sql), place the herald with `.npc add 910002` and the envoy with `.npc add 910003`, then set `Progression.Enabled = 1` and restart `mangosd`. See [Progression](#progression) below. |

### PlayerBot portal and summon

These chat commands apply to PlayerBots only. They do not check learned spells or reagents.

Whisper a mage bot `portal`. The mage replies with that faction's capital cities. Reply with a city name and the mage opens a portal. Alliance cities are Stormwind, Ironforge, Darnassus, Exodar, and Shattrath. Horde cities are Orgrimmar, Undercity, Thunder Bluff, Silvermoon, and Shattrath. You can also whisper `portal Stormwind` or another city name in one message. After the portal is open, send `teleport` in party or raid chat so nearby grouped bots click it. A bot that is already close enough to the portal uses it. After arriving, send `follow` if you want those bots to follow again.

Whisper a warlock bot `summon`. The warlock starts Ritual of Summoning for a grouped player who is not nearby, preferring the player who sent the command. The ritual needs no soul shard, and one grouped teammate click is enough. Grouped bots near that summoning portal walk over and click it automatically.

### Progression

Progression starts in phase 1. When the current world goal is complete, a Game Master confirms the next phase at a Phase Envoy. Game Masters can still override the phase. Outland, including the Dark Portal, boats and zeppelins, stays closed until phase 5. Later Burning Crusade raids and the Isle of Quel'Danas stay closed until their own phases. Game Masters can enter locked areas.

| Phase | Open content | World goal |
| --- | --- | --- |
| 1 | Level 60, Molten Core, Onyxia | Kill Phase Blackrock in Redridge Mountains, Burning Steppes, and Blackrock Mountain / Searing Gorge, and Phase Dark Iron in Loch Modan, Searing Gorge, Badlands, Wetlands, Burning Steppes, Arathi Highlands, and Dun Morogh. A Phase Envoy turn-in also counts |
| 2 | Blackwing Lair, Zul'Gurub | Kill Phase Dragon in Burning Steppes, Redridge Mountains, Badlands, Elwynn Forest, and Searing Gorge, or contribute at a Phase Envoy |
| 3 | Ahn'Qiraj gates open after the gong and the war | Kill Phase Silithus in Silithus and on the Feralas border, or contribute at a Phase Envoy. At 100%, the gong and the war follow |
| 4 | Naxxramas | Kill Phase Scourge in Western Plaguelands, Eastern Plaguelands, Tirisfal Glades, Quel'thalas, Stratholme, and Scholomance, or contribute at a Phase Envoy |
| 5 | Level 70, Outland, Burning Crusade dungeons, Karazhan, Gruul's Lair, Magtheridon's Lair | Kill Phase Outland in Hellfire Peninsula, Zangarmarsh, and Terokkar Forest, or contribute at a Phase Envoy |
| 6 | Serpentshrine Cavern, Tempest Keep | Kill Phase Coilfang in Zangarmarsh, Netherstorm, and Shadowmoon Valley, or contribute at a Phase Envoy |
| 7 | Hyjal Summit, Black Temple, Zul'Aman | Kill Phase Shadowmoon in Shadowmoon Valley and Blade's Edge Mountains, or contribute at a Phase Envoy |
| 8 | Isle of Quel'Danas, Magisters' Terrace, Sunwell Plateau | Kill Phase Sunwell on the Isle of Quel'Danas, or contribute at a Phase Envoy |

Players can check the current phase with `.progress`, by talking to the World Herald (`creature_template` 910002), or by talking to the Phase Envoy (`creature_template` 910003). The SQL only adds the NPC templates; spawn them yourself with `.npc add 910002` and `.npc add 910003`. Phase changes are announced server-wide. While `Progression.Enabled = 1`, the server also announces the current phase and progress in English once every 10 minutes. If `Progression.Enabled = 0`, those announcements stop.

Kill phases count only the dedicated creatures `Phase Blackrock` (910010), `Phase Dark Iron` (910011), `Phase Dragon` (910012), `Phase Silithus` (910015), `Phase Scourge` (910013), `Phase Outland` (910016), `Phase Coilfang` (910017), `Phase Shadowmoon` (910018) and `Phase Sunwell` (910019). Phases 1-4 use level 60 creatures. Phases 5-8 use level 70 creatures. They are red and hostile: they attack on sight, and random bots will hunt them. The database keeps the full spawn list. `Progression.Phase1.Spawn.Blackrock`, `Progression.Phase1.Spawn.DarkIron`, `Progression.Phase2.Spawn.Dragon`, `Progression.Phase3.Spawn.Silithus`, `Progression.Phase4.Spawn.Scourge`, `Progression.Phase5.Spawn.Outland`, `Progression.Phase6.Spawn.Coilfang`, `Progression.Phase7.Spawn.Shadowmoon` and `Progression.Phase8.Spawn.Sunwell` set how many of each are active. A lower value keeps a spread of the existing points. Respawn times match the original creatures in each area, and they appear only during their own phase. Original quest and leveling creatures keep their normal respawn times. Apply [`sql/updates/mangos/s2498_01_mangos_progression_phase_contrib.sql`](sql/updates/mangos/s2498_01_mangos_progression_phase_contrib.sql), [`sql/updates/mangos/s2499_01_mangos_progression_phase_neutral.sql`](sql/updates/mangos/s2499_01_mangos_progression_phase_neutral.sql), [`sql/updates/mangos/s2500_01_mangos_progression_phase_hostile.sql`](sql/updates/mangos/s2500_01_mangos_progression_phase_hostile.sql) and [`sql/updates/mangos/s2501_01_mangos_progression_outland_phases.sql`](sql/updates/mangos/s2501_01_mangos_progression_outland_phases.sql). Change the spawn counts in `mangosd.conf`, then use `.reload config` or restart `mangosd`.

The Phase Envoy gossip window shows the current phase, goal, and progress in English. Real players can contribute `Progression.Contribute.Gold` or `Progression.Contribute.Runecloth`; each turn-in adds `Progression.Contribute.CorrespondingKills` to the current phase progress. When a real player kills any boss in a 40-man raid, the server adds `Progression.BossKill.Raid`. When a real player kills any boss in a non-40-man instance, including 5, 10, 15, 20 and 25 player dungeons and raids, the server adds `Progression.BossKill.Dungeon`. Each of those boss kills is announced server-wide in English with the boss name, the contribution, and the current progress. A kill counts when a real player is in the killing group. Playerbot-only groups do not add this credit. When the current phase is ready, a Game Master uses `Enter Next Phase` on that NPC and confirms. Phase 3 is ready only after the kill goal, the Scarab Gong, and the Ahn'Qiraj war. Gathering and supply transport are skipped. The gates open after the war. Alliance and Horde war effort progress is always combined.

Random bots follow the current phase only when `Progression.BotContributeEnabled = 1`. Then `Progression.Bot.ObjectivePercent` of bots focus the phase targets and the rest keep normal world activity. During the Ahn'Qiraj 10-hour war, those objective bots go to the Ahn'Qiraj gates and fight the war creatures that spawn there. Set `Progression.BotContributeEnabled = 0` to stop bots from hunting phase targets. `Progression.Bot.ObjectivePercent = 0` also stops that focus, but the dedicated switch turns the whole bot contribution off. After phase 5, a random bot that arrives in Outland or a Burning Crusade dungeon or raid is set to level 70 and re-equipped with the existing item-level logic. When that bot arrives on a non-Outland map, it returns to level 60 and is re-equipped the same way. Battlegrounds keep the existing level match.

Useful config keys, all in `mangosd.conf`:

| Key | Default | Meaning |
| --- | --- | --- |
| `Progression.Enabled` | `1` | Turn the system on |
| `Progression.ForcePhase` | `0` | `0` uses the saved phase; `1`-`8` forces a phase on startup |
| `Progression.Reset` | `0` | If `1`, reset phase and all progress on startup. Set it back to `0` afterwards |
| `Progression.Phase1.KillGoal` | `50000` | Phase 1 kill count |
| `Progression.Phase2.KillGoal` | `30000` | Phase 2 kill count |
| `Progression.Phase3.KillGoal` | `50000` | Phase 3 kill count. Reaching it starts the gong and then the war |
| `Progression.Phase4.KillGoal` | `80000` | Phase 4 kill count |
| `Progression.Phase5.KillGoal` | `20000` | Phase 5 kill count |
| `Progression.Phase6.KillGoal` | `30000` | Phase 6 kill count |
| `Progression.Phase7.KillGoal` | `30000` | Phase 7 kill count |
| `Progression.Phase8.KillGoal` | `30000` | Phase 8 kill count |
| `Progression.Phase1.Spawn.Blackrock` | `135` | Active Phase Blackrock spawns |
| `Progression.Phase1.Spawn.DarkIron` | `418` | Active Phase Dark Iron spawns |
| `Progression.Phase2.Spawn.Dragon` | `95` | Active Phase Dragon spawns |
| `Progression.Phase3.Spawn.Silithus` | `329` | Active Phase Silithus spawns |
| `Progression.Phase4.Spawn.Scourge` | `1259` | Active Phase Scourge spawns |
| `Progression.Phase5.Spawn.Outland` | `174` | Active Phase Outland spawns |
| `Progression.Phase6.Spawn.Coilfang` | `305` | Active Phase Coilfang spawns |
| `Progression.Phase7.Spawn.Shadowmoon` | `183` | Active Phase Shadowmoon spawns |
| `Progression.Phase8.Spawn.Sunwell` | `120` | Active Phase Sunwell spawns |
| `Progression.Contribute.Gold` | `2000` | Gold for one Phase Envoy contribution |
| `Progression.Contribute.Runecloth` | `500` | Runecloth for one Phase Envoy contribution |
| `Progression.Contribute.CorrespondingKills` | `5000` | Corresponding kill credit for one Phase Envoy turn-in |
| `Progression.BossKill.Raid` | `5000` | Kill credit when a real player kills a 40-man raid boss |
| `Progression.BossKill.Dungeon` | `1000` | Kill credit when a real player kills a boss in a non-40-man instance |
| `Progression.BotContributeEnabled` | `1` | If `0`, bots do not hunt phase targets |
| `Progression.Bot.ObjectivePercent` | `85` | Percent of random bots that focus the current objective |
| `Progression.AQ.WarHours` | `10` | Length of the Ahn'Qiraj war after the gong. The war timer uses real time, including downtime |
| `Progression.AQ.AutoGongMinutes` | `60` | Minutes of server uptime to wait before automatically striking the gong; `0` waits for a player. Remaining time is saved, and downtime does not count |

The server writes a readable snapshot to the characters database about every 10 seconds:

```sql
SELECT * FROM tbccharacters.progression_status;
SELECT resource_id, resource_name, current_count, required_count FROM tbccharacters.progression_aq ORDER BY resource_id;
```

GM commands:

- `.progress phase #` sets the phase
- `.progress kills #` sets the current kill count
- `.progress reset` returns to phase 1 and clears kill counts, Ahn'Qiraj progress, and the level 70 cap
- A Game Master can also enter the next phase from the Phase Envoy option `Enter Next Phase`
- `.reload config` reloads the progression config values, including Phase creature spawn counts; restart `mangosd` after applying the SQL or replacing the binary
- To reset from config, set `Progression.Reset = 1`, restart `mangosd`, then set `Progression.Reset = 0`

## Welcome to C(ontinued)-MaNGOS

CMaNGOS is a free project with the following goal:

  **Doing Emulation Right!**

This means, we want to focus on:

* Doing
  * This project is focused on developing software!
  * Also there are many other aspects that need to be done and are
    considered equally important.
  * Anyone who wants to do stuff is very welcome to do so!

* Emulation
  * This project is about developing a server software that is able to
    emulate a well known MMORPG service.

* Right
  * Our goal must always be to provide the best code that we can.
  * Being 'right' is defined by the behaviour of the system
    we want to emulate.
  * Developing things right also includes documenting and discussing
    _how_ to do things better, hence...
  * Learning and teaching are very important in our view, and must
    always be a part of what we do.

To be able to accomplish these goals, we support and promote:

* Freedom
  * of our work: Our work - including our code - is released under the GPL.
    So everybody is free to use and contribute to this open source project.
  * for our developers and contributors on things that interest them.
    No one here is telling anybody _what_ to do.
    If you want somebody to do something for you, pay them,
    but we are here to enjoy.
  * to have FUN with developing.

* A friendly environment
  * We try to leave personal issues behind us.
  * We only argue about content and not about thin air!
  * We follow the [Netiquette](http://tools.ietf.org/html/rfc1855).

-- The C(ontinued)-MaNGOS Team!

## Further information

  This fork:
  * [Repository](https://github.com/bobbylkchao/mangos-tbc-plus)
  * [Issues](https://github.com/bobbylkchao/mangos-tbc-plus/issues)
  * [Pull Requests](https://github.com/bobbylkchao/mangos-tbc-plus/pulls)

  Upstream CMaNGOS:
  * [CMaNGOS Discord](https://discord.gg/Dgzerzb)
  * [GitHub organization](https://github.com/cmangos/)
  * [Issue tracker](https://github.com/cmangos/issues/issues)
  * [Wiki](https://github.com/cmangos/issues/wiki) with additional information on installation
  * [Contributing Guidelines](CONTRIBUTING.md)
  * Documentation can be found in the doc/ subdirectory and on the GitHub wiki

## License

  CMaNGOS is free software; you can redistribute it and/or modify
  it under the terms of the GNU General Public License as published by
  the Free Software Foundation; either version 2 of the License, or
  (at your option) any later version.

  This program is distributed in the hope that it will be useful,
  but WITHOUT ANY WARRANTY; without even the implied warranty of
  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
  GNU General Public License for more details.

  You should have received a copy of the GNU General Public License
  along with this program; if not, write to the Free Software
  Foundation, Inc., 59 Temple Place, Suite 330, Boston, MA  02111-1307  USA


  You can find the full license text in the file [COPYING](COPYING) delivered with this package.

### Exceptions to GPL

  World of Warcraft® ©2004 Blizzard Entertainment, Inc. All rights reserved.
  World of Warcraft® content and materials mentioned or referenced are copyrighted by
  Blizzard Entertainment, Inc. or its licensors.
  World of Warcraft, WoW, Warcraft, The Frozen Throne, The Burning Crusade, Wrath of the Lich King,
  Cataclysm, Mists of Pandaria, Ashbringer, Dark Portal, Darkmoon Faire, Frostmourne, Onyxia's Lair,
  Diablo, Hearthstone, Heroes of Azeroth, Reaper of Souls, Starcraft, Battle Net, Blizzcon, Glider,
  Blizzard and Blizzard Entertainment are trademarks or registered trademarks of
  Blizzard Entertainment, Inc. in the U.S. and/or other countries.

  Any World of Warcraft® content and materials mentioned or referenced are copyrighted by
  Blizzard Entertainment, Inc. or its licensors.
  CMaNGOS project is not affiliated with Blizzard Entertainment, Inc. or its licensors.

  Some third-party libraries CMaNGOS uses have other licenses, that must be
  upheld.  These libraries are located within the dep/ directory

  In addition, as a special exception, the CMaNGOS project
  gives permission to link the code of its release of MaNGOS with the
  OpenSSL project's "OpenSSL" library (or with modified versions of it
  that use the same license as the "OpenSSL" library), and distribute
  the linked executables.  You must obey the GNU General Public License
  in all respects for all of the code used other than "OpenSSL".  If you
  modify this file, you may extend this exception to your version of the
  file, but you are not obligated to do so.  If you do not wish to do
  so, delete this exception statement from your version.
