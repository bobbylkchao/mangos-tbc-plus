/*
 * This file is part of the CMaNGOS Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 */

#include "World/ProgressionMgr.h"
#include "World/World.h"
#include "World/WorldState.h"
#include "Config/Config.h"
#include "Database/DatabaseEnv.h"
#include "Entities/Player.h"
#include "Entities/Creature.h"
#include "Globals/ObjectAccessor.h"
#include "Globals/ObjectMgr.h"
#include "Server/DBCStores.h"
#include "Chat/Chat.h"
#include "Log/Log.h"
#include "Maps/Map.h"
#include "Maps/MapManager.h"
#include "Groups/Group.h"

#include <algorithm>
#include <sstream>

namespace
{
    // Faction.dbc ids. Creature templates store faction template ids, which are different:
    // Blackrock orcs use template 40 (faction 34), Dark Iron dwarves use template 54 (faction 48).
    uint32 const PHASE_CREATURE_BLACKROCK = 910010;
    uint32 const PHASE_CREATURE_DARK_IRON = 910011;
    uint32 const PHASE_CREATURE_DRAGON = 910012;
    uint32 const PHASE_CREATURE_SCOURGE = 910013;
    uint32 const PHASE_CREATURE_DEMON = 910014;
    uint32 const PHASE_CREATURE_SILITHUS = 910015;
    uint32 const PHASE_CREATURE_GUID_MIN = 5900001;
    uint32 const PHASE_CREATURE_GUID_MAX = 5902392;

    bool IsOutlandMap(uint32 mapId)
    {
        if (mapId == 530)
            return true;
        MapEntry const* entry = sMapStore.LookupEntry(mapId);
        return entry && entry->Expansion() == 1 && mapId != 530;
    }

    bool NameContainsBlackDragonflight(char const* name)
    {
        if (!name)
            return false;
        std::string n(name);
        return n.find("Black") != std::string::npos ||
               n.find("Whelp") != std::string::npos ||
               n.find("Drake") != std::string::npos ||
               n.find("Dragonspawn") != std::string::npos ||
               n.find("Wyrmkin") != std::string::npos ||
               n.find("Scalebane") != std::string::npos ||
               n.find("Wyrm") != std::string::npos;
    }

    bool IsBlackDragonZone(uint32 zoneId)
    {
        switch (zoneId)
        {
            case 46:   // Burning Steppes
            case 51:   // Searing Gorge
            case 11:   // Wetlands
            case 15:   // Dustwallow Marsh
            case 3:    // Badlands
            case 8:    // Swamp of Sorrows
            case 44:   // Redridge Mountains
            case 41:   // Deadwind Pass
                return true;
            default:
                return false;
        }
    }

    bool IsScourgeZoneOrMap(Creature* victim)
    {
        uint32 mapId = victim->GetMapId();
        if (mapId == 329 || mapId == 289) // Stratholme, Scholomance
            return true;
        uint32 zoneId = victim->GetZoneId();
        return zoneId == 28 || zoneId == 139; // WPL, EPL
    }
}

ProgressionMgr::ProgressionMgr()
    : m_enabled(false), m_resetOnLoad(false), m_forcePhase(0), m_phase(PROGRESSION_PHASE_1),
      m_killCount(0), m_phaseStartTime(0), m_saveTimer(0), m_announceTimer(0),
      m_aqGongRemainingMs(0), m_aqGatesAnnounced(false), m_killGoalPhase1(50000), m_killGoalPhase2(30000), m_killGoalPhase3(50000), m_killGoalPhase4(80000),
      m_killGoalPhase5(20000), m_botContributeEnabled(true), m_botObjectivePercent(85), m_contributeGold(2000), m_contributeRunecloth(500), m_contributeKills(5000), m_bossKillKills(5000), m_aqQuotaMultiplierPercent(100),
      m_aqTransportDays(5), m_aqWarHours(10), m_aqAutoGongMinutes(60),
      m_spawnBlackrock(135), m_spawnDarkIron(418), m_spawnDragon(95), m_spawnSilithus(329), m_spawnScourge(1259), m_spawnDemon(156)
{
}

