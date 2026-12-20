// The Medabots in a battle (gBattleBots, 6 records: 0-2 player, 3-5 opponent): team setup from the
// player's Medals and parts, opponent setup, then each turn's action processing, part and Medaforce
// selection and the AI's part order. Called from battle/robattle and battle/prebattle.

#include "global.h"
#include "constants/medals.h"
#include "constants/story.h"

static void copy_player_medals_to_battle_bots(void);
static u32 battle_dispatch_action_by_type(u32 rec);
static u32 opponent_medaforce_locked(u32 rec);
static u32 battle_part_unusable(u32 rec, u32 part);

void clear_battle_bot_array(void) {
    mem_fill8((u8 *)gBattleBots, 6 * sizeof(struct BattleBot), 0);
}

void count_active_battle_bots(void) {
    u32 i;
    u32 n;

    for (i = 0, n = 0; i <= 2; i++) {
        if (gBattleWork.teamPicks[i])
            n++;
    }
    gBattleWork.teamCount = n;
    // Koishimaru (J 0x0801548C): tantos adversarios quanto o time do jogador
    if (gFieldWork.battle_id == BATTLE_KOISHIMARU)
        gBattleWork.opponentCount = n;
    gBattleWork.loadedOpponents = gBattleWork.opponentCount;
}

static u32 koishimaru_medal_level(u32 level) {
    level = level * 3 / 2;
    return level > 100 ? 100 : level;
}

// Koishimaru (J 0x0801C6E0, chamada no lugar de init_opponent_bots): copia o registro inteiro de cada Medabot do
// jogador (Medalha, pecas ja carregadas, Medaforce) para o adversario; a rotacao zerada deixa a IA escolher e o nivel
// da Medalha sobe 50%. Os encounterBots (tela de depois da luta) recebem as mesmas pecas e Medalha.
void koishimaru_copy_team(void) {
    u32 i;
    u32 k;

    for (i = 0; i < gBattleWork.loadedOpponents && i < 3; i++) {
        gBattleWork.encounterBots[i].parts[0] = gBattleBots[i].head;
        gBattleWork.encounterBots[i].parts[1] = gBattleBots[i].rightArm;
        gBattleWork.encounterBots[i].parts[2] = gBattleBots[i].leftArm;
        gBattleWork.encounterBots[i].parts[3] = gBattleBots[i].legs;
        gBattleWork.encounterBots[i].medal = gBattleBots[i].medal.graphicId;
        gBattleWork.encounterBots[i].medalLevel = koishimaru_medal_level(gBattleBots[i].medal.level);
        for (k = 0; k < 4; k++)
            gBattleWork.encounterBots[i].rotation[k] = 0;
        gBattleWork.encounterBots[i].rotationLen = 0;
    }
    for (i = 0; i < 3; i++)
        copy_bytes(&gBattleBots[i], &gBattleBots[i + 3], sizeof(struct BattleBot));
    for (i = 3; i <= 5; i++) {
        for (k = 0; k < 8; k++)
            gBattleBots[i].medal.rotation[k] = 0;
        gBattleBots[i].index = i;
        gBattleBots[i].medal.rotationPos = 0;
        gBattleBots[i].medal.level = koishimaru_medal_level(gBattleBots[i].medal.level);
    }
}

void battle_setup_team_bots(void) {
    copy_player_medals_to_battle_bots();
    copy_team_slots_to_battle_bots();
    battle_bots_load_parts(0, gBattleWork.teamCount);
}

static void copy_player_medals_to_battle_bots(void) {
    u32 i;

    for (i = 0; i < gBattleWork.teamCount; i++)
        copy_bytes(&gMedals[find_medal_slot_by_id(gTeamSlots[gBattleWork.teamPicks[i] & 0xF].medal) - 1],
                   &gBattleBots[i], 0x40);
}

void copy_team_slots_to_battle_bots(void) {
    u32 i;

    for (i = 0; i < gBattleWork.teamCount; i++)
        copy_bytes(&gTeamSlots[gBattleWork.teamPicks[i] & 0xF], &gBattleBots[i].teamState, sizeof(struct TeamSlot));
}

