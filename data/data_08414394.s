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
	.incbin "baserom.gba", 0x47EB80, 0xC0

	.global gFieldEffectObjPalettes
gFieldEffectObjPalettes:
	.incbin "baserom.gba", 0x47EC40, 0x80

	.global gFieldEffectObjTiles
gFieldEffectObjTiles:
	.incbin "baserom.gba", 0x47ECC0, 0x1340
