// Mode-2 state 0x12: name entry (the player's name, a new Medal's name, or renaming a Medal: gNameEntryMode).
// name_entry_screen_update runs gNameEntryStates: 0 clear, 1 graphics, 2 load the current / default name,
// 3 fade in, 4 letter grid input (name_entry_input), 5 wait for the sound, 6 fade out and store the name.
// calc_text_pixel_width centres the name. Uses text/ and engine/.
#include "global.h"
#include "constants/sprites.h"
#include "text/kana.h"

#if EXP_KANA
// The Medarot 2 Core's own screen (tools/kana_build.py): its art, its keys and its cursor. Three keyboards of 5 rows of
// 24 columns: katakana (on BG1), hiragana (BG0) and the Latin capitals with the digits and signs (BG0, scrolled), chosen
// by the boxes at the end of rows 2-4. The window hides the keyboard's layer that is not shown. Row 5 is the three buttons.
// A name mixes the text's two pages: it is edited as letters (page, code) and kept with 0xF6 around its kana, within the
// name's bytes: 15 for the player, 13 for a Medal (+ 0xFE).
extern const u8 gKanaEntryBg0Tilemap[];
extern const u8 gKanaEntryKeys[3][5][24]; // a kana code, 0 = space, or one of:
#define KEY_PAGE 0xFB    // to 0xFD: the box of page 0-2
#define KEY_END 0xFE     // the row's end
#define KEY_GAP 0xFF
extern const u8 gKanaEntryColumns[3][3]; // the column the cursor takes on leaving each button, by page
#define GRID_BUTTONS 5   // the buttons' row
#define GRID_BOX 20
#define GRID_BACK 0xFFFF
#define NAME_SPR 10       // the name's sprites (5-14)
#define NAME_LINE 21      // the blanks after it (21-30; 20 is the walking player)

static s32 calc_text_pixel_width(const u8 *text);

static void grid_page(u32 page) {
    gKanaWork.gridPage = page;
    REG_WININ = page == 0 ? 0x3E : 0x3D;
    gBg0Scroll.y = page == 2 ? 0x70 : 0;
}

static u8 grid_key(void) {
    return gKanaEntryKeys[gKanaWork.gridPage][gMenuWork->grid_row][gMenuWork->grid_col];
}

static int grid_on_box(void) {
    u8 key = grid_key();
    return key >= KEY_PAGE && key < KEY_END;
}

// The column going down to the buttons.
static void grid_to_buttons(void) {
    u8 col = gMenuWork->grid_col;
    gMenuWork->grid_row = GRID_BUTTONS;
    gMenuWork->grid_col = col <= 6 ? 0 : col <= 14 ? 1 : 2;
}

static void grid_move(u32 keys) {
    u8 page = gKanaWork.gridPage;
    if (keys & DPAD_RIGHT) {
        play_sound_effect(gMenuWork->grid_row != GRID_BUTTONS && grid_on_box() && page == 2 ? 6 : 2);
        if (gMenuWork->grid_row == GRID_BUTTONS)
            gMenuWork->grid_col = gMenuWork->grid_col >= 2 ? 0 : gMenuWork->grid_col + 1;
        else if (grid_on_box()) {
            if (page != 2)
                gMenuWork->grid_col = 0;
        } else {
            gMenuWork->grid_col++;
            if (grid_key() == KEY_END)
                gMenuWork->grid_col = 0;
            else if (grid_key() == KEY_GAP)
                gMenuWork->grid_col++;
            if (grid_on_box())
                gMenuWork->grid_col = GRID_BOX;
        }
    }
    if (keys & DPAD_LEFT) {
        play_sound_effect(2);
        if (gMenuWork->grid_row == GRID_BUTTONS)
            gMenuWork->grid_col = gMenuWork->grid_col == 0 ? 2 : gMenuWork->grid_col - 1;
        else if (grid_on_box()) {
            if (page == 2) { // no letters by the boxes
                gMenuWork->grid_row = GRID_BUTTONS;
                gMenuWork->grid_col = 1;
            } else
                gMenuWork->grid_col = 16;
        } else {
            gMenuWork->grid_col = gMenuWork->grid_col == 0 ? 22 : gMenuWork->grid_col - 1;
            if (grid_key() == KEY_GAP)
                gMenuWork->grid_col--;
            if (grid_on_box())
                gMenuWork->grid_col = GRID_BOX;
        }
    }
    if (keys & DPAD_UP) {
        play_sound_effect(2);
        if (gMenuWork->grid_row == 0)
            grid_to_buttons();
        else if (--gMenuWork->grid_row == 4) { // from the buttons
            if (page == 2 && gMenuWork->grid_col <= 1)
                gMenuWork->grid_row = 1;
            gMenuWork->grid_col = gKanaEntryColumns[page][gMenuWork->grid_col];
        }
    }
    if (keys & DPAD_DOWN) {
        play_sound_effect(2);
        if (gMenuWork->grid_row == GRID_BUTTONS) {
            gMenuWork->grid_row = 0;
            gMenuWork->grid_col = gKanaEntryColumns[page][gMenuWork->grid_col];
        } else {
            gMenuWork->grid_row++;
            if (gMenuWork->grid_row == GRID_BUTTONS)
                grid_to_buttons();
            else if (gMenuWork->grid_row == 2) {
                if (page == 2 && gMenuWork->grid_col <= 14)
                    grid_to_buttons();
                else if (page == 2 || gMenuWork->grid_col > 17)
                    gMenuWork->grid_col = GRID_BOX;
            }
        }
    }
}