void battle_bots_load_parts(u32 rec, u32 n) {
    u32 i;

    for (i = 0; i < n; rec++, i++) {
        gBattleBots[rec].index = rec;
        gBattleBots[rec].present = 1;
        load_part_data(gBattleBots[rec].head, 0, &gGameWork.partAbility);
        copy_bytes(&gGameWork.partAbility, gBattleBots[rec].parts[0].data, 0xD);
        gBattleBots[rec].parts[0].headUses = gBattleBots[rec].parts[0].data[8];
        gBattleBots[rec].parts[0].armor = gBattleBots[rec].parts[0].data[4];
        gBattleBots[rec].parts[0].partId = gBattleBots[rec].head;
        load_part_data(gBattleBots[rec].rightArm, 1, &gGameWork.partAbility);
        copy_bytes(&gGameWork.partAbility, gBattleBots[rec].parts[1].data, 0xD);
        gBattleBots[rec].parts[1].armor = gBattleBots[rec].parts[1].data[4];
        gBattleBots[rec].parts[1].partId = gBattleBots[rec].rightArm;
        load_part_data(gBattleBots[rec].leftArm, 2, &gGameWork.partAbility);
        copy_bytes(&gGameWork.partAbility, gBattleBots[rec].parts[2].data, 0xD);
        gBattleBots[rec].parts[2].armor = gBattleBots[rec].parts[2].data[4];
        gBattleBots[rec].parts[2].partId = gBattleBots[rec].leftArm;
        load_part_data(gBattleBots[rec].legs, 3, &gGameWork.partAbility);
        copy_bytes(&gGameWork.partAbility, gBattleBots[rec].parts[3].data, 0xD);
        copy_bytes(&gBattleBots[rec].parts[3].data[4], &gBattleBots[rec].parts[3].armor, 6);
        gBattleBots[rec].parts[3].partId = gBattleBots[rec].legs;
    }
}

void init_opponent_bots(void) {
    u32 i;

    for (i = 0; i < gBattleWork.loadedOpponents; i++)
        init_enemy_bot_medal(i);
    init_opponent_bot_slots();
    battle_bots_load_parts(3, gBattleWork.loadedOpponents);
}

void init_enemy_bot_medal(u8 i) {
    u32 k;
    u32 skill_level;
    u32 lvl;

    copy_bytes_short(gMedalRecords[gBattleWork.encounterBots[i].medal], &gGameWork.partAbility, 16);
    gBattleBots[i + 3].medal.flags = MEDAL_FLAG_OWNED;
    gBattleBots[i + 3].medal.graphicId = (&gGameWork.partAbility)[0];
    gBattleBots[i + 3].medal.attribute = (&gGameWork.partAbility)[1];
    gBattleBots[i + 3].medal.level = gBattleWork.encounterBots[i].medalLevel;
    gBattleBots[i + 3].medal.aimSkillType = (&gGameWork.partAbility)[2];
    gBattleBots[i + 3].medal.compatibility = (&gGameWork.partAbility)[7];
    gBattleBots[i + 3].medal.rotationLen = gBattleWork.encounterBots[i].rotationLen;
#if NUM_MEDABOTS > 252
    // nome pelo id completo da cabeca (byte alto em gEncounterPartHi, como em init_opponent_bot_slots)
    copy_bytes_short((const void *)gMedabotNames[encounter_part_id(i, 0)], gBattleBots[i + 3].medal.name, 0xE);
#else
    copy_bytes_short((const void *)gMedabotNames[gBattleWork.encounterBots[i].parts[0]], gBattleBots[i + 3].medal.name,
                     0xE);
#endif
    for (k = 0; k <= 3; k++) {
        gBattleBots[i + 3].medal.rotation[k * 2] = gBattleWork.encounterBots[i].rotation[k] >> 4;
        gBattleBots[i + 3].medal.rotation[k * 2 + 1] = gBattleWork.encounterBots[i].rotation[k] & 0xF;
    }
    for (k = 0; k <= 7; k++) {
        skill_level = gMedalAttributeBaseSkills[gBattleBots[i + 3].medal.attribute * 8 + k];
        lvl = gBattleBots[i + 3].medal.level >> 1;
        if (lvl)
            skill_level *= lvl;
        if (skill_level == 0)
            skill_level = 1;
        else if (skill_level > 100)
            skill_level = 100;
        gBattleBots[i + 3].medal.skillLevel[k] = skill_level;
    }
}

#if NUM_MEDABOTS > 252
// Id completo da peca k do inimigo i: o grupo guarda 1 byte por peca; o byte alto vem de gEncounterPartHi (por grupo e
// registro) ou, no inimigo curinga ja sorteado (EXP_ENCOUNTER_MIX), de fillerB.
u32 encounter_part_id(u32 i, u32 k) {
    // Koishimaru depois da luta: o adversario e o time do jogador (id inteiro; os encounterBots so tem o byte baixo)
    if (gFieldWork.battle_id == BATTLE_KOISHIMARU && gGameWork.battleOver)
        return k == 0 ? gBattleBots[i + 3].head : k == 1 ? gBattleBots[i + 3].rightArm
             : k == 2 ? gBattleBots[i + 3].leftArm : gBattleBots[i + 3].legs;
    return gBattleWork.encounterBots[i].parts[k] +
           ((gEncounterPartHi[gFieldWork.battle_id * 3 + i] | gBattleWork.encounterBots[i].fillerB) << 8);
}
#endif

