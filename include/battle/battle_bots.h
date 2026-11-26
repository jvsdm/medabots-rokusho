#ifndef GUARD_BATTLE_BATTLE_BOTS_H
#define GUARD_BATTLE_BATTLE_BOTS_H

// Battle Medabots: team setup from the save, opponents, per-turn action and part selection (AI)

void battle_bots_load_parts(u32 rec, u32 n);
void clear_battle_bot_array(void);
void count_active_battle_bots(void);
void battle_setup_team_bots(void);
void battle_process_bot_actions_for_side(u32 side);
void init_opponent_bots(void);
// Luta do Koishimaru (so na Medarot 2 Core J; luta 252 em data/story/battles_new.json): o adversario e um espelho
// do time do jogador, com o nivel das Medalhas x1,5 (teto 100)
#define BATTLE_KOISHIMARU 252
void koishimaru_copy_team(void);
void battle_pick_all_ai_targets(void);
void process_bot_battle_turn(u32 rec);
void battle_bot_select_medaforce(u32 rec, u32 part);
void battle_bot_select_part(u32 rec, u32 part);
#if EXP_MEDACHANGE
u32 bot_can_medachange(u32 rec);
u32 bot_medachange_toggle(u32 rec);
void bot_medachange_tick(u32 rec);
void medachange_cross_icons(u32 rec, u32 mf);
#define BOT_IN_FORM(rec) (gBattleBots[rec].medachangeTurns != 0)
u32 medachange_pool_take(u32 rec, u32 amount);
u32 medachange_pool_heal(u32 rec, u32 amount);
u32 bot_shown_armor(u32 rec, u32 part);
#endif
#if EXP_NAVI_EFFECTS
#define NAVI_MOD_PROX 1
#define NAVI_MOD_REMOTE 2
#define NAVI_MOD_MF 4      // Force Plant / Force Up: soma na barra de Medaforce no fim de cada acao do bot
#define NAVI_MOD_SPEED 3   // soma na propulsao das pernas so no andar (bot_move_delay_sub_propulsion)
void navi_mod_add(u32 rec, u32 type, s32 value, u32 actions, u32 self);
s32 navi_mod_sum(u32 rec, u32 type);
void navi_mod_tick(u32 rec);
u32 navi_drive_effect_apply(void);
#endif
void battle_bot_advance_rotation(u32 rec);
void copy_team_slots_to_battle_bots(void);
void init_enemy_bot_medal(u8 i);
void init_opponent_bot_slots(void);
void select_bot_battle_action(u32 rec);
u32 part_blocked_by_effect(
    u32 rec,
    u32 part); // 1 if statusType == 0x2B and statusPart == part (guess: part sealed by a status effect)
u32 check_medaforce_availability(
    u32 rec, u32 slot, u32 random); // 0 = Medaforce slot chosen (battle_bot_select_medaforce), 1 = not available
void battle_ai_roll_part_order(void);
u32 bot_side_index(u32 rec, u32 opposite); // side of rec (0 team, 1 opponents), or the other side when opposite is 1

#endif // GUARD_BATTLE_BATTLE_BOTS_H
