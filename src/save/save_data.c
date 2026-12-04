// Battery save on EEPROM: save_dispatch (load / save with the timer IRQ from eeprom_setup_timer_irq),
// load_save_with_retries, and the (de)serialisation and validation of the game's save block. Called by the
// title menu, the save screen and the link scenes. EXP_BIG_SAVE: 64 KB Flash instead of the EEPROM, Tinpet and
// inventory in a fixed layout (SAVE_TINPET_ID, SAVE_INV_STRIDE); see pc/research/PLANO_SAVE_FLASH.md.
#include "global.h"

static s32 write_save_to_eeprom(u16 *src, u32 force);

#if EXP_BIG_SAVE
// Bare Tinpet ids of a team slot: RAM / tables (MEDAPART_BARE_TINPET + gender) <-> save image (SAVE_TINPET_ID +
// gender). Other ids pass unchanged.
static void team_slot_tinpet_ids(struct TeamSlot *slot, u32 from, u32 to) {
    medapart_id_t *ids[4];
    s32 k;

    ids[0] = &slot->head;
    ids[1] = &slot->rightArm;
    ids[2] = &slot->leftArm;
    ids[3] = &slot->legs;
    for (k = 0; k < 4; k++) {
        if (*ids[k] == from || *ids[k] == from + 1)
            *ids[k] = *ids[k] - from + to;
    }
}

// Byte i of the RAM inventory (MEDAPART_INV_STRIDE per kind) -> offset in the save's fixed inventory
#define SAVE_INV_AT(i) ((i) / MEDAPART_INV_STRIDE * SAVE_INV_STRIDE + (i) % MEDAPART_INV_STRIDE)

static u8 *save_inv_byte(struct SaveData *save, u32 at) {
    return at < 0x780 ? &((u8 *)save->medaparts)[at] : &save->medapartsExtra[at - 0x780];
}

// 64 KB Flash (standard 0x5555 / 0x2AAA commands, 4 KB sectors). The chip id is read before any other access:
// emulators pick the save type on the first access and a plain read would make it SRAM.
#define FLASH_BASE ((vu8 *)0x0E000000)

static void flash_cmd(u8 c) {
    FLASH_BASE[0x5555] = 0xAA;
    FLASH_BASE[0x2AAA] = 0x55;
    FLASH_BASE[0x5555] = c;
}

static void flash_wait(vu8 *at, u8 v) {
    s32 t = 0x100000;
    while (*at != v && --t)
        ;
}

static void flash_delay(void) {
    vs32 t;
    for (t = 0; t < 0x2000; t++)
        ;
}

static void flash_begin(void) {
    REG_WAITCNT = (REG_WAITCNT & ~3) | 3; // SRAM / Flash: 8 wait states
    flash_cmd(0x90);                      // chip id mode ...
    flash_delay();
    flash_cmd(0xF0);                      // ... and back to read mode
    flash_delay();
}

static void flash_read(u8 *dst, u32 n) {
    u32 i;
    flash_begin();
    for (i = 0; i < n; i++)
        dst[i] = FLASH_BASE[i];
}

static void flash_write(const u8 *src, u32 n) {
    u32 i;
    flash_begin();
    for (i = 0; i < (n + 0xFFF) >> 12; i++) {
        flash_cmd(0x80);
        FLASH_BASE[0x5555] = 0xAA;
        FLASH_BASE[0x2AAA] = 0x55;
        FLASH_BASE[i << 12] = 0x30; // sector erase
        flash_wait(&FLASH_BASE[i << 12], 0xFF);
    }
    for (i = 0; i < n; i++) {
        if (src[i] != 0xFF) {
            flash_cmd(0xA0); // byte program
            FLASH_BASE[i] = src[i];
            flash_wait(&FLASH_BASE[i], src[i]);
        }
    }
}
#endif

