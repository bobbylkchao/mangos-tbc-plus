/*
 * This file is part of the CMaNGOS Project. See AUTHORS file for Copyright information
 *
 * This program is free software; you can redistribute it and/or modify
 * it under the terms of the GNU General Public License as published by
 * the Free Software Foundation; either version 2 of the License, or
 * (at your option) any later version.
 */

#ifndef MANGOS_PROGRESSION_MGR_H
#define MANGOS_PROGRESSION_MGR_H

#include "Policies/Singleton.h"
#include "Common.h"
#include <map>
#include <string>
#include <vector>

class Player;
class Creature;
class Unit;

enum ProgressionPhase
{
    PROGRESSION_PHASE_1 = 1, // Level 60, MC + Onyxia
    PROGRESSION_PHASE_2 = 2, // BWL + Zul'Gurub
    PROGRESSION_PHASE_3 = 3, // Ahn'Qiraj war effort
    PROGRESSION_PHASE_4 = 4, // Naxxramas
    PROGRESSION_PHASE_5 = 5, // Level 70, Outland, Karazhan, Gruul, Magtheridon
    PROGRESSION_PHASE_6 = 6, // Serpentshrine Cavern, Tempest Keep
    PROGRESSION_PHASE_7 = 7, // Hyjal, Black Temple, Zul'Aman
    PROGRESSION_PHASE_8 = 8, // Quel'Danas, Magisters' Terrace, Sunwell Plateau
    PROGRESSION_PHASE_MAX = 8
};

enum ProgressionBotRole
{
    PROGRESSION_ROLE_NORMAL = 0,
    PROGRESSION_ROLE_OBJECTIVE,
    PROGRESSION_ROLE_TAILORING,
    PROGRESSION_ROLE_SKINNING,
    PROGRESSION_ROLE_MINING,
    PROGRESSION_ROLE_HERBALISM,
    PROGRESSION_ROLE_FISHING
};

class ProgressionMgr
{
    public:
        ProgressionMgr();

        void LoadConfig();
        void Load();
        void Save();
        void Update(uint32 diff);

        bool IsEnabled() const { return m_enabled; }
        uint32 GetPhase() const { return m_phase; }
        uint32 GetMaxPlayerLevel() const;
        uint32 GetKillCount() const { return m_killCount; }
        uint32 GetKillGoal() const;
        char const* GetCurrentPhaseName() const;
        char const* GetCurrentPhaseGoalText() const;
        bool CanEnterNextPhase() const;
        bool EnterNextPhase();

        bool CanEnterMap(Player* player, uint32 mapId) const;
        bool CanEnterZone(Player* player, uint32 zoneId) const;
        char const* GetLockReason(uint32 mapId) const;
        char const* GetZoneLockReason(uint32 zoneId) const;
        bool IsTbcContentMap(uint32 mapId) const;

        void OnCreatureKill(Player* killer, Creature* victim);
        bool AddContribution(Player* player, uint32 amount);
        void OnAhnQirajCompleted();

        bool SetPhase(uint32 phase, bool announce = true);
        void SetKillCount(uint32 count);
        void ResetProgress(bool announce = true);

        void SendStatus(Player* player) const;
        std::string BuildStatusText() const;

        uint32 GetBotObjectivePercent() const { return m_botObjectivePercent; }
        bool IsBotContributeEnabled() const { return m_botContributeEnabled; }
        bool AreAhnQirajGatesOpen() const;
        uint32 GetContributeGold() const { return m_contributeGold; }
        uint32 GetContributeRunecloth() const { return m_contributeRunecloth; }
        uint32 GetContributeKills() const { return m_contributeKills; }
        uint32 GetBossKillRaid() const { return m_bossKillRaid; }
        uint32 GetBossKillDungeon() const { return m_bossKillDungeon; }
        uint32 GetAQWarHours() const { return m_aqWarHours; }
        uint32 GetAQAutoGongMinutes() const { return m_aqAutoGongMinutes; }

        ProgressionBotRole GetBotRole(Player* bot) const;
        bool IsObjectiveBot(Player* bot) const;
        bool GetObjectiveTeleport(Player* bot, uint32& mapId, float& x, float& y, float& z) const;
        bool IsKillObjective(Creature* victim) const;
        bool IsAhnQirajWarActive() const;
        bool IsAhnQirajWarTarget(Creature* creature) const;
        bool IsPhaseCreature(uint32 entry) const;
        bool IsPhaseCreatureActive(uint32 entry) const;
        bool IsPhaseSpawnActive(uint32 guid, uint32 entry) const;
        void RefreshPhaseCreatures() const;

    private:
        void ApplyPhaseEffects(uint32 oldPhase, uint32 newPhase, bool announce);
        void Announce(std::string const& text) const;
        void RefreshOnlineMaxLevels() const;
        uint32 GetPhaseKillGoal(uint32 phase) const;
        char const* GetPhaseName(uint32 phase) const;
        char const* GetPhaseGoalText(uint32 phase) const;
        void StartAhnQirajGongIfNeeded();
        void UpdateGongWait(uint32 diff);
        void OnPhaseProgressChanged();
        void LoadPhaseSpawnGuids();
        uint32 GetPhaseSpawnCount(uint32 entry) const;
        uint32 GetBossKillCredit(Creature* victim) const;
        Player* GetBossCreditPlayer(Player* killer, Creature* victim) const;

        bool m_enabled;
        bool m_resetOnLoad;
        uint32 m_forcePhase;
        uint32 m_phase;
        uint32 m_killCount;
        uint32 m_phaseStartTime;
        uint32 m_saveTimer;
        uint32 m_announceTimer;
        uint32 m_aqGongRemainingMs;
        bool m_aqGatesAnnounced;

        uint32 m_killGoalPhase1;
        uint32 m_killGoalPhase2;
        uint32 m_killGoalPhase3;
        uint32 m_killGoalPhase4;
        uint32 m_killGoalPhase5;
        uint32 m_killGoalPhase6;
        uint32 m_killGoalPhase7;
        uint32 m_killGoalPhase8;

        bool m_botContributeEnabled;
        uint32 m_botObjectivePercent;
        uint32 m_contributeGold;
        uint32 m_contributeRunecloth;
        uint32 m_contributeKills;
        uint32 m_bossKillRaid;
        uint32 m_bossKillDungeon;
        uint32 m_aqWarHours;
        uint32 m_aqAutoGongMinutes;

        uint32 m_spawnBlackrock;
        uint32 m_spawnDarkIron;
        uint32 m_spawnDragon;
        uint32 m_spawnSilithus;
        uint32 m_spawnScourge;
        uint32 m_spawnDemon;
        uint32 m_spawnOutland;
        uint32 m_spawnCoilfang;
        uint32 m_spawnShadowmoon;
        uint32 m_spawnSunwell;
        std::map<uint32, std::vector<uint32> > m_phaseSpawnGuids;
};

#define sProgressionMgr MaNGOS::Singleton<ProgressionMgr>::Instance()

#endif
