# AGENTS.md

Read this file first. It is the compact map of this fork. Use `README.md` only when you need player-facing wording or the full progression config table.

## What this repo is

CMaNGOS TBC fork: `https://github.com/bobbylkchao/mangos-tbc-plus` (`origin`). Upstream is `https://github.com/cmangos/mangos-tbc` (`upstream`).

Custom work lives in two git trees:

- Parent repo: core, SQL, scripts, README. `.gitignore` excludes `src/modules/`.
- Nested repo: `src/modules/PlayerBots` (PlayerBots). Commit PlayerBots changes there, not in the parent.
- Push the parent repo only to `origin` (`https://github.com/bobbylkchao/mangos-tbc-plus`). Never push to `upstream` or any `github.com/cmangos` repository.
- PlayerBots fork: `origin` is `https://github.com/bobbylkchao/playerbots`. `upstream` is `https://github.com/cmangos/playerbots` and must never be pushed.

Untracked `tbc-db/` is a local DB dump. Do not commit it.

## Layout

| Path | Role |
| --- | --- |
| `src/game/` | Core server. Custom systems are here. |
| `src/game/World/ProgressionMgr.*` | Eight-phase unlocks, kill credit, AQ war, map/zone locks |
| `src/game/AI/ScriptDevAI/scripts/world/npc_*.cpp` | Custom NPCs |
| `src/modules/PlayerBots/` | Bots. Chat commands, LFG, grind, portal/summon |
| `src/mangosd/mangosd.conf.dist.in` | Dist config template |
| `sql/updates/mangos/` and `sql/updates/characters/` | Schema/content updates |
| `src/shared/revision_sql.h` | Must match DB `db_version` or `mangosd` refuses to start |
| `patches/` | CMake-applied PlayerBots patches |
| `bin/buildir/` | Local CMake build dir |
| `README.md` | Human feature list |

Binaries: `mangosd`, `realmd`. Language: C++20.

## Local machine

| Item | Path |
| --- | --- |
| Source | `d:\Development\mangos-tbc` |
| Build | `d:\Development\mangos-tbc\bin\buildir` |
| Built exe | `d:\Development\mangos-tbc\bin\buildir\bin\x64_Release\mangosd.exe` |
| Live server | `E:\WoWServer\TBC` (`mangosd.exe`, `mangosd.conf`, `aiplayerbot.conf`) |
| MySQL | `C:\Program Files\MySQL\MySQL Server 5.7\bin\mysql.exe` |
| DBs | world `tbcmangos`, chars `tbccharacters`, realm `tbcrealmd` |

Current required DB versions:

- world: `required_s2501_01_mangos_progression_outland_phases`
- characters: `required_s2476_01_characters_progression_gong_remaining`

Build:

```text
cmake --build "d:\Development\mangos-tbc\bin\buildir" --config Release --target mangosd -- /m:2
```

Keep `-DFETCHCONTENT_SOURCE_DIR_PLAYERBOTS=d:/Development/mangos-tbc/src/modules/PlayerBots`. PlayerBots sources are GLOB'd: reconfigure CMake after adding a new `.cpp`. After editing `mangosd.conf.dist.in`, CMake may reconfigure.

PowerShell cannot use `<` SQL redirection. Apply SQL with `cmd /c` or `Get-Content ... | mysql`.

## Agent constraints

- Reply to the user in Chinese.
- Do not commit unless asked.
- Push only to the user's fork. Never push to `github.com/cmangos`.
- Do not kill or restart `mangosd` unless the user says they stopped it.
- Do not copy a new exe onto the live server unless the user asks, or they said they stopped the server and asked to continue/copy.
- Do not overwrite live `E:\WoWServer\TBC\mangosd.conf` with the dist template. Live values win.
- Custom NPCs are templates only. The user places them with `.npc add`. Do not spawn them yourself.
- After SQL or a new binary, `mangosd` needs a restart. `.reload config` is enough for many conf values, including Phase spawn counts.

## Custom features

Switches are at the end of `mangosd.conf`. Dist defaults: Plainsrunning/Hardcore/Craftsman Board off; Progression on.

