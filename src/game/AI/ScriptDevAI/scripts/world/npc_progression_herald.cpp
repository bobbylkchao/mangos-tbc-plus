/* ScriptData
SDName: npc_progression_herald
SD%Complete: 100
SDComment: City herald showing progressive content unlock status
SDCategory: Custom
EndScriptData */

#include "AI/ScriptDevAI/include/sc_common.h"
#include "World/ProgressionMgr.h"

bool GossipHello_npc_progression_herald(Player* player, Creature* creature)
{
    player->ADD_GOSSIP_ITEM(GOSSIP_ICON_CHAT, "Show current world progress.", GOSSIP_SENDER_MAIN, GOSSIP_ACTION_INFO_DEF + 1);
    player->SEND_GOSSIP_MENU(player->GetGossipTextId(creature), creature->GetObjectGuid());
    return true;
}

bool GossipSelect_npc_progression_herald(Player* player, Creature* creature, uint32 /*sender*/, uint32 action)
{
    player->CLOSE_GOSSIP_MENU();
    if (action == GOSSIP_ACTION_INFO_DEF + 1)
        sProgressionMgr.SendStatus(player);
    return true;
}

void AddSC_npc_progression_herald()
{
    Script* pNewScript = new Script;
    pNewScript->Name = "npc_progression_herald";
    pNewScript->pGossipHello = &GossipHello_npc_progression_herald;
    pNewScript->pGossipSelect = &GossipSelect_npc_progression_herald;
    pNewScript->RegisterSelf();
}
