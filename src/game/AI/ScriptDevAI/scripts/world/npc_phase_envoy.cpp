/* ScriptData
SDName: npc_phase_envoy
SD%Complete: 100
SDComment: City NPC for real players to contribute gold or runecloth to the current phase
SDCategory: Custom
EndScriptData */

#include "AI/ScriptDevAI/include/sc_common.h"
#include "Chat/Chat.h"
#include "Entities/Player.h"
#include "Globals/SharedDefines.h"
#include "Server/WorldSession.h"
#include "World/ProgressionMgr.h"
#include "World/WorldState.h"

#include <sstream>
#include <string>

namespace
{
    uint32 const RUNECLOTH_ITEM = 14047;

    uint32 const ACTION_SHOW = GOSSIP_ACTION_INFO_DEF + 10;
    uint32 const ACTION_GOLD = GOSSIP_ACTION_INFO_DEF + 1;
    uint32 const ACTION_CLOTH = GOSSIP_ACTION_INFO_DEF + 2;
    uint32 const ACTION_NEXT = GOSSIP_ACTION_INFO_DEF + 3;
    uint32 const ACTION_NEXT_CONFIRM = GOSSIP_ACTION_INFO_DEF + 4;

    bool IsGameMasterAccount(Player* player)
    {
        return player && player->GetSession() && player->GetSession()->GetSecurity() >= SEC_GAMEMASTER;
    }

    void AddStatusItems(Player* player)
    {
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, sProgressionMgr.GetCurrentPhaseName(), GOSSIP_SENDER_MAIN, ACTION_SHOW);

        std::string goal = std::string("Goal: ") + sProgressionMgr.GetCurrentPhaseGoalText();
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, goal.c_str(), GOSSIP_SENDER_MAIN, ACTION_SHOW);

        std::ostringstream progress;
        progress << "Progress: " << sProgressionMgr.GetKillCount() << " / " << sProgressionMgr.GetKillGoal();
        if (sProgressionMgr.GetPhase() >= PROGRESSION_PHASE_MAX)
            progress << " (final phase)";
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, progress.str().c_str(), GOSSIP_SENDER_MAIN, ACTION_SHOW);

        if (sProgressionMgr.GetPhase() == PROGRESSION_PHASE_3)
        {
            AQPhase aqPhase = sWorldState.GetAqPhase();
            if (aqPhase == PHASE_3_GONG_TIME)
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Ahn'Qiraj: the Scarab Gong may now be struck.", GOSSIP_SENDER_MAIN, ACTION_SHOW);
            else if (aqPhase == PHASE_4_10_HOUR_WAR)
            {
                std::ostringstream war;
                war << "Ahn'Qiraj war remaining: " << (sWorldState.GetAqTimer() / (MINUTE * IN_MILLISECONDS)) << " minutes";
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, war.str().c_str(), GOSSIP_SENDER_MAIN, ACTION_SHOW);
            }
            else if (aqPhase == PHASE_5_DONE)
                player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Ahn'Qiraj: the gates are open.", GOSSIP_SENDER_MAIN, ACTION_SHOW);
        }

        if (sProgressionMgr.CanEnterNextPhase())
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "The current phase is ready for the next phase.", GOSSIP_SENDER_MAIN, ACTION_SHOW);
        else if (sProgressionMgr.GetKillCount() >= sProgressionMgr.GetKillGoal() && sProgressionMgr.GetPhase() < PROGRESSION_PHASE_MAX)
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "The current phase goal is complete.", GOSSIP_SENDER_MAIN, ACTION_SHOW);
    }

    void SendEnvoyMenu(Player* player, Creature* creature)
    {
        AddStatusItems(player);

        if (sProgressionMgr.GetKillCount() < sProgressionMgr.GetKillGoal())
        {
            std::string killText = std::to_string(sProgressionMgr.GetContributeKills());
            std::string goldText = "Contribute " + std::to_string(sProgressionMgr.GetContributeGold()) + " gold. This counts as " + killText + " kills.";
            std::string clothText = "Contribute " + std::to_string(sProgressionMgr.GetContributeRunecloth()) + " Runecloth. This counts as " + killText + " kills.";
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, goldText.c_str(), GOSSIP_SENDER_MAIN, ACTION_GOLD);
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, clothText.c_str(), GOSSIP_SENDER_MAIN, ACTION_CLOTH);
        }

        if (IsGameMasterAccount(player) && sProgressionMgr.CanEnterNextPhase())
            player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Enter Next Phase", GOSSIP_SENDER_MAIN, ACTION_NEXT);

        player->SEND_GOSSIP_MENU(player->GetGossipTextId(creature), creature->GetObjectGuid());
    }

    bool CanContribute(Player* player, Creature* creature)
    {
        ChatHandler handler(player);
        if (!player->isRealPlayer())
        {
            handler.PSendSysMessage("Only players can contribute.");
            return false;
        }
        if (!sProgressionMgr.IsEnabled())
        {
            handler.PSendSysMessage("Progression is disabled.");
            return false;
        }
        if (sProgressionMgr.GetKillCount() >= sProgressionMgr.GetKillGoal())
        {
            handler.PSendSysMessage("The current phase goal is already complete.");
            return false;
        }
        if (!sProgressionMgr.GetContributeKills())
        {
            handler.PSendSysMessage("Contributions are disabled.");
            return false;
        }
        return creature != nullptr;
    }
}