void init_opponent_bot_slots(void) {
    u32 i;

    for (i = 0; i < gBattleWork.loadedOpponents; i++) {
        gBattleBots[i + 3].teamState = 3;
        load_part_data(gBattleWork.encounterBots[i].parts[0], 0, &gGameWork.partAbility);
        gBattleBots[i + 3].gender = (&gGameWork.partAbility)[3];
        gBattleBots[i + 3].medalId = gBattleBots[i + 3].medal.graphicId;
#if NUM_MEDABOTS > 252
        {   // grupos de inimigos guardam 1 byte por peca: o byte alto vem de gEncounterPartHi[grupo][registro]
            gBattleBots[i + 3].head = encounter_part_id(i, 0);
            gBattleBots[i + 3].rightArm = encounter_part_id(i, 1);
            gBattleBots[i + 3].leftArm = encounter_part_id(i, 2);
            gBattleBots[i + 3].legs = encounter_part_id(i, 3);
            load_part_data(gBattleBots[i + 3].head, 0, &gGameWork.partAbility);
            gBattleBots[i + 3].gender = (&gGameWork.partAbility)[3];
        }
#else
        gBattleBots[i + 3].head = gBattleWork.encounterBots[i].parts[0];
        gBattleBots[i + 3].rightArm = gBattleWork.encounterBots[i].parts[1];
        gBattleBots[i + 3].leftArm = gBattleWork.encounterBots[i].parts[2];
        gBattleBots[i + 3].legs = gBattleWork.encounterBots[i].parts[3];
#endif
    }
}

void battle_pick_all_ai_targets(void) {
    u32 i;

    if (gGameWork.skipBotSetup != 1 || gLinkPlayerId == 0) {
        for (i = 0; i <= 5; i++) {
            if (gBattleBots[i].teamState)
                ai_pick_bot_targets(i);
        }
    } else {
        for (i = 3; i <= 5; i++) {
            if (gBattleBots[i].teamState)
                ai_pick_bot_targets(i);
        }
        for (i = 0; i <= 2; i++) {
            if (gBattleBots[i].teamState)
                ai_pick_bot_targets(i);
        }
    }
}

void battle_process_bot_actions_for_side(u32 side) {
    u32 i;
    u32 rec;

    for (i = 0; i <= 2; i++) {
        rec = side + i;
        if (gBattleBots[side + i].teamState && battle_dispatch_action_by_type(rec))
            select_bot_battle_action(rec);
    }
}

// Picks a bot's next action: a confused one (Confusion) always gets an AI pick (select_bot_battle_action), others
// follow their Medal's rotation (battle_dispatch_action_by_type) and fall back to the AI.
void process_bot_battle_turn(u32 rec) {
    if (gBattleBots[rec].statusType == SKILL_CONFUSION)
        select_bot_battle_action(rec);
    else if (battle_dispatch_action_by_type(rec))
        select_bot_battle_action(rec);
}

#if EXP_MEDACHANGE
static void bot_drives_set(u32 rec, u32 on);

// 1 if one of the form's three Drives has a use now: the pick looks at the Drives as if rec were in the form, and the
// parts (their targets included) come back as they were. With none (a lone bot whose form only guards) the AI would
// just charge in the form.
static u32 ai_form_has_use(u32 rec) {
    struct BattlePart saved[3];
    u32 k, use = 0;

    copy_bytes(gBattleBots[rec].parts, saved, sizeof(saved));
    bot_drives_set(rec, 1);
    ai_pick_bot_targets(rec);
    for (k = 1; k <= 3; k++)
        if (!battle_part_unusable(rec, k))
            use = 1;
    copy_bytes(saved, gBattleBots[rec].parts, sizeof(saved));
    return use;
}

// The AI takes the Medachange as the player does: Charge MF of the MF cross (robattle_command_commit), carried out at
// its turn by action_phase_charge_check. Opponents only, held back as their Medaforce is early in the story; never in a
// link battle (the other side's choices come by the cable, and the two machines must roll alike). bot_can_medachange
// asks for the full gauge. roll: half the time, as the AI's Medaforce.
static u32 ai_takes_medachange(u32 rec, u32 roll) {
    if (rec <= 2 || gGameWork.skipBotSetup == 1 || BOT_IN_FORM(rec) || opponent_medaforce_locked(rec) ||
        !bot_can_medachange(rec) || (roll && !(rng_next_byte() & 1)) || !ai_form_has_use(rec))
        return 0;
    battle_bot_select_part(rec, 0);
    gBattleBots[rec].medachangePending = 1;
    return 1;
}
#endif