// The two arrows at the cursor.
static void grid_cursor_draw(void) {
    s32 sway = gMenuWork->step / 2;
    u8 row = gMenuWork->grid_row, col = gMenuWork->grid_col;
    if (row == GRID_BUTTONS) {
        gSpriteEntries[0].x = col * 64 + 0x18 - sway;
        gSpriteEntries[1].x = col * 64 + 0x58 + sway;
        gSpriteEntries[0].y = gSpriteEntries[1].y = 0x8C;
        gSpriteEntries[0].frame = gSpriteEntries[1].frame = 5;
        gSpriteEntries[0].flags &= (u16)~SPRITE_FLAG_VFLIP;
        gSpriteEntries[1].flags |= SPRITE_FLAG_HFLIP;
    } else {
        gSpriteEntries[0].x = gSpriteEntries[1].x = row > 1 && col >= GRID_BOX ? 0xC0 : col * 8 + 0x20;
        gSpriteEntries[0].y = row * 16 + 0x34 + sway;
        gSpriteEntries[1].y = row * 16 + 0x44 - sway;
        gSpriteEntries[0].frame = gSpriteEntries[1].frame = 8;
        gSpriteEntries[0].flags |= SPRITE_FLAG_VFLIP;
        gSpriteEntries[1].flags &= (u16)~SPRITE_FLAG_HFLIP;
    }
}

// The name as letters: the page (0 Latin, 1 kana) and code of each.
static void name_parse(void) {
    u8 kana = 0, n = 0, i;
    for (i = 0; i < 16 && n < 10; i++) {
        u8 b = gMenuWork->name_buf[i];
        if (b == TEXT_EOS || b == 0xFF)
            break;
        if (b == 0xF6) {
            kana ^= 1;
            continue;
        }
        gKanaWork.namePage[n] = kana;
        gKanaWork.nameCode[n++] = b;
    }
    gMenuWork->name_len = n;
}

// The first n letters into name_buf; 0 (name_buf kept) when they do not fit in the name's bytes.
static int name_build(u8 n) {
    u8 buf[16], kana = 0, k = 0, i;
    for (i = 0; i <= n; i++) {
        u8 page = i < n ? gKanaWork.namePage[i] : 0;
        if (page != kana) {
            if (k >= gKanaWork.nameMax)
                return 0;
            buf[k++] = 0xF6;
            kana = page;
        }
        if (i < n) {
            if (k >= gKanaWork.nameMax)
                return 0;
            buf[k++] = gKanaWork.nameCode[i];
        }
    }
    for (i = 0; i < 16; i++)
        gMenuWork->name_buf[i] = i < k ? buf[i] : TEXT_EOS;
    return 1;
}