| Feature | Key files | Notes |
| --- | --- | --- |
| Plainsrunning | `Player::UpdateOutdoorRunSpeedBuff`, `sql/updates/mangos/s2493_01_mangos_plainsrunning.sql` | `OutdoorRunSpeed.Enabled`. Stacks of +1% run speed while moving outdoors. |
| Hardcore | `Player` death/resurrect, `World.cpp` realm name | `Hardcore.Enabled`. Restart required. PlayerBots can still resurrect. |
| Craftsman Board | `npc_craftsman_board.cpp`, NPC `910001` | `CraftsmanBoard.Enabled`. 200 gold enchant on equipped gear via a bot. |
| PlayerBot LFG | `patches/playerbots-lfg-level-sync.patch` | `lfg` bots match player level and rebuild gear. |
| Progression | `ProgressionMgr.*`, herald `910002`, envoy `910003` | In-game only. No web page. |
| Bot portal/summon | `MagePortalAction.cpp`, `UseMeetingStoneAction.cpp`, `PlayerbotAI.cpp` | See commands below. |

Dungeon/raid bots must not pull or grind on their own. Outdoor grind stays. After combat starts they still fight and assist. See `GrindTargetValue.cpp` and `ChooseTargetActions.cpp`.

## Progression

Logic: `sProgressionMgr`. Players check `.progress`, World Herald, or Phase Envoy. A GM confirms the next phase at the envoy (`Enter Next Phase`, then confirm). `.progress phase #` still works.

Level cap: phases 1-4 = 60, phases 5-8 = 70. XP bar stays visible through `GetNextLevelXPForClient()`.

| Phase | Opens | Kill objective creatures |
| --- | --- | --- |
| 1 | MC, Onyxia | Phase Blackrock `910010`, Phase Dark Iron `910011` |
| 2 | BWL `469`, ZG `309` | Phase Dragon `910012` |
| 3 | AQ after gong + war | Phase Silithus `910015` |
| 4 | Naxx `533` | Phase Scourge `910013` |
| 5 | Outland, TBC 5-mans, Kara/Gruul/Mag | Phase Outland `910016` |
| 6 | SSC `548`, TK `550` | Phase Coilfang `910017` |
| 7 | Hyjal `534`, BT `564`, ZA `568` | Phase Shadowmoon `910018` |
| 8 | Quel'Danas zone `4080`, MGT `585`, SP `580` | Phase Sunwell `910019` |

`910014` Phase Demon is unused. Phase creatures are faction 14, hostile, spawn only in their phase. DB keeps the full spawn pool; conf spawn counts keep an even subset. Original quest/leveling respawns stay unchanged.

Outland lock: map `530` and expansion-1 maps except battlegrounds, until phase 5. Quel'Danas outdoor is zone `4080` on map `530`, locked until phase 8. GMs bypass locks.

Progress sources:

- Phase creature kills
- Real-player Phase Envoy turn-in: `Progression.Contribute.Gold` / `Runecloth` / `CorrespondingKills`
- Boss kills with a real player in the killing group: 40-man uses `Progression.BossKill.Raid`; other instances use `Progression.BossKill.Dungeon`. Boss = `sObjectMgr.IsEncounter`. Announce in English.

AQ: skip gathering/transport. At 100% of phase 3, gong then `Progression.AQ.WarHours`. Gong downtime does not count. War timer does. Alliance and Horde war effort are combined. Gates stay closed until the war ends.

Bots: `Progression.BotContributeEnabled` and `Progression.Bot.ObjectivePercent`. After phase 5, random bots on TBC content maps become 70 and regear; on non-Outland maps they return to 60. Skip battlegrounds.

Status snapshot: `tbccharacters.progression_status`.

## PlayerBot commands we added

Bots only. No skill or reagent checks.

- Whisper mage `portal` → faction city list including Shattrath → city name opens the portal. `portal Stormwind` also works.
- After a mage portal, party/raid `teleport` makes nearby bots click it. `teleport` is stock PlayerBots (`TeleportAction`). Bots must already be in interact range. Then `follow` if needed.
- Whisper warlock `summon` → Ritual of Summoning for a far grouped member. No soul shard. One clicker. Nearby grouped bots auto-click GO `36727`.

Stock useful commands: `follow`, `stay`, `teleport`, `lfg`.

## Where to edit

- New world content: SQL under `sql/updates/`, bump `revision_sql.h`, apply to live DB.
- Phase rules: `ProgressionMgr.cpp`.
- Envoy/herald gossip: `npc_phase_envoy.cpp`, `npc_progression_herald.cpp`.
- Bot behavior: `src/modules/PlayerBots/playerbot/`. New chat command needs trigger, action, and `ChatCommandHandlerStrategy`.
- Dist defaults: `src/mangosd/mangosd.conf.dist.in`. Live running values: `E:\WoWServer\TBC\mangosd.conf`.