static u32 battle_dispatch_action_by_type(u32 rec) {
    u32 type = gBattleBots[rec].medal.rotation[gBattleBots[rec].medal.rotationPos];

    switch (type) {
    case 0:
        return 1;
    case 1:
    case 2:
    case 3:
        if (battle_part_unusable(rec, type))
            return 1;
        battle_bot_select_part(rec, type);
        return 0;
    case 4:
#if EXP_MEDACHANGE
        if (ai_takes_medachange(rec, 0)) // the gauge is full: there is nothing left to charge
            return 0;
#endif
        battle_bot_select_part(rec, 0);
        return 0;
    case 5:
    case 6:
    case 7:
        if (check_medaforce_availability(rec, type - 5, 0))
            return 1;
        return 0;
    }
}

void battle_bot_advance_rotation(u32 rec) {
    if (++gBattleBots[rec].medal.rotationPos == 8)
        gBattleBots[rec].medal.rotationPos = gBattleBots[rec].medal.rotationLen;
}

static void battle_advance_all_rotations(void) {
    u32 i;

    for (i = 0; i <= 5; i++) {
        if (gBattleBots[i].teamState)
            battle_bot_advance_rotation(i);
    }
}

void select_bot_battle_action(u32 rec) {
    u32 i;

#if EXP_MEDACHANGE
    if (ai_takes_medachange(rec, 1))
        return;
#endif
    if (gBattleBots[rec].medaforceGauge == 0x50 && (rng_next_byte() & 1) && !check_medaforce_availability(rec, 0, 1))
        return;
    battle_ai_roll_part_order();
    for (i = 0; i <= 3; i++) {
        if (gBattleWork.partIds[i] == 0xFF) {
            battle_bot_select_part(rec, 0);
            return;
        }
        if (!battle_part_unusable(rec, gBattleWork.partIds[i])) {
            battle_bot_select_part(rec, gBattleWork.partIds[i]);
            return;
        }
    }
    battle_bot_select_part(rec, 0);
}

// Effect B type 0x2B disables the part in statusPart.
u32 part_blocked_by_effect(u32 rec, u32 part) {
    if (gBattleBots[rec].statusType == SKILL_IMPAIR && gBattleBots[rec].statusPart == part)
        return 1;
    return 0;
}

static u32 head_out_of_uses(u32 rec, u32 part) {
    if (part == 1 && gBattleBots[rec].parts[0].headUses == 0)
        return 1;
    return 0;
}

static u32 part_is_broken(u32 rec, u32 part) {
    if (gBattleBots[rec].parts[part - 1].armor == 0)
        return 1;
    return 0;
}

// Side index (0 team, 1 opponents) of record a, or of the opposite side when b is nonzero.
u32 bot_side_index(u32 rec, u32 opposite) {
    if (opposite == 0) {
        if (rec <= 2)
            return 0;
        return 1;
    }
    if (rec <= 2)
        return 1;
    return 0;
}

void battle_bot_select_part(u32 rec, u32 part) {
    gBattleBots[rec].chosenAction = part;
#if EXP_MEDACHANGE
    gBattleBots[rec].medachangePending = 0; // an earlier choice that was never carried out
#endif
    if (part == 0)
        return;
    if (part <= 3) {
        gBattleBots[rec].targetBot = gBattleBots[rec].parts[part - 1].aiTargetBot;
        gBattleBots[rec].targetPart = gBattleBots[rec].parts[part - 1].aiTargetPart;
    }
}

u32 check_medaforce_availability(u32 rec, u32 slot, u32 random) {
    u32 i;

    if (opponent_medaforce_locked(rec) || gBattleWork.medaforceBlocked || gBattleBots[rec].medaforceGauge != 0x50)
        return 1;
    if (random)
        slot = rng_random_slot();
    for (i = 0; i <= 2; i++) {
        if (slot == 0) {
            if (gBattleBots[rec].medal.level > 9) {
                battle_bot_select_medaforce(rec, 0);
                return 0;
            }
            if (!random)
                return 1;
        }
        if (slot == 1) {
            if (gBattleBots[rec].medal.level > 29) {
                battle_bot_select_medaforce(rec, 1);
                return 0;
            }
            if (!random)
                return 1;
        }
        if (slot == 2) {
            if (gBattleBots[rec].medal.level > 59) {
                battle_bot_select_medaforce(rec, 2);
                return 0;
            }
            if (!random)
                return 1;
        }
        if (slot == 0)
            return 1;
        slot--;
    }
}

// Opponents can't use Medaforce before Medabot Island (records 0-2 always can).
static u32 opponent_medaforce_locked(u32 rec) {
    if (rec <= 2 || gFieldWork.story_phase > STORY_PHASE_MT_ODORO)
        return 0;
    return 1;
}