static void name_draw(void) {
    s32 i, x;
    disable_sprites(5, NAME_SPR);
    disable_sprites(NAME_LINE, 10);
    render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
    gSpriteEntries[4].x = calc_text_pixel_width(gMenuWork->name_buf) + 0x28;
    gSpriteEntries[4].y = 0x1B;
    x = gSpriteEntries[4].x + 2;
    for (i = gMenuWork->name_len; i <= 9; i++) {
        struct SpriteEntry *e = &gSpriteEntries[NAME_LINE + i - gMenuWork->name_len];
        e->flags = SPRITE_FLAG_ENABLED | SPRITE_FLAG_VISIBLE;
        e->frame_table = 0;
        e->palette = 0xD;
        e->frame = 0x42;
        e->x = x;
        e->y = 0x1C;
        e->order = 0xFF;
        x += gKanaWidths[0xBC][0]; // a digit's width, as in the Medarot 2 Core
    }
}

// A key: a kana code, the space (0) or GRID_BACK.
static void name_key(u16 v) {
    u8 n = gMenuWork->name_len;
    if (v == GRID_BACK) {
        play_sound_effect(5);
        if (n)
            name_build(--gMenuWork->name_len);
        gSpriteEntries[4].flags |= SPRITE_FLAG_VISIBLE;
        name_draw();
        return;
    }
    if (n >= 10) {
        play_sound_effect(6);
        return;
    }
    // the space is the same on both pages: it keeps the last letter's, with no page change in the name
    gKanaWork.namePage[n] = v == 0 && n ? gKanaWork.namePage[n - 1] : v != 0;
    gKanaWork.nameCode[n] = (u8)v;
    if (!name_build(n + 1)) { // no more bytes: the name is full
        play_sound_effect(6);
        return;
    }
    gMenuWork->name_len = n + 1;
    play_sound_effect(4);
    if (gMenuWork->name_len == 10) {
        gSpriteEntries[4].flags &= (u16)~SPRITE_FLAG_VISIBLE;
        play_sound_effect(4);
        gMenuWork->grid_row = GRID_BUTTONS;
        gMenuWork->grid_col = 2;
    }
    name_draw();
}
#endif

void name_entry_animate_sprite(u16 anim_counter) {
    gSpriteEntries[20].frame = gNameEntrySpriteFrames[anim_counter & 3];
}

static s32 calc_text_pixel_width(const u8 *text) {
    s32 w = 0;
    s32 i;
#if EXP_KANA
    kana_sprite_page_reset();
    for (i = 0; i < 16 && text[i] != TEXT_EOS; i++)
        w += kana_sprite_width(text[i]);
    return w;
#endif
    for (i = 0; i < 10 && *text != TEXT_EOS; i++)
        w += gFontWidths[*text++][0];
    return w;
}

static inline u32 ato(u32 screen_block, u32 col) {
    return (screen_block << 11) + col * 2;
}

static void name_entry_draw_name_tiles(const u8 *name) {
    u16 *top;
    u16 *bot;
    s32 i;
    u8 char_idx, col, row;
    u32 scr;

    top = BG_TILEMAP(REG_BG1CNT) + 0x65;
    bot = BG_TILEMAP(REG_BG1CNT) + 0x85;
    for (i = 0; i < 10; i++) {
        if (*name != 0) {
            char_idx = *name - 1;
            scr = BGCNT_SCREEN_BLOCK(REG_BG1CNT);
            col = char_idx % 26;
            row = char_idx / 26;
            *top++ = *((u16 *)(VRAM + 0x204) + ((ato(scr, col) + row * 192) >> 1));
            *bot++ = *((u16 *)(VRAM + 0x244) + ((ato(BGCNT_SCREEN_BLOCK(REG_BG1CNT), col) + row * 192) >> 1));
        } else {
            *top++ = 0;
            *bot++ = 0;
        }
        name++;
    }
}

void name_entry_screen_update(void) {
    gNameEntryStates[gGameSubState]();
    if (gFrameCounter & 1) {
        gBg3Scroll.x++;
        gBg3Scroll.y++;
    }
    name_entry_animate_sprite(gFrameCounter >> 3);
}

void name_entry_clear(void) {
    clear_battle_sprite_slot(0, 0x80);
    reset_bg_scroll();
    REG_DISPCNT = 0x60;
    gGameSubState++;
}