void ProgressionMgr::LoadConfig()
{
    m_enabled = sConfig.GetBoolDefault("Progression.Enabled", true);
    m_resetOnLoad = sConfig.GetBoolDefault("Progression.Reset", false);
    m_forcePhase = sConfig.GetIntDefault("Progression.ForcePhase", 0);
    m_killGoalPhase1 = std::max(1, sConfig.GetIntDefault("Progression.Phase1.KillGoal", 50000));
    m_killGoalPhase2 = std::max(1, sConfig.GetIntDefault("Progression.Phase2.KillGoal", 30000));
    m_killGoalPhase3 = std::max(1, sConfig.GetIntDefault("Progression.Phase3.KillGoal", 50000));
    m_killGoalPhase4 = std::max(1, sConfig.GetIntDefault("Progression.Phase4.KillGoal", 80000));
    m_killGoalPhase5 = std::max(1, sConfig.GetIntDefault("Progression.Phase5.KillGoal", 20000));
    m_botContributeEnabled = sConfig.GetBoolDefault("Progression.BotContributeEnabled", true);
    m_botObjectivePercent = std::min(100, std::max(0, sConfig.GetIntDefault("Progression.Bot.ObjectivePercent", 85)));
    m_contributeGold = std::max(1, sConfig.GetIntDefault("Progression.Contribute.Gold", 2000));
    m_contributeRunecloth = std::max(1, sConfig.GetIntDefault("Progression.Contribute.Runecloth", 500));
    m_contributeKills = std::max(0, sConfig.GetIntDefault("Progression.Contribute.Kills", 5000));
    m_bossKillKills = std::max(0, sConfig.GetIntDefault("Progression.BossKill.Kills", 5000));
    m_aqQuotaMultiplierPercent = std::max(1, sConfig.GetIntDefault("Progression.AQ.QuotaMultiplierPercent", 100));
    m_aqTransportDays = std::max(0, sConfig.GetIntDefault("Progression.AQ.TransportDays", 5));
    m_aqWarHours = std::max(1, sConfig.GetIntDefault("Progression.AQ.WarHours", 10));
    m_aqAutoGongMinutes = std::max(0, sConfig.GetIntDefault("Progression.AQ.AutoGongMinutes", 60));
    m_spawnBlackrock = std::max(0, sConfig.GetIntDefault("Progression.Phase1.Spawn.Blackrock", 135));
    m_spawnDarkIron = std::max(0, sConfig.GetIntDefault("Progression.Phase1.Spawn.DarkIron", 418));
    m_spawnDragon = std::max(0, sConfig.GetIntDefault("Progression.Phase2.Spawn.Dragon", 95));
    m_spawnSilithus = std::max(0, sConfig.GetIntDefault("Progression.Phase3.Spawn.Silithus", 329));
    m_spawnScourge = std::max(0, sConfig.GetIntDefault("Progression.Phase4.Spawn.Scourge", 1259));
    m_spawnDemon = std::max(0, sConfig.GetIntDefault("Progression.Phase5.Spawn.Demon", 156));

    if (m_forcePhase >= PROGRESSION_PHASE_1 && m_forcePhase <= PROGRESSION_PHASE_MAX)
        m_phase = m_forcePhase;

    if (m_phaseSpawnGuids.empty())
        LoadPhaseSpawnGuids();

    RefreshPhaseCreatures();
}

void ProgressionMgr::Load()
{
    LoadConfig();
    LoadPhaseSpawnGuids();

    if (!m_enabled)
    {
        sLog.outString("Progression system disabled.");
        RefreshPhaseCreatures();
        return;
    }

    m_announceTimer = 10 * MINUTE * IN_MILLISECONDS;

    bool loaded = false;
    std::unique_ptr<QueryResult> tableResult(CharacterDatabase.Query("SELECT phase, kill_count, phase_start_time, aq_gong_remaining_ms FROM progression_status WHERE id=1"));
    if (tableResult)
    {
        Field* fields = tableResult->Fetch();
        uint32 phase = fields[0].GetUInt32();
        if (phase >= PROGRESSION_PHASE_1 && phase <= PROGRESSION_PHASE_MAX)
            m_phase = phase;
        m_killCount = fields[1].GetUInt32();
        m_phaseStartTime = fields[2].GetUInt32();
        m_aqGongRemainingMs = fields[3].GetUInt32();
        loaded = true;
    }

    if (!loaded)
    {
        std::unique_ptr<QueryResult> result(CharacterDatabase.PQuery("SELECT Data FROM world_state WHERE Id='%u'", SAVE_ID_PROGRESSION));
        if (result)
        {
            Field* fields = result->Fetch();
            std::string data = fields[0].GetCppString();
            std::istringstream loadStream(data);
            uint32 phase = PROGRESSION_PHASE_1;
            uint32 kills = 0;
            uint32 startTime = 0;
            uint32 gongRemainingMs = 0;
            loadStream >> phase >> kills >> startTime >> gongRemainingMs;
            if (phase >= PROGRESSION_PHASE_1 && phase <= PROGRESSION_PHASE_MAX)
                m_phase = phase;
            m_killCount = kills;
            m_phaseStartTime = startTime;
            m_aqGongRemainingMs = gongRemainingMs;
        }
    }

    if (m_resetOnLoad)
    {
        sLog.outString("Progression.Reset is enabled: resetting phase and all progress.");
        ResetProgress(false);
        sLog.outString("Set Progression.Reset = 0 after this startup, otherwise the next restart will reset again.");
        return;
    }

    if (m_forcePhase >= PROGRESSION_PHASE_1 && m_forcePhase <= PROGRESSION_PHASE_MAX)
        m_phase = m_forcePhase;

    if (!m_phaseStartTime)
        m_phaseStartTime = uint32(time(nullptr));

    RefreshOnlineMaxLevels();
    RefreshPhaseCreatures();
    StartAhnQirajGongIfNeeded();

    uint32 maxGongRemainingMs = m_aqAutoGongMinutes * MINUTE * IN_MILLISECONDS;
    if (m_aqGongRemainingMs > maxGongRemainingMs)
        m_aqGongRemainingMs = 0;

    Save();
    sLog.outString("Progression system loaded: phase %u, kills %u/%u", m_phase, m_killCount, GetKillGoal());
}