void battle_bot_select_medaforce(u32 rec, u32 part) {
    copy_bytes_short(&gMedalMedaforceIds[gBattleBots[rec].medal.graphicId * 3], &gGameWork.partAbility, 3);
    copy_bytes_short(&gMedaforceRecords[(&gGameWork.partAbility)[part] * 6], gBattleBots[rec].medaforce, 6);
    battle_bot_select_part(rec, part + 4);
}

void battle_ai_roll_part_order(void) {
    copy_bytes_short(gAiPartOrders[rng_next_byte() & 0x1F], gBattleWork.partIds, 4);
}

static u32 battle_part_unusable(u32 rec, u32 part) {
    if (!part_blocked_by_effect(rec, part) && !head_out_of_uses(rec, part) && !part_is_broken(rec, part) &&
        !ai_action_unusable(rec, part))
        return 0;
    return 1;
}

#if EXP_MEDACHANGE
// Medachange (bots do Medarot Navi; tools/decomp_navi.py marca em gNaviMedachange quais pernas tem forma). A acao
// fica no lugar do Charge MF da cruz de MF (o da cruz de pecas continua); na forma as pernas viram as da forma do Navi
// (tipo e stats, gNaviFormLegs) enquanto o jogador quiser, com os Drives A/B/C no lugar das acoes de H/R/L. So com as 4
// pecas do mesmo set e nenhuma quebrada; na forma o HP e a soma das pecas (medachangePool) e Destroy nao funciona.
// Volta usando de novo ou com o HP da forma zerado; ao voltar o dano e dividido por igual entre as pecas. Sem limite de
// turnos (2026-11-23): as "tres acoes" da wiki sao os tres Drives, nao tres turnos. medachangeTurns != 0 = na forma.
#define MEDACHANGE_TURNS 3

static void bot_drives_set(u32 rec, u32 on);
static void bot_form_legs_set(u32 rec, u32 on);

// Wiki (Medachange): as 4 pecas do mesmo set e nenhuma quebrada.
u32 bot_can_medachange(u32 rec) {
    struct BattleBot *b = &gBattleBots[rec];
    u32 legs = b->parts[3].partId;
    u32 k;

    if (legs >= MEDAPART_COUNT || !gNaviMedachange[legs])
        return 0;
    for (k = 0; k < 4; k++)
        if (b->parts[k].partId != legs || b->parts[k].armor == 0)
            return 0;
#if EXP_NAVI_EFFECTS
    if (b->medaforceGauge != 0x50)   // transformar gasta a barra de Medaforce cheia (pedido do usuario, 2026-11-23)
        return 0;
#endif
    return 1;
}

// Dano da forma dividido por igual entre as pecas; a sobra da divisao vai primeiro para pernas, braco esquerdo,
// braco direito e por ultimo a cabeca; o que uma peca nao aguenta passa para as outras (o total sempre fecha). Volta
// com HP sobrando: a cabeca fica com pelo menos 1 (a queda so roda no script da acao; quem zera o HP da forma cai ali).
static void medachange_settle(u32 rec) {
    static const u8 order[4] = {3, 2, 1, 0};
    struct BattleBot *b = &gBattleBots[rec];
    s32 left = b->medachangePoolMax - b->medachangePool;
    u32 keep = b->medachangePool != 0;
    u32 i, alive, share, extra, take, room;

    b->medachangePool = 0;
    b->medachangePoolMax = 0;
    while (left > 0) {
        alive = 0;
        for (i = 0; i < 4; i++)
            if (b->parts[i].armor > (i == 0 ? keep : 0))
                alive++;
        if (alive == 0)
            break;
        share = left / alive;
        extra = left % alive;
        for (i = 0; i < 4; i++) {
            struct BattlePart *p = &b->parts[order[i]];

            room = p->armor - (order[i] == 0 ? keep : 0);
            if (p->armor == 0 || room == 0)
                continue;
            take = share;
            if (extra) {
                take++;
                extra--;
            }
            if (take > room)
                take = room;
            p->armor -= take;
            left -= take;
        }
    }
}

static void medachange_exit(u32 rec) {
    gBattleBots[rec].medachangeTurns = 0;
    gBattleBots[rec].medachangeFresh = 0;
    medachange_settle(rec);
    bot_drives_set(rec, 0);
    bot_form_legs_set(rec, 0);
    bot_restore_leg_stats(rec);
    bot_halve_broken_leg_stats(rec);
}

