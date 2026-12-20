#ifndef GUARD_CONFIG_EXPANSION_H
#define GUARD_CONFIG_EXPANSION_H

// Expansion features (pc/research/EXPANSAO_MODULAR.md). All off = the original game (make compare). The tree
// generator (tools/decomp_expand.py) turns them on with -D<NAME>=1; each one also compiles on its own, except where
// a dependency is checked below.

// Medarot Navi sprite molds: Navi parts drawn with their own geometry and art (gNaviSpriteNodeDescs, 64 molds).
// Needed by any bot imported from Medarot Navi.
#ifndef EXP_NAVI_SPRITES
#define EXP_NAVI_SPRITES 0
#endif

// Medachange: bots whose legs have a form transform in place of the MF cross's Charge MF (summed HP, the form's legs,
// Drives A/B/C on head/arms, A/B/C cross icons). Data: gNaviMedachange, gNaviFormLegs, gNaviDrives.
#ifndef EXP_MEDACHANGE
#define EXP_MEDACHANGE 0
#endif

// Extra effects of Navi Drives (Shock, Vacuum, Booster, Scope) and the temporary proximity/remoteness modifiers.
#ifndef EXP_NAVI_EFFECTS
#define EXP_NAVI_EFFECTS 0
#endif

// Emission point per part: battle effects spawned on the actor's side of the close-up (shots, projectiles) are moved
// by the acting part's (dx, dy) from gPartEmitOffset. The skill scripts place them at fixed screen positions drawn for
// the original bots; bigger parts (Medarot Navi) fire from somewhere else. (0, 0) = original position.
#ifndef EXP_EMIT_OFFSET
#define EXP_EMIT_OFFSET 0
#endif

// Skill animation per part: a part may play another battle sequence script (gBattleSeqScripts) than the one of its
// skill, from gPartAnimSkill (0xFF = the skill's own). New scripts (ids 60-79, 132-255) need no new skill id.
#ifndef EXP_PART_ANIM
#define EXP_PART_ANIM 0
#endif

// Own molds per bot: a part entry may point (custom, 1..127) to a private copy of a mold with its own joint, pivot,
// depth, size and art (gCustomSpriteNodeDescs; data/anim/molds.json "custom" / "use"). The node keeps its place in the
// tree and its motion; only that bot changes. Uses the Navi mold machinery (true mirror on side 1).
#ifndef EXP_CUSTOM_MOLDS
#define EXP_CUSTOM_MOLDS 0
#endif

// New bots in random encounters: an opponent record with fillerB 0xFF (written by the generator into the groups of
// data/encounter_mix.json, random encounters only) becomes, at each battle, a bot drawn from gEncounterWildBots (the
// bots of the expansion). Its id's high byte stays in fillerB (with NUM_MEDABOTS > 252).
#ifndef EXP_ENCOUNTER_MIX
#define EXP_ENCOUNTER_MIX 0
#endif

// Fixed encounters of the new bots: each area has an extra list of encounter setups (gAreaExtraFirst / gAreaExtraList
// into gExtraEncounterSetups, 0x28 bytes each; data/encounters_new.json, tools/encounters_plan.py). A random encounter
// comes from that list gExtraEncounterPercent % of the time. Opponent id high byte in fillerB.
#ifndef EXP_ENCOUNTER_EXTRA
#define EXP_ENCOUNTER_EXTRA 0
#endif

// Big save (pc/research/PLANO_SAVE_FLASH.md): the save no longer depends on the bot count. Step 1: in the save
// image the bare Tinpet is always SAVE_TINPET_ID / + 1 (2000 / 2001); in RAM and in the part tables it stays
// MEDAPART_BARE_TINPET (N / N + 1), translated by serialize_save_data / load_save_data. Needs 16-bit part ids.
#ifndef EXP_BIG_SAVE
#define EXP_BIG_SAVE 0
#endif

#if EXP_CUSTOM_MOLDS && !EXP_NAVI_SPRITES
#error "EXP_CUSTOM_MOLDS needs EXP_NAVI_SPRITES (per-entry mold lookup and the true mirror on side 1)"
#endif
#if EXP_NAVI_EFFECTS && !EXP_MEDACHANGE
#error "EXP_NAVI_EFFECTS needs EXP_MEDACHANGE (Drives only exist in the Medachange form)"
#endif
#if EXP_MEDACHANGE && !EXP_NAVI_SPRITES
#error "EXP_MEDACHANGE needs EXP_NAVI_SPRITES (the forms are drawn with Navi molds)"
#endif

// Intro: the first stormy-mountain silhouette (eyes + lightning) is Metabee's, the next ones Rokusho's. The Metabee
// graphics ([0] of the gIntro* tables) are already in the Rokusho ROM.
#ifndef EXP_INTRO_BOTH
#define EXP_INTRO_BOTH 0
#endif

// Title: "Expanded Version" instead of "Rokusho Version" (art/title/expanded_version.png, tools/decomp_expand.py).
#ifndef EXP_TITLE_EXPANDED
#define EXP_TITLE_EXPANDED 0
#endif

// Options: 4th row SCENE ON / OFF (art/title/options_panel.png, drawn over the original panel by
// tools/decomp_expand.py; rows every 2 tiles). OFF = Robattle without the close-up: a close-up with only the normal hit
// ops (battle/action_script.c closeup_can_skip) is played on the field instead (damage number over the target, MISS,
// part break), like trap hits and Side Bolt. Saved in SaveData.flags bit 6 (0 = ON, also in old saves). Never in link.
#ifndef EXP_OPTION_SCENE
#define EXP_OPTION_SCENE 0
#endif

// Japanese text (include/text/kana.h): a second page of letters, the Medarot 2 Core's font, turned on and off by the code
// 0xF6 in messages, sprite strings and names; the name entry gets the pages ABC / abc / hiragana / katakana.
#ifndef EXP_KANA
#define EXP_KANA 0
#endif

#if EXP_BIG_SAVE && NUM_MEDABOTS <= 252
#error "EXP_BIG_SAVE needs 16-bit part ids (NUM_MEDABOTS > 252)"
#endif

#endif // GUARD_CONFIG_EXPANSION_H