void ProgressionMgr::Save()
{
    if (!m_enabled)
        return;

    std::ostringstream data;
    data << m_phase << " " << m_killCount << " " << m_phaseStartTime << " " << m_aqGongRemainingMs;
    CharacterDatabase.PExecute("DELETE FROM world_state WHERE Id='%u'", SAVE_ID_PROGRESSION);
    CharacterDatabase.PExecute("INSERT INTO world_state(Id,Data) VALUES('%u','%s')", SAVE_ID_PROGRESSION, data.str().c_str());

    uint32 aqPhase = uint32(sWorldState.GetAqPhase());
    uint64 aqTimer = sWorldState.GetAqTimer();
    std::string phaseName = GetPhaseName(m_phase);
    std::string goalText = GetPhaseGoalText(m_phase);
    CharacterDatabase.escape_string(phaseName);
    CharacterDatabase.escape_string(goalText);
    CharacterDatabase.PExecute(
        "REPLACE INTO progression_status (id, phase, phase_name, goal_text, kill_count, kill_goal, max_level, aq_phase, aq_timer_ms, auto_advance, phase_start_time, aq_gong_remaining_ms, updated_at) "
        "VALUES (1, %u, '%s', '%s', %u, %u, %u, %u, " UI64FMTD ", %u, %u, %u, UNIX_TIMESTAMP())",
        m_phase, phaseName.c_str(), goalText.c_str(), m_killCount, GetKillGoal(), GetMaxPlayerLevel(),
        aqPhase, aqTimer, 0, m_phaseStartTime, m_aqGongRemainingMs);

    static char const* resourceNames[RESOURCE_MAX] = {
        "Peacebloom", "Lean Wolf Steak", "Tin Bar", "Wool Bandage", "Firebloom",
        "Heavy Leather", "Mithril Bar", "Mageweave Bandage", "Rugged Leather", "Baked Salmon",
        "Light Leather", "Linen Bandage", "Medium Leather", "Stranglekelp", "Rainbow Fin Albacore",
        "Iron Bar", "Roast Raptor", "Silk Bandage", "Thorium Bar", "Arthas' Tears",
        "Copper Bar (Alliance)", "Purple Lotus (Alliance)", "Thick Leather (Alliance)", "Spotted Yellowtail (Alliance)", "Runecloth Bandage (Alliance)",
        "Copper Bar (Horde)", "Purple Lotus (Horde)", "Thick Leather (Horde)", "Spotted Yellowtail (Horde)", "Runecloth Bandage (Horde)"
    };

    for (uint32 i = 0; i < RESOURCE_MAX; ++i)
    {
        std::string resourceName = resourceNames[i];
        CharacterDatabase.escape_string(resourceName);
        CharacterDatabase.PExecute(
            "REPLACE INTO progression_aq (resource_id, resource_name, current_count, required_count, updated_at) "
            "VALUES (%u, '%s', %u, %u, UNIX_TIMESTAMP())",
            i, resourceName.c_str(), sWorldState.GetWarEffortCounter(i), sWorldState.GetWarEffortRequiredCount(i));
    }
}

void ProgressionMgr::Update(uint32 diff)
{
    if (!m_enabled)
        return;

    if (m_saveTimer <= diff)
    {
        Save();
        m_saveTimer = 10 * IN_MILLISECONDS;
    }
    else
        m_saveTimer -= diff;

    StartAhnQirajGongIfNeeded();
    UpdateGongWait(diff);

    if (m_phase == PROGRESSION_PHASE_3 && sWorldState.GetAqPhase() == PHASE_5_DONE)
        OnAhnQirajCompleted();

    if (!m_announceTimer)
        m_announceTimer = 10 * MINUTE * IN_MILLISECONDS;
    else if (m_announceTimer <= diff)
    {
        std::ostringstream msg;
        msg << "|cffffcc00[Progression]|r " << GetPhaseName(m_phase) << ". Progress: " << m_killCount << " / " << GetKillGoal() << ".";
        Announce(msg.str());
        m_announceTimer = 10 * MINUTE * IN_MILLISECONDS;
    }
    else
        m_announceTimer -= diff;
}