bool GossipHello_npc_phase_envoy(Player* player, Creature* creature)
{
    SendEnvoyMenu(player, creature);
    return true;
}

bool GossipSelect_npc_phase_envoy(Player* player, Creature* creature, uint32 /*sender*/, uint32 action)
{
    player->GetPlayerMenu()->ClearMenus();

    if (action == ACTION_SHOW)
    {
        SendEnvoyMenu(player, creature);
        return true;
    }

    if (action == ACTION_NEXT)
    {
        if (!IsGameMasterAccount(player) || !sProgressionMgr.CanEnterNextPhase())
        {
            SendEnvoyMenu(player, creature);
            return true;
        }

        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Confirm: enter the next phase.", GOSSIP_SENDER_MAIN, ACTION_NEXT_CONFIRM);
        player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Cancel", GOSSIP_SENDER_MAIN, ACTION_SHOW);
        player->SEND_GOSSIP_MENU(player->GetGossipTextId(creature), creature->GetObjectGuid());
        return true;
    }

    if (action == ACTION_NEXT_CONFIRM)
    {
        ChatHandler handler(player);
        if (!IsGameMasterAccount(player))
        {
            handler.PSendSysMessage("Only a Game Master can enter the next phase.");
            SendEnvoyMenu(player, creature);
            return true;
        }
        if (!sProgressionMgr.EnterNextPhase())
        {
            handler.PSendSysMessage("The next phase is not ready yet.");
            SendEnvoyMenu(player, creature);
            return true;
        }
        handler.PSendSysMessage("Entered %s.", sProgressionMgr.GetCurrentPhaseName());
        SendEnvoyMenu(player, creature);
        return true;
    }

    player->CLOSE_GOSSIP_MENU();
    if (!CanContribute(player, creature))
        return true;

    ChatHandler handler(player);
    uint32 goldCost = sProgressionMgr.GetContributeGold();
    uint32 clothCost = sProgressionMgr.GetContributeRunecloth();
    if (action == ACTION_GOLD)
    {
        uint64 cost = uint64(goldCost) * GOLD;
        if (cost > 0x7FFFFFFF || player->GetMoney() < cost)
        {
            handler.PSendSysMessage("You need %u gold.", goldCost);
            return true;
        }
        player->ModifyMoney(-int32(cost));
    }
    else if (action == ACTION_CLOTH)
    {
        if (!player->HasItemCount(RUNECLOTH_ITEM, clothCost))
        {
            handler.PSendSysMessage("You need %u Runecloth.", clothCost);
            return true;
        }
        player->DestroyItemCount(RUNECLOTH_ITEM, clothCost, true);
    }
    else
        return true;

    if (!sProgressionMgr.GetContributeKills() || !sProgressionMgr.AddContribution(player, sProgressionMgr.GetContributeKills()))
    {
        if (action == ACTION_GOLD)
            player->ModifyMoney(int32(uint64(goldCost) * GOLD));
        else
            player->StoreNewItemInBestSlots(RUNECLOTH_ITEM, clothCost);
        handler.PSendSysMessage("The contribution could not be accepted.");
        return true;
    }

    handler.PSendSysMessage("Contribution accepted. Phase progress: %u / %u.", sProgressionMgr.GetKillCount(), sProgressionMgr.GetKillGoal());
    return true;
}

void AddSC_npc_phase_envoy()
{
    Script* pNewScript = new Script;
    pNewScript->Name = "npc_phase_envoy";
    pNewScript->pGossipHello = &GossipHello_npc_phase_envoy;
    pNewScript->pGossipSelect = &GossipSelect_npc_phase_envoy;
    pNewScript->RegisterSelf();
}