s32 save_dispatch(s32 mode) {
    s32 ret = 0;
    u32 zero = ret;
    u8 *buf = gDecompressBuffer;
    u16 ie;
    s32 i;

#if EXP_BIG_SAVE
    CpuSet(&zero, buf, CPU_SET_SRC_FIXED | CPU_SET_32BIT | ((sizeof(struct SaveData) + 3) / 4));
#else
    CpuSet(&zero, buf, CPU_SET_SRC_FIXED | CPU_SET_32BIT | 0x72E);
#endif
    REG_IME = ret;
    ie = REG_IE;
    REG_IE = 0x2020;
    REG_IME = 1;
    switch (mode) {
    case 0: {
        // FAKEMATCH: pins the gSaveStatus pointer to r0
        register u8 *status_ptr asm("r0") = (u8 *)&gSaveStatus;
        *status_ptr |= 1;
    }
        serialize_save_data((struct SaveData *)buf);
        ret = write_save_to_eeprom((u16 *)DECOMPRESS_BUFFER_ADDR, 0);
        break;
    case 1:
        ret = validate_save_data((struct SaveData *)buf);
        load_save_data((struct SaveData *)buf);
        break;
    case 2:
        gSaveStatus.saveExists = 0;
        for (i = 0; i < 16; i++)
            gDecompressBuffer[i] = gSaveMagicErased[i];
        ret = write_save_to_eeprom((u16 *)DECOMPRESS_BUFFER_ADDR, 0);
        break;
    }
    REG_IE |= ie;
    return ret;
}

u16 eeprom_setup_timer_irq(void) {
    return sub_0807C7A8(2, &gIntrTable[11]);
}

s32 load_save_with_retries(void) {
    s32 i, ret;
    u8 *name_ptr;
    u8 fe;
    // FAKEMATCH: pins the sound-busy result to r1
    register s32 sfx_busy asm("r1");
    if ((sfx_busy = is_sound_effect_playing(4)) != 0)
        return sfx_busy;
    play_song(0);
    play_sound_effect(0);
    name_ptr = (u8 *)&gPlayerRecord;
    fe = 0xFE;
    i = 15;
    name_ptr += 19;
    for (; i >= 0; i--)
        *name_ptr-- = fe;
    for (i = 0; i <= 3; i++) {
        ret = save_dispatch(1);
        if (ret == 0)
            break;
    }
    return ret;
}

void load_save_data(struct SaveData *save) {
    s32 i;
    struct MedalData *medal;

    gPlayerRecord = save->player;
    medal = save->medals;
    for (i = 0; i < 30; i++) {
        memcpy_optimized(&gMedals[i], medal, sizeof(struct MedalData));
        medal++;
    }
#if EXP_BIG_SAVE
    for (i = 0; i < MEDAPART_INV_SIZE; i++)
        gMedapartInventory[i] = *save_inv_byte(save, SAVE_INV_AT(i));
#elif NUM_MEDABOTS <= 120
    for (i = 0; i < 0x3C0; i++)
        gMedapartInventory[i] = save->medaparts[i];
#elif NUM_MEDABOTS <= 240
    for (i = 0; i < MEDAPART_INV_SIZE; i++)
        gMedapartInventory[i] = ((u8 *)save->medaparts)[i];
#else
    for (i = 0; i < MEDAPART_INV_SIZE; i++)
        gMedapartInventory[i] = i < 0x780 ? ((u8 *)save->medaparts)[i] : save->medapartsExtra[i - 0x780];
#endif
    for (i = 0; i < 9; i++) {
        gTeamSlots[i] = save->team[i];
#if EXP_BIG_SAVE
        team_slot_tinpet_ids(&gTeamSlots[i], SAVE_TINPET_ID, MEDAPART_BARE_TINPET);
#endif
    }
    CpuSet(save->items, gItemInventory, 0x40);
    CpuSet(save->field, &gFieldWork, 0x660);
    gOptionTimeLimit = save->flags & 3;
    gOptionSkipMessages = (save->flags >> 2) & 1;
    gOptionBattleMusic = (save->flags >> 3) & 3;
    gSaveStatus.linkIntroSeen = (save->flags >> 5) & 1;
#if EXP_OPTION_SCENE
    gSaveStatus.sceneOff = (save->flags >> 6) & 1;
#endif
}