// Inline helpers keep agbcc from refolding the sums (see CONTRIBUTING: mul9/sub8) and make it
// reload 0x06004000 instead of keeping it in a callee-saved register.
static inline s32 half8(s32 step) {
    return step / 2 - 0x50;
}
static inline s32 half4(s32 step) {
    return step / 2 + 0x40;
}
static inline s32 mul16(u8 row) {
    return row * 16;
}
static inline void *vram_at2(u32 off) {
    return (void *)(BG_CHAR_ADDR(1) + off);
}

// First step of the name-entry screen (runs once as it opens): BG1-3 tilemaps, tiles, palettes, the letter
// and cursor sprites.
void name_entry_init_graphics(void) {
    u32 size;
    u16 bgcnt;
    vu16 *bg1;
    vu16 *bg2;
    vu16 *bg3;
    u32 zero;
    u32 zero2;
    vu16 **pbg2;
    u8 i;
    u16 tile;
    u32 base;
    u16 *tile_ptr;
    u16 *map;
    s32 y;
    bg1 = &REG_BG1CNT;
    bgcnt = 0x1F05;
    *bg1 = bgcnt;
    bg2 = &REG_BG2CNT;
    bgcnt -= 0xFF;
    pbg2 = &bg2;
    *(*pbg2) = bgcnt;
    bg3 = &REG_BG3CNT;
    bgcnt -= 0xFF;
    *bg3 = bgcnt;
    decompress_and_write_tilemap(gNameEntryBg1Tilemap, *bg1);
    decompress_and_write_tilemap(gNameEntryBg2Tilemap, *(*pbg2));
    decompress_and_write_tilemap(gNameEntryBg3Tilemap, *bg3);
    size = dma3_copy_or_decompress(gNameEntryBgTiles, gDecompressBuffer);
    CpuSet(gDecompressBuffer, vram_at2(0), (size / 2) & 0x1FFFFF);
    gMenuWork->bg_tile_base = (size >> 5) - 1;
    CpuSet(gMedalIconTiles, vram_at2(size), (0x1000 / 2) & 0x1FFFFF);
#if EXP_KANA
    REG_BG0CNT = 0x1C04;
    decompress_and_write_tilemap(gKanaEntryBg0Tilemap, REG_BG0CNT);
#endif
    zero = 0;
    CpuFastSet(&zero, (void *)0x05000000, 0x01000080);
    zero2 = 0;
    CpuFastSet(&zero2, (void *)0x05000200, 0x01000080);
    lz_decompress_dispatch(gMenuObjTilesLz, (void *)OBJ_VRAM0);
    lz_decompress_dispatch(gSpriteFontTiles, (void *)(OBJ_VRAM0 + 0x7400));
    for (i = 0; i < 2; i++) {
        gSpriteEntries[i].flags = SPRITE_FLAG_ENABLED | SPRITE_FLAG_VISIBLE;
        gSpriteEntries[i].frame_table = 2;
        gSpriteEntries[i].palette = 0xE;
        gSpriteEntries[i].frame = 8;
    }

    gSpriteEntries[0].flags |= SPRITE_FLAG_VFLIP;
    gSpriteEntries[20].flags = SPRITE_FLAG_ENABLED;
    gSpriteEntries[20].frame_table = 2;
    gSpriteEntries[20].x = 0x10;
    gSpriteEntries[20].y = 0x10;
    gSpriteEntries[20].palette = 0;
    gSpriteEntries[20].frame = 0x23;
    if (gNameEntryMode == 0) {
        gSpriteEntries[20].flags |= SPRITE_FLAG_VISIBLE;
    } else {
        tile = gMenuWork->bg_tile_base + ((gMedals[gCurrentMedalSlot].graphicId * 4) + 1);
        tile |= 0x6000;
        base = BGCNT_SCREEN_OFFSET(REG_BG1CNT);
        map = (u16 *)(BG_SCREEN_ADDR(0) + base);
        tile_ptr = (u16 *)(base + (BG_VRAM + 0xC4));
        *tile_ptr = tile;
        tile_ptr = &map[0x63];
        *tile_ptr = tile + 1;
        tile_ptr = &map[0x82];
        *tile_ptr = tile + 2;
        tile_ptr = &map[0x83];
        *tile_ptr = tile + 3;
    }
    for (i = 0; i < 2; i++) {
        gSpriteEntries[i + 2].flags = SPRITE_FLAG_ENABLED;
        gSpriteEntries[i + 2].frame_table = 2;
        gSpriteEntries[i + 2].palette = 0xE;
        gSpriteEntries[i + 2].frame = 5;
    }

    gSpriteEntries[3].flags |= SPRITE_FLAG_HFLIP;
    gMenuWork->grid_col = 0;
    gMenuWork->grid_row = 0;
    gMenuWork->step = 0;
    gSpriteEntries[0].x = (y = (gMenuWork->grid_col * 8) + 0x14);
    gSpriteEntries[0].y = mul16(gMenuWork->grid_row) + half4(gMenuWork->step);
    gSpriteEntries[1].x = y;
    gSpriteEntries[1].y = mul16(gMenuWork->grid_row) - half8(gMenuWork->step);
    gSpriteEntries[4].flags = SPRITE_FLAG_ENABLED | SPRITE_FLAG_VISIBLE;
    gSpriteEntries[4].frame_table = 2;
    gSpriteEntries[4].palette = 0xE;
    gSpriteEntries[4].frame = 0x26;
    gGameSubState++;
}