uint32 ProgressionMgr::GetMaxPlayerLevel() const
{
    if (!m_enabled)
        return sWorld.getConfig(CONFIG_UINT32_MAX_PLAYER_LEVEL);
    return m_phase >= PROGRESSION_PHASE_5 ? 70 : 60;
}

uint32 ProgressionMgr::GetKillGoal() const
{
    return GetPhaseKillGoal(m_phase);
}

char const* ProgressionMgr::GetCurrentPhaseName() const
{
    return GetPhaseName(m_phase);
}

char const* ProgressionMgr::GetCurrentPhaseGoalText() const
{
    return GetPhaseGoalText(m_phase);
}

bool ProgressionMgr::CanEnterNextPhase() const
{
    if (!m_enabled || m_phase >= PROGRESSION_PHASE_MAX)
        return false;
    if (m_killCount < GetKillGoal())
        return false;
    if (m_phase == PROGRESSION_PHASE_3 && sWorldState.GetAqPhase() != PHASE_5_DONE)
        return false;
    return true;
}

bool ProgressionMgr::EnterNextPhase()
{
    if (!CanEnterNextPhase())
        return false;
    return SetPhase(m_phase + 1, true);
}

uint32 ProgressionMgr::GetPhaseKillGoal(uint32 phase) const
{
    switch (phase)
    {
        case PROGRESSION_PHASE_1: return m_killGoalPhase1;
        case PROGRESSION_PHASE_2: return m_killGoalPhase2;
        case PROGRESSION_PHASE_3: return m_killGoalPhase3;
        case PROGRESSION_PHASE_4: return m_killGoalPhase4;
        case PROGRESSION_PHASE_5: return m_killGoalPhase5;
        default: return 0;
    }
}

char const* ProgressionMgr::GetPhaseName(uint32 phase) const
{
    switch (phase)
    {
        case PROGRESSION_PHASE_1: return "Phase 1: Molten Front";
        case PROGRESSION_PHASE_2: return "Phase 2: Black Dragonflight";
        case PROGRESSION_PHASE_3: return "Phase 3: Ahn'Qiraj War Effort";
        case PROGRESSION_PHASE_4: return "Phase 4: Scourge Invasion";
        case PROGRESSION_PHASE_5: return "Phase 5: The Dark Portal";
        default: return "Unknown";
    }
}

char const* ProgressionMgr::GetPhaseGoalText(uint32 phase) const
{
    switch (phase)
    {
        case PROGRESSION_PHASE_1: return "Kill Phase Blackrock and Phase Dark Iron";
        case PROGRESSION_PHASE_2: return "Kill Phase Dragon";
        case PROGRESSION_PHASE_3: return "Kill Phase Silithus in Silithus, or contribute at a Phase Envoy. Then the gong and the 10-hour war";
        case PROGRESSION_PHASE_4: return "Kill Phase Scourge in the Plaguelands";
        case PROGRESSION_PHASE_5: return "Kill Phase Demon in the Blasted Lands";
        default: return "";
    }
}

bool ProgressionMgr::CanEnterMap(Player* player, uint32 mapId) const
{
    if (!m_enabled)
        return true;
    if (player && player->IsGameMaster())
        return true;

    if (IsOutlandMap(mapId) && m_phase < PROGRESSION_PHASE_5)
        return false;

    switch (mapId)
    {
        case 469: // Blackwing Lair
        case 309: // Zul'Gurub
            return m_phase >= PROGRESSION_PHASE_2;
        case 509: // Ruins of Ahn'Qiraj
        case 531: // Temple of Ahn'Qiraj
            return AreAhnQirajGatesOpen();
        case 533: // Naxxramas
            return m_phase >= PROGRESSION_PHASE_4;
        default:
            return true;
    }
}

char const* ProgressionMgr::GetLockReason(uint32 mapId) const
{
    if (IsOutlandMap(mapId))
        return "Outland is sealed until the Dark Portal opens.";
    switch (mapId)
    {
        case 469: return "Blackwing Lair is still sealed.";
        case 309: return "Zul'Gurub is still sealed.";
        case 509:
        case 531: return "The gates of Ahn'Qiraj are still closed.";
        case 533: return "Naxxramas is still sealed.";
        default: return "This place is not yet open.";
    }
}