void serialize_save_data(struct SaveData *save) {
    s32 i;
    u16 sum;
    u8 *bytes;
    struct MedalData *medal;

    for (i = 0; i < 16; i++)
        save->magic[i] = gSaveMagic[i];
    save->player = gPlayerRecord;
    medal = save->medals;
    for (i = 0; i < 30; i++) {
        memcpy_optimized(medal, &gMedals[i], sizeof(struct MedalData));
        medal++;
    }
#if EXP_BIG_SAVE
    for (i = 0; i < MEDAPART_INV_SIZE; i++) // ids sem bot nesta build ficam 0 (o buffer veio zerado)
        *save_inv_byte(save, SAVE_INV_AT(i)) = gMedapartInventory[i];
#elif NUM_MEDABOTS <= 120
    for (i = 0; i < 0x3C0; i++)
        save->medaparts[i] = gMedapartInventory[i];
#elif NUM_MEDABOTS <= 240
    for (i = 0; i < MEDAPART_INV_SIZE; i++)
        ((u8 *)save->medaparts)[i] = gMedapartInventory[i];
#else
    for (i = 0; i < MEDAPART_INV_SIZE; i++)
    {
        if (i < 0x780)
            ((u8 *)save->medaparts)[i] = gMedapartInventory[i];
        else
            save->medapartsExtra[i - 0x780] = gMedapartInventory[i];
    }
#endif
    for (i = 0; i < 9; i++) {
        save->team[i] = gTeamSlots[i];
#if EXP_BIG_SAVE
        team_slot_tinpet_ids(&save->team[i], MEDAPART_BARE_TINPET, SAVE_TINPET_ID);
#endif
    }
    CpuSet(gItemInventory, save->items, 0x40);
    CpuSet(&gFieldWork, save->field, 0x660);
    save->flags =
        gOptionTimeLimit | (gOptionSkipMessages << 2) | (gOptionBattleMusic << 3) | (gSaveStatus.linkIntroSeen << 5)
#if EXP_OPTION_SCENE
        | (gSaveStatus.sceneOff << 6)
#endif
        ;
    save->checksum = 0;
    sum = 0;
    bytes = (u8 *)save;
    for (i = 0; i < sizeof(struct SaveData); i++)
        sum += *bytes++;
    save->checksum = sum;
}

s32 validate_save_data(struct SaveData *save) {
    u16 buf[4];
    u16 *dst;
    s32 i;
    s32 n;
    u8 *bytes;
    u16 sum;
    u32 check_value; // the empty-name flag, then the stored checksum (one variable in the original)

#if EXP_BIG_SAVE
    flash_read((u8 *)save, sizeof(struct SaveData));
#else
#if NUM_MEDABOTS > 240
    n = (sizeof(struct SaveData) + 7) / 8; // blocos de 8 B da EEPROM (1024 no chip de 8 KB)
#else
    n = 920;
#endif
    dst = (u16 *)save;
    for (i = 0; i < n; i++) {
        ReadEepromDword(i, buf);
        *dst++ = buf[0];
        *dst++ = buf[1];
        *dst++ = buf[2];
        *dst++ = buf[3];
    }
#endif
    for (i = 0; i < 16; i++) {
        if (gSaveMagic[i] != save->magic[i])
            return 1;
    }
    check_value = TRUE;
    for (i = 0; i < 16; i++) {
        if (save->player.name[i] == 0xFE)
            break;
        if (save->player.name[i] != 0) {
            check_value = FALSE;
            break;
        }
    }
    if (check_value)
        return -1;
    if (save->player.money > 99999)
        return -1;
    if (save->player.robattleCounts[0] > 9999)
        return -1;
    if (save->player.robattleCounts[0] < save->player.robattleCounts[1])
        return -1;
    if (save->player.playTime > PLAY_TIME_MAX)
        return -1;
    if ((save->flags & 3) > 2)
        return -1;
    if (((save->flags >> 3) & 3) > 2)
        return -1;
    check_value = save->checksum;
    save->checksum = 0;
    sum = 0;
    bytes = (u8 *)save;
    for (i = 0; i < sizeof(struct SaveData); i++)
        sum += *bytes++;
    if (sum != check_value)
        return -1;
    return 0;
}

static s32 write_save_to_eeprom(u16 *src, u32 force) {
#if EXP_BIG_SAVE
    flash_write((const u8 *)src, sizeof(struct SaveData));
    return 0;
#else
    u16 buf[4];
    s32 i;
    s32 n;
    u16 changed;
    u32 j;

#if NUM_MEDABOTS > 240
    n = (sizeof(struct SaveData) + 7) / 8; // blocos de 8 B da EEPROM (1024 no chip de 8 KB)
#else
    n = 920;
#endif
    if ((u8)force) {
        for (i = 0; i < n; i++) {
            buf[0] = *src++;
            buf[1] = *src++;
            buf[2] = *src++;
            buf[3] = *src++;
            ProgramEepromDwordEx(i, buf);
        }
    } else {
        for (i = 0; i < n; i++) {
            changed = ReadEepromDword(i, buf);
            for (j = 0; j < 4; j++) {
                if (buf[j] != *src) {
                    buf[j] = *src;
                    changed = 1;
                }
                src++;
            }
            if (changed)
                ProgramEepromDwordEx(i, buf);
        }
    }
    return 0;
#endif
}
