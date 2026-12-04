#ifndef GUARD_BATTLE_ACTION_STEPS_H
#define GUARD_BATTLE_ACTION_STEPS_H

// Per-action step handlers run through the gBattleMessageSteps step tables

void action_announce_run(void);
void attack_hit_run(void);
void status_attack_run(void);
void bot_defeat_run(void);
void reaction_run(void);
void sacrifice_run(void);
void destroy_check_run(void);
void trap_hit_run(void);
void action_part_check_run(void);
void target_part_check_run(void);
void action_flash_run(void);
void guard_run(void);
u32 target_panels_show(u32 show_target); // actor panel (+ arrows to the target panel), 1 when up
u32 battle_message_show(u32 msg);        // steps the battle message msg (gBattleMessageSteps), 1 when done
u32 miss_popup_run(void);                // the "MISS!!" popup above the acting Medabot, 1 when done
void closeup_enter_run(void);
void closeup_exit_run(void);
#if EXP_OPTION_SCENE
void attack_hit_field_run(void);     // SCENE OFF: attack_hit sem close-up (numero / quebra / MISS no campo)
void reaction_field_run(void);       // SCENE OFF: so o contra-ataque
void status_attack_field_run(void);  // SCENE OFF: so a logica do status
void medaforce_hit_field_run(void);
void medaforce_spiral_bolt_field_run(void);
void medaforce_life_drain_heal_field_run(void);
void recovery_heal_field_run(void);
void repair_apply_field_run(void);
#endif

#endif // GUARD_BATTLE_ACTION_STEPS_H