void name_entry_load_name(void) {
    s8 i;
    s32 x;
    u8 k;
    const u8(*tbl)[2];

    REG_DISPCNT |= 0x200;
    REG_DISPCNT |= 0x400;
    REG_DISPCNT |= 0x800;
    REG_DISPCNT |= 0x1000;
#if EXP_KANA
    REG_DISPCNT |= 0x2100; // BG0 and window 0: the keyboard's rows
    REG_WIN0H = 0x00F0;
    REG_WIN0V = 0x3080;
    REG_WINOUT = 0x3F3E;
    grid_page(0);
    grid_cursor_draw();
#endif
    for (i = 0; i < 16; i++)
        gMenuWork->name_buf[i] = TEXT_EOS;
    disable_sprites(5, 10);
    switch (gNameEntryMode) {
    case 0:
        for (i = 0; i < 16; i++) {
            gMenuWork->name_buf[i] = gDefaultPlayerName[i];
            if (gMenuWork->name_buf[i] == TEXT_EOS)
                break;
        }
        gMenuWork->name_len = i;
        break;
    case 1:
        k = gMedals[gCurrentMedalSlot].graphicId;
        if (k <= 1) {
            for (i = 0; i < 16; i++) {
                gMenuWork->name_buf[i] = ((const u8 *)gMedalNames[k + 0x20])[i];
                if (gMenuWork->name_buf[i] == TEXT_EOS)
                    break;
            }
        } else {
            for (i = 0; i < 16; i++) {
                gMenuWork->name_buf[i] = ((const u8 *)gMedalNames[k])[i];
                if (gMenuWork->name_buf[i] == TEXT_EOS)
                    break;
            }
        }
        gMenuWork->name_len = i;
        break;
    case 2:
        for (i = 0; i < 16; i++) {
            gMenuWork->name_buf[i] = gMedals[gCurrentMedalSlot].name[i];
            if (gMenuWork->name_buf[i] == TEXT_EOS)
                break;
        }
        gMenuWork->name_len = i;
        break;
    }
    CpuSet(gMenuWork->name_buf, gMenuWork->name_buf + 0x10, 8);
    gSpriteEntries[4].x = calc_text_pixel_width(gMenuWork->name_buf) + 0x28;
    gSpriteEntries[4].y = 0x1B;
    render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
    x = gSpriteEntries[4].x + 2;
    {
        register const u8(*tb)[2] asm("r4");
        for (i = gMenuWork->name_len; i <= 9; i++) {
            tb = gFontWidths;
            gSpriteEntries[i + 5].flags = SPRITE_FLAG_ENABLED | SPRITE_FLAG_VISIBLE;
            gSpriteEntries[i + 5].frame_table = 0;
            gSpriteEntries[i + 5].palette = 0xD;
            gSpriteEntries[i + 5].frame = 0x42;
            gSpriteEntries[i + 5].x = x;
            gSpriteEntries[i + 5].y = 0x1C;
            gSpriteEntries[i + 5].order = 0xFF;
            x += tb[0x43][0];
        }
    }
#if EXP_KANA
    gKanaWork.nameMax = gNameEntryMode == 0 ? 15 : 13;
    name_parse();
    name_draw();
#endif
    CpuFastSet(gMenuDigitPalette, (void *)BG_PAL_BACKUP_ADDR(1), 8);
    CpuFastSet(gCursorArrowPalette, (void *)OBJ_PAL_BACKUP_ADDR(14), 8);
    CpuFastSet(gSpriteFontPalette, (void *)OBJ_PAL_BACKUP_ADDR(13), 8);
    CpuFastSet(gNameEntryObjPalette, gPaletteBackup, 8);
    CpuFastSet(gNameEntryBgPalettes, gPaletteBackupBg, 0x80);
    gGameWork.stepCounter = 0;
    gGameSubState++;
}