bool ProgressionMgr::IsPhaseCreature(uint32 entry) const
{
    return entry == PHASE_CREATURE_BLACKROCK || entry == PHASE_CREATURE_DARK_IRON ||
           entry == PHASE_CREATURE_DRAGON || entry == PHASE_CREATURE_SCOURGE ||
           entry == PHASE_CREATURE_DEMON || entry == PHASE_CREATURE_SILITHUS;
}

bool ProgressionMgr::IsPhaseCreatureActive(uint32 entry) const
{
    if (!IsPhaseCreature(entry))
        return true;
    if (!m_enabled)
        return false;

    switch (entry)
    {
        case PHASE_CREATURE_BLACKROCK:
        case PHASE_CREATURE_DARK_IRON:
            return m_phase == PROGRESSION_PHASE_1;
        case PHASE_CREATURE_DRAGON:
            return m_phase == PROGRESSION_PHASE_2;
        case PHASE_CREATURE_SILITHUS:
            return m_phase == PROGRESSION_PHASE_3;
        case PHASE_CREATURE_SCOURGE:
            return m_phase == PROGRESSION_PHASE_4;
        case PHASE_CREATURE_DEMON:
            return m_phase == PROGRESSION_PHASE_5;
        default:
            return false;
    }
}

bool ProgressionMgr::IsKillObjective(Creature* victim) const
{
    if (!victim || !m_enabled)
        return false;
    return IsPhaseSpawnActive(victim->GetDbGuid() ? victim->GetDbGuid() : victim->GetGUIDLow(), victim->GetEntry());
}

uint32 ProgressionMgr::GetPhaseSpawnCount(uint32 entry) const
{
    switch (entry)
    {
        case PHASE_CREATURE_BLACKROCK: return m_spawnBlackrock;
        case PHASE_CREATURE_DARK_IRON: return m_spawnDarkIron;
        case PHASE_CREATURE_DRAGON: return m_spawnDragon;
        case PHASE_CREATURE_SILITHUS: return m_spawnSilithus;
        case PHASE_CREATURE_SCOURGE: return m_spawnScourge;
        case PHASE_CREATURE_DEMON: return m_spawnDemon;
        default: return 0;
    }
}

void ProgressionMgr::LoadPhaseSpawnGuids()
{
    m_phaseSpawnGuids.clear();
    std::unique_ptr<QueryResult> result(WorldDatabase.Query("SELECT guid, id FROM creature WHERE id BETWEEN 910010 AND 910015 ORDER BY id, guid"));
    if (!result)
        return;

    do
    {
        Field* fields = result->Fetch();
        m_phaseSpawnGuids[fields[1].GetUInt32()].push_back(fields[0].GetUInt32());
    }
    while (result->NextRow());
}

bool ProgressionMgr::IsPhaseSpawnActive(uint32 guid, uint32 entry) const
{
    if (!IsPhaseCreatureActive(entry))
        return false;

    std::map<uint32, std::vector<uint32> >::const_iterator itr = m_phaseSpawnGuids.find(entry);
    if (itr == m_phaseSpawnGuids.end() || itr->second.empty())
        return false;

    uint32 available = uint32(itr->second.size());
    uint32 wanted = std::min(GetPhaseSpawnCount(entry), available);
    if (!wanted)
        return false;
    if (wanted >= available)
        return true;

    for (uint32 index = 0; index < available; ++index)
    {
        if (itr->second[index] != guid)
            continue;
        uint32 before = uint32((uint64(index) * wanted) / available);
        uint32 after = uint32((uint64(index + 1) * wanted) / available);
        return after > before;
    }
    return false;
}

void ProgressionMgr::RefreshPhaseCreatures() const
{
    sMapMgr.DoForAllMaps([this](Map* map)
    {
        if (!map)
            return;

        for (uint32 guid = PHASE_CREATURE_GUID_MIN; guid <= PHASE_CREATURE_GUID_MAX; ++guid)
        {
            Creature* creature = map->GetCreature(guid);
            if (!creature)
                continue;

            uint32 dbGuid = creature->GetDbGuid() ? creature->GetDbGuid() : guid;
            if (!IsPhaseSpawnActive(dbGuid, creature->GetEntry()))
            {
                if (creature->IsAlive())
                    creature->ForcedDespawn();
                creature->SetRespawnTime(10 * YEAR);
                creature->SaveRespawnTime();
            }
            else if (!creature->IsAlive() && creature->GetRespawnTime() > time(nullptr) + 180 * DAY)
            {
                creature->SetRespawnTime(0);
                creature->SaveRespawnTime();
                creature->Respawn();
            }
        }
    });
}

