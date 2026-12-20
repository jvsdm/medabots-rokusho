#ifndef GUARD_TEXT_KANA_H
#define GUARD_TEXT_KANA_H

// EXP_KANA: the unified text's kana page. The code 0xF6 turns it on / off; on it a byte is a letter of the Medarot 2
// Core's font (0x00-0xCF). Every message and every string starts on the Latin page. The data comes from
// tools/kana_build.py (asm/kana_font.s).
#if EXP_KANA
#define TEXT_CODE_KANA 0xF6

extern const u8 gKanaWidths[][2];
extern const u8 gKanaGlyphs[];       // 64 bytes a letter, as gFontGlyphs
extern const u8 gKanaSpriteTiles[];  // the sprite font: tile = code - 1
extern const u8 gKanaLatinSprite[];  // Latin code -> the code whose sprite tile shows it (small letters as capitals)

extern const u8 gKanaCapitalTiles[]; // the sprite font's A-Z, to put back

// The tiles the sprite strings' kana take in the sprite font: the small letters (shown as capitals) and the two after
// the font are theirs; when all are on screen they borrow the capitals no sprite shows (src/engine/sprites.c).
#define KANA_OWN_SLOTS 28
#define KANA_SLOTS (KANA_OWN_SLOTS + 26)

struct KanaWork {
    u8 *font;             // where the sprite font is in VRAM
    u8 code[KANA_SLOTS];  // the kana in each free tile, 0 = none
    u8 next;              // where the search for a free tile starts
    u8 spritePage;        // the page of the sprite string being drawn
    u8 messagePage;       // the page of the message being printed
    u8 gridPage;          // the name entry's grid page, and the name as letters
    u8 nameMax;
    u8 namePage[10];
    u8 nameCode[10];
};
#define gKanaWork (*(struct KanaWork *)0x0202F700) // free EWRAM between the Medapart inventory and gPaletteBackup

void kana_font_loaded(u8 *dst);
u32 kana_sprite_width(u8 code);
void kana_sprite_page_reset(void);
#endif

#endif
