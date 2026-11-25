	.section .rodata

	.global gSpriteSheetVariantTables
gSpriteSheetVariantTables:
	.incbin "baserom.gba", 0x414394, 0x5D4

	.global gTextTable
gTextTable:
	.incbin "baserom.gba", 0x414968, 0x69AF4

	.global gTextBankTables
gTextBankTables:
	.incbin "baserom.gba", 0x47E45C, 0x468

	.global gScriptItemMessages
gScriptItemMessages:
	.incbin "baserom.gba", 0x47E8C4, 0x84

	.global gDpadRemapFloorTiles
gDpadRemapFloorTiles:
	.incbin "baserom.gba", 0x47E948, 0x238

	.global gAreaSongs
gAreaSongs:
	.byte 29, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49
	.byte 30, 30, 40, 43, 43, 43, 49, 26, 26, 26, 26, 26, 26, 26, 50, 22
	.byte 49, 35, 35, 47, 33, 33, 33, 33, 35, 30, 35, 35, 22, 22, 32, 33
	.byte 33, 33, 33, 33, 33, 33, 33, 33, 38, 32, 50, 49, 47, 47, 32, 38
	.byte 38, 38, 38, 38, 32, 48, 38, 38, 38, 38, 38, 38, 38, 38, 38, 38
	.byte 36, 36, 36, 36, 36, 51, 49, 52, 52, 52, 47, 47, 49, 49, 49, 51
	.byte 49, 49, 49, 49, 49, 51, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49
	.byte 49, 49, 49, 49, 49, 49, 49, 42, 42, 41, 49, 49, 50, 49, 49, 49
	.byte 51, 49, 49, 49, 49, 49, 49, 31, 31, 31, 49, 49, 49, 49, 33, 46
	.byte 46, 46, 46, 33, 33, 33, 34, 34, 34, 34, 34, 34, 34, 50, 49, 49
	.byte 49, 34, 34, 48, 34, 37, 37, 37, 37, 37, 37, 37, 37, 27, 49, 49
	.byte 49, 49, 49, 49, 49, 49, 49, 50, 37, 37, 37, 29, 22, 22, 32, 32

	.global gFieldEffectObjPalettes
gFieldEffectObjPalettes:
	.incbin "baserom.gba", 0x47EC40, 0x80

	.global gFieldEffectObjTiles
gFieldEffectObjTiles:
	.incbin "baserom.gba", 0x47ECC0, 0x80