bool ProgressionMgr::AreAhnQirajGatesOpen() const
{
    if (!m_enabled)
        return true;
    if (m_phase > PROGRESSION_PHASE_3)
        return true;
    return m_phase == PROGRESSION_PHASE_3 && sWorldState.GetAqPhase() == PHASE_5_DONE;
}

void ProgressionMgr::OnPhaseProgressChanged()
{
    StartAhnQirajGongIfNeeded();
}

void ProgressionMgr::StartAhnQirajGongIfNeeded()
{
    if (!m_enabled || m_phase != PROGRESSION_PHASE_3)
        return;
    if (m_killCount < GetKillGoal())
        return;

    AQPhase aqPhase = sWorldState.GetAqPhase();
    if (aqPhase == PHASE_3_GONG_TIME || aqPhase == PHASE_4_10_HOUR_WAR || aqPhase == PHASE_5_DONE)
        return;

    sWorldState.HandleWarEffortPhaseTransition(PHASE_3_GONG_TIME);
    m_aqGongRemainingMs = m_aqAutoGongMinutes * MINUTE * IN_MILLISECONDS;
    Save();
    Announce("|cffffcc00[Progression]|r Ahn'Qiraj progress is complete. The Scarab Gong may now be struck.");
}

bool ProgressionMgr::IsRaidEndBoss(uint32 entry) const
{
    switch (entry)
    {
        case 11502: // Ragnaros
        case 10184: // Onyxia
        case 11583: // Nefarian
        case 14834: // Hakkar
        case 15727: // C'Thun
        case 15990: // Kel'Thuzad
            return true;
        default:
            return false;
    }
}

bool ProgressionMgr::HasRealPlayerCredit(Player* killer) const
{
    if (!killer)
        return false;
    if (killer->isRealPlayer())
        return true;

    Group* group = killer->GetGroup();
    if (!group)
        return false;

    for (GroupReference* itr = group->GetFirstMember(); itr; itr = itr->next())
    {
        Player* member = itr->getSource();
        if (member && member->isRealPlayer() && member->GetMapId() == killer->GetMapId())
            return true;
    }
    return false;
}

void ProgressionMgr::OnCreatureKill(Player* killer, Creature* victim)
{
    if (!m_enabled || !killer || !victim)
        return;

    if (IsRaidEndBoss(victim->GetEntry()))
    {
        if (!m_bossKillKills || !HasRealPlayerCredit(killer))
            return;
        if (!AddContribution(killer, m_bossKillKills))
            return;

        std::ostringstream msg;
        msg << "|cffffcc00[Progression]|r " << victim->GetName() << " has been slain. Progress: " << m_killCount << " / " << GetKillGoal() << ".";
        Announce(msg.str());
        return;
    }

    if (!IsKillObjective(victim))
        return;

    ++m_killCount;
    if ((m_killCount % 100) == 0)
        Save();
    OnPhaseProgressChanged();
}

bool ProgressionMgr::AddContribution(Player* player, uint32 amount)
{
    if (!m_enabled || !player || !amount)
        return false;
    if (m_phase < PROGRESSION_PHASE_1 || m_phase > PROGRESSION_PHASE_5)
        return false;

    uint32 goal = GetKillGoal();
    if (!goal || m_killCount >= goal)
        return false;

    m_killCount += amount;
    Save();
    OnPhaseProgressChanged();
    return true;
}

void ProgressionMgr::OnAhnQirajCompleted()
{
    if (!m_enabled || m_phase != PROGRESSION_PHASE_3)
        return;
    if (sWorldState.GetAqPhase() != PHASE_5_DONE)
        return;

    if (!m_aqGatesAnnounced)
    {
        m_aqGatesAnnounced = true;
        Announce("|cffffcc00[Progression]|r The gates of Ahn'Qiraj are open.");
    }
}

bool ProgressionMgr::SetPhase(uint32 phase, bool announce)
{
    if (phase < PROGRESSION_PHASE_1 || phase > PROGRESSION_PHASE_MAX)
        return false;

    uint32 oldPhase = m_phase;
    m_phase = phase;
    m_killCount = 0;
    m_phaseStartTime = uint32(time(nullptr));
    ApplyPhaseEffects(oldPhase, phase, announce);
    Save();
    return true;
}

void ProgressionMgr::SetKillCount(uint32 count)
{
    m_killCount = count;
    Save();
    OnPhaseProgressChanged();
}