// Dano no HP da forma; devolve quanto entrou. Zerou: o dano todo cai nas pecas (todas a 0) e a forma acaba.
u32 medachange_pool_take(u32 rec, u32 amount) {
    struct BattleBot *b = &gBattleBots[rec];

    if (amount > b->medachangePool)
        amount = b->medachangePool;
    b->medachangePool -= amount;
    if (b->medachangePool == 0) {
        medachange_exit(rec);
        add_bot_to_defeated_list(rec);
    }
    return amount;
}

// Cura no HP da forma (ate o total da entrada); devolve quanto entrou.
u32 medachange_pool_heal(u32 rec, u32 amount) {
    struct BattleBot *b = &gBattleBots[rec];
    u32 room = b->medachangePoolMax - b->medachangePool;

    if (amount > room)
        amount = room;
    b->medachangePool += amount;
    return amount;
}

// Armadura mostrada no painel: na forma, a fatia da peca no HP da forma (as 4 barras descem juntas).
u32 bot_shown_armor(u32 rec, u32 part) {
    struct BattleBot *b = &gBattleBots[rec];
    u32 a = b->parts[part].armor;

    if (b->medachangeTurns == 0 || b->medachangePoolMax == 0)
        return a;
    return (a * b->medachangePool + b->medachangePoolMax - 1) / b->medachangePoolMax;
}

// Drive A/B/C da forma (gNaviDrives) no lugar da tecnica, tipo, acerto e forca de H/R/L; volta = bytes da tabela de
// pecas (gMedapartData: 16 B por peca e tipo).
static const u8 *bot_drive(u32 rec, u32 k) {
    u32 form = gNaviMedachange[gBattleBots[rec].parts[3].partId];

    return &gNaviDrives[((form - 1) * 3 + k) * NAVI_DRIVE_SIZE];
}

// Drive k (0..2 = cabeca, braco dir., braco esq.) que age agora, ou NULL fora da forma / Drive sem tecnica. O golpe do
// Drive tem animacao (byte 5, 0xFF = a da tecnica) e ponto de disparo (bytes 6, 7: dx, dy) proprios, no lugar dos da
// peca (gPartAnimSkill / gPartEmitOffset): o Drive usa o id da peca, entao herdaria o ajuste do braco normal.
const u8 *navi_active_drive(u32 rec, u32 k) {
    const u8 *d;

    if (k > 2 || gBattleBots[rec].medachangeTurns == 0)
        return NULL;
    d = bot_drive(rec, k);
    return d[0] != 0xFF ? d : NULL;
}

// Pernas da forma (gNaviFormLegs: tipo, propulsao, esquiva, defesa, proximidade, distancia do Navi) nos bytes da
// peca (data[1] e data[5..9]); volta = bytes da tabela de pecas. Os campos vivos saem daqui (bot_restore_leg_stats).
static void bot_form_legs_set(u32 rec, u32 on) {
    struct BattlePart *legs = &gBattleBots[rec].parts[3];
    const u8 *src = on ? &gNaviFormLegs[(gNaviMedachange[legs->partId] - 1) * 6]
                       : &gMedapartData[(legs->partId * 4 + 3) * 16];
    u32 k;

    legs->data[1] = on ? src[0] : src[1];
    for (k = 0; k < 5; k++)
        legs->data[5 + k] = on ? src[1 + k] : src[5 + k];
    // icone do tipo de perna no canto da arena (data[1]). Na tela de ataque (a forma cai com o golpe) o BG3 e o fundo da
    // luta: nao desenha, e a arena volta com os icones certos (robattle_load_scene)
    if (gGameState != MODE0_STATE_ACTION_SCRIPT)
        draw_battle_bot_portraits();
}

static void bot_drives_set(u32 rec, u32 on) {
    u32 k;

    for (k = 0; k < 3; k++) {
        struct BattlePart *p = &gBattleBots[rec].parts[k];
        const u8 *d = bot_drive(rec, k);
        const u8 *orig = &gMedapartData[(p->partId * 4 + k) * 16];

        if (on && d[0] != 0xFF) {
            p->data[1] = d[0];
            p->data[2] = d[1];
            p->data[5] = d[2];
            p->data[6] = d[3];
            p->data[7] = d[8]; // Chain Reaction do Drive
            if (d[9] != 0xFF)
                p->data[0] = d[9]; // classe (medal_compat) do Drive
        } else if (!on) {
            p->data[0] = orig[0];
            p->data[1] = orig[1];
            p->data[2] = orig[2];
            p->data[5] = orig[5];
            p->data[6] = orig[6];
            p->data[7] = orig[7];
        }
    }
}