void name_entry_fade_in(void) {
    struct GameWork *game = &gGameWork;
    if (game->stepCounter <= 8) {
        bg_palettes_blend_masked_now(0, 0x20 - game->stepCounter * 4, 0xFFFF);
        obj_palettes_blend_masked_now(0, 0x20 - game->stepCounter * 4, 0xFFFF);
        game->stepCounter++;
    } else {
        gMenuWork->timer = 0;
        gMenuWork->returning = 0;
        gGameSubState++;
    }
}

// Per-frame update of the name-entry screen (runs every frame while naming a Medal): cursor blink and
// movement (rows 0-2 letters, row 3 Space / Back / End), Start / R / A / B, edits the name in gMenuWork->name_buf.
void name_entry_input(void) {
    s32 i;
    s32 x;
    u8 blank;
    u8 col;
    // FAKEMATCH: assigned inline in the arrow position expressions only to shape codegen
    s32 arrow_offset;

    gSpriteEntries[4].frame = ((gFrameCounter / 6) & 3) + 0x26;
    if (gMenuWork->returning) {
        if (gMenuWork->timer++ < 8)
            gMenuWork->step++;
        else {
            gMenuWork->timer = 0;
            gMenuWork->returning = 0;
        }
    } else {
        if (gMenuWork->timer++ < 8)
            gMenuWork->step--;
        else {
            gMenuWork->timer = 0;
            gMenuWork->returning = 1;
        }
    }

#if EXP_KANA
    // The screen's own keyboard and the name as letters (name_key).
    grid_move(KEYS_LO(gRepeatKeys));
    grid_cursor_draw();
    if (KEYS_LO(gNewKeys) & START_BUTTON) {
        play_sound_effect(4);
        gMenuWork->grid_row = GRID_BUTTONS;
        gMenuWork->grid_col = 2;
    } else if (KEYS_HI(gNewKeys) & R_BUTTON_HI)
        name_key(0);
    else if (KEYS_LO(gNewKeys) & A_BUTTON) {
        if (gMenuWork->grid_row == GRID_BUTTONS && gMenuWork->grid_col == 2) {
            gSpriteEntries[4].flags &= (u16)~SPRITE_FLAG_VISIBLE;
            blank = 1;
            for (i = 0; (u32)i < 16 && gMenuWork->name_buf[i] != TEXT_EOS; i++)
                if (gMenuWork->name_buf[i] != 0) {
                    blank = 0;
                    break;
                }
            if (blank)
                CpuSet(gMenuWork->name_buf + 0x10, gMenuWork->name_buf, 8);
            disable_sprites(5, NAME_SPR);
            disable_sprites(NAME_LINE, 10);
            render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
            play_sound_effect(7);
            gGameSubState++;
        } else if (gMenuWork->grid_row == GRID_BUTTONS)
            name_key(gMenuWork->grid_col ? GRID_BACK : 0);
        else if (grid_on_box()) {
            play_sound_effect(0xD);
            grid_page(grid_key() - KEY_PAGE);
        } else
            name_key(grid_key());
    } else if (gNewKeys & (B_BUTTON | L_BUTTON))
        name_key(GRID_BACK);
    return;
#endif

    if (KEYS_LO(gRepeatKeys) & DPAD_RIGHT) {
        play_sound_effect(2);
        col = gMenuWork->grid_col;
        if (gMenuWork->grid_row == 3 ? col == 2 : col == 0x19)
            gMenuWork->grid_col = 0;
        else
            gMenuWork->grid_col++;
    }
    if (KEYS_LO(gRepeatKeys) & DPAD_LEFT) {
        play_sound_effect(2);
        if (gMenuWork->grid_col == 0) {
            gMenuWork->grid_col = gMenuWork->grid_row == 3 ? 2 : 0x19;
        } else
            gMenuWork->grid_col--;
    }
    if (KEYS_LO(gRepeatKeys) & DPAD_UP) {
        play_sound_effect(2);
        if (gMenuWork->grid_row == 0) {
            gMenuWork->grid_row = 3;
            if (gMenuWork->grid_col <= 8)
                gMenuWork->grid_col = 0;
            else if (gMenuWork->grid_col <= 0x10)
                gMenuWork->grid_col = 1;
            else
                gMenuWork->grid_col = 2;
        } else {
            gMenuWork->grid_row--;
            if (gMenuWork->grid_row == 2)
                gMenuWork->grid_col = gNameEntryColumnRemap[gMenuWork->grid_col];
        }
    }
    if (KEYS_LO(gRepeatKeys) & DPAD_DOWN) {
        play_sound_effect(2);
        if (gMenuWork->grid_row == 3) {
            gMenuWork->grid_row = 0;
            gMenuWork->grid_col = gNameEntryColumnRemap[gMenuWork->grid_col];
        } else {
            gMenuWork->grid_row++;
            if (gMenuWork->grid_row == 3) {
                if (gMenuWork->grid_col <= 8)
                    gMenuWork->grid_col = 0;
                else if (gMenuWork->grid_col <= 0x10)
                    gMenuWork->grid_col = 1;
                else
                    gMenuWork->grid_col = 2;
            }
        }
    }

    if (gMenuWork->grid_row == 3) {
        gSpriteEntries[0].x = gMenuWork->grid_col * 64 - (arrow_offset = (s32)gMenuWork->step / 2 - 0x18);
        gSpriteEntries[0].y = 0x8C;
        gSpriteEntries[1].x = gMenuWork->grid_col * 64 + (arrow_offset = (s32)gMenuWork->step / 2 + 0x58);
        gSpriteEntries[1].y = gSpriteEntries[0].y;
        gSpriteEntries[0].frame = 5;
        gSpriteEntries[1].frame = 5;
        gSpriteEntries[0].flags &= (u16)~SPRITE_FLAG_VFLIP;
        gSpriteEntries[1].flags |= SPRITE_FLAG_HFLIP;
    } else {
        gSpriteEntries[0].x = gMenuWork->grid_col * 8 + 0x14;
        gSpriteEntries[0].y = gMenuWork->grid_row * 24 + (arrow_offset = (s32)gMenuWork->step / 2 + 0x40);
        gSpriteEntries[1].x = gSpriteEntries[0].x;
        gSpriteEntries[1].y = gMenuWork->grid_row * 24 - (arrow_offset = (s32)gMenuWork->step / 2 - 0x50);
        gSpriteEntries[0].frame = 8;
        gSpriteEntries[1].frame = 8;
        gSpriteEntries[0].flags |= SPRITE_FLAG_VFLIP;
        gSpriteEntries[1].flags &= (u16)~SPRITE_FLAG_HFLIP;
    }

    if (KEYS_LO(gNewKeys) & START_BUTTON) {
    start:
        play_sound_effect(4);
        gMenuWork->grid_row = 3;
        gMenuWork->grid_col = 2;
    } else if (KEYS_HI(gNewKeys) & R_BUTTON_HI) {
    space:
        if (gMenuWork->name_len <= 9) {
            play_sound_effect(4);
            gMenuWork->name_buf[gMenuWork->name_len] = 0;
            gMenuWork->name_len++;
            if (gMenuWork->name_len == 10) {
                gSpriteEntries[4].flags &= (u16)~SPRITE_FLAG_VISIBLE;
                disable_sprites(5, 10);
                render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
                goto start;
            }
        } else
            play_sound_effect(6);
        goto redraw;
    } else if (KEYS_LO(gNewKeys) & A_BUTTON) {
        if (gMenuWork->grid_row == 3) {
            switch (gMenuWork->grid_col) {
            case 1:
                goto back;
            case 0:
                goto space;
            case 2:
                gSpriteEntries[4].flags &= (u16)~SPRITE_FLAG_VISIBLE;
                blank = 1;
                for (i = 0; (u32)i < 16 && gMenuWork->name_buf[i] != TEXT_EOS; i++) {
                    if (gMenuWork->name_buf[i] != 0) {
                        blank = 0;
                        break;
                    }
                }
                if (blank)
                    CpuSet(gMenuWork->name_buf + 0x10, gMenuWork->name_buf, 8);
                disable_sprites(5, 10);
                render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
                play_sound_effect(7);
                gGameSubState++;
                return;
            }
        }
        if (gMenuWork->name_len <= 9) {
            play_sound_effect(4);
            gMenuWork->name_buf[gMenuWork->name_len] = gMenuWork->grid_row * 26 + gMenuWork->grid_col + 1;
            gMenuWork->name_len++;
            if (gMenuWork->name_len == 10) {
                gSpriteEntries[4].flags &= (u16)~SPRITE_FLAG_VISIBLE;
                disable_sprites(5, 10);
                render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
                goto start;
            }
        } else
            play_sound_effect(6);
    redraw:
        disable_sprites(5, 10);
        render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
    } else if (gNewKeys & (B_BUTTON | L_BUTTON)) {
    back:
        play_sound_effect(5);
        if (gMenuWork->name_len != 0) {
            gMenuWork->name_len--;
            gMenuWork->name_buf[gMenuWork->name_len] = TEXT_EOS;
        } else {
            gMenuWork->name_len = 0;
            gMenuWork->name_buf[gMenuWork->name_len] = TEXT_EOS;
        }
        disable_sprites(5, 10);
        render_text_sprites_at(gMenuWork->name_buf, 5, 5, 3, 10, 13, 1, 0);
        gSpriteEntries[4].flags |= SPRITE_FLAG_VISIBLE;
    } else
        return;

    gSpriteEntries[4].x = calc_text_pixel_width(gMenuWork->name_buf) + 0x28;
    gSpriteEntries[4].y = 0x1B;
    x = gSpriteEntries[4].x + 2;
    {
        register const u8(*tb)[2] asm("r4");
        for (i = gMenuWork->name_len; i <= 9; i++) {
            tb = gFontWidths;
            gSpriteEntries[i + 5].flags = SPRITE_FLAG_ENABLED | SPRITE_FLAG_VISIBLE;
            gSpriteEntries[i + 5].frame_table = 0;
            gSpriteEntries[i + 5].palette = 0xD;
            gSpriteEntries[i + 5].frame = 0x42;
            gSpriteEntries[i + 5].x = x;
            gSpriteEntries[i + 5].y = 0x1C;
            gSpriteEntries[i + 5].order = 0xFF;
            x += tb[0x43][0];
            tb = gFontWidths;
        }
    }
}