void ProgressionMgr::ResetProgress(bool announce)
{
    sWorldState.ResetWarEffort();
    m_phase = PROGRESSION_PHASE_1;
    m_killCount = 0;
    m_phaseStartTime = uint32(time(nullptr));
    m_aqGongRemainingMs = 0;
    m_aqGatesAnnounced = false;
    RefreshOnlineMaxLevels();
    RefreshPhaseCreatures();

    HashMapHolder<Player>::MapType const& players = sObjectAccessor.GetPlayers();
    for (HashMapHolder<Player>::MapType::const_iterator itr = players.begin(); itr != players.end(); ++itr)
    {
        Player* player = itr->second;
        if (player && player->GetLevel() > GetMaxPlayerLevel())
            player->GiveLevel(GetMaxPlayerLevel());
    }

    Save();
    if (announce)
        Announce("|cffffcc00[Progression]|r Progress has been reset. Phase 1: Molten Front has begun.");
}

void ProgressionMgr::ApplyPhaseEffects(uint32 oldPhase, uint32 newPhase, bool announce)
{
    if (newPhase <= PROGRESSION_PHASE_3)
        sWorldState.ResetWarEffort();
    else if (sWorldState.GetAqPhase() != PHASE_5_DONE)
        sWorldState.HandleWarEffortPhaseTransition(PHASE_5_DONE);

    RefreshOnlineMaxLevels();
    RefreshPhaseCreatures();
    StartAhnQirajGongIfNeeded();

    if (announce && oldPhase != newPhase)
    {
        std::ostringstream msg;
        msg << "|cffffcc00[Progression]|r " << GetPhaseName(newPhase) << " has begun. Goal: " << GetPhaseGoalText(newPhase) << ".";
        Announce(msg.str());
    }
}

void ProgressionMgr::UpdateGongWait(uint32 diff)
{
    AQPhase aqPhase = sWorldState.GetAqPhase();
    if (aqPhase != PHASE_3_GONG_TIME || m_aqAutoGongMinutes == 0)
    {
        if (m_aqGongRemainingMs)
        {
            m_aqGongRemainingMs = 0;
            Save();
        }
        return;
    }

    if (!m_aqGongRemainingMs)
    {
        m_aqGongRemainingMs = m_aqAutoGongMinutes * MINUTE * IN_MILLISECONDS;
        Save();
        return;
    }

    if (m_aqGongRemainingMs <= diff)
    {
        m_aqGongRemainingMs = 0;
        sWorldState.HandleWarEffortPhaseTransition(PHASE_4_10_HOUR_WAR);
        Announce("The Scarab Gong has been struck. The Ahn'Qiraj war has begun!");
        Save();
    }
    else
        m_aqGongRemainingMs -= diff;
}

void ProgressionMgr::RefreshOnlineMaxLevels() const
{
    HashMapHolder<Player>::MapType const& players = sObjectAccessor.GetPlayers();
    for (HashMapHolder<Player>::MapType::const_iterator itr = players.begin(); itr != players.end(); ++itr)
    {
        if (Player* player = itr->second)
        {
            // The client field stays at the expansion cap so the experience bar remains visible.
            // The real level cap is enforced by Player::GetMaxAttainableLevel().
            player->SetUInt32Value(PLAYER_FIELD_MAX_LEVEL, sObjectMgr.GetMaxLevelForExpansion(player->GetSession()->GetExpansion()));
            player->SetUInt32Value(PLAYER_NEXT_LEVEL_XP, player->GetNextLevelXPForClient());
        }
    }
}

void ProgressionMgr::Announce(std::string const& text) const
{
    sWorld.SendServerMessage(SERVER_MSG_CUSTOM, text.c_str());
}

std::string ProgressionMgr::BuildStatusText() const
{
    std::ostringstream out;
    if (!m_enabled)
    {
        out << "Progression system is disabled.";
        return out.str();
    }

    out << GetPhaseName(m_phase) << "\n";
    out << "Goal: " << GetPhaseGoalText(m_phase) << "\n";

    if (m_phase < PROGRESSION_PHASE_MAX)
        out << "Progress: " << m_killCount << " / " << GetKillGoal() << "\n";
    else
        out << "Progress: " << m_killCount << " / " << GetKillGoal() << " (final phase)\n";

    if (m_phase == PROGRESSION_PHASE_3)
    {
        out << "Ahn'Qiraj war phase: " << uint32(sWorldState.GetAqPhase()) << "\n";
        if (sWorldState.GetAqPhase() == PHASE_3_GONG_TIME && m_aqAutoGongMinutes > 0 && m_aqGongRemainingMs)
            out << "Auto gong in: " << (m_aqGongRemainingMs / (MINUTE * IN_MILLISECONDS)) << " minutes\n";
        if (sWorldState.GetAqPhase() == PHASE_4_10_HOUR_WAR)
            out << "War remaining: " << (sWorldState.GetAqTimer() / (MINUTE * IN_MILLISECONDS)) << " minutes\n";
    }

    out << "Open now: Molten Core, Onyxia";
    if (m_phase >= PROGRESSION_PHASE_2)
        out << ", Blackwing Lair, Zul'Gurub";
    if (AreAhnQirajGatesOpen())
        out << ", Ahn'Qiraj";
    if (m_phase >= PROGRESSION_PHASE_4)
        out << ", Naxxramas";
    if (m_phase >= PROGRESSION_PHASE_5)
        out << ", Outland, level 70";
    out << "\n";

    out << "Still locked:";
    bool anyLocked = false;
    if (m_phase < PROGRESSION_PHASE_2)
    {
        out << " Blackwing Lair, Zul'Gurub";
        anyLocked = true;
    }
    if (!AreAhnQirajGatesOpen())
    {
        out << (anyLocked ? "," : "") << " Ahn'Qiraj";
        anyLocked = true;
    }
    if (m_phase < PROGRESSION_PHASE_4)
    {
        out << (anyLocked ? "," : "") << " Naxxramas";
        anyLocked = true;
    }
    if (m_phase < PROGRESSION_PHASE_5)
    {
        out << (anyLocked ? "," : "") << " Outland, level 70";
        anyLocked = true;
    }
    if (!anyLocked)
        out << " none";
    out << "\n";
    out << "Max level: " << GetMaxPlayerLevel();
    return out.str();
}

