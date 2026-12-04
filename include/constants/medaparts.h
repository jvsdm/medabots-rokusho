#ifndef GUARD_CONSTANTS_MEDAPARTS_H
#define GUARD_CONSTANTS_MEDAPARTS_H

// Medapart ids: models 0-119 per kind (head, right arm, left arm, legs). A slot with no Medapart shows the bare
// Tinpet, id MEDAPART_BARE_TINPET + the Tinpet's gender (120 male, 121 female); the Medabot detail screen's part
// cycle wraps through it (find_next_available_medapart_slot).
// Quantidade de Medabots (modelos): 120 no jogo original. -DNUM_MEDABOTS=N gera a expansao (qualquer N ate ~337;
// acima de 252 os ids sao de 16 bits). Tinpet macho/femea = N / N+1, como o motor original.
#ifndef NUM_MEDABOTS
#define NUM_MEDABOTS 120
#endif
#define MEDAPART_COUNT NUM_MEDABOTS
#define MEDAPART_LAST (NUM_MEDABOTS - 1)
#define MEDAPART_BARE_TINPET NUM_MEDABOTS
// EXP_BIG_SAVE: bare Tinpet id inside the save image (male, female = + 1), fixed whatever the bot count
#define SAVE_TINPET_ID 2000
// play time cap in frames (60 per second): 100 hours in the original (save screen h:mm with 2 digits of hours);
// EXP_BIG_SAVE: 1000 hours, 3 digits
#if EXP_BIG_SAVE
#define PLAY_TIME_MAX (1000u * 60 * 60 * 60 - 1)
#define PLAY_TIME_HOUR_DIGITS 3
#else
#define PLAY_TIME_MAX 0x014996FF
#define PLAY_TIME_HOUR_DIGITS 2
#endif
// save screen: number of part kinds owned (up to 4 per bot): 3 digits in the original
#define SAVE_SCREEN_PARTS_DIGITS (MEDAPART_COUNT * 4 > 999 ? 4 : 3)
// EXP_BIG_SAVE: inventory inside the save image, fixed at SAVE_TINPET_ID ids per kind (count, equipped) whatever the
// bot count; the RAM inventory keeps MEDAPART_INV_STRIDE (load / serialize copy id by id)
#define SAVE_INV_STRIDE (SAVE_TINPET_ID * 2)
#define SAVE_INV_SIZE (4 * SAVE_INV_STRIDE)
// bytes por tipo de peca no inventario (quantidade, em uso). Arredondado a 4 ids: a lista mostra 4 por pagina e a
// ultima pagina le os 4; os ids sem bot ficam com quantidade 0 (linha "--------", como peca que nao se tem)
#define MEDAPART_INV_STRIDE (((NUM_MEDABOTS + 3) & ~3) * 2)
#define MEDAPART_INV_SIZE (4 * MEDAPART_INV_STRIDE)
#define DEBUG_PART_LAST (MEDAPART_LAST > 0xFF ? 0xFF : MEDAPART_LAST) // menu de debug guarda o id em 1 byte
#define MEDAPART_PAGE_LAST ((NUM_MEDABOTS + 3) / 4 - 1) // lista de Medaparts: 4 por pagina
// digitos do numero da pagina (2 no original: ate 99 paginas = 396 bots); -DMEDAPART_PAGE_DIGITS=3 forca, para teste
#ifndef MEDAPART_PAGE_DIGITS
#define MEDAPART_PAGE_DIGITS (MEDAPART_PAGE_LAST >= 99 ? 3 : 2)
#endif
// Medachange (bots do Navi): a forma k (1..) so existe como desenho, no id N + 2 + k - 1 (depois do Tinpet N/N+1),
// fora da lista, do inventario e da contagem de paginas
#define MEDACHANGE_FORM_ID(k) (NUM_MEDABOTS + 1 + (k))
// id de peca: 1 byte no original (e ate 252 bots: Tinpet N/N+1, 0xFF = nenhum); com mais bots, 16 bits
#if NUM_MEDABOTS > 252
typedef u16 medapart_id_t;
#define BATTLE_PART_IDS gBattleWork.partIdsWide
#define MEDAPARTS_SHOWN_ID gGameWork.shownPartId
#define WON_PART_ID ((u32)gBattleWork.wonPartId | ((u32)gBattleWork.wonPartIdHi << 8))
#define SET_WON_PART_ID(v) (gBattleWork.wonPartId = (v), gBattleWork.wonPartIdHi = (v) >> 8)
#define PRIZE_PART ((u32)gBattleWork.prizePart | ((u32)gBattleWork.prizePartHi << 8))
#define SET_PRIZE_PART(v) (gBattleWork.prizePart = (v), gBattleWork.prizePartHi = (v) >> 8)
// luta por cabo: bytes de cada BattleBot enviados ao outro GBA (medalha + estado + ids ate parts)
#define LINK_BOT_BYTES ((u32) & ((struct BattleBot *)0)->parts)
#else
typedef u8 medapart_id_t;
#define PRIZE_PART gBattleWork.prizePart
#define SET_PRIZE_PART(v) (gBattleWork.prizePart = (v))
#define LINK_BOT_BYTES 0x48
#define BATTLE_PART_IDS gBattleWork.partIds
#define MEDAPARTS_SHOWN_ID gGameWork.shownId
#define WON_PART_ID gBattleWork.wonPartId
#define SET_WON_PART_ID(v) (gBattleWork.wonPartId = (v))
#endif
// contador dos lacos da loja (lista de ate NUM_MEDABOTS itens): s8 no original; com mais de 127 itens vira s16
// (a expansao binaria trocava asrs por lsrs nesses lacos)
// troca por cabo: pacote 0x4000 | tipo << 8 | id; o original manda 7 bits de id. Com mais de 127 bots o id vai
// em 8 bits + 2 bits altos nos bits 10-11 (ate 1023)
#if NUM_MEDABOTS > 127
#define LINK_PART_PACKET(id, kind) (((id) & 0xFF) | ((kind) << 8) | (((id) >> 8) << 10) | 0x4000)
#define LINK_PART_ID(p) (((p) & 0xFF) | (((p) >> 2) & 0x300))
#else
#define LINK_PART_PACKET(id, kind) ((id) | ((kind) << 8) | 0x4000)
#define LINK_PART_ID(p) ((p) & 0x7F)
#endif
#if NUM_MEDABOTS > 127
typedef s16 medapart_idx_t;
#else
typedef s8 medapart_idx_t;
#endif

// Tinpet / Medapart gender (TeamSlot.gender, part data[3]); a Medapart fits only a Tinpet of its own gender
// (runtime: a female Tinpet takes the Watergun head, walkthrough segment 72).
#define TINPET_MALE 0
#define TINPET_FEMALE 1

#endif // GUARD_CONSTANTS_MEDAPARTS_H