void name_entry_wait_sound(void) {
    u32 playing = is_sound_effect_playing(7);
    if (playing == 0) {
        gGameWork.stepCounter = playing;
        gGameSubState++;
    }
}

void name_entry_fade_out_store_name(void) {
    struct GameWork *game = &gGameWork;
    u8 *n = &game->stepCounter;

    if (*n <= 8) {
        bg_palettes_blend_masked_now(0, *n * 4, 0xFFFF);
        obj_palettes_blend_masked_now(0, *n * 4, 0xFFFF);
        (*n)++;
    } else {
        u32 zero;

        REG_DISPCNT &= 0xFDFF;
#if EXP_KANA
        REG_DISPCNT &= 0xDEFF;
        gBg0Scroll.y = 0;
#endif
        zero = 0;
        CpuFastSet(&zero, (void *)VRAM, 0x01006000);
        switch (gNameEntryMode) {
        case 0:
            CpuSet(gMenuWork->name_buf, gPlayerRecord.name, 8);
            dispatch_by_index_0476e8(0);
            break;
        case 1:
            CpuSet(gMenuWork->name_buf, gMedals[gCurrentMedalSlot].name, 7);
            dispatch_by_index_0476e8(1);
            break;
        case 2:
            CpuSet(gMenuWork->name_buf, gMedals[gCurrentMedalSlot].name, 7);
            gGameState = MODE2_STATE_MEDAL_RENAME;
            gGameSubState = 10;
            break;
        }
    }
}