// Entra ou sai da forma; devolve 1 se entrou.
u32 bot_medachange_toggle(u32 rec) {
    if (gBattleBots[rec].medachangeTurns == 0) {
        u32 k, sum = 0;

        for (k = 0; k < 4; k++)
            sum += gBattleBots[rec].parts[k].armor;
        gBattleBots[rec].medachangePool = sum;
        gBattleBots[rec].medachangePoolMax = sum;
        gBattleBots[rec].medachangeTurns = MEDACHANGE_TURNS;
        gBattleBots[rec].medachangeFresh = 1;
#if EXP_NAVI_EFFECTS
        gBattleBots[rec].medaforceGauge = 0;
#endif
        bot_form_legs_set(rec, 1);
        bot_restore_leg_stats(rec);
        bot_drives_set(rec, 1);
        return 1;
    }
    medachange_exit(rec);
    return 0;
}

#endif // EXP_MEDACHANGE

#if EXP_NAVI_EFFECTS
// ---- Modificadores do Navi (pc/research/NAVI_ACOES_PLANO.md, "Aproximacoes") ----
// Mesmo tipo renova (nao acumula); sem vaga, troca o slot 0. self = posto pelo proprio bot nesta acao: a primeira
// contagem (no fim desta acao) nao gasta, entao "1 acao" vale na proxima acao dele.
void navi_mod_add(u32 rec, u32 type, s32 value, u32 actions, u32 self) {
    struct BattleBot *b = &gBattleBots[rec];
    u32 i, slot = 3;

    for (i = 0; i < 3; i++)
        if (b->naviModType[i] == type)
            slot = i;
    for (i = 0; slot == 3 && i < 3; i++)
        if (b->naviModType[i] == 0)
            slot = i;
    if (slot == 3)
        slot = 0;
    b->naviModType[slot] = type;
    b->naviModValue[slot] = value;
    b->naviModLeft[slot] = actions;
    if (self)
        b->naviModFresh |= 1 << slot;
    else
        b->naviModFresh &= ~(1 << slot);
}

s32 navi_mod_sum(u32 rec, u32 type) {
    struct BattleBot *b = &gBattleBots[rec];
    s32 sum = 0;
    u32 i;

    for (i = 0; i < 3; i++)
        if (b->naviModType[i] == type && b->naviModLeft[i])
            sum += b->naviModValue[i];
    return sum;
}

// Fim de cada acao do bot: cada slot gasta 1 (menos os postos nesta acao por ele mesmo).
void navi_mod_tick(u32 rec) {
    struct BattleBot *b = &gBattleBots[rec];
    u32 i;

    for (i = 0; i < 3; i++) {
        if (b->naviModType[i] == 0)
            continue;
        if (b->naviModFresh & (1 << i)) {
            b->naviModFresh &= ~(1 << i);
            continue;
        }
        if (b->naviModType[i] == NAVI_MOD_MF && b->teamState) {   // Force Plant / Force Up: +valor na barra (max 80)
            u32 g = b->medaforceGauge + (u8)b->naviModValue[i];
            b->medaforceGauge = g > 0x50 ? 0x50 : g;
        }
        if (b->naviModLeft[i] == 0 || --b->naviModLeft[i] == 0)
            b->naviModType[i] = 0;
    }
}