void ProgressionMgr::SendStatus(Player* player) const
{
    if (!player)
        return;

    ChatHandler handler(player);
    std::string text = BuildStatusText();
    std::istringstream stream(text);
    std::string line;
    while (std::getline(stream, line))
        handler.SendSysMessage(line.c_str());
}

ProgressionBotRole ProgressionMgr::GetBotRole(Player* bot) const
{
    if (!m_enabled || !bot || !m_botContributeEnabled)
        return PROGRESSION_ROLE_NORMAL;

    uint32 roll = bot->GetGUIDLow() % 100;
    if (roll < m_botObjectivePercent)
        return PROGRESSION_ROLE_OBJECTIVE;
    return PROGRESSION_ROLE_NORMAL;
}

bool ProgressionMgr::IsObjectiveBot(Player* bot) const
{
    return GetBotRole(bot) == PROGRESSION_ROLE_OBJECTIVE;
}

bool ProgressionMgr::GetObjectiveTeleport(Player* bot, uint32& mapId, float& x, float& y, float& z) const
{
    if (!bot)
        return false;

    struct Spot { uint32 map; float x; float y; float z; };
    static Spot const phase1[] = {
        {0, -8088.0f, -1898.0f, 134.0f}, // Phase Blackrock, Burning Steppes
        {0, -7584.0f, -1241.0f, 285.0f}, // Phase Blackrock, Blackrock Mountain
        {0, -7813.0f, -2193.0f, 133.0f}, // Phase Dark Iron, Burning Steppes
        {0, -6900.0f, -1200.0f, 241.0f}  // Phase Dark Iron, Searing Gorge
    };
    static Spot const phase2[] = {
        {0, -7980.0f, -1320.0f, 134.0f},
        {0, -8220.0f, -1170.0f, 143.0f},
        {0, -7950.0f, -900.0f, 131.0f},
        {0, -8120.0f, -1630.0f, 133.0f}
    };
    static Spot const phase4[] = {
        {0, 1700.0f, -1600.0f, 60.0f},
        {0, 2300.0f, -5300.0f, 90.0f},
        {0, 3230.0f, -4050.0f, 108.0f},
        {0, 1267.0f, -2556.0f, 94.0f}
    };
    static Spot const phase3[] = {
        {1, -7148.0f, 995.0f, 4.0f},
        {1, -7300.0f, 1100.0f, 10.0f},
        {1, -6900.0f, 850.0f, 5.0f}
    };
    static Spot const phase5[] = {
        {0, -11850.0f, -3200.0f, -15.0f},
        {0, -11100.0f, -3000.0f, 10.0f},
        {0, -10800.0f, -2800.0f, 20.0f}
    };

    Spot const* spots = nullptr;
    uint32 count = 0;
    switch (m_phase)
    {
        case PROGRESSION_PHASE_1: spots = phase1; count = 4; break;
        case PROGRESSION_PHASE_2: spots = phase2; count = 4; break;
        case PROGRESSION_PHASE_3: spots = phase3; count = 3; break;
        case PROGRESSION_PHASE_4: spots = phase4; count = 4; break;
        case PROGRESSION_PHASE_5: spots = phase5; count = 3; break;
        default: return false;
    }

    Spot const& spot = spots[bot->GetGUIDLow() % count];
    mapId = spot.map;
    x = spot.x;
    y = spot.y;
    z = spot.z;
    return true;
}
