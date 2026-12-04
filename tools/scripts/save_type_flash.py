"""save_type_flash.py - EXP_BIG_SAVE: troca a string da biblioteca de save na ROM, EEPROM_V122 -> FLASH_V126.

Emuladores e flashcarts escolhem o tipo de save por essa string; o codigo nao a le. Ela esta no meio de um stub de
dados copiado da ROM (data/data_083AB9D0.s), que o renderizador de stubs regenera, entao a troca e feita no binario
depois do objcopy (regra $(ROM) do Makefile, so com -DEXP_BIG_SAVE=1).
Uso: python3 tools/scripts/save_type_flash.py ROM.gba
"""
import sys

OLD, NEW = b"EEPROM_V122\x00", b"FLASH_V126\x00\x00"

rom = bytearray(open(sys.argv[1], "rb").read())
if rom.count(b"EEPROM_V") != 1 or rom.find(OLD) < 0:
    sys.exit(f"{sys.argv[1]}: esperava um EEPROM_V122 na ROM")
at = rom.find(OLD)
rom[at:at + len(OLD)] = NEW
open(sys.argv[1], "wb").write(rom)
print(f"save: Flash 64 KB (FLASH_V126 em {at:#x})")