// Efeito extra do Drive usado nesta acao (uma vez por acao). Devolve a mensagem (0xF2..0xF9) ou 0.
#define NAVI_EFFECT_AMOUNT 16
#define NAVI_SPEED_AMOUNT 40
#define NAVI_MF_AMOUNT 20      // 4 acoes x 20 = barra cheia (80)
u32 navi_drive_effect_apply(void) {
    u32 actor = gBattleWork.actor, target = gBattleWork.target;
    struct BattleBot *a = &gBattleBots[actor];
    u32 act = a->chosenAction;
    u32 effect, amount;

    if (a->naviEffectDone || act < 1 || act > 3)
        return 0;
    // na forma vale o do Drive; fora dela, o da peca (gPartNaviEffect, campos "effect"/"effect_amount" do JSON)
    if (a->medachangeTurns && bot_drive(actor, act - 1)[0] != 0xFF) {
        effect = bot_drive(actor, act - 1)[4];
        amount = bot_drive(actor, act - 1)[10];
    } else {
        effect = gPartNaviEffect[(a->parts[act - 1].partId * 4 + (act - 1)) * 2];
        amount = gPartNaviEffect[(a->parts[act - 1].partId * 4 + (act - 1)) * 2 + 1];
    }
    if (effect == 0)
        return 0;
    a->naviEffectDone = 1;
    switch (effect) {
    case 1: // Shock: empurrado para longe, o golpe de perto do alvo piora ate a proxima acao dele
        if (target == actor || target > 5 || (gBattleBots[target].hitFlags & 0x10))
            return 0;
        navi_mod_add(target, NAVI_MOD_PROX, -NAVI_EFFECT_AMOUNT, 1, 0);
        return 0xF2;
    case 2: // Vacuum: puxado para perto, o tiro do alvo piora ate a proxima acao dele
        if (target == actor || target > 5 || (gBattleBots[target].hitFlags & 0x10))
            return 0;
        navi_mod_add(target, NAVI_MOD_REMOTE, -NAVI_EFFECT_AMOUNT, 1, 0);
        return 0xF3;
    case 3: // Booster: o proximo golpe de perto do proprio bot acerta melhor (1 turno)
        navi_mod_add(actor, NAVI_MOD_PROX, NAVI_EFFECT_AMOUNT, 1, 1);
        return 0xF4;
    case 4: // Scope: o proximo tiro do proprio bot acerta melhor (1 turno)
        navi_mod_add(actor, NAVI_MOD_REMOTE, NAVI_EFFECT_AMOUNT, 1, 1);
        return 0xF5;
    case 5: // Level Drain: rouba niveis da medalha do alvo ate o fim da luta (o nivel salvo da medalha nao muda;
            // a experiencia depois da luta usa gMedals). Alvo fica com 1 no minimo, quem rouba com 100 no maximo.
        if (target == actor || target > 5 || (gBattleBots[target].hitFlags & 0x10))
            return 0;
        {
            struct BattleBot *t = &gBattleBots[target];
            u32 take = amount;
            u32 tl = t->medal.level, al = a->medal.level;

            if (tl <= 1 || al >= 100)
                return 0;
            if (take > tl - 1)
                take = tl - 1;
            if (take > 100 - al)
                take = 100 - al;
            t->medal.level -= take;
            a->medal.level += take;
            if (take == 0)
                return 0;
        }
        return 0xF6;
    case 6: // Enemy Detection: o proximo ataque do proprio bot, de perto ou de longe, acerta melhor (1 turno)
        navi_mod_add(actor, NAVI_MOD_PROX, NAVI_EFFECT_AMOUNT, 1, 1);
        navi_mod_add(actor, NAVI_MOD_REMOTE, NAVI_EFFECT_AMOUNT, 1, 1);
        return 0xF7;
    case 7: // Gravity Control: o proprio bot anda mais rapido ate o fim da proxima acao (propulsao +40 = 2 passos)
        navi_mod_add(actor, NAVI_MOD_SPEED, NAVI_SPEED_AMOUNT, 1, 1);
        return 0xF8;
    case 8: // Force Plant: a barra de Medaforce do proprio bot enche 20 no fim de 4 acoes dele, a contar desta
            // (1 uso = 1 Medaforce em 4 turnos; usar de novo renova a contagem sem somar)
        navi_mod_add(actor, NAVI_MOD_MF, NAVI_MF_AMOUNT, 4, 0);
        return 0xF9;
    case 9: // Force Up: o mesmo no aliado alvo, no fim das proximas 4 acoes dele (alvo inimigo ou invalido: no proprio)
        if (target > 5 || target / 3 != actor / 3)
            target = actor;
        navi_mod_add(target, NAVI_MOD_MF, NAVI_MF_AMOUNT, 4, 0);
        return 0xF9;
    }
    return 0;
}

// Icones da cruz de comando (sprites do usuario, tools/medachange_icons.py): transformado, A/B/C no lugar de H/R/L
// (Drives A/B/C); Medachange disponivel ou ativa, "C" no icone de baixo da cruz de MF. Os tiles ficam nos mesmos
// lugares do bloco gBattleUiSpriteTiles (OBJ tile 0x100 +); fora disso volta o original.
#endif // EXP_NAVI_EFFECTS

#if EXP_MEDACHANGE
#include "medachange_icons.inc"
#define UI_OBJ_TILE(t) ((void *)(OBJ_VRAM0 + (t) * 32))

void medachange_cross_icons(u32 rec, u32 mf) {
    const u8 *src;

    if (mf) {
        src = (gBattleBots[rec].medachangeTurns || bot_can_medachange(rec)) ? sMcMfNew : sMcMfOld;
        CpuCopy16(src, UI_OBJ_TILE(0x14A), 64);
        CpuCopy16(src + 64, UI_OBJ_TILE(0x152), 64);
    } else {
        src = gBattleBots[rec].medachangeTurns ? sMcIconNew : sMcIconOld;
        CpuCopy16(src, UI_OBJ_TILE(0x110), 192);
        CpuCopy16(src + 192, UI_OBJ_TILE(0x118), 192);
    }
}

// Depois de cada acao do bot. Contava 3 turnos da forma; agora nao conta (sem limite). HP da forma zerado encerra em
// medachange_pool_take.
void bot_medachange_tick(u32 rec) {
    // sem limite de turnos: a forma so sai pela propria Medachange ou com o HP da forma zerado
    gBattleBots[rec].medachangeFresh = 0;
}
#endif
