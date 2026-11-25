	.section .rodata

	.global gData_08590000
gData_08590000:
	.incbin "baserom.gba", 0x590000, 0x50A38

	.global gMapSpriteSheet37Palette
gMapSpriteSheet37Palette:
	.incbin "baserom.gba", 0x5E0A38, 0x20

	.global gMapSpriteSheet37Tiles
gMapSpriteSheet37Tiles:
	.incbin "baserom.gba", 0x5E0A58, 0xF94

	.global gMapSpriteSheet40Palette
gMapSpriteSheet40Palette:
	.incbin "baserom.gba", 0x5E19EC, 0x20

	.global gMapSpriteSheet40Tiles
gMapSpriteSheet40Tiles:
	.incbin "baserom.gba", 0x5E1A0C, 0x1894

	.global gMapSpriteSheet46Palette
gMapSpriteSheet46Palette:
	.incbin "baserom.gba", 0x5E32A0, 0x20

	.global gMapSpriteSheet46Tiles
gMapSpriteSheet46Tiles:
	.incbin "baserom.gba", 0x5E32C0, 0x7E8

	.global gMapSpriteSheet48Palette
gMapSpriteSheet48Palette:
	.incbin "baserom.gba", 0x5E3AA8, 0x20

	.global gMapSpriteSheet48Tiles
gMapSpriteSheet48Tiles:
	.incbin "baserom.gba", 0x5E3AC8, 0x1661C

	.global gFieldSharedSpritePalette
gFieldSharedSpritePalette:
	.incbin "baserom.gba", 0x5FA0E4, 0x20

	.global gShadowTilesLz
gShadowTilesLz:
	.incbin "baserom.gba", 0x5FA104, 0x40

	.global gVehicleMenuNameTiles
gVehicleMenuNameTiles:
	.incbin "baserom.gba", 0x5FA144, 0x394

	.global gVehicleMenuNamesTilemap
gVehicleMenuNamesTilemap:
	.incbin "baserom.gba", 0x5FA4D8, 0x100

	.global gVehicleMenuBlankRowTiles
gVehicleMenuBlankRowTiles:
	.incbin "baserom.gba", 0x5FA5D8, 0x48

	.global gVehicleMenuBlankRowTilemap
gVehicleMenuBlankRowTilemap:
	.incbin "baserom.gba", 0x5FA620, 0x20

	.global gVehicleIconPalette
gVehicleIconPalette:
	.incbin "baserom.gba", 0x5FA640, 0x20

	.global gMiniSWheelIconTiles
gMiniSWheelIconTiles:
	.incbin "baserom.gba", 0x5FA660, 0x88

	.global gSilverLocketIconTiles
gSilverLocketIconTiles:
	.incbin "baserom.gba", 0x5FA6E8, 0x8C

	.global gWingsOfWindIconTiles
gWingsOfWindIconTiles:
	.incbin "baserom.gba", 0x5FA774, 0x88

	.global gPeriscopeIconTiles
gPeriscopeIconTiles:
	.incbin "baserom.gba", 0x5FA7FC, 0x60

	.global gVehicleIconDimPalette
gVehicleIconDimPalette:
	.incbin "baserom.gba", 0x5FA85C, 0x20

	.global gMiniSWheelIconDimTiles
gMiniSWheelIconDimTiles:
	.incbin "baserom.gba", 0x5FA87C, 0x88

	.global gSilverLocketIconDimTiles
gSilverLocketIconDimTiles:
	.incbin "baserom.gba", 0x5FA904, 0x8C

	.global gWingsOfWindIconDimTiles
gWingsOfWindIconDimTiles:
	.incbin "baserom.gba", 0x5FA990, 0x88

	.global gPeriscopeIconDimTiles
gPeriscopeIconDimTiles:
	.incbin "baserom.gba", 0x5FAA18, 0x80

	.global gVehicleIconBlankTiles
gVehicleIconBlankTiles:
	.incbin "baserom.gba", 0x5FAA98, 0x64
	.global sAreaGfx_palette_5FAAFC
sAreaGfx_palette_5FAAFC:
	.incbin "graphics/maps/palette_5FAAFC.pal"   @ 0x5FAAFC, 0x1A0
	.global sAreaGfx_animtiles_5FAC9C
sAreaGfx_animtiles_5FAC9C:
	.incbin "graphics/maps/animtiles_5FAC9C.lz"   @ 0x5FAC9C, 0x46E
	.global sAreaGfxGap_5FB10A
sAreaGfxGap_5FB10A:
	.incbin "baserom.gba", 0x5FB10A, 0x2
	.global sAreaGfx_tiles_5FB10C
sAreaGfx_tiles_5FB10C:
	.incbin "graphics/maps/tiles_5FB10C.lz"   @ 0x5FB10C, 0x39AB
	.global sAreaGfxGap_5FEAB7
sAreaGfxGap_5FEAB7:
	.incbin "baserom.gba", 0x5FEAB7, 0x1
	.global sAreaGfx_tilemaps_5FEAB8
sAreaGfx_tilemaps_5FEAB8:
	.incbin "graphics/maps/tilemaps_5FEAB8.lz"   @ 0x5FEAB8, 0x518
	.global sAreaGfxGap_5FEFD0
sAreaGfxGap_5FEFD0:
	.incbin "baserom.gba", 0x5FEFD0, 0x12BC
	.global sAreaGfx_palette_60028C
sAreaGfx_palette_60028C:
	.incbin "graphics/maps/palette_60028C.pal"   @ 0x60028C, 0x1A0
	.global sAreaGfx_animtiles_60042C
sAreaGfx_animtiles_60042C:
	.incbin "graphics/maps/animtiles_60042C.lz"   @ 0x60042C, 0xB
	.global sAreaGfxGap_600437
sAreaGfxGap_600437:
	.incbin "baserom.gba", 0x600437, 0x1
	.global sAreaGfx_tiles_600438
sAreaGfx_tiles_600438:
	.incbin "graphics/maps/tiles_600438.lz"   @ 0x600438, 0x1DD7
	.global sAreaGfxGap_60220F
sAreaGfxGap_60220F:
	.incbin "baserom.gba", 0x60220F, 0x1
	.global sAreaGfx_tilemaps_602210
sAreaGfx_tilemaps_602210:
	.incbin "graphics/maps/tilemaps_602210.lz"   @ 0x602210, 0x18B
	.global sAreaGfxGap_60239B
sAreaGfxGap_60239B:
	.incbin "baserom.gba", 0x60239B, 0x805
	.global sAreaGfx_palette_602BA0
sAreaGfx_palette_602BA0:
	.incbin "graphics/maps/palette_602BA0.pal"   @ 0x602BA0, 0x1A0
	.global sAreaGfx_animtiles_602D40
sAreaGfx_animtiles_602D40:
	.incbin "graphics/maps/animtiles_602D40.lz"   @ 0x602D40, 0xB
	.global sAreaGfxGap_602D4B
sAreaGfxGap_602D4B:
	.incbin "baserom.gba", 0x602D4B, 0x1
	.global sAreaGfx_tiles_602D4C
sAreaGfx_tiles_602D4C:
	.incbin "graphics/maps/tiles_602D4C.lz"   @ 0x602D4C, 0x15ED
	.global sAreaGfxGap_604339
sAreaGfxGap_604339:
	.incbin "baserom.gba", 0x604339, 0x3
	.global sAreaGfx_tilemaps_60433C
sAreaGfx_tilemaps_60433C:
	.incbin "graphics/maps/tilemaps_60433C.lz"   @ 0x60433C, 0x1F5
	.global sAreaGfxGap_604531
sAreaGfxGap_604531:
	.incbin "baserom.gba", 0x604531, 0x7B3
	.global sAreaGfx_palette_604CE4
sAreaGfx_palette_604CE4:
	.incbin "graphics/maps/palette_604CE4.pal"   @ 0x604CE4, 0x1A0
	.global sAreaGfx_animtiles_604E84
sAreaGfx_animtiles_604E84:
	.incbin "graphics/maps/animtiles_604E84.lz"   @ 0x604E84, 0xB
	.global sAreaGfxGap_604E8F
sAreaGfxGap_604E8F:
	.incbin "baserom.gba", 0x604E8F, 0x1
	.global sAreaGfx_tiles_604E90
sAreaGfx_tiles_604E90:
	.incbin "graphics/maps/tiles_604E90.lz"   @ 0x604E90, 0x122F
	.global sAreaGfxGap_6060BF
sAreaGfxGap_6060BF:
	.incbin "baserom.gba", 0x6060BF, 0x1
	.global sAreaGfx_tilemaps_6060C0
sAreaGfx_tilemaps_6060C0:
	.incbin "graphics/maps/tilemaps_6060C0.lz"   @ 0x6060C0, 0xDE
	.global sAreaGfxGap_60619E
sAreaGfxGap_60619E:
	.incbin "baserom.gba", 0x60619E, 0x40A
	.global sAreaGfx_palette_6065A8
sAreaGfx_palette_6065A8:
	.incbin "graphics/maps/palette_6065A8.pal"   @ 0x6065A8, 0x1A0
	.global sAreaGfx_animtiles_606748
sAreaGfx_animtiles_606748:
	.incbin "graphics/maps/animtiles_606748.lz"   @ 0x606748, 0xB
	.global sAreaGfxGap_606753
sAreaGfxGap_606753:
	.incbin "baserom.gba", 0x606753, 0x1
	.global sAreaGfx_tiles_606754
sAreaGfx_tiles_606754:
	.incbin "graphics/maps/tiles_606754.lz"   @ 0x606754, 0xAB2
	.global sAreaGfxGap_607206
sAreaGfxGap_607206:
	.incbin "baserom.gba", 0x607206, 0x2
	.global sAreaGfx_tilemaps_607208
sAreaGfx_tilemaps_607208:
	.incbin "graphics/maps/tilemaps_607208.lz"   @ 0x607208, 0x126
	.global sAreaGfxGap_60732E
sAreaGfxGap_60732E:
	.incbin "baserom.gba", 0x60732E, 0x372
	.global sAreaGfx_palette_6076A0
sAreaGfx_palette_6076A0:
	.incbin "graphics/maps/palette_6076A0.pal"   @ 0x6076A0, 0x1A0
	.global sAreaGfx_animtiles_607840
sAreaGfx_animtiles_607840:
	.incbin "graphics/maps/animtiles_607840.lz"   @ 0x607840, 0xB
	.global sAreaGfxGap_60784B
sAreaGfxGap_60784B:
	.incbin "baserom.gba", 0x60784B, 0x1
	.global sAreaGfx_tiles_60784C
sAreaGfx_tiles_60784C:
	.incbin "graphics/maps/tiles_60784C.lz"   @ 0x60784C, 0x1860
	.global sAreaGfx_tilemaps_6090AC
sAreaGfx_tilemaps_6090AC:
	.incbin "graphics/maps/tilemaps_6090AC.lz"   @ 0x6090AC, 0x10F
	.global sAreaGfxGap_6091BB
sAreaGfxGap_6091BB:
	.incbin "baserom.gba", 0x6091BB, 0x4ED
	.global sAreaGfx_palette_6096A8
sAreaGfx_palette_6096A8:
	.incbin "graphics/maps/palette_6096A8.pal"   @ 0x6096A8, 0x1A0
	.global sAreaGfx_animtiles_609848
sAreaGfx_animtiles_609848:
	.incbin "graphics/maps/animtiles_609848.lz"   @ 0x609848, 0xB
	.global sAreaGfxGap_609853
sAreaGfxGap_609853:
	.incbin "baserom.gba", 0x609853, 0x1
	.global sAreaGfx_tiles_609854
sAreaGfx_tiles_609854:
	.incbin "graphics/maps/tiles_609854.lz"   @ 0x609854, 0x1451
	.global sAreaGfxGap_60ACA5
sAreaGfxGap_60ACA5:
	.incbin "baserom.gba", 0x60ACA5, 0x3
	.global sAreaGfx_tilemaps_60ACA8
sAreaGfx_tilemaps_60ACA8:
	.incbin "graphics/maps/tilemaps_60ACA8.lz"   @ 0x60ACA8, 0x1B9
	.global sAreaGfxGap_60AE61
sAreaGfxGap_60AE61:
	.incbin "baserom.gba", 0x60AE61, 0x75F
	.global sAreaGfx_palette_60B5C0
sAreaGfx_palette_60B5C0:
	.incbin "graphics/maps/palette_60B5C0.pal"   @ 0x60B5C0, 0x1A0
	.global sAreaGfx_animtiles_60B760
sAreaGfx_animtiles_60B760:
	.incbin "graphics/maps/animtiles_60B760.lz"   @ 0x60B760, 0xB
	.global sAreaGfxGap_60B76B
sAreaGfxGap_60B76B:
	.incbin "baserom.gba", 0x60B76B, 0x1
	.global sAreaGfx_tiles_60B76C
sAreaGfx_tiles_60B76C:
	.incbin "graphics/maps/tiles_60B76C.lz"   @ 0x60B76C, 0x13E7
	.global sAreaGfxGap_60CB53
sAreaGfxGap_60CB53:
	.incbin "baserom.gba", 0x60CB53, 0x1
	.global sAreaGfx_tilemaps_60CB54
sAreaGfx_tilemaps_60CB54:
	.incbin "graphics/maps/tilemaps_60CB54.lz"   @ 0x60CB54, 0x157
	.global sAreaGfxGap_60CCAB
sAreaGfxGap_60CCAB:
	.incbin "baserom.gba", 0x60CCAB, 0x4C5
	.global sAreaGfx_palette_60D170
sAreaGfx_palette_60D170:
	.incbin "graphics/maps/palette_60D170.pal"   @ 0x60D170, 0x1A0
	.global sAreaGfx_animtiles_60D310
sAreaGfx_animtiles_60D310:
	.incbin "graphics/maps/animtiles_60D310.lz"   @ 0x60D310, 0xB
	.global sAreaGfxGap_60D31B
sAreaGfxGap_60D31B:
	.incbin "baserom.gba", 0x60D31B, 0x1
	.global sAreaGfx_tiles_60D31C
sAreaGfx_tiles_60D31C:
	.incbin "graphics/maps/tiles_60D31C.lz"   @ 0x60D31C, 0x93F
	.global sAreaGfxGap_60DC5B
sAreaGfxGap_60DC5B:
	.incbin "baserom.gba", 0x60DC5B, 0x1
	.global sAreaGfx_tilemaps_60DC5C
sAreaGfx_tilemaps_60DC5C:
	.incbin "graphics/maps/tilemaps_60DC5C.lz"   @ 0x60DC5C, 0x13B
	.global sAreaGfxGap_60DD97
sAreaGfxGap_60DD97:
	.incbin "baserom.gba", 0x60DD97, 0x369
	.global sAreaGfx_palette_60E100
sAreaGfx_palette_60E100:
	.incbin "graphics/maps/palette_60E100.pal"   @ 0x60E100, 0x1A0
	.global sAreaGfx_animtiles_60E2A0
sAreaGfx_animtiles_60E2A0:
	.incbin "graphics/maps/animtiles_60E2A0.lz"   @ 0x60E2A0, 0xB
	.global sAreaGfxGap_60E2AB
sAreaGfxGap_60E2AB:
	.incbin "baserom.gba", 0x60E2AB, 0x1
	.global sAreaGfx_tiles_60E2AC
sAreaGfx_tiles_60E2AC:
	.incbin "graphics/maps/tiles_60E2AC.lz"   @ 0x60E2AC, 0x1254
	.global sAreaGfx_tilemaps_60F500
sAreaGfx_tilemaps_60F500:
	.incbin "graphics/maps/tilemaps_60F500.lz"   @ 0x60F500, 0x12A
	.global sAreaGfxGap_60F62A
sAreaGfxGap_60F62A:
	.incbin "baserom.gba", 0x60F62A, 0x45A
	.global sAreaGfx_palette_60FA84
sAreaGfx_palette_60FA84:
	.incbin "graphics/maps/palette_60FA84.pal"   @ 0x60FA84, 0x1A0
	.global sAreaGfx_animtiles_60FC24
sAreaGfx_animtiles_60FC24:
	.incbin "graphics/maps/animtiles_60FC24.lz"   @ 0x60FC24, 0x86
	.global sAreaGfxGap_60FCAA
sAreaGfxGap_60FCAA:
	.incbin "baserom.gba", 0x60FCAA, 0x2
	.global sAreaGfx_tiles_60FCAC
sAreaGfx_tiles_60FCAC:
	.incbin "graphics/maps/tiles_60FCAC.lz"   @ 0x60FCAC, 0xBB5
	.global sAreaGfxGap_610861
sAreaGfxGap_610861:
	.incbin "baserom.gba", 0x610861, 0x3
	.global sAreaGfx_tilemaps_610864
sAreaGfx_tilemaps_610864:
	.incbin "graphics/maps/tilemaps_610864.lz"   @ 0x610864, 0x11E
	.global sAreaGfxGap_610982
sAreaGfxGap_610982:
	.incbin "baserom.gba", 0x610982, 0x3EA
	.global sAreaGfx_palette_610D6C
sAreaGfx_palette_610D6C:
	.incbin "graphics/maps/palette_610D6C.pal"   @ 0x610D6C, 0x1A0
	.global sAreaGfx_animtiles_610F0C
sAreaGfx_animtiles_610F0C:
	.incbin "graphics/maps/animtiles_610F0C.lz"   @ 0x610F0C, 0xB
	.global sAreaGfxGap_610F17
sAreaGfxGap_610F17:
	.incbin "baserom.gba", 0x610F17, 0x1
	.global sAreaGfx_tiles_610F18
sAreaGfx_tiles_610F18:
	.incbin "graphics/maps/tiles_610F18.lz"   @ 0x610F18, 0x143D
	.global sAreaGfxGap_612355
sAreaGfxGap_612355:
	.incbin "baserom.gba", 0x612355, 0x3
	.global sAreaGfx_tilemaps_612358
sAreaGfx_tilemaps_612358:
	.incbin "graphics/maps/tilemaps_612358.lz"   @ 0x612358, 0x159
	.global sAreaGfxGap_6124B1
sAreaGfxGap_6124B1:
	.incbin "baserom.gba", 0x6124B1, 0x49F
	.global sAreaGfx_palette_612950
sAreaGfx_palette_612950:
	.incbin "graphics/maps/palette_612950.pal"   @ 0x612950, 0x1A0
	.global sAreaGfx_animtiles_612AF0
sAreaGfx_animtiles_612AF0:
	.incbin "graphics/maps/animtiles_612AF0.lz"   @ 0x612AF0, 0x1BD
	.global sAreaGfxGap_612CAD
sAreaGfxGap_612CAD:
	.incbin "baserom.gba", 0x612CAD, 0x3
	.global sAreaGfx_tiles_612CB0
sAreaGfx_tiles_612CB0:
	.incbin "graphics/maps/tiles_612CB0.lz"   @ 0x612CB0, 0x2B68
	.global sAreaGfx_tilemaps_615818
sAreaGfx_tilemaps_615818:
	.incbin "graphics/maps/tilemaps_615818.lz"   @ 0x615818, 0x26F
	.global sAreaGfxGap_615A87
sAreaGfxGap_615A87:
	.incbin "baserom.gba", 0x615A87, 0xB95
	.global sAreaGfx_palette_61661C
sAreaGfx_palette_61661C:
	.incbin "graphics/maps/palette_61661C.pal"   @ 0x61661C, 0x1A0
	.global sAreaGfx_animtiles_6167BC
sAreaGfx_animtiles_6167BC:
	.incbin "graphics/maps/animtiles_6167BC.lz"   @ 0x6167BC, 0x30C
	.global sAreaGfx_tiles_616AC8
sAreaGfx_tiles_616AC8:
	.incbin "graphics/maps/tiles_616AC8.lz"   @ 0x616AC8, 0x1A02
	.global sAreaGfxGap_6184CA
sAreaGfxGap_6184CA:
	.incbin "baserom.gba", 0x6184CA, 0x2
	.global sAreaGfx_tilemaps_6184CC
sAreaGfx_tilemaps_6184CC:
	.incbin "graphics/maps/tilemaps_6184CC.lz"   @ 0x6184CC, 0x1BA
	.global sAreaGfxGap_618686
sAreaGfxGap_618686:
	.incbin "baserom.gba", 0x618686, 0x746
	.global sAreaGfx_palette_618DCC
sAreaGfx_palette_618DCC:
	.incbin "graphics/maps/palette_618DCC.pal"   @ 0x618DCC, 0x1A0
	.global sAreaGfx_animtiles_618F6C
sAreaGfx_animtiles_618F6C:
	.incbin "graphics/maps/animtiles_618F6C.lz"   @ 0x618F6C, 0x190
	.global sAreaGfx_tiles_6190FC
sAreaGfx_tiles_6190FC:
	.incbin "graphics/maps/tiles_6190FC.lz"   @ 0x6190FC, 0x1128
	.global sAreaGfx_tilemaps_61A224
sAreaGfx_tilemaps_61A224:
	.incbin "graphics/maps/tilemaps_61A224.lz"   @ 0x61A224, 0x141
	.global sAreaGfxGap_61A365
sAreaGfxGap_61A365:
	.incbin "baserom.gba", 0x61A365, 0x52B
	.global sAreaGfx_palette_61A890
sAreaGfx_palette_61A890:
	.incbin "graphics/maps/palette_61A890.pal"   @ 0x61A890, 0x1A0
	.global sAreaGfx_animtiles_61AA30
sAreaGfx_animtiles_61AA30:
	.incbin "graphics/maps/animtiles_61AA30.lz"   @ 0x61AA30, 0x240
	.global sAreaGfx_tiles_61AC70
sAreaGfx_tiles_61AC70:
	.incbin "graphics/maps/tiles_61AC70.lz"   @ 0x61AC70, 0x13DD
	.global sAreaGfxGap_61C04D
sAreaGfxGap_61C04D:
	.incbin "baserom.gba", 0x61C04D, 0x3
	.global sAreaGfx_tilemaps_61C050
sAreaGfx_tilemaps_61C050:
	.incbin "graphics/maps/tilemaps_61C050.lz"   @ 0x61C050, 0x156
	.global sAreaGfxGap_61C1A6
sAreaGfxGap_61C1A6:
	.incbin "baserom.gba", 0x61C1A6, 0x4EE
	.global sAreaGfx_palette_61C694
sAreaGfx_palette_61C694:
	.incbin "graphics/maps/palette_61C694.pal"   @ 0x61C694, 0x1A0
	.global sAreaGfx_animtiles_61C834
sAreaGfx_animtiles_61C834:
	.incbin "graphics/maps/animtiles_61C834.lz"   @ 0x61C834, 0xB
	.global sAreaGfxGap_61C83F
sAreaGfxGap_61C83F:
	.incbin "baserom.gba", 0x61C83F, 0x1
	.global sAreaGfx_tiles_61C840
sAreaGfx_tiles_61C840:
	.incbin "graphics/maps/tiles_61C840.lz"   @ 0x61C840, 0x884
	.global sAreaGfx_tilemaps_61D0C4
sAreaGfx_tilemaps_61D0C4:
	.incbin "graphics/maps/tilemaps_61D0C4.lz"   @ 0x61D0C4, 0xF6
	.global sAreaGfxGap_61D1BA
sAreaGfxGap_61D1BA:
	.incbin "baserom.gba", 0x61D1BA, 0x35A
	.global sAreaGfx_palette_61D514
sAreaGfx_palette_61D514:
	.incbin "graphics/maps/palette_61D514.pal"   @ 0x61D514, 0x1A0
	.global sAreaGfx_animtiles_61D6B4
sAreaGfx_animtiles_61D6B4:
	.incbin "graphics/maps/animtiles_61D6B4.lz"   @ 0x61D6B4, 0xB
	.global sAreaGfxGap_61D6BF
sAreaGfxGap_61D6BF:
	.incbin "baserom.gba", 0x61D6BF, 0x1
	.global sAreaGfx_tiles_61D6C0
sAreaGfx_tiles_61D6C0:
	.incbin "graphics/maps/tiles_61D6C0.lz"   @ 0x61D6C0, 0x14B2
	.global sAreaGfxGap_61EB72
sAreaGfxGap_61EB72:
	.incbin "baserom.gba", 0x61EB72, 0x2
	.global sAreaGfx_tilemaps_61EB74
sAreaGfx_tilemaps_61EB74:
	.incbin "graphics/maps/tilemaps_61EB74.lz"   @ 0x61EB74, 0x1D7
	.global sAreaGfxGap_61ED4B
sAreaGfxGap_61ED4B:
	.incbin "baserom.gba", 0x61ED4B, 0x5AD
	.global sAreaGfx_palette_61F2F8
sAreaGfx_palette_61F2F8:
	.incbin "graphics/maps/palette_61F2F8.pal"   @ 0x61F2F8, 0x1A0
	.global sAreaGfx_animtiles_61F498
sAreaGfx_animtiles_61F498:
	.incbin "graphics/maps/animtiles_61F498.lz"   @ 0x61F498, 0xB
	.global sAreaGfxGap_61F4A3
sAreaGfxGap_61F4A3:
	.incbin "baserom.gba", 0x61F4A3, 0x1
	.global sAreaGfx_tiles_61F4A4
sAreaGfx_tiles_61F4A4:
	.incbin "graphics/maps/tiles_61F4A4.lz"   @ 0x61F4A4, 0x2D6B
	.global sAreaGfxGap_62220F
sAreaGfxGap_62220F:
	.incbin "baserom.gba", 0x62220F, 0x1
	.global sAreaGfx_tilemaps_622210
sAreaGfx_tilemaps_622210:
	.incbin "graphics/maps/tilemaps_622210.lz"   @ 0x622210, 0x393
	.global sAreaGfxGap_6225A3
sAreaGfxGap_6225A3:
	.incbin "baserom.gba", 0x6225A3, 0xBF9
	.global sAreaGfx_palette_62319C
sAreaGfx_palette_62319C:
	.incbin "graphics/maps/palette_62319C.pal"   @ 0x62319C, 0x1A0
	.global sAreaGfx_animtiles_62333C
sAreaGfx_animtiles_62333C:
	.incbin "graphics/maps/animtiles_62333C.lz"   @ 0x62333C, 0xB
	.global sAreaGfxGap_623347
sAreaGfxGap_623347:
	.incbin "baserom.gba", 0x623347, 0x1
	.global sAreaGfx_tiles_623348
sAreaGfx_tiles_623348:
	.incbin "graphics/maps/tiles_623348.lz"   @ 0x623348, 0x1189
	.global sAreaGfxGap_6244D1
sAreaGfxGap_6244D1:
	.incbin "baserom.gba", 0x6244D1, 0x3
	.global sAreaGfx_tilemaps_6244D4
sAreaGfx_tilemaps_6244D4:
	.incbin "graphics/maps/tilemaps_6244D4.lz"   @ 0x6244D4, 0x11D
	.global sAreaGfxGap_6245F1
sAreaGfxGap_6245F1:
	.incbin "baserom.gba", 0x6245F1, 0x43F
	.global sAreaGfx_palette_624A30
sAreaGfx_palette_624A30:
	.incbin "graphics/maps/palette_624A30.pal"   @ 0x624A30, 0x1A0
	.global sAreaGfx_animtiles_624BD0
sAreaGfx_animtiles_624BD0:
	.incbin "graphics/maps/animtiles_624BD0.lz"   @ 0x624BD0, 0x7D4
	.global sAreaGfx_tiles_6253A4
sAreaGfx_tiles_6253A4:
	.incbin "graphics/maps/tiles_6253A4.lz"   @ 0x6253A4, 0x181E
	.global sAreaGfxGap_626BC2
sAreaGfxGap_626BC2:
	.incbin "baserom.gba", 0x626BC2, 0x2
	.global sAreaGfx_tilemaps_626BC4
sAreaGfx_tilemaps_626BC4:
	.incbin "graphics/maps/tilemaps_626BC4.lz"   @ 0x626BC4, 0x15F
	.global sAreaGfxGap_626D23
sAreaGfxGap_626D23:
	.incbin "baserom.gba", 0x626D23, 0x579
	.global sAreaGfx_palette_62729C
sAreaGfx_palette_62729C:
	.incbin "graphics/maps/palette_62729C.pal"   @ 0x62729C, 0x1A0
	.global sAreaGfx_animtiles_62743C
sAreaGfx_animtiles_62743C:
	.incbin "graphics/maps/animtiles_62743C.lz"   @ 0x62743C, 0xB
	.global sAreaGfxGap_627447
sAreaGfxGap_627447:
	.incbin "baserom.gba", 0x627447, 0x1
	.global sAreaGfx_tiles_627448
sAreaGfx_tiles_627448:
	.incbin "graphics/maps/tiles_627448.lz"   @ 0x627448, 0x7AF
	.global sAreaGfxGap_627BF7
sAreaGfxGap_627BF7:
	.incbin "baserom.gba", 0x627BF7, 0x1
	.global sAreaGfx_tilemaps_627BF8
sAreaGfx_tilemaps_627BF8:
	.incbin "graphics/maps/tilemaps_627BF8.lz"   @ 0x627BF8, 0x104
	.global sAreaGfxGap_627CFC
sAreaGfxGap_627CFC:
	.incbin "baserom.gba", 0x627CFC, 0x348
	.global sAreaGfx_palette_628044
sAreaGfx_palette_628044:
	.incbin "graphics/maps/palette_628044.pal"   @ 0x628044, 0x1A0
	.global sAreaGfx_animtiles_6281E4
sAreaGfx_animtiles_6281E4:
	.incbin "graphics/maps/animtiles_6281E4.lz"   @ 0x6281E4, 0x71A
	.global sAreaGfxGap_6288FE
sAreaGfxGap_6288FE:
	.incbin "baserom.gba", 0x6288FE, 0x2
	.global sAreaGfx_tiles_628900
sAreaGfx_tiles_628900:
	.incbin "graphics/maps/tiles_628900.lz"   @ 0x628900, 0x33F4
	.global sAreaGfx_tilemaps_62BCF4
sAreaGfx_tilemaps_62BCF4:
	.incbin "graphics/maps/tilemaps_62BCF4.lz"   @ 0x62BCF4, 0x3F8
	.global sAreaGfxGap_62C0EC
sAreaGfxGap_62C0EC:
	.incbin "baserom.gba", 0x62C0EC, 0x13F8
	.global sAreaGfx_palette_62D4E4
sAreaGfx_palette_62D4E4:
	.incbin "graphics/maps/palette_62D4E4.pal"   @ 0x62D4E4, 0x1A0
	.global sAreaGfx_animtiles_62D684
sAreaGfx_animtiles_62D684:
	.incbin "graphics/maps/animtiles_62D684.lz"   @ 0x62D684, 0x6D8
	.global sAreaGfx_tiles_62DD5C
sAreaGfx_tiles_62DD5C:
	.incbin "graphics/maps/tiles_62DD5C.lz"   @ 0x62DD5C, 0x3E0A
	.global sAreaGfxGap_631B66
sAreaGfxGap_631B66:
	.incbin "baserom.gba", 0x631B66, 0x2
	.global sAreaGfx_tilemaps_631B68
sAreaGfx_tilemaps_631B68:
	.incbin "graphics/maps/tilemaps_631B68.lz"   @ 0x631B68, 0x396
	.global sAreaGfxGap_631EFE
sAreaGfxGap_631EFE:
	.incbin "baserom.gba", 0x631EFE, 0x1312
	.global sAreaGfx_palette_633210
sAreaGfx_palette_633210:
	.incbin "graphics/maps/palette_633210.pal"   @ 0x633210, 0x1A0
	.global sAreaGfx_animtiles_6333B0
sAreaGfx_animtiles_6333B0:
	.incbin "graphics/maps/animtiles_6333B0.lz"   @ 0x6333B0, 0xB
	.global sAreaGfxGap_6333BB
sAreaGfxGap_6333BB:
	.incbin "baserom.gba", 0x6333BB, 0x1
	.global sAreaGfx_tiles_6333BC
sAreaGfx_tiles_6333BC:
	.incbin "graphics/maps/tiles_6333BC.lz"   @ 0x6333BC, 0xD9D
	.global sAreaGfxGap_634159
sAreaGfxGap_634159:
	.incbin "baserom.gba", 0x634159, 0x3
	.global sAreaGfx_tilemaps_63415C
sAreaGfx_tilemaps_63415C:
	.incbin "graphics/maps/tilemaps_63415C.lz"   @ 0x63415C, 0x11F
	.global sAreaGfxGap_63427B
sAreaGfxGap_63427B:
	.incbin "baserom.gba", 0x63427B, 0x411
	.global sAreaGfx_palette_63468C
sAreaGfx_palette_63468C:
	.incbin "graphics/maps/palette_63468C.pal"   @ 0x63468C, 0x1A0
	.global sAreaGfx_animtiles_63482C
sAreaGfx_animtiles_63482C:
	.incbin "graphics/maps/animtiles_63482C.lz"   @ 0x63482C, 0x65B
	.global sAreaGfxGap_634E87
sAreaGfxGap_634E87:
	.incbin "baserom.gba", 0x634E87, 0x1
	.global sAreaGfx_tiles_634E88
sAreaGfx_tiles_634E88:
	.incbin "graphics/maps/tiles_634E88.lz"   @ 0x634E88, 0x2E93
	.global sAreaGfxGap_637D1B
sAreaGfxGap_637D1B:
	.incbin "baserom.gba", 0x637D1B, 0x1
	.global sAreaGfx_tilemaps_637D1C
sAreaGfx_tilemaps_637D1C:
	.incbin "graphics/maps/tilemaps_637D1C.lz"   @ 0x637D1C, 0x2D1
	.global sAreaGfxGap_637FED
sAreaGfxGap_637FED:
	.incbin "baserom.gba", 0x637FED, 0xDC7
	.global sAreaGfx_palette_638DB4
sAreaGfx_palette_638DB4:
	.incbin "graphics/maps/palette_638DB4.pal"   @ 0x638DB4, 0x1A0
	.global sAreaGfx_animtiles_638F54
sAreaGfx_animtiles_638F54:
	.incbin "graphics/maps/animtiles_638F54.lz"   @ 0x638F54, 0x627
	.global sAreaGfxGap_63957B
sAreaGfxGap_63957B:
	.incbin "baserom.gba", 0x63957B, 0x1
	.global sAreaGfx_tiles_63957C
sAreaGfx_tiles_63957C:
	.incbin "graphics/maps/tiles_63957C.lz"   @ 0x63957C, 0x25AF
	.global sAreaGfxGap_63BB2B
sAreaGfxGap_63BB2B:
	.incbin "baserom.gba", 0x63BB2B, 0x1
	.global sAreaGfx_tilemaps_63BB2C
sAreaGfx_tilemaps_63BB2C:
	.incbin "graphics/maps/tilemaps_63BB2C.lz"   @ 0x63BB2C, 0x2CB
	.global sAreaGfxGap_63BDF7
sAreaGfxGap_63BDF7:
	.incbin "baserom.gba", 0x63BDF7, 0xCE5
	.global sAreaGfx_palette_63CADC
sAreaGfx_palette_63CADC:
	.incbin "graphics/maps/palette_63CADC.pal"   @ 0x63CADC, 0x1A0
	.global sAreaGfx_animtiles_63CC7C
sAreaGfx_animtiles_63CC7C:
	.incbin "graphics/maps/animtiles_63CC7C.lz"   @ 0x63CC7C, 0xB
	.global sAreaGfxGap_63CC87
sAreaGfxGap_63CC87:
	.incbin "baserom.gba", 0x63CC87, 0x1
	.global sAreaGfx_tiles_63CC88
sAreaGfx_tiles_63CC88:
	.incbin "graphics/maps/tiles_63CC88.lz"   @ 0x63CC88, 0x19EF
	.global sAreaGfxGap_63E677
sAreaGfxGap_63E677:
	.incbin "baserom.gba", 0x63E677, 0x1
	.global sAreaGfx_tilemaps_63E678
sAreaGfx_tilemaps_63E678:
	.incbin "graphics/maps/tilemaps_63E678.lz"   @ 0x63E678, 0x174
	.global sAreaGfxGap_63E7EC
sAreaGfxGap_63E7EC:
	.incbin "baserom.gba", 0x63E7EC, 0x5E0
	.global sAreaGfx_palette_63EDCC
sAreaGfx_palette_63EDCC:
	.incbin "graphics/maps/palette_63EDCC.pal"   @ 0x63EDCC, 0x1A0
	.global sAreaGfx_animtiles_63EF6C
sAreaGfx_animtiles_63EF6C:
	.incbin "graphics/maps/animtiles_63EF6C.lz"   @ 0x63EF6C, 0xB
	.global sAreaGfxGap_63EF77
sAreaGfxGap_63EF77:
	.incbin "baserom.gba", 0x63EF77, 0x1
	.global sAreaGfx_tiles_63EF78
sAreaGfx_tiles_63EF78:
	.incbin "graphics/maps/tiles_63EF78.lz"   @ 0x63EF78, 0x161B
	.global sAreaGfxGap_640593
sAreaGfxGap_640593:
	.incbin "baserom.gba", 0x640593, 0x1
	.global sAreaGfx_tilemaps_640594
sAreaGfx_tilemaps_640594:
	.incbin "graphics/maps/tilemaps_640594.lz"   @ 0x640594, 0x17D
	.global sAreaGfxGap_640711
sAreaGfxGap_640711:
	.incbin "baserom.gba", 0x640711, 0x497
	.global sAreaGfx_palette_640BA8
sAreaGfx_palette_640BA8:
	.incbin "graphics/maps/palette_640BA8.pal"   @ 0x640BA8, 0x1A0
	.global sAreaGfx_animtiles_640D48
sAreaGfx_animtiles_640D48:
	.incbin "graphics/maps/animtiles_640D48.lz"   @ 0x640D48, 0x1DD
	.global sAreaGfxGap_640F25
sAreaGfxGap_640F25:
	.incbin "baserom.gba", 0x640F25, 0x3
	.global sAreaGfx_tiles_640F28
sAreaGfx_tiles_640F28:
	.incbin "graphics/maps/tiles_640F28.lz"   @ 0x640F28, 0x2736
	.global sAreaGfxGap_64365E
sAreaGfxGap_64365E:
	.incbin "baserom.gba", 0x64365E, 0x2
	.global sAreaGfx_tilemaps_643660
sAreaGfx_tilemaps_643660:
	.incbin "graphics/maps/tilemaps_643660.lz"   @ 0x643660, 0x185
	.global sAreaGfxGap_6437E5
sAreaGfxGap_6437E5:
	.incbin "baserom.gba", 0x6437E5, 0x877
	.global sAreaGfx_palette_64405C
sAreaGfx_palette_64405C:
	.incbin "graphics/maps/palette_64405C.pal"   @ 0x64405C, 0x1A0
	.global sAreaGfx_animtiles_6441FC
sAreaGfx_animtiles_6441FC:
	.incbin "graphics/maps/animtiles_6441FC.lz"   @ 0x6441FC, 0x509
	.global sAreaGfxGap_644705
sAreaGfxGap_644705:
	.incbin "baserom.gba", 0x644705, 0x3
	.global sAreaGfx_tiles_644708
sAreaGfx_tiles_644708:
	.incbin "graphics/maps/tiles_644708.lz"   @ 0x644708, 0x37CD
	.global sAreaGfxGap_647ED5
sAreaGfxGap_647ED5:
	.incbin "baserom.gba", 0x647ED5, 0x3
	.global sAreaGfx_tilemaps_647ED8
sAreaGfx_tilemaps_647ED8:
	.incbin "graphics/maps/tilemaps_647ED8.lz"   @ 0x647ED8, 0x33E
	.global sAreaGfxGap_648216
sAreaGfxGap_648216:
	.incbin "baserom.gba", 0x648216, 0x1342
	.global sAreaGfx_palette_649558
sAreaGfx_palette_649558:
	.incbin "graphics/maps/palette_649558.pal"   @ 0x649558, 0x1A0
	.global sAreaGfx_animtiles_6496F8
sAreaGfx_animtiles_6496F8:
	.incbin "graphics/maps/animtiles_6496F8.lz"   @ 0x6496F8, 0x1DD
	.global sAreaGfxGap_6498D5
sAreaGfxGap_6498D5:
	.incbin "baserom.gba", 0x6498D5, 0x3
	.global sAreaGfx_tiles_6498D8
sAreaGfx_tiles_6498D8:
	.incbin "graphics/maps/tiles_6498D8.lz"   @ 0x6498D8, 0x199E
	.global sAreaGfxGap_64B276
sAreaGfxGap_64B276:
	.incbin "baserom.gba", 0x64B276, 0x2
	.global sAreaGfx_tilemaps_64B278
sAreaGfx_tilemaps_64B278:
	.incbin "graphics/maps/tilemaps_64B278.lz"   @ 0x64B278, 0x140
	.global sAreaGfxGap_64B3B8
sAreaGfxGap_64B3B8:
	.incbin "baserom.gba", 0x64B3B8, 0x478
	.global sAreaGfx_palette_64B830
sAreaGfx_palette_64B830:
	.incbin "graphics/maps/palette_64B830.pal"   @ 0x64B830, 0x1A0
	.global sAreaGfx_animtiles_64B9D0
sAreaGfx_animtiles_64B9D0:
	.incbin "graphics/maps/animtiles_64B9D0.lz"   @ 0x64B9D0, 0x5F0
	.global sAreaGfx_tiles_64BFC0
sAreaGfx_tiles_64BFC0:
	.incbin "graphics/maps/tiles_64BFC0.lz"   @ 0x64BFC0, 0x1643
	.global sAreaGfxGap_64D603
sAreaGfxGap_64D603:
	.incbin "baserom.gba", 0x64D603, 0x1
	.global sAreaGfx_tilemaps_64D604
sAreaGfx_tilemaps_64D604:
	.incbin "graphics/maps/tilemaps_64D604.lz"   @ 0x64D604, 0x1CF
	.global sAreaGfxGap_64D7D3
sAreaGfxGap_64D7D3:
	.incbin "baserom.gba", 0x64D7D3, 0x4F1
	.global sAreaGfx_palette_64DCC4
sAreaGfx_palette_64DCC4:
	.incbin "graphics/maps/palette_64DCC4.pal"   @ 0x64DCC4, 0x1A0
	.global sAreaGfx_animtiles_64DE64
sAreaGfx_animtiles_64DE64:
	.incbin "graphics/maps/animtiles_64DE64.lz"   @ 0x64DE64, 0x680
	.global sAreaGfx_tiles_64E4E4
sAreaGfx_tiles_64E4E4:
	.incbin "graphics/maps/tiles_64E4E4.lz"   @ 0x64E4E4, 0x1002
	.global sAreaGfxGap_64F4E6
sAreaGfxGap_64F4E6:
	.incbin "baserom.gba", 0x64F4E6, 0x2
	.global sAreaGfx_tilemaps_64F4E8
sAreaGfx_tilemaps_64F4E8:
	.incbin "graphics/maps/tilemaps_64F4E8.lz"   @ 0x64F4E8, 0xFE
	.global sAreaGfxGap_64F5E6
sAreaGfxGap_64F5E6:
	.incbin "baserom.gba", 0x64F5E6, 0x4E6
	.global sAreaGfx_palette_64FACC
sAreaGfx_palette_64FACC:
	.incbin "graphics/maps/palette_64FACC.pal"   @ 0x64FACC, 0x1A0
	.global sAreaGfx_animtiles_64FC6C
sAreaGfx_animtiles_64FC6C:
	.incbin "graphics/maps/animtiles_64FC6C.lz"   @ 0x64FC6C, 0x171
	.global sAreaGfxGap_64FDDD
sAreaGfxGap_64FDDD:
	.incbin "baserom.gba", 0x64FDDD, 0x3
	.global sAreaGfx_tiles_64FDE0
sAreaGfx_tiles_64FDE0:
	.incbin "graphics/maps/tiles_64FDE0.lz"   @ 0x64FDE0, 0x1EC7
	.global sAreaGfxGap_651CA7
sAreaGfxGap_651CA7:
	.incbin "baserom.gba", 0x651CA7, 0x1
	.global sAreaGfx_tilemaps_651CA8
sAreaGfx_tilemaps_651CA8:
	.incbin "graphics/maps/tilemaps_651CA8.lz"   @ 0x651CA8, 0x337
	.global sAreaGfxGap_651FDF
sAreaGfxGap_651FDF:
	.incbin "baserom.gba", 0x651FDF, 0x745
	.global sAreaGfx_palette_652724
sAreaGfx_palette_652724:
	.incbin "graphics/maps/palette_652724.pal"   @ 0x652724, 0x1A0
	.global sAreaGfx_animtiles_6528C4
sAreaGfx_animtiles_6528C4:
	.incbin "graphics/maps/animtiles_6528C4.lz"   @ 0x6528C4, 0x1F8
	.global sAreaGfx_tiles_652ABC
sAreaGfx_tiles_652ABC:
	.incbin "graphics/maps/tiles_652ABC.lz"   @ 0x652ABC, 0xD17
	.global sAreaGfxGap_6537D3
sAreaGfxGap_6537D3:
	.incbin "baserom.gba", 0x6537D3, 0x1
	.global sAreaGfx_tilemaps_6537D4
sAreaGfx_tilemaps_6537D4:
	.incbin "graphics/maps/tilemaps_6537D4.lz"   @ 0x6537D4, 0x130
	.global sAreaGfxGap_653904
sAreaGfxGap_653904:
	.incbin "baserom.gba", 0x653904, 0x3BC
	.global sAreaGfx_palette_653CC0
sAreaGfx_palette_653CC0:
	.incbin "graphics/maps/palette_653CC0.pal"   @ 0x653CC0, 0x1A0
	.global sAreaGfx_animtiles_653E60
sAreaGfx_animtiles_653E60:
	.incbin "graphics/maps/animtiles_653E60.lz"   @ 0x653E60, 0xB
	.global sAreaGfxGap_653E6B
sAreaGfxGap_653E6B:
	.incbin "baserom.gba", 0x653E6B, 0x1
	.global sAreaGfx_tiles_653E6C
sAreaGfx_tiles_653E6C:
	.incbin "graphics/maps/tiles_653E6C.lz"   @ 0x653E6C, 0x1307
	.global sAreaGfxGap_655173
sAreaGfxGap_655173:
	.incbin "baserom.gba", 0x655173, 0x1
	.global sAreaGfx_tilemaps_655174
sAreaGfx_tilemaps_655174:
	.incbin "graphics/maps/tilemaps_655174.lz"   @ 0x655174, 0x125
	.global sAreaGfxGap_655299
sAreaGfxGap_655299:
	.incbin "baserom.gba", 0x655299, 0x42B
	.global sAreaGfx_palette_6556C4
sAreaGfx_palette_6556C4:
	.incbin "graphics/maps/palette_6556C4.pal"   @ 0x6556C4, 0x1A0
	.global sAreaGfx_animtiles_655864
sAreaGfx_animtiles_655864:
	.incbin "graphics/maps/animtiles_655864.lz"   @ 0x655864, 0x272
	.global sAreaGfxGap_655AD6
sAreaGfxGap_655AD6:
	.incbin "baserom.gba", 0x655AD6, 0x2
	.global sAreaGfx_tiles_655AD8
sAreaGfx_tiles_655AD8:
	.incbin "graphics/maps/tiles_655AD8.lz"   @ 0x655AD8, 0xD12
	.global sAreaGfxGap_6567EA
sAreaGfxGap_6567EA:
	.incbin "baserom.gba", 0x6567EA, 0x2
	.global sAreaGfx_tilemaps_6567EC
sAreaGfx_tilemaps_6567EC:
	.incbin "graphics/maps/tilemaps_6567EC.lz"   @ 0x6567EC, 0x130
	.global sAreaGfxGap_65691C
sAreaGfxGap_65691C:
	.incbin "baserom.gba", 0x65691C, 0x380
	.global sAreaGfx_palette_656C9C
sAreaGfx_palette_656C9C:
	.incbin "graphics/maps/palette_656C9C.pal"   @ 0x656C9C, 0x1A0
	.global sAreaGfx_animtiles_656E3C
sAreaGfx_animtiles_656E3C:
	.incbin "graphics/maps/animtiles_656E3C.lz"   @ 0x656E3C, 0xB
	.global sAreaGfxGap_656E47
sAreaGfxGap_656E47:
	.incbin "baserom.gba", 0x656E47, 0x1
	.global sAreaGfx_tiles_656E48
sAreaGfx_tiles_656E48:
	.incbin "graphics/maps/tiles_656E48.lz"   @ 0x656E48, 0x1E
	.global sAreaGfxGap_656E66
sAreaGfxGap_656E66:
	.incbin "baserom.gba", 0x656E66, 0x2
	.global sAreaGfx_tilemaps_656E68
sAreaGfx_tilemaps_656E68:
	.incbin "graphics/maps/tilemaps_656E68.lz"   @ 0x656E68, 0xE8
	.global sAreaGfxGap_656F50
sAreaGfxGap_656F50:
	.incbin "baserom.gba", 0x656F50, 0x1D8
	.global sAreaGfx_palette_657128
sAreaGfx_palette_657128:
	.incbin "graphics/maps/palette_657128.pal"   @ 0x657128, 0x1A0
	.global sAreaGfx_animtiles_6572C8
sAreaGfx_animtiles_6572C8:
	.incbin "graphics/maps/animtiles_6572C8.lz"   @ 0x6572C8, 0xB
	.global sAreaGfxGap_6572D3
sAreaGfxGap_6572D3:
	.incbin "baserom.gba", 0x6572D3, 0x1
	.global sAreaGfx_tiles_6572D4
sAreaGfx_tiles_6572D4:
	.incbin "graphics/maps/tiles_6572D4.lz"   @ 0x6572D4, 0x1370
	.global sAreaGfx_tilemaps_658644
sAreaGfx_tilemaps_658644:
	.incbin "graphics/maps/tilemaps_658644.lz"   @ 0x658644, 0x11F
	.global sAreaGfxGap_658763
sAreaGfxGap_658763:
	.incbin "baserom.gba", 0x658763, 0x45D
	.global sAreaGfx_palette_658BC0
sAreaGfx_palette_658BC0:
	.incbin "graphics/maps/palette_658BC0.pal"   @ 0x658BC0, 0x1A0
	.global sAreaGfx_animtiles_658D60
sAreaGfx_animtiles_658D60:
	.incbin "graphics/maps/animtiles_658D60.lz"   @ 0x658D60, 0xB
	.global sAreaGfxGap_658D6B
sAreaGfxGap_658D6B:
	.incbin "baserom.gba", 0x658D6B, 0x1
	.global sAreaGfx_tiles_658D6C
sAreaGfx_tiles_658D6C:
	.incbin "graphics/maps/tiles_658D6C.lz"   @ 0x658D6C, 0x1E
	.global sAreaGfxGap_658D8A
sAreaGfxGap_658D8A:
	.incbin "baserom.gba", 0x658D8A, 0x2
	.global sAreaGfx_tilemaps_658D8C
sAreaGfx_tilemaps_658D8C:
	.incbin "graphics/maps/tilemaps_658D8C.lz"   @ 0x658D8C, 0xE8
	.global sAreaGfxGap_658E74
sAreaGfxGap_658E74:
	.incbin "baserom.gba", 0x658E74, 0x1DC
	.global sAreaGfx_palette_659050
sAreaGfx_palette_659050:
	.incbin "graphics/maps/palette_659050.pal"   @ 0x659050, 0x1A0
	.global sAreaGfx_animtiles_6591F0
sAreaGfx_animtiles_6591F0:
	.incbin "graphics/maps/animtiles_6591F0.lz"   @ 0x6591F0, 0x272
	.global sAreaGfxGap_659462
sAreaGfxGap_659462:
	.incbin "baserom.gba", 0x659462, 0x2
	.global sAreaGfx_tiles_659464
sAreaGfx_tiles_659464:
	.incbin "graphics/maps/tiles_659464.lz"   @ 0x659464, 0x646
	.global sAreaGfxGap_659AAA
sAreaGfxGap_659AAA:
	.incbin "baserom.gba", 0x659AAA, 0x2
	.global sAreaGfx_tilemaps_659AAC
sAreaGfx_tilemaps_659AAC:
	.incbin "graphics/maps/tilemaps_659AAC.lz"   @ 0x659AAC, 0x125
	.global sAreaGfxGap_659BD1
sAreaGfxGap_659BD1:
	.incbin "baserom.gba", 0x659BD1, 0x2E3
	.global sAreaGfx_palette_659EB4
sAreaGfx_palette_659EB4:
	.incbin "graphics/maps/palette_659EB4.pal"   @ 0x659EB4, 0x1A0
	.global sAreaGfx_animtiles_65A054
sAreaGfx_animtiles_65A054:
	.incbin "graphics/maps/animtiles_65A054.lz"   @ 0x65A054, 0x1F8
	.global sAreaGfx_tiles_65A24C
sAreaGfx_tiles_65A24C:
	.incbin "graphics/maps/tiles_65A24C.lz"   @ 0x65A24C, 0x5A3
	.global sAreaGfxGap_65A7EF
sAreaGfxGap_65A7EF:
	.incbin "baserom.gba", 0x65A7EF, 0x1
	.global sAreaGfx_tilemaps_65A7F0
sAreaGfx_tilemaps_65A7F0:
	.incbin "graphics/maps/tilemaps_65A7F0.lz"   @ 0x65A7F0, 0xFA
	.global sAreaGfxGap_65A8EA
sAreaGfxGap_65A8EA:
	.incbin "baserom.gba", 0x65A8EA, 0x2B2
	.global sAreaGfx_palette_65AB9C
sAreaGfx_palette_65AB9C:
	.incbin "graphics/maps/palette_65AB9C.pal"   @ 0x65AB9C, 0x1A0
	.global sAreaGfx_animtiles_65AD3C
sAreaGfx_animtiles_65AD3C:
	.incbin "graphics/maps/animtiles_65AD3C.lz"   @ 0x65AD3C, 0x1F8
	.global sAreaGfx_tiles_65AF34
sAreaGfx_tiles_65AF34:
	.incbin "graphics/maps/tiles_65AF34.lz"   @ 0x65AF34, 0xBEE
	.global sAreaGfxGap_65BB22
sAreaGfxGap_65BB22:
	.incbin "baserom.gba", 0x65BB22, 0x2
	.global sAreaGfx_tilemaps_65BB24
sAreaGfx_tilemaps_65BB24:
	.incbin "graphics/maps/tilemaps_65BB24.lz"   @ 0x65BB24, 0x125
	.global sAreaGfxGap_65BC49
sAreaGfxGap_65BC49:
	.incbin "baserom.gba", 0x65BC49, 0x377
	.global sAreaGfx_palette_65BFC0
sAreaGfx_palette_65BFC0:
	.incbin "graphics/maps/palette_65BFC0.pal"   @ 0x65BFC0, 0x1A0
	.global sAreaGfx_animtiles_65C160
sAreaGfx_animtiles_65C160:
	.incbin "graphics/maps/animtiles_65C160.lz"   @ 0x65C160, 0xB
	.global sAreaGfxGap_65C16B
sAreaGfxGap_65C16B:
	.incbin "baserom.gba", 0x65C16B, 0x1
	.global sAreaGfx_tiles_65C16C
sAreaGfx_tiles_65C16C:
	.incbin "graphics/maps/tiles_65C16C.lz"   @ 0x65C16C, 0x15F8
	.global sAreaGfx_tilemaps_65D764
sAreaGfx_tilemaps_65D764:
	.incbin "graphics/maps/tilemaps_65D764.lz"   @ 0x65D764, 0x150
	.global sAreaGfxGap_65D8B4
sAreaGfxGap_65D8B4:
	.incbin "baserom.gba", 0x65D8B4, 0x54C
	.global sAreaGfx_palette_65DE00
sAreaGfx_palette_65DE00:
	.incbin "graphics/maps/palette_65DE00.pal"   @ 0x65DE00, 0x1A0
	.global sAreaGfx_animtiles_65DFA0
sAreaGfx_animtiles_65DFA0:
	.incbin "graphics/maps/animtiles_65DFA0.lz"   @ 0x65DFA0, 0x845
	.global sAreaGfxGap_65E7E5
sAreaGfxGap_65E7E5:
	.incbin "baserom.gba", 0x65E7E5, 0x3
	.global sAreaGfx_tiles_65E7E8
sAreaGfx_tiles_65E7E8:
	.incbin "graphics/maps/tiles_65E7E8.lz"   @ 0x65E7E8, 0x3B3B
	.global sAreaGfxGap_662323
sAreaGfxGap_662323:
	.incbin "baserom.gba", 0x662323, 0x1
	.global sAreaGfx_tilemaps_662324
sAreaGfx_tilemaps_662324:
	.incbin "graphics/maps/tilemaps_662324.lz"   @ 0x662324, 0x516
	.global sAreaGfxGap_66283A
sAreaGfxGap_66283A:
	.incbin "baserom.gba", 0x66283A, 0x10F2
	.global sAreaGfx_palette_66392C
sAreaGfx_palette_66392C:
	.incbin "graphics/maps/palette_66392C.pal"   @ 0x66392C, 0x1A0
	.global sAreaGfx_animtiles_663ACC
sAreaGfx_animtiles_663ACC:
	.incbin "graphics/maps/animtiles_663ACC.lz"   @ 0x663ACC, 0xB
	.global sAreaGfxGap_663AD7
sAreaGfxGap_663AD7:
	.incbin "baserom.gba", 0x663AD7, 0x1
	.global sAreaGfx_tiles_663AD8
sAreaGfx_tiles_663AD8:
	.incbin "graphics/maps/tiles_663AD8.lz"   @ 0x663AD8, 0xFFC
	.global sAreaGfx_tilemaps_664AD4
sAreaGfx_tilemaps_664AD4:
	.incbin "graphics/maps/tilemaps_664AD4.lz"   @ 0x664AD4, 0x115
	.global sAreaGfxGap_664BE9
sAreaGfxGap_664BE9:
	.incbin "baserom.gba", 0x664BE9, 0x493
	.global sAreaGfx_palette_66507C
sAreaGfx_palette_66507C:
	.incbin "graphics/maps/palette_66507C.pal"   @ 0x66507C, 0x1A0
	.global sAreaGfx_animtiles_66521C
sAreaGfx_animtiles_66521C:
	.incbin "graphics/maps/animtiles_66521C.lz"   @ 0x66521C, 0xB
	.global sAreaGfxGap_665227
sAreaGfxGap_665227:
	.incbin "baserom.gba", 0x665227, 0x1
	.global sAreaGfx_tiles_665228
sAreaGfx_tiles_665228:
	.incbin "graphics/maps/tiles_665228.lz"   @ 0x665228, 0x2AA5
	.global sAreaGfxGap_667CCD
sAreaGfxGap_667CCD:
	.incbin "baserom.gba", 0x667CCD, 0x3
	.global sAreaGfx_tilemaps_667CD0
sAreaGfx_tilemaps_667CD0:
	.incbin "graphics/maps/tilemaps_667CD0.lz"   @ 0x667CD0, 0x242
	.global sAreaGfxGap_667F12
sAreaGfxGap_667F12:
	.incbin "baserom.gba", 0x667F12, 0x88E
	.global sAreaGfx_palette_6687A0
sAreaGfx_palette_6687A0:
	.incbin "graphics/maps/palette_6687A0.pal"   @ 0x6687A0, 0x1A0
	.global sAreaGfx_animtiles_668940
sAreaGfx_animtiles_668940:
	.incbin "graphics/maps/animtiles_668940.lz"   @ 0x668940, 0xB
	.global sAreaGfxGap_66894B
sAreaGfxGap_66894B:
	.incbin "baserom.gba", 0x66894B, 0x1
	.global sAreaGfx_tiles_66894C
sAreaGfx_tiles_66894C:
	.incbin "graphics/maps/tiles_66894C.lz"   @ 0x66894C, 0xBF6
	.global sAreaGfxGap_669542
sAreaGfxGap_669542:
	.incbin "baserom.gba", 0x669542, 0x2
	.global sAreaGfx_tilemaps_669544
sAreaGfx_tilemaps_669544:
	.incbin "graphics/maps/tilemaps_669544.lz"   @ 0x669544, 0x133
	.global sAreaGfxGap_669677
sAreaGfxGap_669677:
	.incbin "baserom.gba", 0x669677, 0x391
	.global sAreaGfx_palette_669A08
sAreaGfx_palette_669A08:
	.incbin "graphics/maps/palette_669A08.pal"   @ 0x669A08, 0x1A0
	.global sAreaGfx_animtiles_669BA8
sAreaGfx_animtiles_669BA8:
	.incbin "graphics/maps/animtiles_669BA8.lz"   @ 0x669BA8, 0xB
	.global sAreaGfxGap_669BB3
sAreaGfxGap_669BB3:
	.incbin "baserom.gba", 0x669BB3, 0x1
	.global sAreaGfx_tiles_669BB4
sAreaGfx_tiles_669BB4:
	.incbin "graphics/maps/tiles_669BB4.lz"   @ 0x669BB4, 0xA29
	.global sAreaGfxGap_66A5DD
sAreaGfxGap_66A5DD:
	.incbin "baserom.gba", 0x66A5DD, 0x3
	.global sAreaGfx_tilemaps_66A5E0
sAreaGfx_tilemaps_66A5E0:
	.incbin "graphics/maps/tilemaps_66A5E0.lz"   @ 0x66A5E0, 0x121
	.global sAreaGfxGap_66A701
sAreaGfxGap_66A701:
	.incbin "baserom.gba", 0x66A701, 0x3B7
	.global sAreaGfx_palette_66AAB8
sAreaGfx_palette_66AAB8:
	.incbin "graphics/maps/palette_66AAB8.pal"   @ 0x66AAB8, 0x1A0
	.global sAreaGfx_animtiles_66AC58
sAreaGfx_animtiles_66AC58:
	.incbin "graphics/maps/animtiles_66AC58.lz"   @ 0x66AC58, 0xB
	.global sAreaGfxGap_66AC63
sAreaGfxGap_66AC63:
	.incbin "baserom.gba", 0x66AC63, 0x1
	.global sAreaGfx_tiles_66AC64
sAreaGfx_tiles_66AC64:
	.incbin "graphics/maps/tiles_66AC64.lz"   @ 0x66AC64, 0x247B
	.global sAreaGfxGap_66D0DF
sAreaGfxGap_66D0DF:
	.incbin "baserom.gba", 0x66D0DF, 0x1
	.global sAreaGfx_tilemaps_66D0E0
sAreaGfx_tilemaps_66D0E0:
	.incbin "graphics/maps/tilemaps_66D0E0.lz"   @ 0x66D0E0, 0x2AE
	.global sAreaGfxGap_66D38E
sAreaGfxGap_66D38E:
	.incbin "baserom.gba", 0x66D38E, 0x822
	.global sAreaGfx_palette_66DBB0
sAreaGfx_palette_66DBB0:
	.incbin "graphics/maps/palette_66DBB0.pal"   @ 0x66DBB0, 0x1A0
	.global sAreaGfx_animtiles_66DD50
sAreaGfx_animtiles_66DD50:
	.incbin "graphics/maps/animtiles_66DD50.lz"   @ 0x66DD50, 0xB
	.global sAreaGfxGap_66DD5B
sAreaGfxGap_66DD5B:
	.incbin "baserom.gba", 0x66DD5B, 0x1
	.global sAreaGfx_tiles_66DD5C
sAreaGfx_tiles_66DD5C:
	.incbin "graphics/maps/tiles_66DD5C.lz"   @ 0x66DD5C, 0x194F
	.global sAreaGfxGap_66F6AB
sAreaGfxGap_66F6AB:
	.incbin "baserom.gba", 0x66F6AB, 0x1
	.global sAreaGfx_tilemaps_66F6AC
sAreaGfx_tilemaps_66F6AC:
	.incbin "graphics/maps/tilemaps_66F6AC.lz"   @ 0x66F6AC, 0x167
	.global sAreaGfxGap_66F813
sAreaGfxGap_66F813:
	.incbin "baserom.gba", 0x66F813, 0x685
	.global sAreaGfx_palette_66FE98
sAreaGfx_palette_66FE98:
	.incbin "graphics/maps/palette_66FE98.pal"   @ 0x66FE98, 0x1A0
	.global sAreaGfx_animtiles_670038
sAreaGfx_animtiles_670038:
	.incbin "graphics/maps/animtiles_670038.lz"   @ 0x670038, 0xB
	.global sAreaGfxGap_670043
sAreaGfxGap_670043:
	.incbin "baserom.gba", 0x670043, 0x1
	.global sAreaGfx_tiles_670044
sAreaGfx_tiles_670044:
	.incbin "graphics/maps/tiles_670044.lz"   @ 0x670044, 0x1A21
	.global sAreaGfxGap_671A65
sAreaGfxGap_671A65:
	.incbin "baserom.gba", 0x671A65, 0x3
	.global sAreaGfx_tilemaps_671A68
sAreaGfx_tilemaps_671A68:
	.incbin "graphics/maps/tilemaps_671A68.lz"   @ 0x671A68, 0x1A4
	.global sAreaGfxGap_671C0C
sAreaGfxGap_671C0C:
	.incbin "baserom.gba", 0x671C0C, 0x6FC
	.global sAreaGfx_palette_672308
sAreaGfx_palette_672308:
	.incbin "graphics/maps/palette_672308.pal"   @ 0x672308, 0x1A0
	.global sAreaGfx_animtiles_6724A8
sAreaGfx_animtiles_6724A8:
	.incbin "graphics/maps/animtiles_6724A8.lz"   @ 0x6724A8, 0xB
	.global sAreaGfxGap_6724B3
sAreaGfxGap_6724B3:
	.incbin "baserom.gba", 0x6724B3, 0x1
	.global sAreaGfx_tiles_6724B4
sAreaGfx_tiles_6724B4:
	.incbin "graphics/maps/tiles_6724B4.lz"   @ 0x6724B4, 0x131F
	.global sAreaGfxGap_6737D3
sAreaGfxGap_6737D3:
	.incbin "baserom.gba", 0x6737D3, 0x1
	.global sAreaGfx_tilemaps_6737D4
sAreaGfx_tilemaps_6737D4:
	.incbin "graphics/maps/tilemaps_6737D4.lz"   @ 0x6737D4, 0x12F
	.global sAreaGfxGap_673903
sAreaGfxGap_673903:
	.incbin "baserom.gba", 0x673903, 0x4BD
	.global sAreaGfx_palette_673DC0
sAreaGfx_palette_673DC0:
	.incbin "graphics/maps/palette_673DC0.pal"   @ 0x673DC0, 0x1A0
	.global sAreaGfx_animtiles_673F60
sAreaGfx_animtiles_673F60:
	.incbin "graphics/maps/animtiles_673F60.lz"   @ 0x673F60, 0xB
	.global sAreaGfxGap_673F6B
sAreaGfxGap_673F6B:
	.incbin "baserom.gba", 0x673F6B, 0x1
	.global sAreaGfx_tiles_673F6C
sAreaGfx_tiles_673F6C:
	.incbin "graphics/maps/tiles_673F6C.lz"   @ 0x673F6C, 0x1342
	.global sAreaGfxGap_6752AE
sAreaGfxGap_6752AE:
	.incbin "baserom.gba", 0x6752AE, 0x2
	.global sAreaGfx_tilemaps_6752B0
sAreaGfx_tilemaps_6752B0:
	.incbin "graphics/maps/tilemaps_6752B0.lz"   @ 0x6752B0, 0x112
	.global sAreaGfxGap_6753C2
sAreaGfxGap_6753C2:
	.incbin "baserom.gba", 0x6753C2, 0x4FA
	.global sAreaGfx_palette_6758BC
sAreaGfx_palette_6758BC:
	.incbin "graphics/maps/palette_6758BC.pal"   @ 0x6758BC, 0x1A0
	.global sAreaGfx_animtiles_675A5C
sAreaGfx_animtiles_675A5C:
	.incbin "graphics/maps/animtiles_675A5C.lz"   @ 0x675A5C, 0xB
	.global sAreaGfxGap_675A67
sAreaGfxGap_675A67:
	.incbin "baserom.gba", 0x675A67, 0x1
	.global sAreaGfx_tiles_675A68
sAreaGfx_tiles_675A68:
	.incbin "graphics/maps/tiles_675A68.lz"   @ 0x675A68, 0x301B
	.global sAreaGfxGap_678A83
sAreaGfxGap_678A83:
	.incbin "baserom.gba", 0x678A83, 0x1
	.global sAreaGfx_tilemaps_678A84
sAreaGfx_tilemaps_678A84:
	.incbin "graphics/maps/tilemaps_678A84.lz"   @ 0x678A84, 0x4F6
	.global sAreaGfxGap_678F7A
sAreaGfxGap_678F7A:
	.incbin "baserom.gba", 0x678F7A, 0x13F2
	.global sAreaGfx_palette_67A36C
sAreaGfx_palette_67A36C:
	.incbin "graphics/maps/palette_67A36C.pal"   @ 0x67A36C, 0x1A0
	.global sAreaGfx_animtiles_67A50C
sAreaGfx_animtiles_67A50C:
	.incbin "graphics/maps/animtiles_67A50C.lz"   @ 0x67A50C, 0xB
	.global sAreaGfxGap_67A517
sAreaGfxGap_67A517:
	.incbin "baserom.gba", 0x67A517, 0x1
	.global sAreaGfx_tiles_67A518
sAreaGfx_tiles_67A518:
	.incbin "graphics/maps/tiles_67A518.lz"   @ 0x67A518, 0x15F5
	.global sAreaGfxGap_67BB0D
sAreaGfxGap_67BB0D:
	.incbin "baserom.gba", 0x67BB0D, 0x3
	.global sAreaGfx_tilemaps_67BB10
sAreaGfx_tilemaps_67BB10:
	.incbin "graphics/maps/tilemaps_67BB10.lz"   @ 0x67BB10, 0x143
	.global sAreaGfxGap_67BC53
sAreaGfxGap_67BC53:
	.incbin "baserom.gba", 0x67BC53, 0x59D
	.global sAreaGfx_palette_67C1F0
sAreaGfx_palette_67C1F0:
	.incbin "graphics/maps/palette_67C1F0.pal"   @ 0x67C1F0, 0x1A0
	.global sAreaGfx_animtiles_67C390
sAreaGfx_animtiles_67C390:
	.incbin "graphics/maps/animtiles_67C390.lz"   @ 0x67C390, 0x3E8
	.global sAreaGfx_tiles_67C778
sAreaGfx_tiles_67C778:
	.incbin "graphics/maps/tiles_67C778.lz"   @ 0x67C778, 0xDD2
	.global sAreaGfxGap_67D54A
sAreaGfxGap_67D54A:
	.incbin "baserom.gba", 0x67D54A, 0x2
	.global sAreaGfx_tilemaps_67D54C
sAreaGfx_tilemaps_67D54C:
	.incbin "graphics/maps/tilemaps_67D54C.lz"   @ 0x67D54C, 0x131
	.global sAreaGfxGap_67D67D
sAreaGfxGap_67D67D:
	.incbin "baserom.gba", 0x67D67D, 0x31F
	.global sAreaGfx_palette_67D99C
sAreaGfx_palette_67D99C:
	.incbin "graphics/maps/palette_67D99C.pal"   @ 0x67D99C, 0x1A0
	.global sAreaGfx_animtiles_67DB3C
sAreaGfx_animtiles_67DB3C:
	.incbin "graphics/maps/animtiles_67DB3C.lz"   @ 0x67DB3C, 0xB
	.global sAreaGfxGap_67DB47
sAreaGfxGap_67DB47:
	.incbin "baserom.gba", 0x67DB47, 0x1
	.global sAreaGfx_tiles_67DB48
sAreaGfx_tiles_67DB48:
	.incbin "graphics/maps/tiles_67DB48.lz"   @ 0x67DB48, 0xAE1
	.global sAreaGfxGap_67E629
sAreaGfxGap_67E629:
	.incbin "baserom.gba", 0x67E629, 0x3
	.global sAreaGfx_tilemaps_67E62C
sAreaGfx_tilemaps_67E62C:
	.incbin "graphics/maps/tilemaps_67E62C.lz"   @ 0x67E62C, 0x1BF
	.global sAreaGfxGap_67E7EB
sAreaGfxGap_67E7EB:
	.incbin "baserom.gba", 0x67E7EB, 0x531
	.global sAreaGfx_palette_67ED1C
sAreaGfx_palette_67ED1C:
	.incbin "graphics/maps/palette_67ED1C.pal"   @ 0x67ED1C, 0x1A0
	.global sAreaGfx_animtiles_67EEBC
sAreaGfx_animtiles_67EEBC:
	.incbin "graphics/maps/animtiles_67EEBC.lz"   @ 0x67EEBC, 0x3D1
	.global sAreaGfxGap_67F28D
sAreaGfxGap_67F28D:
	.incbin "baserom.gba", 0x67F28D, 0x3
	.global sAreaGfx_tiles_67F290
sAreaGfx_tiles_67F290:
	.incbin "graphics/maps/tiles_67F290.lz"   @ 0x67F290, 0xA8D
	.global sAreaGfxGap_67FD1D
sAreaGfxGap_67FD1D:
	.incbin "baserom.gba", 0x67FD1D, 0x3
	.global sAreaGfx_tilemaps_67FD20
sAreaGfx_tilemaps_67FD20:
	.incbin "graphics/maps/tilemaps_67FD20.lz"   @ 0x67FD20, 0x127
	.global sAreaGfxGap_67FE47
sAreaGfxGap_67FE47:
	.incbin "baserom.gba", 0x67FE47, 0x3C9
	.global sAreaGfx_palette_680210
sAreaGfx_palette_680210:
	.incbin "graphics/maps/palette_680210.pal"   @ 0x680210, 0x1A0
	.global sAreaGfx_animtiles_6803B0
sAreaGfx_animtiles_6803B0:
	.incbin "graphics/maps/animtiles_6803B0.lz"   @ 0x6803B0, 0x3D1
	.global sAreaGfxGap_680781
sAreaGfxGap_680781:
	.incbin "baserom.gba", 0x680781, 0x3
	.global sAreaGfx_tiles_680784
sAreaGfx_tiles_680784:
	.incbin "graphics/maps/tiles_680784.lz"   @ 0x680784, 0xC44
	.global sAreaGfx_tilemaps_6813C8
sAreaGfx_tilemaps_6813C8:
	.incbin "graphics/maps/tilemaps_6813C8.lz"   @ 0x6813C8, 0x11D
	.global sAreaGfxGap_6814E5
sAreaGfxGap_6814E5:
	.incbin "baserom.gba", 0x6814E5, 0x3DB
	.global sAreaGfx_palette_6818C0
sAreaGfx_palette_6818C0:
	.incbin "graphics/maps/palette_6818C0.pal"   @ 0x6818C0, 0x1A0
	.global sAreaGfx_animtiles_681A60
sAreaGfx_animtiles_681A60:
	.incbin "graphics/maps/animtiles_681A60.lz"   @ 0x681A60, 0xB
	.global sAreaGfxGap_681A6B
sAreaGfxGap_681A6B:
	.incbin "baserom.gba", 0x681A6B, 0x1
	.global sAreaGfx_tiles_681A6C
sAreaGfx_tiles_681A6C:
	.incbin "graphics/maps/tiles_681A6C.lz"   @ 0x681A6C, 0xB3B
	.global sAreaGfxGap_6825A7
sAreaGfxGap_6825A7:
	.incbin "baserom.gba", 0x6825A7, 0x1
	.global sAreaGfx_tilemaps_6825A8
sAreaGfx_tilemaps_6825A8:
	.incbin "graphics/maps/tilemaps_6825A8.lz"   @ 0x6825A8, 0x183
	.global sAreaGfxGap_68272B
sAreaGfxGap_68272B:
	.incbin "baserom.gba", 0x68272B, 0x525
	.global sAreaGfx_palette_682C50
sAreaGfx_palette_682C50:
	.incbin "graphics/maps/palette_682C50.pal"   @ 0x682C50, 0x1A0
	.global sAreaGfx_animtiles_682DF0
sAreaGfx_animtiles_682DF0:
	.incbin "graphics/maps/animtiles_682DF0.lz"   @ 0x682DF0, 0xB
	.global sAreaGfxGap_682DFB
sAreaGfxGap_682DFB:
	.incbin "baserom.gba", 0x682DFB, 0x1
	.global sAreaGfx_tiles_682DFC
sAreaGfx_tiles_682DFC:
	.incbin "graphics/maps/tiles_682DFC.lz"   @ 0x682DFC, 0xCDD
	.global sAreaGfxGap_683AD9
sAreaGfxGap_683AD9:
	.incbin "baserom.gba", 0x683AD9, 0x3
	.global sAreaGfx_tilemaps_683ADC
sAreaGfx_tilemaps_683ADC:
	.incbin "graphics/maps/tilemaps_683ADC.lz"   @ 0x683ADC, 0x144
	.global sAreaGfxGap_683C20
sAreaGfxGap_683C20:
	.incbin "baserom.gba", 0x683C20, 0x3FC
	.global sAreaGfx_palette_68401C
sAreaGfx_palette_68401C:
	.incbin "graphics/maps/palette_68401C.pal"   @ 0x68401C, 0x1A0
	.global sAreaGfx_animtiles_6841BC
sAreaGfx_animtiles_6841BC:
	.incbin "graphics/maps/animtiles_6841BC.lz"   @ 0x6841BC, 0xB
	.global sAreaGfxGap_6841C7
sAreaGfxGap_6841C7:
	.incbin "baserom.gba", 0x6841C7, 0x1
	.global sAreaGfx_tiles_6841C8
sAreaGfx_tiles_6841C8:
	.incbin "graphics/maps/tiles_6841C8.lz"   @ 0x6841C8, 0xC57
	.global sAreaGfxGap_684E1F
sAreaGfxGap_684E1F:
	.incbin "baserom.gba", 0x684E1F, 0x1
	.global sAreaGfx_tilemaps_684E20
sAreaGfx_tilemaps_684E20:
	.incbin "graphics/maps/tilemaps_684E20.lz"   @ 0x684E20, 0x149
	.global sAreaGfxGap_684F69
sAreaGfxGap_684F69:
	.incbin "baserom.gba", 0x684F69, 0x40B
	.global sAreaGfx_palette_685374
sAreaGfx_palette_685374:
	.incbin "graphics/maps/palette_685374.pal"   @ 0x685374, 0x1A0
	.global sAreaGfx_animtiles_685514
sAreaGfx_animtiles_685514:
	.incbin "graphics/maps/animtiles_685514.lz"   @ 0x685514, 0xB
	.global sAreaGfxGap_68551F
sAreaGfxGap_68551F:
	.incbin "baserom.gba", 0x68551F, 0x1
	.global sAreaGfx_tiles_685520
sAreaGfx_tiles_685520:
	.incbin "graphics/maps/tiles_685520.lz"   @ 0x685520, 0xBD3
	.global sAreaGfxGap_6860F3
sAreaGfxGap_6860F3:
	.incbin "baserom.gba", 0x6860F3, 0x1
	.global sAreaGfx_tilemaps_6860F4
sAreaGfx_tilemaps_6860F4:
	.incbin "graphics/maps/tilemaps_6860F4.lz"   @ 0x6860F4, 0x18A
	.global sAreaGfxGap_68627E
sAreaGfxGap_68627E:
	.incbin "baserom.gba", 0x68627E, 0x552
	.global sAreaGfx_palette_6867D0
sAreaGfx_palette_6867D0:
	.incbin "graphics/maps/palette_6867D0.pal"   @ 0x6867D0, 0x1A0
	.global sAreaGfx_animtiles_686970
sAreaGfx_animtiles_686970:
	.incbin "graphics/maps/animtiles_686970.lz"   @ 0x686970, 0xB
	.global sAreaGfxGap_68697B
sAreaGfxGap_68697B:
	.incbin "baserom.gba", 0x68697B, 0x1
	.global sAreaGfx_tiles_68697C
sAreaGfx_tiles_68697C:
	.incbin "graphics/maps/tiles_68697C.lz"   @ 0x68697C, 0xCDD
	.global sAreaGfxGap_687659
sAreaGfxGap_687659:
	.incbin "baserom.gba", 0x687659, 0x3
	.global sAreaGfx_tilemaps_68765C
sAreaGfx_tilemaps_68765C:
	.incbin "graphics/maps/tilemaps_68765C.lz"   @ 0x68765C, 0x149
	.global sAreaGfxGap_6877A5
sAreaGfxGap_6877A5:
	.incbin "baserom.gba", 0x6877A5, 0x3FF
	.global sAreaGfx_palette_687BA4
sAreaGfx_palette_687BA4:
	.incbin "graphics/maps/palette_687BA4.pal"   @ 0x687BA4, 0x1A0
	.global sAreaGfx_animtiles_687D44
sAreaGfx_animtiles_687D44:
	.incbin "graphics/maps/animtiles_687D44.lz"   @ 0x687D44, 0xB
	.global sAreaGfxGap_687D4F
sAreaGfxGap_687D4F:
	.incbin "baserom.gba", 0x687D4F, 0x1
	.global sAreaGfx_tiles_687D50
sAreaGfx_tiles_687D50:
	.incbin "graphics/maps/tiles_687D50.lz"   @ 0x687D50, 0xC57
	.global sAreaGfxGap_6889A7
sAreaGfxGap_6889A7:
	.incbin "baserom.gba", 0x6889A7, 0x1
	.global sAreaGfx_tilemaps_6889A8
sAreaGfx_tilemaps_6889A8:
	.incbin "graphics/maps/tilemaps_6889A8.lz"   @ 0x6889A8, 0x145
	.global sAreaGfxGap_688AED
sAreaGfxGap_688AED:
	.incbin "baserom.gba", 0x688AED, 0x40B
	.global sAreaGfx_palette_688EF8
sAreaGfx_palette_688EF8:
	.incbin "graphics/maps/palette_688EF8.pal"   @ 0x688EF8, 0x1A0
	.global sAreaGfx_animtiles_689098
sAreaGfx_animtiles_689098:
	.incbin "graphics/maps/animtiles_689098.lz"   @ 0x689098, 0xB
	.global sAreaGfxGap_6890A3
sAreaGfxGap_6890A3:
	.incbin "baserom.gba", 0x6890A3, 0x1
	.global sAreaGfx_tiles_6890A4
sAreaGfx_tiles_6890A4:
	.incbin "graphics/maps/tiles_6890A4.lz"   @ 0x6890A4, 0x63B
	.global sAreaGfxGap_6896DF
sAreaGfxGap_6896DF:
	.incbin "baserom.gba", 0x6896DF, 0x1
	.global sAreaGfx_tilemaps_6896E0
sAreaGfx_tilemaps_6896E0:
	.incbin "graphics/maps/tilemaps_6896E0.lz"   @ 0x6896E0, 0x102
	.global sAreaGfxGap_6897E2
sAreaGfxGap_6897E2:
	.incbin "baserom.gba", 0x6897E2, 0x2FA
	.global sAreaGfx_palette_689ADC
sAreaGfx_palette_689ADC:
	.incbin "graphics/maps/palette_689ADC.pal"   @ 0x689ADC, 0x1A0
	.global sAreaGfx_animtiles_689C7C
sAreaGfx_animtiles_689C7C:
	.incbin "graphics/maps/animtiles_689C7C.lz"   @ 0x689C7C, 0xB
	.global sAreaGfxGap_689C87
sAreaGfxGap_689C87:
	.incbin "baserom.gba", 0x689C87, 0x1
	.global sAreaGfx_tiles_689C88
sAreaGfx_tiles_689C88:
	.incbin "graphics/maps/tiles_689C88.lz"   @ 0x689C88, 0x1D4A
	.global sAreaGfxGap_68B9D2
sAreaGfxGap_68B9D2:
	.incbin "baserom.gba", 0x68B9D2, 0x2
	.global sAreaGfx_tilemaps_68B9D4
sAreaGfx_tilemaps_68B9D4:
	.incbin "graphics/maps/tilemaps_68B9D4.lz"   @ 0x68B9D4, 0x344
	.global sAreaGfxGap_68BD18
sAreaGfxGap_68BD18:
	.incbin "baserom.gba", 0x68BD18, 0xB70
	.global sAreaGfx_palette_68C888
sAreaGfx_palette_68C888:
	.incbin "graphics/maps/palette_68C888.pal"   @ 0x68C888, 0x1A0
	.global sAreaGfx_animtiles_68CA28
sAreaGfx_animtiles_68CA28:
	.incbin "graphics/maps/animtiles_68CA28.lz"   @ 0x68CA28, 0xB
	.global sAreaGfxGap_68CA33
sAreaGfxGap_68CA33:
	.incbin "baserom.gba", 0x68CA33, 0x1
	.global sAreaGfx_tiles_68CA34
sAreaGfx_tiles_68CA34:
	.incbin "graphics/maps/tiles_68CA34.lz"   @ 0x68CA34, 0x1AFD
	.global sAreaGfxGap_68E531
sAreaGfxGap_68E531:
	.incbin "baserom.gba", 0x68E531, 0x3
	.global sAreaGfx_tilemaps_68E534
sAreaGfx_tilemaps_68E534:
	.incbin "graphics/maps/tilemaps_68E534.lz"   @ 0x68E534, 0x366
	.global sAreaGfxGap_68E89A
sAreaGfxGap_68E89A:
	.incbin "baserom.gba", 0x68E89A, 0xBFA
	.global sAreaGfx_palette_68F494
sAreaGfx_palette_68F494:
	.incbin "graphics/maps/palette_68F494.pal"   @ 0x68F494, 0x1A0
	.global sAreaGfx_animtiles_68F634
sAreaGfx_animtiles_68F634:
	.incbin "graphics/maps/animtiles_68F634.lz"   @ 0x68F634, 0xB
	.global sAreaGfxGap_68F63F
sAreaGfxGap_68F63F:
	.incbin "baserom.gba", 0x68F63F, 0x1
	.global sAreaGfx_tiles_68F640
sAreaGfx_tiles_68F640:
	.incbin "graphics/maps/tiles_68F640.lz"   @ 0x68F640, 0x52C
	.global sAreaGfx_tilemaps_68FB6C
sAreaGfx_tilemaps_68FB6C:
	.incbin "graphics/maps/tilemaps_68FB6C.lz"   @ 0x68FB6C, 0xB1
	.global sAreaGfxGap_68FC1D
sAreaGfxGap_68FC1D:
	.incbin "baserom.gba", 0x68FC1D, 0x23B
	.global sAreaGfx_palette_68FE58
sAreaGfx_palette_68FE58:
	.incbin "graphics/maps/palette_68FE58.pal"   @ 0x68FE58, 0x1A0
	.global sAreaGfx_animtiles_68FFF8
sAreaGfx_animtiles_68FFF8:
	.incbin "graphics/maps/animtiles_68FFF8.lz"   @ 0x68FFF8, 0x219
	.global sAreaGfxGap_690211
sAreaGfxGap_690211:
	.incbin "baserom.gba", 0x690211, 0x3
	.global sAreaGfx_tiles_690214
sAreaGfx_tiles_690214:
	.incbin "graphics/maps/tiles_690214.lz"   @ 0x690214, 0x11D9
	.global sAreaGfxGap_6913ED
sAreaGfxGap_6913ED:
	.incbin "baserom.gba", 0x6913ED, 0x3
	.global sAreaGfx_tilemaps_6913F0
sAreaGfx_tilemaps_6913F0:
	.incbin "graphics/maps/tilemaps_6913F0.lz"   @ 0x6913F0, 0x2A1
	.global sAreaGfxGap_691691
sAreaGfxGap_691691:
	.incbin "baserom.gba", 0x691691, 0x897
	.global sAreaGfx_palette_691F28
sAreaGfx_palette_691F28:
	.incbin "graphics/maps/palette_691F28.pal"   @ 0x691F28, 0x1A0
	.global sAreaGfx_animtiles_6920C8
sAreaGfx_animtiles_6920C8:
	.incbin "graphics/maps/animtiles_6920C8.lz"   @ 0x6920C8, 0x414
	.global sAreaGfx_tiles_6924DC
sAreaGfx_tiles_6924DC:
	.incbin "graphics/maps/tiles_6924DC.lz"   @ 0x6924DC, 0x309F
	.global sAreaGfxGap_69557B
sAreaGfxGap_69557B:
	.incbin "baserom.gba", 0x69557B, 0x1
	.global sAreaGfx_tilemaps_69557C
sAreaGfx_tilemaps_69557C:
	.incbin "graphics/maps/tilemaps_69557C.lz"   @ 0x69557C, 0x356
	.global sAreaGfxGap_6958D2
sAreaGfxGap_6958D2:
	.incbin "baserom.gba", 0x6958D2, 0xBAE
	.global sAreaGfx_palette_696480
sAreaGfx_palette_696480:
	.incbin "graphics/maps/palette_696480.pal"   @ 0x696480, 0x1A0
	.global sAreaGfx_animtiles_696620
sAreaGfx_animtiles_696620:
	.incbin "graphics/maps/animtiles_696620.lz"   @ 0x696620, 0x57
	.global sAreaGfxGap_696677
sAreaGfxGap_696677:
	.incbin "baserom.gba", 0x696677, 0x1
	.global sAreaGfx_tiles_696678
sAreaGfx_tiles_696678:
	.incbin "graphics/maps/tiles_696678.lz"   @ 0x696678, 0x37A3
	.global sAreaGfxGap_699E1B
sAreaGfxGap_699E1B:
	.incbin "baserom.gba", 0x699E1B, 0x1
	.global sAreaGfx_tilemaps_699E1C
sAreaGfx_tilemaps_699E1C:
	.incbin "graphics/maps/tilemaps_699E1C.lz"   @ 0x699E1C, 0x501
	.global sAreaGfxGap_69A31D
sAreaGfxGap_69A31D:
	.incbin "baserom.gba", 0x69A31D, 0xF43
	.global sAreaGfx_palette_69B260
sAreaGfx_palette_69B260:
	.incbin "graphics/maps/palette_69B260.pal"   @ 0x69B260, 0x1A0
	.global sAreaGfx_animtiles_69B400
sAreaGfx_animtiles_69B400:
	.incbin "graphics/maps/animtiles_69B400.lz"   @ 0x69B400, 0xB
	.global sAreaGfxGap_69B40B
sAreaGfxGap_69B40B:
	.incbin "baserom.gba", 0x69B40B, 0x1
	.global sAreaGfx_tiles_69B40C
sAreaGfx_tiles_69B40C:
	.incbin "graphics/maps/tiles_69B40C.lz"   @ 0x69B40C, 0x10C1
	.global sAreaGfxGap_69C4CD
sAreaGfxGap_69C4CD:
	.incbin "baserom.gba", 0x69C4CD, 0x3
	.global sAreaGfx_tilemaps_69C4D0
sAreaGfx_tilemaps_69C4D0:
	.incbin "graphics/maps/tilemaps_69C4D0.lz"   @ 0x69C4D0, 0x116
	.global sAreaGfxGap_69C5E6
sAreaGfxGap_69C5E6:
	.incbin "baserom.gba", 0x69C5E6, 0x44A
	.global sAreaGfx_palette_69CA30
sAreaGfx_palette_69CA30:
	.incbin "graphics/maps/palette_69CA30.pal"   @ 0x69CA30, 0x1A0
	.global sAreaGfx_animtiles_69CBD0
sAreaGfx_animtiles_69CBD0:
	.incbin "graphics/maps/animtiles_69CBD0.lz"   @ 0x69CBD0, 0xB
	.global sAreaGfxGap_69CBDB
sAreaGfxGap_69CBDB:
	.incbin "baserom.gba", 0x69CBDB, 0x1
	.global sAreaGfx_tiles_69CBDC
sAreaGfx_tiles_69CBDC:
	.incbin "graphics/maps/tiles_69CBDC.lz"   @ 0x69CBDC, 0x15D6
	.global sAreaGfxGap_69E1B2
sAreaGfxGap_69E1B2:
	.incbin "baserom.gba", 0x69E1B2, 0x2
	.global sAreaGfx_tilemaps_69E1B4
sAreaGfx_tilemaps_69E1B4:
	.incbin "graphics/maps/tilemaps_69E1B4.lz"   @ 0x69E1B4, 0x155
	.global sAreaGfxGap_69E309
sAreaGfxGap_69E309:
	.incbin "baserom.gba", 0x69E309, 0x5B7
	.global sAreaGfx_palette_69E8C0
sAreaGfx_palette_69E8C0:
	.incbin "graphics/maps/palette_69E8C0.pal"   @ 0x69E8C0, 0x1A0
	.global sAreaGfx_animtiles_69EA60
sAreaGfx_animtiles_69EA60:
	.incbin "graphics/maps/animtiles_69EA60.lz"   @ 0x69EA60, 0x20E
	.global sAreaGfxGap_69EC6E
sAreaGfxGap_69EC6E:
	.incbin "baserom.gba", 0x69EC6E, 0x2
	.global sAreaGfx_tiles_69EC70
sAreaGfx_tiles_69EC70:
	.incbin "graphics/maps/tiles_69EC70.lz"   @ 0x69EC70, 0x122F
	.global sAreaGfxGap_69FE9F
sAreaGfxGap_69FE9F:
	.incbin "baserom.gba", 0x69FE9F, 0x1
	.global sAreaGfx_tilemaps_69FEA0
sAreaGfx_tilemaps_69FEA0:
	.incbin "graphics/maps/tilemaps_69FEA0.lz"   @ 0x69FEA0, 0x133
	.global sAreaGfxGap_69FFD3
sAreaGfxGap_69FFD3:
	.incbin "baserom.gba", 0x69FFD3, 0x4B5
	.global sAreaGfx_palette_6A0488
sAreaGfx_palette_6A0488:
	.incbin "graphics/maps/palette_6A0488.pal"   @ 0x6A0488, 0x1A0
	.global sAreaGfx_animtiles_6A0628
sAreaGfx_animtiles_6A0628:
	.incbin "graphics/maps/animtiles_6A0628.lz"   @ 0x6A0628, 0xB
	.global sAreaGfxGap_6A0633
sAreaGfxGap_6A0633:
	.incbin "baserom.gba", 0x6A0633, 0x1
	.global sAreaGfx_tiles_6A0634
sAreaGfx_tiles_6A0634:
	.incbin "graphics/maps/tiles_6A0634.lz"   @ 0x6A0634, 0x103F
	.global sAreaGfxGap_6A1673
sAreaGfxGap_6A1673:
	.incbin "baserom.gba", 0x6A1673, 0x1
	.global sAreaGfx_tilemaps_6A1674
sAreaGfx_tilemaps_6A1674:
	.incbin "graphics/maps/tilemaps_6A1674.lz"   @ 0x6A1674, 0x147
	.global sAreaGfxGap_6A17BB
sAreaGfxGap_6A17BB:
	.incbin "baserom.gba", 0x6A17BB, 0x521
	.global sAreaGfx_palette_6A1CDC
sAreaGfx_palette_6A1CDC:
	.incbin "graphics/maps/palette_6A1CDC.pal"   @ 0x6A1CDC, 0x1A0
	.global sAreaGfx_animtiles_6A1E7C
sAreaGfx_animtiles_6A1E7C:
	.incbin "graphics/maps/animtiles_6A1E7C.lz"   @ 0x6A1E7C, 0x38
	.global sAreaGfx_tiles_6A1EB4
sAreaGfx_tiles_6A1EB4:
	.incbin "graphics/maps/tiles_6A1EB4.lz"   @ 0x6A1EB4, 0x1D46
	.global sAreaGfxGap_6A3BFA
sAreaGfxGap_6A3BFA:
	.incbin "baserom.gba", 0x6A3BFA, 0x2
	.global sAreaGfx_tilemaps_6A3BFC
sAreaGfx_tilemaps_6A3BFC:
	.incbin "graphics/maps/tilemaps_6A3BFC.lz"   @ 0x6A3BFC, 0x14D
	.global sAreaGfxGap_6A3D49
sAreaGfxGap_6A3D49:
	.incbin "baserom.gba", 0x6A3D49, 0x6C3
	.global sAreaGfx_palette_6A440C
sAreaGfx_palette_6A440C:
	.incbin "graphics/maps/palette_6A440C.pal"   @ 0x6A440C, 0x1A0
	.global sAreaGfx_animtiles_6A45AC
sAreaGfx_animtiles_6A45AC:
	.incbin "graphics/maps/animtiles_6A45AC.lz"   @ 0x6A45AC, 0xB
	.global sAreaGfxGap_6A45B7
sAreaGfxGap_6A45B7:
	.incbin "baserom.gba", 0x6A45B7, 0x1
	.global sAreaGfx_tiles_6A45B8
sAreaGfx_tiles_6A45B8:
	.incbin "graphics/maps/tiles_6A45B8.lz"   @ 0x6A45B8, 0xF5A
	.global sAreaGfxGap_6A5512
sAreaGfxGap_6A5512:
	.incbin "baserom.gba", 0x6A5512, 0x2
	.global sAreaGfx_tilemaps_6A5514
sAreaGfx_tilemaps_6A5514:
	.incbin "graphics/maps/tilemaps_6A5514.lz"   @ 0x6A5514, 0x125
	.global sAreaGfxGap_6A5639
sAreaGfxGap_6A5639:
	.incbin "baserom.gba", 0x6A5639, 0x413
	.global sAreaGfx_palette_6A5A4C
sAreaGfx_palette_6A5A4C:
	.incbin "graphics/maps/palette_6A5A4C.pal"   @ 0x6A5A4C, 0x1A0
	.global sAreaGfx_animtiles_6A5BEC
sAreaGfx_animtiles_6A5BEC:
	.incbin "graphics/maps/animtiles_6A5BEC.lz"   @ 0x6A5BEC, 0x1A1
	.global sAreaGfxGap_6A5D8D
sAreaGfxGap_6A5D8D:
	.incbin "baserom.gba", 0x6A5D8D, 0x3
	.global sAreaGfx_tiles_6A5D90
sAreaGfx_tiles_6A5D90:
	.incbin "graphics/maps/tiles_6A5D90.lz"   @ 0x6A5D90, 0x3510
	.global sAreaGfx_tilemaps_6A92A0
sAreaGfx_tilemaps_6A92A0:
	.incbin "graphics/maps/tilemaps_6A92A0.lz"   @ 0x6A92A0, 0x4D7
	.global sAreaGfxGap_6A9777
sAreaGfxGap_6A9777:
	.incbin "baserom.gba", 0x6A9777, 0xED5
	.global sAreaGfx_palette_6AA64C
sAreaGfx_palette_6AA64C:
	.incbin "graphics/maps/palette_6AA64C.pal"   @ 0x6AA64C, 0x1A0
	.global sAreaGfx_animtiles_6AA7EC
sAreaGfx_animtiles_6AA7EC:
	.incbin "graphics/maps/animtiles_6AA7EC.lz"   @ 0x6AA7EC, 0xE5
	.global sAreaGfxGap_6AA8D1
sAreaGfxGap_6AA8D1:
	.incbin "baserom.gba", 0x6AA8D1, 0x3
	.global sAreaGfx_tiles_6AA8D4
sAreaGfx_tiles_6AA8D4:
	.incbin "graphics/maps/tiles_6AA8D4.lz"   @ 0x6AA8D4, 0x14F5
	.global sAreaGfxGap_6ABDC9
sAreaGfxGap_6ABDC9:
	.incbin "baserom.gba", 0x6ABDC9, 0x3
	.global sAreaGfx_tilemaps_6ABDCC
sAreaGfx_tilemaps_6ABDCC:
	.incbin "graphics/maps/tilemaps_6ABDCC.lz"   @ 0x6ABDCC, 0x175
	.global sAreaGfxGap_6ABF41
sAreaGfxGap_6ABF41:
	.incbin "baserom.gba", 0x6ABF41, 0x677
	.global sAreaGfx_palette_6AC5B8
sAreaGfx_palette_6AC5B8:
	.incbin "graphics/maps/palette_6AC5B8.pal"   @ 0x6AC5B8, 0x1A0
	.global sAreaGfx_animtiles_6AC758
sAreaGfx_animtiles_6AC758:
	.incbin "graphics/maps/animtiles_6AC758.lz"   @ 0x6AC758, 0xB6
	.global sAreaGfxGap_6AC80E
sAreaGfxGap_6AC80E:
	.incbin "baserom.gba", 0x6AC80E, 0x2
	.global sAreaGfx_tiles_6AC810
sAreaGfx_tiles_6AC810:
	.incbin "graphics/maps/tiles_6AC810.lz"   @ 0x6AC810, 0x1427
	.global sAreaGfxGap_6ADC37
sAreaGfxGap_6ADC37:
	.incbin "baserom.gba", 0x6ADC37, 0x1
	.global sAreaGfx_tilemaps_6ADC38
sAreaGfx_tilemaps_6ADC38:
	.incbin "graphics/maps/tilemaps_6ADC38.lz"   @ 0x6ADC38, 0x155
	.global sAreaGfxGap_6ADD8D
sAreaGfxGap_6ADD8D:
	.incbin "baserom.gba", 0x6ADD8D, 0x603
	.global sAreaGfx_palette_6AE390
sAreaGfx_palette_6AE390:
	.incbin "graphics/maps/palette_6AE390.pal"   @ 0x6AE390, 0x1A0
	.global sAreaGfx_animtiles_6AE530
sAreaGfx_animtiles_6AE530:
	.incbin "graphics/maps/animtiles_6AE530.lz"   @ 0x6AE530, 0x4B3
	.global sAreaGfxGap_6AE9E3
sAreaGfxGap_6AE9E3:
	.incbin "baserom.gba", 0x6AE9E3, 0x1
	.global sAreaGfx_tiles_6AE9E4
sAreaGfx_tiles_6AE9E4:
	.incbin "graphics/maps/tiles_6AE9E4.lz"   @ 0x6AE9E4, 0x3C29
	.global sAreaGfxGap_6B260D
sAreaGfxGap_6B260D:
	.incbin "baserom.gba", 0x6B260D, 0x3
	.global sAreaGfx_tilemaps_6B2610
sAreaGfx_tilemaps_6B2610:
	.incbin "graphics/maps/tilemaps_6B2610.lz"   @ 0x6B2610, 0x63C
	.global sAreaGfxGap_6B2C4C
sAreaGfxGap_6B2C4C:
	.incbin "baserom.gba", 0x6B2C4C, 0x1368
	.global sAreaGfx_palette_6B3FB4
sAreaGfx_palette_6B3FB4:
	.incbin "graphics/maps/palette_6B3FB4.pal"   @ 0x6B3FB4, 0x1A0
	.global sAreaGfx_animtiles_6B4154
sAreaGfx_animtiles_6B4154:
	.incbin "graphics/maps/animtiles_6B4154.lz"   @ 0x6B4154, 0xB
	.global sAreaGfxGap_6B415F
sAreaGfxGap_6B415F:
	.incbin "baserom.gba", 0x6B415F, 0x1
	.global sAreaGfx_tiles_6B4160
sAreaGfx_tiles_6B4160:
	.incbin "graphics/maps/tiles_6B4160.lz"   @ 0x6B4160, 0x3434
	.global sAreaGfx_tilemaps_6B7594
sAreaGfx_tilemaps_6B7594:
	.incbin "graphics/maps/tilemaps_6B7594.lz"   @ 0x6B7594, 0x325
	.global sAreaGfxGap_6B78B9
sAreaGfxGap_6B78B9:
	.incbin "baserom.gba", 0x6B78B9, 0xB93
	.global sAreaGfx_palette_6B844C
sAreaGfx_palette_6B844C:
	.incbin "graphics/maps/palette_6B844C.pal"   @ 0x6B844C, 0x1A0
	.global sAreaGfx_animtiles_6B85EC
sAreaGfx_animtiles_6B85EC:
	.incbin "graphics/maps/animtiles_6B85EC.lz"   @ 0x6B85EC, 0xB
	.global sAreaGfxGap_6B85F7
sAreaGfxGap_6B85F7:
	.incbin "baserom.gba", 0x6B85F7, 0x1
	.global sAreaGfx_tiles_6B85F8
sAreaGfx_tiles_6B85F8:
	.incbin "graphics/maps/tiles_6B85F8.lz"   @ 0x6B85F8, 0x1012
	.global sAreaGfxGap_6B960A
sAreaGfxGap_6B960A:
	.incbin "baserom.gba", 0x6B960A, 0x2
	.global sAreaGfx_tilemaps_6B960C
sAreaGfx_tilemaps_6B960C:
	.incbin "graphics/maps/tilemaps_6B960C.lz"   @ 0x6B960C, 0x132
	.global sAreaGfxGap_6B973E
sAreaGfxGap_6B973E:
	.incbin "baserom.gba", 0x6B973E, 0x4A6
	.global sAreaGfx_palette_6B9BE4
sAreaGfx_palette_6B9BE4:
	.incbin "graphics/maps/palette_6B9BE4.pal"   @ 0x6B9BE4, 0x1A0
	.global sAreaGfx_animtiles_6B9D84
sAreaGfx_animtiles_6B9D84:
	.incbin "graphics/maps/animtiles_6B9D84.lz"   @ 0x6B9D84, 0xB
	.global sAreaGfxGap_6B9D8F
sAreaGfxGap_6B9D8F:
	.incbin "baserom.gba", 0x6B9D8F, 0x1
	.global sAreaGfx_tiles_6B9D90
sAreaGfx_tiles_6B9D90:
	.incbin "graphics/maps/tiles_6B9D90.lz"   @ 0x6B9D90, 0x10DB
	.global sAreaGfxGap_6BAE6B
sAreaGfxGap_6BAE6B:
	.incbin "baserom.gba", 0x6BAE6B, 0x1
	.global sAreaGfx_tilemaps_6BAE6C
sAreaGfx_tilemaps_6BAE6C:
	.incbin "graphics/maps/tilemaps_6BAE6C.lz"   @ 0x6BAE6C, 0x157
	.global sAreaGfxGap_6BAFC3
sAreaGfxGap_6BAFC3:
	.incbin "baserom.gba", 0x6BAFC3, 0x4ED
	.global sAreaGfx_palette_6BB4B0
sAreaGfx_palette_6BB4B0:
	.incbin "graphics/maps/palette_6BB4B0.pal"   @ 0x6BB4B0, 0x1A0
	.global sAreaGfx_animtiles_6BB650
sAreaGfx_animtiles_6BB650:
	.incbin "graphics/maps/animtiles_6BB650.lz"   @ 0x6BB650, 0xB
	.global sAreaGfxGap_6BB65B
sAreaGfxGap_6BB65B:
	.incbin "baserom.gba", 0x6BB65B, 0x1
	.global sAreaGfx_tiles_6BB65C
sAreaGfx_tiles_6BB65C:
	.incbin "graphics/maps/tiles_6BB65C.lz"   @ 0x6BB65C, 0xFD2
	.global sAreaGfxGap_6BC62E
sAreaGfxGap_6BC62E:
	.incbin "baserom.gba", 0x6BC62E, 0x2
	.global sAreaGfx_tilemaps_6BC630
sAreaGfx_tilemaps_6BC630:
	.incbin "graphics/maps/tilemaps_6BC630.lz"   @ 0x6BC630, 0x11E
	.global sAreaGfxGap_6BC74E
sAreaGfxGap_6BC74E:
	.incbin "baserom.gba", 0x6BC74E, 0x476
	.global sAreaGfx_palette_6BCBC4
sAreaGfx_palette_6BCBC4:
	.incbin "graphics/maps/palette_6BCBC4.pal"   @ 0x6BCBC4, 0x1A0
	.global sAreaGfx_animtiles_6BCD64
sAreaGfx_animtiles_6BCD64:
	.incbin "graphics/maps/animtiles_6BCD64.lz"   @ 0x6BCD64, 0xB
	.global sAreaGfxGap_6BCD6F
sAreaGfxGap_6BCD6F:
	.incbin "baserom.gba", 0x6BCD6F, 0x1
	.global sAreaGfx_tiles_6BCD70
sAreaGfx_tiles_6BCD70:
	.incbin "graphics/maps/tiles_6BCD70.lz"   @ 0x6BCD70, 0xD1C
	.global sAreaGfx_tilemaps_6BDA8C
sAreaGfx_tilemaps_6BDA8C:
	.incbin "graphics/maps/tilemaps_6BDA8C.lz"   @ 0x6BDA8C, 0x141
	.global sAreaGfxGap_6BDBCD
sAreaGfxGap_6BDBCD:
	.incbin "baserom.gba", 0x6BDBCD, 0x387
	.global sAreaGfx_palette_6BDF54
sAreaGfx_palette_6BDF54:
	.incbin "graphics/maps/palette_6BDF54.pal"   @ 0x6BDF54, 0x1A0
	.global sAreaGfx_animtiles_6BE0F4
sAreaGfx_animtiles_6BE0F4:
	.incbin "graphics/maps/animtiles_6BE0F4.lz"   @ 0x6BE0F4, 0xB
	.global sAreaGfxGap_6BE0FF
sAreaGfxGap_6BE0FF:
	.incbin "baserom.gba", 0x6BE0FF, 0x1
	.global sAreaGfx_tiles_6BE100
sAreaGfx_tiles_6BE100:
	.incbin "graphics/maps/tiles_6BE100.lz"   @ 0x6BE100, 0x13D9
	.global sAreaGfxGap_6BF4D9
sAreaGfxGap_6BF4D9:
	.incbin "baserom.gba", 0x6BF4D9, 0x3
	.global sAreaGfx_tilemaps_6BF4DC
sAreaGfx_tilemaps_6BF4DC:
	.incbin "graphics/maps/tilemaps_6BF4DC.lz"   @ 0x6BF4DC, 0x156
	.global sAreaGfxGap_6BF632
sAreaGfxGap_6BF632:
	.incbin "baserom.gba", 0x6BF632, 0x51E
	.global sAreaGfx_palette_6BFB50
sAreaGfx_palette_6BFB50:
	.incbin "graphics/maps/palette_6BFB50.pal"   @ 0x6BFB50, 0x1A0
	.global sAreaGfx_animtiles_6BFCF0
sAreaGfx_animtiles_6BFCF0:
	.incbin "graphics/maps/animtiles_6BFCF0.lz"   @ 0x6BFCF0, 0xB
	.global sAreaGfxGap_6BFCFB
sAreaGfxGap_6BFCFB:
	.incbin "baserom.gba", 0x6BFCFB, 0x1
	.global sAreaGfx_tiles_6BFCFC
sAreaGfx_tiles_6BFCFC:
	.incbin "graphics/maps/tiles_6BFCFC.lz"   @ 0x6BFCFC, 0xD59
	.global sAreaGfxGap_6C0A55
sAreaGfxGap_6C0A55:
	.incbin "baserom.gba", 0x6C0A55, 0x3
	.global sAreaGfx_tilemaps_6C0A58
sAreaGfx_tilemaps_6C0A58:
	.incbin "graphics/maps/tilemaps_6C0A58.lz"   @ 0x6C0A58, 0x162
	.global sAreaGfxGap_6C0BBA
sAreaGfxGap_6C0BBA:
	.incbin "baserom.gba", 0x6C0BBA, 0x38E
	.global sAreaGfx_palette_6C0F48
sAreaGfx_palette_6C0F48:
	.incbin "graphics/maps/palette_6C0F48.pal"   @ 0x6C0F48, 0x1A0
	.global sAreaGfx_animtiles_6C10E8
sAreaGfx_animtiles_6C10E8:
	.incbin "graphics/maps/animtiles_6C10E8.lz"   @ 0x6C10E8, 0xB
	.global sAreaGfxGap_6C10F3
sAreaGfxGap_6C10F3:
	.incbin "baserom.gba", 0x6C10F3, 0x1
	.global sAreaGfx_tiles_6C10F4
sAreaGfx_tiles_6C10F4:
	.incbin "graphics/maps/tiles_6C10F4.lz"   @ 0x6C10F4, 0x250F
	.global sAreaGfxGap_6C3603
sAreaGfxGap_6C3603:
	.incbin "baserom.gba", 0x6C3603, 0x1
	.global sAreaGfx_tilemaps_6C3604
sAreaGfx_tilemaps_6C3604:
	.incbin "graphics/maps/tilemaps_6C3604.lz"   @ 0x6C3604, 0x143
	.global sAreaGfxGap_6C3747
sAreaGfxGap_6C3747:
	.incbin "baserom.gba", 0x6C3747, 0x581
	.global sAreaGfx_palette_6C3CC8
sAreaGfx_palette_6C3CC8:
	.incbin "graphics/maps/palette_6C3CC8.pal"   @ 0x6C3CC8, 0x1A0
	.global sAreaGfx_animtiles_6C3E68
sAreaGfx_animtiles_6C3E68:
	.incbin "graphics/maps/animtiles_6C3E68.lz"   @ 0x6C3E68, 0xB
	.global sAreaGfxGap_6C3E73
sAreaGfxGap_6C3E73:
	.incbin "baserom.gba", 0x6C3E73, 0x1
	.global sAreaGfx_tiles_6C3E74
sAreaGfx_tiles_6C3E74:
	.incbin "graphics/maps/tiles_6C3E74.lz"   @ 0x6C3E74, 0x32FD
	.global sAreaGfxGap_6C7171
sAreaGfxGap_6C7171:
	.incbin "baserom.gba", 0x6C7171, 0x3
	.global sAreaGfx_tilemaps_6C7174
sAreaGfx_tilemaps_6C7174:
	.incbin "graphics/maps/tilemaps_6C7174.lz"   @ 0x6C7174, 0x2D9
	.global sAreaGfxGap_6C744D
sAreaGfxGap_6C744D:
	.incbin "baserom.gba", 0x6C744D, 0xCC3
	.global sAreaGfx_palette_6C8110
sAreaGfx_palette_6C8110:
	.incbin "graphics/maps/palette_6C8110.pal"   @ 0x6C8110, 0x1A0
	.global sAreaGfx_animtiles_6C82B0
sAreaGfx_animtiles_6C82B0:
	.incbin "graphics/maps/animtiles_6C82B0.lz"   @ 0x6C82B0, 0xB
	.global sAreaGfxGap_6C82BB
sAreaGfxGap_6C82BB:
	.incbin "baserom.gba", 0x6C82BB, 0x1
	.global sAreaGfx_tiles_6C82BC
sAreaGfx_tiles_6C82BC:
	.incbin "graphics/maps/tiles_6C82BC.lz"   @ 0x6C82BC, 0x1C06
	.global sAreaGfxGap_6C9EC2
sAreaGfxGap_6C9EC2:
	.incbin "baserom.gba", 0x6C9EC2, 0x2
	.global sAreaGfx_tilemaps_6C9EC4
sAreaGfx_tilemaps_6C9EC4:
	.incbin "graphics/maps/tilemaps_6C9EC4.lz"   @ 0x6C9EC4, 0x150
	.global sAreaGfxGap_6CA014
sAreaGfxGap_6CA014:
	.incbin "baserom.gba", 0x6CA014, 0x664
	.global sAreaGfx_palette_6CA678
sAreaGfx_palette_6CA678:
	.incbin "graphics/maps/palette_6CA678.pal"   @ 0x6CA678, 0x1A0
	.global sAreaGfx_animtiles_6CA818
sAreaGfx_animtiles_6CA818:
	.incbin "graphics/maps/animtiles_6CA818.lz"   @ 0x6CA818, 0xB
	.global sAreaGfxGap_6CA823
sAreaGfxGap_6CA823:
	.incbin "baserom.gba", 0x6CA823, 0x1
	.global sAreaGfx_tiles_6CA824
sAreaGfx_tiles_6CA824:
	.incbin "graphics/maps/tiles_6CA824.lz"   @ 0x6CA824, 0xD17
	.global sAreaGfxGap_6CB53B
sAreaGfxGap_6CB53B:
	.incbin "baserom.gba", 0x6CB53B, 0x1
	.global sAreaGfx_tilemaps_6CB53C
sAreaGfx_tilemaps_6CB53C:
	.incbin "graphics/maps/tilemaps_6CB53C.lz"   @ 0x6CB53C, 0x100
	.global sAreaGfxGap_6CB63C
sAreaGfxGap_6CB63C:
	.incbin "baserom.gba", 0x6CB63C, 0x380
	.global sAreaGfx_palette_6CB9BC
sAreaGfx_palette_6CB9BC:
	.incbin "graphics/maps/palette_6CB9BC.pal"   @ 0x6CB9BC, 0x1A0
	.global sAreaGfx_animtiles_6CBB5C
sAreaGfx_animtiles_6CBB5C:
	.incbin "graphics/maps/animtiles_6CBB5C.lz"   @ 0x6CBB5C, 0xB
	.global sAreaGfxGap_6CBB67
sAreaGfxGap_6CBB67:
	.incbin "baserom.gba", 0x6CBB67, 0x1
	.global sAreaGfx_tiles_6CBB68
sAreaGfx_tiles_6CBB68:
	.incbin "graphics/maps/tiles_6CBB68.lz"   @ 0x6CBB68, 0x18A0
	.global sAreaGfx_tilemaps_6CD408
sAreaGfx_tilemaps_6CD408:
	.incbin "graphics/maps/tilemaps_6CD408.lz"   @ 0x6CD408, 0xF7
	.global sAreaGfxGap_6CD4FF
sAreaGfxGap_6CD4FF:
	.incbin "baserom.gba", 0x6CD4FF, 0x4F5
	.global sAreaGfx_palette_6CD9F4
sAreaGfx_palette_6CD9F4:
	.incbin "graphics/maps/palette_6CD9F4.pal"   @ 0x6CD9F4, 0x1A0
	.global sAreaGfx_animtiles_6CDB94
sAreaGfx_animtiles_6CDB94:
	.incbin "graphics/maps/animtiles_6CDB94.lz"   @ 0x6CDB94, 0xB
	.global sAreaGfxGap_6CDB9F
sAreaGfxGap_6CDB9F:
	.incbin "baserom.gba", 0x6CDB9F, 0x1
	.global sAreaGfx_tiles_6CDBA0
sAreaGfx_tiles_6CDBA0:
	.incbin "graphics/maps/tiles_6CDBA0.lz"   @ 0x6CDBA0, 0x10E5
	.global sAreaGfxGap_6CEC85
sAreaGfxGap_6CEC85:
	.incbin "baserom.gba", 0x6CEC85, 0x3
	.global sAreaGfx_tilemaps_6CEC88
sAreaGfx_tilemaps_6CEC88:
	.incbin "graphics/maps/tilemaps_6CEC88.lz"   @ 0x6CEC88, 0x11E
	.global sAreaGfxGap_6CEDA6
sAreaGfxGap_6CEDA6:
	.incbin "baserom.gba", 0x6CEDA6, 0x486
	.global sAreaGfx_palette_6CF22C
sAreaGfx_palette_6CF22C:
	.incbin "graphics/maps/palette_6CF22C.pal"   @ 0x6CF22C, 0x1A0
	.global sAreaGfx_animtiles_6CF3CC
sAreaGfx_animtiles_6CF3CC:
	.incbin "graphics/maps/animtiles_6CF3CC.lz"   @ 0x6CF3CC, 0xB
	.global sAreaGfxGap_6CF3D7
sAreaGfxGap_6CF3D7:
	.incbin "baserom.gba", 0x6CF3D7, 0x1
	.global sAreaGfx_tiles_6CF3D8
sAreaGfx_tiles_6CF3D8:
	.incbin "graphics/maps/tiles_6CF3D8.lz"   @ 0x6CF3D8, 0x24A1
	.global sAreaGfxGap_6D1879
sAreaGfxGap_6D1879:
	.incbin "baserom.gba", 0x6D1879, 0x3
	.global sAreaGfx_tilemaps_6D187C
sAreaGfx_tilemaps_6D187C:
	.incbin "graphics/maps/tilemaps_6D187C.lz"   @ 0x6D187C, 0x178
	.global sAreaGfxGap_6D19F4
sAreaGfxGap_6D19F4:
	.incbin "baserom.gba", 0x6D19F4, 0x7EC
	.global sAreaGfx_palette_6D21E0
sAreaGfx_palette_6D21E0:
	.incbin "graphics/maps/palette_6D21E0.pal"   @ 0x6D21E0, 0x1A0
	.global sAreaGfx_animtiles_6D2380
sAreaGfx_animtiles_6D2380:
	.incbin "graphics/maps/animtiles_6D2380.lz"   @ 0x6D2380, 0xB
	.global sAreaGfxGap_6D238B
sAreaGfxGap_6D238B:
	.incbin "baserom.gba", 0x6D238B, 0x1
	.global sAreaGfx_tiles_6D238C
sAreaGfx_tiles_6D238C:
	.incbin "graphics/maps/tiles_6D238C.lz"   @ 0x6D238C, 0x10EB
	.global sAreaGfxGap_6D3477
sAreaGfxGap_6D3477:
	.incbin "baserom.gba", 0x6D3477, 0x1
	.global sAreaGfx_tilemaps_6D3478
sAreaGfx_tilemaps_6D3478:
	.incbin "graphics/maps/tilemaps_6D3478.lz"   @ 0x6D3478, 0x11F
	.global sAreaGfxGap_6D3597
sAreaGfxGap_6D3597:
	.incbin "baserom.gba", 0x6D3597, 0x401
	.global sAreaGfx_palette_6D3998
sAreaGfx_palette_6D3998:
	.incbin "graphics/maps/palette_6D3998.pal"   @ 0x6D3998, 0x1A0
	.global sAreaGfx_animtiles_6D3B38
sAreaGfx_animtiles_6D3B38:
	.incbin "graphics/maps/animtiles_6D3B38.lz"   @ 0x6D3B38, 0xB
	.global sAreaGfxGap_6D3B43
sAreaGfxGap_6D3B43:
	.incbin "baserom.gba", 0x6D3B43, 0x1
	.global sAreaGfx_tiles_6D3B44
sAreaGfx_tiles_6D3B44:
	.incbin "graphics/maps/tiles_6D3B44.lz"   @ 0x6D3B44, 0x2EC9
	.global sAreaGfxGap_6D6A0D
sAreaGfxGap_6D6A0D:
	.incbin "baserom.gba", 0x6D6A0D, 0x3
	.global sAreaGfx_tilemaps_6D6A10
sAreaGfx_tilemaps_6D6A10:
	.incbin "graphics/maps/tilemaps_6D6A10.lz"   @ 0x6D6A10, 0x1B6
	.global sAreaGfxGap_6D6BC6
sAreaGfxGap_6D6BC6:
	.incbin "baserom.gba", 0x6D6BC6, 0x9B2
	.global sAreaGfx_palette_6D7578
sAreaGfx_palette_6D7578:
	.incbin "graphics/maps/palette_6D7578.pal"   @ 0x6D7578, 0x1A0
	.global sAreaGfx_animtiles_6D7718
sAreaGfx_animtiles_6D7718:
	.incbin "graphics/maps/animtiles_6D7718.lz"   @ 0x6D7718, 0x3FA
	.global sAreaGfxGap_6D7B12
sAreaGfxGap_6D7B12:
	.incbin "baserom.gba", 0x6D7B12, 0x2
	.global sAreaGfx_tiles_6D7B14
sAreaGfx_tiles_6D7B14:
	.incbin "graphics/maps/tiles_6D7B14.lz"   @ 0x6D7B14, 0x3852
	.global sAreaGfxGap_6DB366
sAreaGfxGap_6DB366:
	.incbin "baserom.gba", 0x6DB366, 0x2
	.global sAreaGfx_tilemaps_6DB368
sAreaGfx_tilemaps_6DB368:
	.incbin "graphics/maps/tilemaps_6DB368.lz"   @ 0x6DB368, 0x33B
	.global sAreaGfxGap_6DB6A3
sAreaGfxGap_6DB6A3:
	.incbin "baserom.gba", 0x6DB6A3, 0xD21
	.global sAreaGfx_palette_6DC3C4
sAreaGfx_palette_6DC3C4:
	.incbin "graphics/maps/palette_6DC3C4.pal"   @ 0x6DC3C4, 0x1A0
	.global sAreaGfx_animtiles_6DC564
sAreaGfx_animtiles_6DC564:
	.incbin "graphics/maps/animtiles_6DC564.lz"   @ 0x6DC564, 0xB
	.global sAreaGfxGap_6DC56F
sAreaGfxGap_6DC56F:
	.incbin "baserom.gba", 0x6DC56F, 0x1
	.global sAreaGfx_tiles_6DC570
sAreaGfx_tiles_6DC570:
	.incbin "graphics/maps/tiles_6DC570.lz"   @ 0x6DC570, 0x170E
	.global sAreaGfxGap_6DDC7E
sAreaGfxGap_6DDC7E:
	.incbin "baserom.gba", 0x6DDC7E, 0x2
	.global sAreaGfx_tilemaps_6DDC80
sAreaGfx_tilemaps_6DDC80:
	.incbin "graphics/maps/tilemaps_6DDC80.lz"   @ 0x6DDC80, 0x10A
	.global sAreaGfxGap_6DDD8A
sAreaGfxGap_6DDD8A:
	.incbin "baserom.gba", 0x6DDD8A, 0x59A
	.global sAreaGfx_palette_6DE324
sAreaGfx_palette_6DE324:
	.incbin "graphics/maps/palette_6DE324.pal"   @ 0x6DE324, 0x1A0
	.global sAreaGfx_animtiles_6DE4C4
sAreaGfx_animtiles_6DE4C4:
	.incbin "graphics/maps/animtiles_6DE4C4.lz"   @ 0x6DE4C4, 0xB
	.global sAreaGfxGap_6DE4CF
sAreaGfxGap_6DE4CF:
	.incbin "baserom.gba", 0x6DE4CF, 0x1
	.global sAreaGfx_tiles_6DE4D0
sAreaGfx_tiles_6DE4D0:
	.incbin "graphics/maps/tiles_6DE4D0.lz"   @ 0x6DE4D0, 0x35F7
	.global sAreaGfxGap_6E1AC7
sAreaGfxGap_6E1AC7:
	.incbin "baserom.gba", 0x6E1AC7, 0x1
	.global sAreaGfx_tilemaps_6E1AC8
sAreaGfx_tilemaps_6E1AC8:
	.incbin "graphics/maps/tilemaps_6E1AC8.lz"   @ 0x6E1AC8, 0x58E
	.global sAreaGfxGap_6E2056
sAreaGfxGap_6E2056:
	.incbin "baserom.gba", 0x6E2056, 0x1012
	.global sAreaGfx_palette_6E3068
sAreaGfx_palette_6E3068:
	.incbin "graphics/maps/palette_6E3068.pal"   @ 0x6E3068, 0x1A0
	.global sAreaGfx_animtiles_6E3208
sAreaGfx_animtiles_6E3208:
	.incbin "graphics/maps/animtiles_6E3208.lz"   @ 0x6E3208, 0xB
	.global sAreaGfxGap_6E3213
sAreaGfxGap_6E3213:
	.incbin "baserom.gba", 0x6E3213, 0x1
	.global sAreaGfx_tiles_6E3214
sAreaGfx_tiles_6E3214:
	.incbin "graphics/maps/tiles_6E3214.lz"   @ 0x6E3214, 0xB5F
	.global sAreaGfxGap_6E3D73
sAreaGfxGap_6E3D73:
	.incbin "baserom.gba", 0x6E3D73, 0x1
	.global sAreaGfx_tilemaps_6E3D74
sAreaGfx_tilemaps_6E3D74:
	.incbin "graphics/maps/tilemaps_6E3D74.lz"   @ 0x6E3D74, 0x102
	.global sAreaGfxGap_6E3E76
sAreaGfxGap_6E3E76:
	.incbin "baserom.gba", 0x6E3E76, 0x35A
	.global sAreaGfx_palette_6E41D0
sAreaGfx_palette_6E41D0:
	.incbin "graphics/maps/palette_6E41D0.pal"   @ 0x6E41D0, 0x1A0
	.global sAreaGfx_animtiles_6E4370
sAreaGfx_animtiles_6E4370:
	.incbin "graphics/maps/animtiles_6E4370.lz"   @ 0x6E4370, 0xB
	.global sAreaGfxGap_6E437B
sAreaGfxGap_6E437B:
	.incbin "baserom.gba", 0x6E437B, 0x1
	.global sAreaGfx_tiles_6E437C
sAreaGfx_tiles_6E437C:
	.incbin "graphics/maps/tiles_6E437C.lz"   @ 0x6E437C, 0xB52
	.global sAreaGfxGap_6E4ECE
sAreaGfxGap_6E4ECE:
	.incbin "baserom.gba", 0x6E4ECE, 0x2
	.global sAreaGfx_tilemaps_6E4ED0
sAreaGfx_tilemaps_6E4ED0:
	.incbin "graphics/maps/tilemaps_6E4ED0.lz"   @ 0x6E4ED0, 0xF8
	.global sAreaGfxGap_6E4FC8
sAreaGfxGap_6E4FC8:
	.incbin "baserom.gba", 0x6E4FC8, 0x358
	.global sAreaGfx_palette_6E5320
sAreaGfx_palette_6E5320:
	.incbin "graphics/maps/palette_6E5320.pal"   @ 0x6E5320, 0x1A0
	.global sAreaGfx_animtiles_6E54C0
sAreaGfx_animtiles_6E54C0:
	.incbin "graphics/maps/animtiles_6E54C0.lz"   @ 0x6E54C0, 0xB
	.global sAreaGfxGap_6E54CB
sAreaGfxGap_6E54CB:
	.incbin "baserom.gba", 0x6E54CB, 0x1
	.global sAreaGfx_tiles_6E54CC
sAreaGfx_tiles_6E54CC:
	.incbin "graphics/maps/tiles_6E54CC.lz"   @ 0x6E54CC, 0x12B7
	.global sAreaGfxGap_6E6783
sAreaGfxGap_6E6783:
	.incbin "baserom.gba", 0x6E6783, 0x1
	.global sAreaGfx_tilemaps_6E6784
sAreaGfx_tilemaps_6E6784:
	.incbin "graphics/maps/tilemaps_6E6784.lz"   @ 0x6E6784, 0x11A
	.global sAreaGfxGap_6E689E
sAreaGfxGap_6E689E:
	.incbin "baserom.gba", 0x6E689E, 0x3FE
	.global sAreaGfx_palette_6E6C9C
sAreaGfx_palette_6E6C9C:
	.incbin "graphics/maps/palette_6E6C9C.pal"   @ 0x6E6C9C, 0x1A0
	.global sAreaGfx_animtiles_6E6E3C
sAreaGfx_animtiles_6E6E3C:
	.incbin "graphics/maps/animtiles_6E6E3C.lz"   @ 0x6E6E3C, 0x24C
	.global sAreaGfx_tiles_6E7088
sAreaGfx_tiles_6E7088:
	.incbin "graphics/maps/tiles_6E7088.lz"   @ 0x6E7088, 0x2A91
	.global sAreaGfxGap_6E9B19
sAreaGfxGap_6E9B19:
	.incbin "baserom.gba", 0x6E9B19, 0x3
	.global sAreaGfx_tilemaps_6E9B1C
sAreaGfx_tilemaps_6E9B1C:
	.incbin "graphics/maps/tilemaps_6E9B1C.lz"   @ 0x6E9B1C, 0x2B8
	.global sAreaGfxGap_6E9DD4
sAreaGfxGap_6E9DD4:
	.incbin "baserom.gba", 0x6E9DD4, 0xA8C
	.global sAreaGfx_palette_6EA860
sAreaGfx_palette_6EA860:
	.incbin "graphics/maps/palette_6EA860.pal"   @ 0x6EA860, 0x1A0
	.global sAreaGfx_animtiles_6EAA00
sAreaGfx_animtiles_6EAA00:
	.incbin "graphics/maps/animtiles_6EAA00.lz"   @ 0x6EAA00, 0x2F0
	.global sAreaGfx_tiles_6EACF0
sAreaGfx_tiles_6EACF0:
	.incbin "graphics/maps/tiles_6EACF0.lz"   @ 0x6EACF0, 0x2182
	.global sAreaGfxGap_6ECE72
sAreaGfxGap_6ECE72:
	.incbin "baserom.gba", 0x6ECE72, 0x2
	.global sAreaGfx_tilemaps_6ECE74
sAreaGfx_tilemaps_6ECE74:
	.incbin "graphics/maps/tilemaps_6ECE74.lz"   @ 0x6ECE74, 0x1FE
	.global sAreaGfxGap_6ED072
sAreaGfxGap_6ED072:
	.incbin "baserom.gba", 0x6ED072, 0x7C6
	.global sAreaGfx_palette_6ED838
sAreaGfx_palette_6ED838:
	.incbin "graphics/maps/palette_6ED838.pal"   @ 0x6ED838, 0x1A0
	.global sAreaGfx_animtiles_6ED9D8
sAreaGfx_animtiles_6ED9D8:
	.incbin "graphics/maps/animtiles_6ED9D8.lz"   @ 0x6ED9D8, 0x399
	.global sAreaGfxGap_6EDD71
sAreaGfxGap_6EDD71:
	.incbin "baserom.gba", 0x6EDD71, 0x3
	.global sAreaGfx_tiles_6EDD74
sAreaGfx_tiles_6EDD74:
	.incbin "graphics/maps/tiles_6EDD74.lz"   @ 0x6EDD74, 0x3795
	.global sAreaGfxGap_6F1509
sAreaGfxGap_6F1509:
	.incbin "baserom.gba", 0x6F1509, 0x3
	.global sAreaGfx_tilemaps_6F150C
sAreaGfx_tilemaps_6F150C:
	.incbin "graphics/maps/tilemaps_6F150C.lz"   @ 0x6F150C, 0x2E0
	.global sAreaGfxGap_6F17EC
sAreaGfxGap_6F17EC:
	.incbin "baserom.gba", 0x6F17EC, 0xBFC
	.global sAreaGfx_palette_6F23E8
sAreaGfx_palette_6F23E8:
	.incbin "graphics/maps/palette_6F23E8.pal"   @ 0x6F23E8, 0x1A0
	.global sAreaGfx_animtiles_6F2588
sAreaGfx_animtiles_6F2588:
	.incbin "graphics/maps/animtiles_6F2588.lz"   @ 0x6F2588, 0x666
	.global sAreaGfxGap_6F2BEE
sAreaGfxGap_6F2BEE:
	.incbin "baserom.gba", 0x6F2BEE, 0x2
	.global sAreaGfx_tiles_6F2BF0
sAreaGfx_tiles_6F2BF0:
	.incbin "graphics/maps/tiles_6F2BF0.lz"   @ 0x6F2BF0, 0x2DDE
	.global sAreaGfxGap_6F59CE
sAreaGfxGap_6F59CE:
	.incbin "baserom.gba", 0x6F59CE, 0x2
	.global sAreaGfx_tilemaps_6F59D0
sAreaGfx_tilemaps_6F59D0:
	.incbin "graphics/maps/tilemaps_6F59D0.lz"   @ 0x6F59D0, 0x2B0
	.global sAreaGfxGap_6F5C80
sAreaGfxGap_6F5C80:
	.incbin "baserom.gba", 0x6F5C80, 0xD64
	.global sAreaGfx_palette_6F69E4
sAreaGfx_palette_6F69E4:
	.incbin "graphics/maps/palette_6F69E4.pal"   @ 0x6F69E4, 0x1A0
	.global sAreaGfx_animtiles_6F6B84
sAreaGfx_animtiles_6F6B84:
	.incbin "graphics/maps/animtiles_6F6B84.lz"   @ 0x6F6B84, 0x19D
	.global sAreaGfxGap_6F6D21
sAreaGfxGap_6F6D21:
	.incbin "baserom.gba", 0x6F6D21, 0x3
	.global sAreaGfx_tiles_6F6D24
sAreaGfx_tiles_6F6D24:
	.incbin "graphics/maps/tiles_6F6D24.lz"   @ 0x6F6D24, 0x2059
	.global sAreaGfxGap_6F8D7D
sAreaGfxGap_6F8D7D:
	.incbin "baserom.gba", 0x6F8D7D, 0x3
	.global sAreaGfx_tilemaps_6F8D80
sAreaGfx_tilemaps_6F8D80:
	.incbin "graphics/maps/tilemaps_6F8D80.lz"   @ 0x6F8D80, 0x1C1
	.global sAreaGfxGap_6F8F41
sAreaGfxGap_6F8F41:
	.incbin "baserom.gba", 0x6F8F41, 0x7EF
	.global sAreaGfx_palette_6F9730
sAreaGfx_palette_6F9730:
	.incbin "graphics/maps/palette_6F9730.pal"   @ 0x6F9730, 0x1A0
	.global sAreaGfx_animtiles_6F98D0
sAreaGfx_animtiles_6F98D0:
	.incbin "graphics/maps/animtiles_6F98D0.lz"   @ 0x6F98D0, 0xB
	.global sAreaGfxGap_6F98DB
sAreaGfxGap_6F98DB:
	.incbin "baserom.gba", 0x6F98DB, 0x1
	.global sAreaGfx_tiles_6F98DC
sAreaGfx_tiles_6F98DC:
	.incbin "graphics/maps/tiles_6F98DC.lz"   @ 0x6F98DC, 0x193A
	.global sAreaGfxGap_6FB216
sAreaGfxGap_6FB216:
	.incbin "baserom.gba", 0x6FB216, 0x2
	.global sAreaGfx_tilemaps_6FB218
sAreaGfx_tilemaps_6FB218:
	.incbin "graphics/maps/tilemaps_6FB218.lz"   @ 0x6FB218, 0x188
	.global sAreaGfxGap_6FB3A0
sAreaGfxGap_6FB3A0:
	.incbin "baserom.gba", 0x6FB3A0, 0x658
	.global sAreaGfx_palette_6FB9F8
sAreaGfx_palette_6FB9F8:
	.incbin "graphics/maps/palette_6FB9F8.pal"   @ 0x6FB9F8, 0x1A0
	.global sAreaGfx_animtiles_6FBB98
sAreaGfx_animtiles_6FBB98:
	.incbin "graphics/maps/animtiles_6FBB98.lz"   @ 0x6FBB98, 0xB
	.global sAreaGfxGap_6FBBA3
sAreaGfxGap_6FBBA3:
	.incbin "baserom.gba", 0x6FBBA3, 0x1
	.global sAreaGfx_tiles_6FBBA4
sAreaGfx_tiles_6FBBA4:
	.incbin "graphics/maps/tiles_6FBBA4.lz"   @ 0x6FBBA4, 0xCF3
	.global sAreaGfxGap_6FC897
sAreaGfxGap_6FC897:
	.incbin "baserom.gba", 0x6FC897, 0x1
	.global sAreaGfx_tilemaps_6FC898
sAreaGfx_tilemaps_6FC898:
	.incbin "graphics/maps/tilemaps_6FC898.lz"   @ 0x6FC898, 0xF3
	.global sAreaGfxGap_6FC98B
sAreaGfxGap_6FC98B:
	.incbin "baserom.gba", 0x6FC98B, 0x38D
	.global sAreaGfx_palette_6FCD18
sAreaGfx_palette_6FCD18:
	.incbin "graphics/maps/palette_6FCD18.pal"   @ 0x6FCD18, 0x1A0
	.global sAreaGfx_animtiles_6FCEB8
sAreaGfx_animtiles_6FCEB8:
	.incbin "graphics/maps/animtiles_6FCEB8.lz"   @ 0x6FCEB8, 0xB
	.global sAreaGfxGap_6FCEC3
sAreaGfxGap_6FCEC3:
	.incbin "baserom.gba", 0x6FCEC3, 0x1
	.global sAreaGfx_tiles_6FCEC4
sAreaGfx_tiles_6FCEC4:
	.incbin "graphics/maps/tiles_6FCEC4.lz"   @ 0x6FCEC4, 0x2EE8
	.global sAreaGfx_tilemaps_6FFDAC
sAreaGfx_tilemaps_6FFDAC:
	.incbin "graphics/maps/tilemaps_6FFDAC.lz"   @ 0x6FFDAC, 0x1B6
	.global sAreaGfxGap_6FFF62
sAreaGfxGap_6FFF62:
	.incbin "baserom.gba", 0x6FFF62, 0x97E
	.global sAreaGfx_palette_7008E0
sAreaGfx_palette_7008E0:
	.incbin "graphics/maps/palette_7008E0.pal"   @ 0x7008E0, 0x1A0
	.global sAreaGfx_animtiles_700A80
sAreaGfx_animtiles_700A80:
	.incbin "graphics/maps/animtiles_700A80.lz"   @ 0x700A80, 0xB
	.global sAreaGfxGap_700A8B
sAreaGfxGap_700A8B:
	.incbin "baserom.gba", 0x700A8B, 0x1
	.global sAreaGfx_tiles_700A8C
sAreaGfx_tiles_700A8C:
	.incbin "graphics/maps/tiles_700A8C.lz"   @ 0x700A8C, 0x384D
	.global sAreaGfxGap_7042D9
sAreaGfxGap_7042D9:
	.incbin "baserom.gba", 0x7042D9, 0x3
	.global sAreaGfx_tilemaps_7042DC
sAreaGfx_tilemaps_7042DC:
	.incbin "graphics/maps/tilemaps_7042DC.lz"   @ 0x7042DC, 0x28C
	.global sAreaGfxGap_704568
sAreaGfxGap_704568:
	.incbin "baserom.gba", 0x704568, 0xDD0
	.global sAreaGfx_palette_705338
sAreaGfx_palette_705338:
	.incbin "graphics/maps/palette_705338.pal"   @ 0x705338, 0x1A0
	.global sAreaGfx_animtiles_7054D8
sAreaGfx_animtiles_7054D8:
	.incbin "graphics/maps/animtiles_7054D8.lz"   @ 0x7054D8, 0xB
	.global sAreaGfxGap_7054E3
sAreaGfxGap_7054E3:
	.incbin "baserom.gba", 0x7054E3, 0x1
	.global sAreaGfx_tiles_7054E4
sAreaGfx_tiles_7054E4:
	.incbin "graphics/maps/tiles_7054E4.lz"   @ 0x7054E4, 0x121F
	.global sAreaGfxGap_706703
sAreaGfxGap_706703:
	.incbin "baserom.gba", 0x706703, 0x1
	.global sAreaGfx_tilemaps_706704
sAreaGfx_tilemaps_706704:
	.incbin "graphics/maps/tilemaps_706704.lz"   @ 0x706704, 0x129
	.global sAreaGfxGap_70682D
sAreaGfxGap_70682D:
	.incbin "baserom.gba", 0x70682D, 0x407
	.global sAreaGfx_palette_706C34
sAreaGfx_palette_706C34:
	.incbin "graphics/maps/palette_706C34.pal"   @ 0x706C34, 0x1A0
	.global sAreaGfx_animtiles_706DD4
sAreaGfx_animtiles_706DD4:
	.incbin "graphics/maps/animtiles_706DD4.lz"   @ 0x706DD4, 0x160
	.global sAreaGfx_tiles_706F34
sAreaGfx_tiles_706F34:
	.incbin "graphics/maps/tiles_706F34.lz"   @ 0x706F34, 0x327E
	.global sAreaGfxGap_70A1B2
sAreaGfxGap_70A1B2:
	.incbin "baserom.gba", 0x70A1B2, 0x2
	.global sAreaGfx_tilemaps_70A1B4
sAreaGfx_tilemaps_70A1B4:
	.incbin "graphics/maps/tilemaps_70A1B4.lz"   @ 0x70A1B4, 0x3BF
	.global sAreaGfxGap_70A573
sAreaGfxGap_70A573:
	.incbin "baserom.gba", 0x70A573, 0x1275
	.global sAreaGfx_palette_70B7E8
sAreaGfx_palette_70B7E8:
	.incbin "graphics/maps/palette_70B7E8.pal"   @ 0x70B7E8, 0x1A0
	.global sAreaGfx_animtiles_70B988
sAreaGfx_animtiles_70B988:
	.incbin "graphics/maps/animtiles_70B988.lz"   @ 0x70B988, 0x160
	.global sAreaGfx_tiles_70BAE8
sAreaGfx_tiles_70BAE8:
	.incbin "graphics/maps/tiles_70BAE8.lz"   @ 0x70BAE8, 0x23BB
	.global sAreaGfxGap_70DEA3
sAreaGfxGap_70DEA3:
	.incbin "baserom.gba", 0x70DEA3, 0x1
	.global sAreaGfx_tilemaps_70DEA4
sAreaGfx_tilemaps_70DEA4:
	.incbin "graphics/maps/tilemaps_70DEA4.lz"   @ 0x70DEA4, 0x12A
	.global sAreaGfxGap_70DFCE
sAreaGfxGap_70DFCE:
	.incbin "baserom.gba", 0x70DFCE, 0x68E
	.global sAreaGfx_palette_70E65C
sAreaGfx_palette_70E65C:
	.incbin "graphics/maps/palette_70E65C.pal"   @ 0x70E65C, 0x1A0
	.global sAreaGfx_animtiles_70E7FC
sAreaGfx_animtiles_70E7FC:
	.incbin "graphics/maps/animtiles_70E7FC.lz"   @ 0x70E7FC, 0x305
	.global sAreaGfxGap_70EB01
sAreaGfxGap_70EB01:
	.incbin "baserom.gba", 0x70EB01, 0x3
	.global sAreaGfx_tiles_70EB04
sAreaGfx_tiles_70EB04:
	.incbin "graphics/maps/tiles_70EB04.lz"   @ 0x70EB04, 0x2F7E
	.global sAreaGfxGap_711A82
sAreaGfxGap_711A82:
	.incbin "baserom.gba", 0x711A82, 0x2
	.global sAreaGfx_tilemaps_711A84
sAreaGfx_tilemaps_711A84:
	.incbin "graphics/maps/tilemaps_711A84.lz"   @ 0x711A84, 0x2E5
	.global sAreaGfxGap_711D69
sAreaGfxGap_711D69:
	.incbin "baserom.gba", 0x711D69, 0xFD7
	.global sAreaGfx_palette_712D40
sAreaGfx_palette_712D40:
	.incbin "graphics/maps/palette_712D40.pal"   @ 0x712D40, 0x1A0
	.global sAreaGfx_animtiles_712EE0
sAreaGfx_animtiles_712EE0:
	.incbin "graphics/maps/animtiles_712EE0.lz"   @ 0x712EE0, 0x57C
	.global sAreaGfx_tiles_71345C
sAreaGfx_tiles_71345C:
	.incbin "graphics/maps/tiles_71345C.lz"   @ 0x71345C, 0x2826
	.global sAreaGfxGap_715C82
sAreaGfxGap_715C82:
	.incbin "baserom.gba", 0x715C82, 0x2
	.global sAreaGfx_tilemaps_715C84
sAreaGfx_tilemaps_715C84:
	.incbin "graphics/maps/tilemaps_715C84.lz"   @ 0x715C84, 0x1D2
	.global sAreaGfxGap_715E56
sAreaGfxGap_715E56:
	.incbin "baserom.gba", 0x715E56, 0x7B6
	.global sAreaGfx_palette_71660C
sAreaGfx_palette_71660C:
	.incbin "graphics/maps/palette_71660C.pal"   @ 0x71660C, 0x1A0
	.global sAreaGfx_animtiles_7167AC
sAreaGfx_animtiles_7167AC:
	.incbin "graphics/maps/animtiles_7167AC.lz"   @ 0x7167AC, 0x5CD
	.global sAreaGfxGap_716D79
sAreaGfxGap_716D79:
	.incbin "baserom.gba", 0x716D79, 0x3
	.global sAreaGfx_tiles_716D7C
sAreaGfx_tiles_716D7C:
	.incbin "graphics/maps/tiles_716D7C.lz"   @ 0x716D7C, 0x2AEF
	.global sAreaGfxGap_71986B
sAreaGfxGap_71986B:
	.incbin "baserom.gba", 0x71986B, 0x1
	.global sAreaGfx_tilemaps_71986C
sAreaGfx_tilemaps_71986C:
	.incbin "graphics/maps/tilemaps_71986C.lz"   @ 0x71986C, 0x1DC
	.global sAreaGfxGap_719A48
sAreaGfxGap_719A48:
	.incbin "baserom.gba", 0x719A48, 0x88C
	.global sAreaGfx_palette_71A2D4
sAreaGfx_palette_71A2D4:
	.incbin "graphics/maps/palette_71A2D4.pal"   @ 0x71A2D4, 0x1A0
	.global sAreaGfx_animtiles_71A474
sAreaGfx_animtiles_71A474:
	.incbin "graphics/maps/animtiles_71A474.lz"   @ 0x71A474, 0x2E7
	.global sAreaGfxGap_71A75B
sAreaGfxGap_71A75B:
	.incbin "baserom.gba", 0x71A75B, 0x1
	.global sAreaGfx_tiles_71A75C
sAreaGfx_tiles_71A75C:
	.incbin "graphics/maps/tiles_71A75C.lz"   @ 0x71A75C, 0x2489
	.global sAreaGfxGap_71CBE5
sAreaGfxGap_71CBE5:
	.incbin "baserom.gba", 0x71CBE5, 0x3
	.global sAreaGfx_tilemaps_71CBE8
sAreaGfx_tilemaps_71CBE8:
	.incbin "graphics/maps/tilemaps_71CBE8.lz"   @ 0x71CBE8, 0x1BA
	.global sAreaGfxGap_71CDA2
sAreaGfxGap_71CDA2:
	.incbin "baserom.gba", 0x71CDA2, 0x6A6
	.global sAreaGfx_palette_71D448
sAreaGfx_palette_71D448:
	.incbin "graphics/maps/palette_71D448.pal"   @ 0x71D448, 0x1A0
	.global sAreaGfx_animtiles_71D5E8
sAreaGfx_animtiles_71D5E8:
	.incbin "graphics/maps/animtiles_71D5E8.lz"   @ 0x71D5E8, 0x421
	.global sAreaGfxGap_71DA09
sAreaGfxGap_71DA09:
	.incbin "baserom.gba", 0x71DA09, 0x3
	.global sAreaGfx_tiles_71DA0C
sAreaGfx_tiles_71DA0C:
	.incbin "graphics/maps/tiles_71DA0C.lz"   @ 0x71DA0C, 0x160E
	.global sAreaGfxGap_71F01A
sAreaGfxGap_71F01A:
	.incbin "baserom.gba", 0x71F01A, 0x2
	.global sAreaGfx_tilemaps_71F01C
sAreaGfx_tilemaps_71F01C:
	.incbin "graphics/maps/tilemaps_71F01C.lz"   @ 0x71F01C, 0x14E
	.global sAreaGfxGap_71F16A
sAreaGfxGap_71F16A:
	.incbin "baserom.gba", 0x71F16A, 0x47A
	.global sAreaGfx_palette_71F5E4
sAreaGfx_palette_71F5E4:
	.incbin "graphics/maps/palette_71F5E4.pal"   @ 0x71F5E4, 0x1A0
	.global sAreaGfx_animtiles_71F784
sAreaGfx_animtiles_71F784:
	.incbin "graphics/maps/animtiles_71F784.lz"   @ 0x71F784, 0x7BC
	.global sAreaGfx_tiles_71FF40
sAreaGfx_tiles_71FF40:
	.incbin "graphics/maps/tiles_71FF40.lz"   @ 0x71FF40, 0xF88
	.global sAreaGfx_tilemaps_720EC8
sAreaGfx_tilemaps_720EC8:
	.incbin "graphics/maps/tilemaps_720EC8.lz"   @ 0x720EC8, 0x10C
	.global sAreaGfxGap_720FD4
sAreaGfxGap_720FD4:
	.incbin "baserom.gba", 0x720FD4, 0x3C4
	.global sAreaGfx_palette_721398
sAreaGfx_palette_721398:
	.incbin "graphics/maps/palette_721398.pal"   @ 0x721398, 0x1A0
	.global sAreaGfx_animtiles_721538
sAreaGfx_animtiles_721538:
	.incbin "graphics/maps/animtiles_721538.lz"   @ 0x721538, 0xB
	.global sAreaGfxGap_721543
sAreaGfxGap_721543:
	.incbin "baserom.gba", 0x721543, 0x1
	.global sAreaGfx_tiles_721544
sAreaGfx_tiles_721544:
	.incbin "graphics/maps/tiles_721544.lz"   @ 0x721544, 0x16C3
	.global sAreaGfxGap_722C07
sAreaGfxGap_722C07:
	.incbin "baserom.gba", 0x722C07, 0x1
	.global sAreaGfx_tilemaps_722C08
sAreaGfx_tilemaps_722C08:
	.incbin "graphics/maps/tilemaps_722C08.lz"   @ 0x722C08, 0x168
	.global sAreaGfxGap_722D70
sAreaGfxGap_722D70:
	.incbin "baserom.gba", 0x722D70, 0x488
	.global sAreaGfx_palette_7231F8
sAreaGfx_palette_7231F8:
	.incbin "graphics/maps/palette_7231F8.pal"   @ 0x7231F8, 0x1A0
	.global sAreaGfx_animtiles_723398
sAreaGfx_animtiles_723398:
	.incbin "graphics/maps/animtiles_723398.lz"   @ 0x723398, 0xB
	.global sAreaGfxGap_7233A3
sAreaGfxGap_7233A3:
	.incbin "baserom.gba", 0x7233A3, 0x1
	.global sAreaGfx_tiles_7233A4
sAreaGfx_tiles_7233A4:
	.incbin "graphics/maps/tiles_7233A4.lz"   @ 0x7233A4, 0x166B
	.global sAreaGfxGap_724A0F
sAreaGfxGap_724A0F:
	.incbin "baserom.gba", 0x724A0F, 0x1
	.global sAreaGfx_tilemaps_724A10
sAreaGfx_tilemaps_724A10:
	.incbin "graphics/maps/tilemaps_724A10.lz"   @ 0x724A10, 0x13D
	.global sAreaGfxGap_724B4D
sAreaGfxGap_724B4D:
	.incbin "baserom.gba", 0x724B4D, 0x49F
	.global sAreaGfx_palette_724FEC
sAreaGfx_palette_724FEC:
	.incbin "graphics/maps/palette_724FEC.pal"   @ 0x724FEC, 0x1A0
	.global sAreaGfx_animtiles_72518C
sAreaGfx_animtiles_72518C:
	.incbin "graphics/maps/animtiles_72518C.lz"   @ 0x72518C, 0x330
	.global sAreaGfx_tiles_7254BC
sAreaGfx_tiles_7254BC:
	.incbin "graphics/maps/tiles_7254BC.lz"   @ 0x7254BC, 0x2685
	.global sAreaGfxGap_727B41
sAreaGfxGap_727B41:
	.incbin "baserom.gba", 0x727B41, 0x3
	.global sAreaGfx_tilemaps_727B44
sAreaGfx_tilemaps_727B44:
	.incbin "graphics/maps/tilemaps_727B44.lz"   @ 0x727B44, 0x201
	.global sAreaGfxGap_727D45
sAreaGfxGap_727D45:
	.incbin "baserom.gba", 0x727D45, 0x9E7
	.global sAreaGfx_palette_72872C
sAreaGfx_palette_72872C:
	.incbin "graphics/maps/palette_72872C.pal"   @ 0x72872C, 0x1A0
	.global sAreaGfx_animtiles_7288CC
sAreaGfx_animtiles_7288CC:
	.incbin "graphics/maps/animtiles_7288CC.lz"   @ 0x7288CC, 0xC78
	.global sAreaGfx_tiles_729544
sAreaGfx_tiles_729544:
	.incbin "graphics/maps/tiles_729544.lz"   @ 0x729544, 0x1F0E
	.global sAreaGfxGap_72B452
sAreaGfxGap_72B452:
	.incbin "baserom.gba", 0x72B452, 0x2
	.global sAreaGfx_tilemaps_72B454
sAreaGfx_tilemaps_72B454:
	.incbin "graphics/maps/tilemaps_72B454.lz"   @ 0x72B454, 0x424
	.global sAreaGfxGap_72B878
sAreaGfxGap_72B878:
	.incbin "baserom.gba", 0x72B878, 0xE0C
	.global sAreaGfx_palette_72C684
sAreaGfx_palette_72C684:
	.incbin "graphics/maps/palette_72C684.pal"   @ 0x72C684, 0x1A0
	.global sAreaGfx_animtiles_72C824
sAreaGfx_animtiles_72C824:
	.incbin "graphics/maps/animtiles_72C824.lz"   @ 0x72C824, 0x959
	.global sAreaGfxGap_72D17D
sAreaGfxGap_72D17D:
	.incbin "baserom.gba", 0x72D17D, 0x3
	.global sAreaGfx_tiles_72D180
sAreaGfx_tiles_72D180:
	.incbin "graphics/maps/tiles_72D180.lz"   @ 0x72D180, 0xB78
	.global sAreaGfx_tilemaps_72DCF8
sAreaGfx_tilemaps_72DCF8:
	.incbin "graphics/maps/tilemaps_72DCF8.lz"   @ 0x72DCF8, 0x187
	.global sAreaGfxGap_72DE7F
sAreaGfxGap_72DE7F:
	.incbin "baserom.gba", 0x72DE7F, 0x28D
	.global sAreaGfx_palette_72E10C
sAreaGfx_palette_72E10C:
	.incbin "graphics/maps/palette_72E10C.pal"   @ 0x72E10C, 0x1A0
	.global sAreaGfx_animtiles_72E2AC
sAreaGfx_animtiles_72E2AC:
	.incbin "graphics/maps/animtiles_72E2AC.lz"   @ 0x72E2AC, 0x85B
	.global sAreaGfxGap_72EB07
sAreaGfxGap_72EB07:
	.incbin "baserom.gba", 0x72EB07, 0x1
	.global sAreaGfx_tiles_72EB08
sAreaGfx_tiles_72EB08:
	.incbin "graphics/maps/tiles_72EB08.lz"   @ 0x72EB08, 0x12CE
	.global sAreaGfxGap_72FDD6
sAreaGfxGap_72FDD6:
	.incbin "baserom.gba", 0x72FDD6, 0x2
	.global sAreaGfx_tilemaps_72FDD8
sAreaGfx_tilemaps_72FDD8:
	.incbin "graphics/maps/tilemaps_72FDD8.lz"   @ 0x72FDD8, 0x1A4
	.global sAreaGfxGap_72FF7C
sAreaGfxGap_72FF7C:
	.incbin "baserom.gba", 0x72FF7C, 0x344
	.global sAreaGfx_palette_7302C0
sAreaGfx_palette_7302C0:
	.incbin "graphics/maps/palette_7302C0.pal"   @ 0x7302C0, 0x1A0
	.global sAreaGfx_animtiles_730460
sAreaGfx_animtiles_730460:
	.incbin "graphics/maps/animtiles_730460.lz"   @ 0x730460, 0xB
	.global sAreaGfxGap_73046B
sAreaGfxGap_73046B:
	.incbin "baserom.gba", 0x73046B, 0x1
	.global sAreaGfx_tiles_73046C
sAreaGfx_tiles_73046C:
	.incbin "graphics/maps/tiles_73046C.lz"   @ 0x73046C, 0x279A
	.global sAreaGfxGap_732C06
sAreaGfxGap_732C06:
	.incbin "baserom.gba", 0x732C06, 0x2
	.global sAreaGfx_tilemaps_732C08
sAreaGfx_tilemaps_732C08:
	.incbin "graphics/maps/tilemaps_732C08.lz"   @ 0x732C08, 0x2FF
	.global sAreaGfxGap_732F07
sAreaGfxGap_732F07:
	.incbin "baserom.gba", 0x732F07, 0xC01
	.global sAreaGfx_palette_733B08
sAreaGfx_palette_733B08:
	.incbin "graphics/maps/palette_733B08.pal"   @ 0x733B08, 0x1A0
	.global sAreaGfx_animtiles_733CA8
sAreaGfx_animtiles_733CA8:
	.incbin "graphics/maps/animtiles_733CA8.lz"   @ 0x733CA8, 0xB
	.global sAreaGfxGap_733CB3
sAreaGfxGap_733CB3:
	.incbin "baserom.gba", 0x733CB3, 0x1
	.global sAreaGfx_tiles_733CB4
sAreaGfx_tiles_733CB4:
	.incbin "graphics/maps/tiles_733CB4.lz"   @ 0x733CB4, 0x12FA
	.global sAreaGfxGap_734FAE
sAreaGfxGap_734FAE:
	.incbin "baserom.gba", 0x734FAE, 0x2
	.global sAreaGfx_tilemaps_734FB0
sAreaGfx_tilemaps_734FB0:
	.incbin "graphics/maps/tilemaps_734FB0.lz"   @ 0x734FB0, 0x252
	.global sAreaGfxGap_735202
sAreaGfxGap_735202:
	.incbin "baserom.gba", 0x735202, 0x65E
	.global sAreaGfx_palette_735860
sAreaGfx_palette_735860:
	.incbin "graphics/maps/palette_735860.pal"   @ 0x735860, 0x1A0
	.global sAreaGfx_animtiles_735A00
sAreaGfx_animtiles_735A00:
	.incbin "graphics/maps/animtiles_735A00.lz"   @ 0x735A00, 0x4F3
	.global sAreaGfxGap_735EF3
sAreaGfxGap_735EF3:
	.incbin "baserom.gba", 0x735EF3, 0x1
	.global sAreaGfx_tiles_735EF4
sAreaGfx_tiles_735EF4:
	.incbin "graphics/maps/tiles_735EF4.lz"   @ 0x735EF4, 0x1556
	.global sAreaGfxGap_73744A
sAreaGfxGap_73744A:
	.incbin "baserom.gba", 0x73744A, 0x2
	.global sAreaGfx_tilemaps_73744C
sAreaGfx_tilemaps_73744C:
	.incbin "graphics/maps/tilemaps_73744C.lz"   @ 0x73744C, 0x187
	.global sAreaGfxGap_7375D3
sAreaGfxGap_7375D3:
	.incbin "baserom.gba", 0x7375D3, 0x695
	.global sAreaGfx_palette_737C68
sAreaGfx_palette_737C68:
	.incbin "graphics/maps/palette_737C68.pal"   @ 0x737C68, 0x1A0
	.global sAreaGfx_animtiles_737E08
sAreaGfx_animtiles_737E08:
	.incbin "graphics/maps/animtiles_737E08.lz"   @ 0x737E08, 0x4F3
	.global sAreaGfxGap_7382FB
sAreaGfxGap_7382FB:
	.incbin "baserom.gba", 0x7382FB, 0x1
	.global sAreaGfx_tiles_7382FC
sAreaGfx_tiles_7382FC:
	.incbin "graphics/maps/tiles_7382FC.lz"   @ 0x7382FC, 0x12EF
	.global sAreaGfxGap_7395EB
sAreaGfxGap_7395EB:
	.incbin "baserom.gba", 0x7395EB, 0x1
	.global sAreaGfx_tilemaps_7395EC
sAreaGfx_tilemaps_7395EC:
	.incbin "graphics/maps/tilemaps_7395EC.lz"   @ 0x7395EC, 0x1B8
	.global sAreaGfxGap_7397A4
sAreaGfxGap_7397A4:
	.incbin "baserom.gba", 0x7397A4, 0x648
	.global sAreaGfx_palette_739DEC
sAreaGfx_palette_739DEC:
	.incbin "graphics/maps/palette_739DEC.pal"   @ 0x739DEC, 0x1A0
	.global sAreaGfx_animtiles_739F8C
sAreaGfx_animtiles_739F8C:
	.incbin "graphics/maps/animtiles_739F8C.lz"   @ 0x739F8C, 0x4F3
	.global sAreaGfxGap_73A47F
sAreaGfxGap_73A47F:
	.incbin "baserom.gba", 0x73A47F, 0x1
	.global sAreaGfx_tiles_73A480
sAreaGfx_tiles_73A480:
	.incbin "graphics/maps/tiles_73A480.lz"   @ 0x73A480, 0x17FB
	.global sAreaGfxGap_73BC7B
sAreaGfxGap_73BC7B:
	.incbin "baserom.gba", 0x73BC7B, 0x1
	.global sAreaGfx_tilemaps_73BC7C
sAreaGfx_tilemaps_73BC7C:
	.incbin "graphics/maps/tilemaps_73BC7C.lz"   @ 0x73BC7C, 0x286
	.global sAreaGfxGap_73BF02
sAreaGfxGap_73BF02:
	.incbin "baserom.gba", 0x73BF02, 0x9B6
	.global sAreaGfx_palette_73C8B8
sAreaGfx_palette_73C8B8:
	.incbin "graphics/maps/palette_73C8B8.pal"   @ 0x73C8B8, 0x1A0
	.global sAreaGfx_animtiles_73CA58
sAreaGfx_animtiles_73CA58:
	.incbin "graphics/maps/animtiles_73CA58.lz"   @ 0x73CA58, 0x4F3
	.global sAreaGfxGap_73CF4B
sAreaGfxGap_73CF4B:
	.incbin "baserom.gba", 0x73CF4B, 0x1
	.global sAreaGfx_tiles_73CF4C
sAreaGfx_tiles_73CF4C:
	.incbin "graphics/maps/tiles_73CF4C.lz"   @ 0x73CF4C, 0x1A08
	.global sAreaGfx_tilemaps_73E954
sAreaGfx_tilemaps_73E954:
	.incbin "graphics/maps/tilemaps_73E954.lz"   @ 0x73E954, 0x1D9
	.global sAreaGfxGap_73EB2D
sAreaGfxGap_73EB2D:
	.incbin "baserom.gba", 0x73EB2D, 0x743
	.global sAreaGfx_palette_73F270
sAreaGfx_palette_73F270:
	.incbin "graphics/maps/palette_73F270.pal"   @ 0x73F270, 0x1A0
	.global sAreaGfx_animtiles_73F410
sAreaGfx_animtiles_73F410:
	.incbin "graphics/maps/animtiles_73F410.lz"   @ 0x73F410, 0x1A6
	.global sAreaGfxGap_73F5B6
sAreaGfxGap_73F5B6:
	.incbin "baserom.gba", 0x73F5B6, 0x2
	.global sAreaGfx_tiles_73F5B8
sAreaGfx_tiles_73F5B8:
	.incbin "graphics/maps/tiles_73F5B8.lz"   @ 0x73F5B8, 0x1F83
	.global sAreaGfxGap_74153B
sAreaGfxGap_74153B:
	.incbin "baserom.gba", 0x74153B, 0x1
	.global sAreaGfx_tilemaps_74153C
sAreaGfx_tilemaps_74153C:
	.incbin "graphics/maps/tilemaps_74153C.lz"   @ 0x74153C, 0x17E
	.global sAreaGfxGap_7416BA
sAreaGfxGap_7416BA:
	.incbin "baserom.gba", 0x7416BA, 0x8A2
	.global sAreaGfx_palette_741F5C
sAreaGfx_palette_741F5C:
	.incbin "graphics/maps/palette_741F5C.pal"   @ 0x741F5C, 0x1A0
	.global sAreaGfx_animtiles_7420FC
sAreaGfx_animtiles_7420FC:
	.incbin "graphics/maps/animtiles_7420FC.lz"   @ 0x7420FC, 0x275
	.global sAreaGfxGap_742371
sAreaGfxGap_742371:
	.incbin "baserom.gba", 0x742371, 0x3
	.global sAreaGfx_tiles_742374
sAreaGfx_tiles_742374:
	.incbin "graphics/maps/tiles_742374.lz"   @ 0x742374, 0x11C8
	.global sAreaGfx_tilemaps_74353C
sAreaGfx_tilemaps_74353C:
	.incbin "graphics/maps/tilemaps_74353C.lz"   @ 0x74353C, 0x160
	.global sAreaGfxGap_74369C
sAreaGfxGap_74369C:
	.incbin "baserom.gba", 0x74369C, 0x4B8
	.global sAreaGfx_palette_743B54
sAreaGfx_palette_743B54:
	.incbin "graphics/maps/palette_743B54.pal"   @ 0x743B54, 0x1A0
	.global sAreaGfx_animtiles_743CF4
sAreaGfx_animtiles_743CF4:
	.incbin "graphics/maps/animtiles_743CF4.lz"   @ 0x743CF4, 0xB
	.global sAreaGfxGap_743CFF
sAreaGfxGap_743CFF:
	.incbin "baserom.gba", 0x743CFF, 0x1
	.global sAreaGfx_tiles_743D00
sAreaGfx_tiles_743D00:
	.incbin "graphics/maps/tiles_743D00.lz"   @ 0x743D00, 0x320D
	.global sAreaGfxGap_746F0D
sAreaGfxGap_746F0D:
	.incbin "baserom.gba", 0x746F0D, 0x3
	.global sAreaGfx_tilemaps_746F10
sAreaGfx_tilemaps_746F10:
	.incbin "graphics/maps/tilemaps_746F10.lz"   @ 0x746F10, 0x6EE
	.global sAreaGfxGap_7475FE
sAreaGfxGap_7475FE:
	.incbin "baserom.gba", 0x7475FE, 0x11A6
	.global sAreaGfx_palette_7487A4
sAreaGfx_palette_7487A4:
	.incbin "graphics/maps/palette_7487A4.pal"   @ 0x7487A4, 0x1A0
	.global sAreaGfx_animtiles_748944
sAreaGfx_animtiles_748944:
	.incbin "graphics/maps/animtiles_748944.lz"   @ 0x748944, 0xD2
	.global sAreaGfxGap_748A16
sAreaGfxGap_748A16:
	.incbin "baserom.gba", 0x748A16, 0x2
	.global sAreaGfx_tiles_748A18
sAreaGfx_tiles_748A18:
	.incbin "graphics/maps/tiles_748A18.lz"   @ 0x748A18, 0xC5C
	.global sAreaGfx_tilemaps_749674
sAreaGfx_tilemaps_749674:
	.incbin "graphics/maps/tilemaps_749674.lz"   @ 0x749674, 0x177
	.global sAreaGfxGap_7497EB
sAreaGfxGap_7497EB:
	.incbin "baserom.gba", 0x7497EB, 0x3E5
	.global sAreaGfx_palette_749BD0
sAreaGfx_palette_749BD0:
	.incbin "graphics/maps/palette_749BD0.pal"   @ 0x749BD0, 0x1A0
	.global sAreaGfx_animtiles_749D70
sAreaGfx_animtiles_749D70:
	.incbin "graphics/maps/animtiles_749D70.lz"   @ 0x749D70, 0xB
	.global sAreaGfxGap_749D7B
sAreaGfxGap_749D7B:
	.incbin "baserom.gba", 0x749D7B, 0x1
	.global sAreaGfx_tiles_749D7C
sAreaGfx_tiles_749D7C:
	.incbin "graphics/maps/tiles_749D7C.lz"   @ 0x749D7C, 0x138E
	.global sAreaGfxGap_74B10A
sAreaGfxGap_74B10A:
	.incbin "baserom.gba", 0x74B10A, 0x2
	.global sAreaGfx_tilemaps_74B10C
sAreaGfx_tilemaps_74B10C:
	.incbin "graphics/maps/tilemaps_74B10C.lz"   @ 0x74B10C, 0x19B
	.global sAreaGfxGap_74B2A7
sAreaGfxGap_74B2A7:
	.incbin "baserom.gba", 0x74B2A7, 0x5F1
	.global sAreaGfx_palette_74B898
sAreaGfx_palette_74B898:
	.incbin "graphics/maps/palette_74B898.pal"   @ 0x74B898, 0x1A0
	.global sAreaGfx_animtiles_74BA38
sAreaGfx_animtiles_74BA38:
	.incbin "graphics/maps/animtiles_74BA38.lz"   @ 0x74BA38, 0x28B
	.global sAreaGfxGap_74BCC3
sAreaGfxGap_74BCC3:
	.incbin "baserom.gba", 0x74BCC3, 0x1
	.global sAreaGfx_tiles_74BCC4
sAreaGfx_tiles_74BCC4:
	.incbin "graphics/maps/tiles_74BCC4.lz"   @ 0x74BCC4, 0x1160
	.global sAreaGfx_tilemaps_74CE24
sAreaGfx_tilemaps_74CE24:
	.incbin "graphics/maps/tilemaps_74CE24.lz"   @ 0x74CE24, 0x14A
	.global sAreaGfxGap_74CF6E
sAreaGfxGap_74CF6E:
	.incbin "baserom.gba", 0x74CF6E, 0x50E
	.global sAreaGfx_palette_74D47C
sAreaGfx_palette_74D47C:
	.incbin "graphics/maps/palette_74D47C.pal"   @ 0x74D47C, 0x1A0
	.global sAreaGfx_animtiles_74D61C
sAreaGfx_animtiles_74D61C:
	.incbin "graphics/maps/animtiles_74D61C.lz"   @ 0x74D61C, 0x16C
	.global sAreaGfx_tiles_74D788
sAreaGfx_tiles_74D788:
	.incbin "graphics/maps/tiles_74D788.lz"   @ 0x74D788, 0x1069
	.global sAreaGfxGap_74E7F1
sAreaGfxGap_74E7F1:
	.incbin "baserom.gba", 0x74E7F1, 0x3
	.global sAreaGfx_tilemaps_74E7F4
sAreaGfx_tilemaps_74E7F4:
	.incbin "graphics/maps/tilemaps_74E7F4.lz"   @ 0x74E7F4, 0x13F
	.global sAreaGfxGap_74E933
sAreaGfxGap_74E933:
	.incbin "baserom.gba", 0x74E933, 0x425
	.global sAreaGfx_palette_74ED58
sAreaGfx_palette_74ED58:
	.incbin "graphics/maps/palette_74ED58.pal"   @ 0x74ED58, 0x1A0
	.global sAreaGfx_animtiles_74EEF8
sAreaGfx_animtiles_74EEF8:
	.incbin "graphics/maps/animtiles_74EEF8.lz"   @ 0x74EEF8, 0xB
	.global sAreaGfxGap_74EF03
sAreaGfxGap_74EF03:
	.incbin "baserom.gba", 0x74EF03, 0x1
	.global sAreaGfx_tiles_74EF04
sAreaGfx_tiles_74EF04:
	.incbin "graphics/maps/tiles_74EF04.lz"   @ 0x74EF04, 0x789
	.global sAreaGfxGap_74F68D
sAreaGfxGap_74F68D:
	.incbin "baserom.gba", 0x74F68D, 0x3
	.global sAreaGfx_tilemaps_74F690
sAreaGfx_tilemaps_74F690:
	.incbin "graphics/maps/tilemaps_74F690.lz"   @ 0x74F690, 0x106
	.global sAreaGfxGap_74F796
sAreaGfxGap_74F796:
	.incbin "baserom.gba", 0x74F796, 0x31A
	.global sAreaGfx_palette_74FAB0
sAreaGfx_palette_74FAB0:
	.incbin "graphics/maps/palette_74FAB0.pal"   @ 0x74FAB0, 0x1A0
	.global sAreaGfx_animtiles_74FC50
sAreaGfx_animtiles_74FC50:
	.incbin "graphics/maps/animtiles_74FC50.lz"   @ 0x74FC50, 0xDB
	.global sAreaGfxGap_74FD2B
sAreaGfxGap_74FD2B:
	.incbin "baserom.gba", 0x74FD2B, 0x1
	.global sAreaGfx_tiles_74FD2C
sAreaGfx_tiles_74FD2C:
	.incbin "graphics/maps/tiles_74FD2C.lz"   @ 0x74FD2C, 0xD6E
	.global sAreaGfxGap_750A9A
sAreaGfxGap_750A9A:
	.incbin "baserom.gba", 0x750A9A, 0x2
	.global sAreaGfx_tilemaps_750A9C
sAreaGfx_tilemaps_750A9C:
	.incbin "graphics/maps/tilemaps_750A9C.lz"   @ 0x750A9C, 0x122
	.global sAreaGfxGap_750BBE
sAreaGfxGap_750BBE:
	.incbin "baserom.gba", 0x750BBE, 0x3BE
	.global sAreaGfx_palette_750F7C
sAreaGfx_palette_750F7C:
	.incbin "graphics/maps/palette_750F7C.pal"   @ 0x750F7C, 0x1A0
	.global sAreaGfx_animtiles_75111C
sAreaGfx_animtiles_75111C:
	.incbin "graphics/maps/animtiles_75111C.lz"   @ 0x75111C, 0xB
	.global sAreaGfxGap_751127
sAreaGfxGap_751127:
	.incbin "baserom.gba", 0x751127, 0x1
	.global sAreaGfx_tiles_751128
sAreaGfx_tiles_751128:
	.incbin "graphics/maps/tiles_751128.lz"   @ 0x751128, 0x114B
	.global sAreaGfxGap_752273
sAreaGfxGap_752273:
	.incbin "baserom.gba", 0x752273, 0x1
	.global sAreaGfx_tilemaps_752274
sAreaGfx_tilemaps_752274:
	.incbin "graphics/maps/tilemaps_752274.lz"   @ 0x752274, 0x148
	.global sAreaGfxGap_7523BC
sAreaGfxGap_7523BC:
	.incbin "baserom.gba", 0x7523BC, 0x434
	.global sAreaGfx_palette_7527F0
sAreaGfx_palette_7527F0:
	.incbin "graphics/maps/palette_7527F0.pal"   @ 0x7527F0, 0x1A0
	.global sAreaGfx_animtiles_752990
sAreaGfx_animtiles_752990:
	.incbin "graphics/maps/animtiles_752990.lz"   @ 0x752990, 0x4F3
	.global sAreaGfxGap_752E83
sAreaGfxGap_752E83:
	.incbin "baserom.gba", 0x752E83, 0x1
	.global sAreaGfx_tiles_752E84
sAreaGfx_tiles_752E84:
	.incbin "graphics/maps/tiles_752E84.lz"   @ 0x752E84, 0x918
	.global sAreaGfx_tilemaps_75379C
sAreaGfx_tilemaps_75379C:
	.incbin "graphics/maps/tilemaps_75379C.lz"   @ 0x75379C, 0x183
	.global sAreaGfxGap_75391F
sAreaGfxGap_75391F:
	.incbin "baserom.gba", 0x75391F, 0x599
	.global sAreaGfx_palette_753EB8
sAreaGfx_palette_753EB8:
	.incbin "graphics/maps/palette_753EB8.pal"   @ 0x753EB8, 0x1A0
	.global sAreaGfx_animtiles_754058
sAreaGfx_animtiles_754058:
	.incbin "graphics/maps/animtiles_754058.lz"   @ 0x754058, 0x4F3
	.global sAreaGfxGap_75454B
sAreaGfxGap_75454B:
	.incbin "baserom.gba", 0x75454B, 0x1
	.global sAreaGfx_tiles_75454C
sAreaGfx_tiles_75454C:
	.incbin "graphics/maps/tiles_75454C.lz"   @ 0x75454C, 0x93C
	.global sAreaGfx_tilemaps_754E88
sAreaGfx_tilemaps_754E88:
	.incbin "graphics/maps/tilemaps_754E88.lz"   @ 0x754E88, 0x186
	.global sAreaGfxGap_75500E
sAreaGfxGap_75500E:
	.incbin "baserom.gba", 0x75500E, 0x5EE
	.global sAreaGfx_palette_7555FC
sAreaGfx_palette_7555FC:
	.incbin "graphics/maps/palette_7555FC.pal"   @ 0x7555FC, 0x1A0
	.global sAreaGfx_animtiles_75579C
sAreaGfx_animtiles_75579C:
	.incbin "graphics/maps/animtiles_75579C.lz"   @ 0x75579C, 0x4F3
	.global sAreaGfxGap_755C8F
sAreaGfxGap_755C8F:
	.incbin "baserom.gba", 0x755C8F, 0x1
	.global sAreaGfx_tiles_755C90
sAreaGfx_tiles_755C90:
	.incbin "graphics/maps/tiles_755C90.lz"   @ 0x755C90, 0xE06
	.global sAreaGfxGap_756A96
sAreaGfxGap_756A96:
	.incbin "baserom.gba", 0x756A96, 0x2
	.global sAreaGfx_tilemaps_756A98
sAreaGfx_tilemaps_756A98:
	.incbin "graphics/maps/tilemaps_756A98.lz"   @ 0x756A98, 0x222
	.global sAreaGfxGap_756CBA
sAreaGfxGap_756CBA:
	.incbin "baserom.gba", 0x756CBA, 0x656
	.global sAreaGfx_palette_757310
sAreaGfx_palette_757310:
	.incbin "graphics/maps/palette_757310.pal"   @ 0x757310, 0x1A0
	.global sAreaGfx_animtiles_7574B0
sAreaGfx_animtiles_7574B0:
	.incbin "graphics/maps/animtiles_7574B0.lz"   @ 0x7574B0, 0xB
	.global sAreaGfxGap_7574BB
sAreaGfxGap_7574BB:
	.incbin "baserom.gba", 0x7574BB, 0x1
	.global sAreaGfx_tiles_7574BC
sAreaGfx_tiles_7574BC:
	.incbin "graphics/maps/tiles_7574BC.lz"   @ 0x7574BC, 0x27AD
	.global sAreaGfxGap_759C69
sAreaGfxGap_759C69:
	.incbin "baserom.gba", 0x759C69, 0x3
	.global sAreaGfx_tilemaps_759C6C
sAreaGfx_tilemaps_759C6C:
	.incbin "graphics/maps/tilemaps_759C6C.lz"   @ 0x759C6C, 0x479
	.global sAreaGfxGap_75A0E5
sAreaGfxGap_75A0E5:
	.incbin "baserom.gba", 0x75A0E5, 0xB07
	.global sAreaGfx_palette_75ABEC
sAreaGfx_palette_75ABEC:
	.incbin "graphics/maps/palette_75ABEC.pal"   @ 0x75ABEC, 0x1A0
	.global sAreaGfx_animtiles_75AD8C
sAreaGfx_animtiles_75AD8C:
	.incbin "graphics/maps/animtiles_75AD8C.lz"   @ 0x75AD8C, 0x7D4
	.global sAreaGfx_tiles_75B560
sAreaGfx_tiles_75B560:
	.incbin "graphics/maps/tiles_75B560.lz"   @ 0x75B560, 0x22EB
	.global sAreaGfxGap_75D84B
sAreaGfxGap_75D84B:
	.incbin "baserom.gba", 0x75D84B, 0x1
	.global sAreaGfx_tilemaps_75D84C
sAreaGfx_tilemaps_75D84C:
	.incbin "graphics/maps/tilemaps_75D84C.lz"   @ 0x75D84C, 0x257
	.global sAreaGfxGap_75DAA3
sAreaGfxGap_75DAA3:
	.incbin "baserom.gba", 0x75DAA3, 0x57D
	.global sAreaGfx_palette_75E020
sAreaGfx_palette_75E020:
	.incbin "graphics/maps/palette_75E020.pal"   @ 0x75E020, 0x1A0
	.global sAreaGfx_animtiles_75E1C0
sAreaGfx_animtiles_75E1C0:
	.incbin "graphics/maps/animtiles_75E1C0.lz"   @ 0x75E1C0, 0x5F0
	.global sAreaGfx_tiles_75E7B0
sAreaGfx_tiles_75E7B0:
	.incbin "graphics/maps/tiles_75E7B0.lz"   @ 0x75E7B0, 0x20E4
	.global sAreaGfx_tilemaps_760894
sAreaGfx_tilemaps_760894:
	.incbin "graphics/maps/tilemaps_760894.lz"   @ 0x760894, 0x2CA
	.global sAreaGfxGap_760B5E
sAreaGfxGap_760B5E:
	.incbin "baserom.gba", 0x760B5E, 0x4152

	.global gMapScripts
gMapScripts:
	.incbin "graphics/maps/map_scripts.bin"   @ 0x764CB0, 0x20000

	.global gMenuDigitTilesLz
gMenuDigitTilesLz:
	.incbin "baserom.gba", 0x784CB0, 0xF4

	.global gMenuObjTilesLz
gMenuObjTilesLz:
	.incbin "baserom.gba", 0x784DA4, 0x1190

	.global gCommonObjTilesLz
gCommonObjTilesLz:
	.incbin "baserom.gba", 0x785F34, 0x12B0

	.global gTownMapBgPalettes
gTownMapBgPalettes:
	.incbin "baserom.gba", 0x7871E4, 0x1C0

	.global gTownMapAnimTiles
gTownMapAnimTiles:
	.incbin "baserom.gba", 0x7873A4, 0x420

	.global gTownMapBgTiles
gTownMapBgTiles:
	.incbin "baserom.gba", 0x7877C4, 0x3080

	.global gTownMapBg1Tilemap
gTownMapBg1Tilemap:
	.incbin "baserom.gba", 0x78A844, 0xD4

	.global gTownMapBg2Tilemap
gTownMapBg2Tilemap:
	.incbin "baserom.gba", 0x78A918, 0xF4

	.global gTownMapBg3Tilemap
gTownMapBg3Tilemap:
	.incbin "baserom.gba", 0x78AA0C, 0x46C

	.global gItemMenuBgPalettes
gItemMenuBgPalettes:
	.incbin "baserom.gba", 0x78AE78, 0x200

	.global gItemMenuBgTiles
gItemMenuBgTiles:
	.incbin "baserom.gba", 0x78B078, 0x140C

	.global gItemMenuBg1Tilemap
gItemMenuBg1Tilemap:
	.incbin "baserom.gba", 0x78C484, 0x130

	.global gItemMenuBg2Tilemap
gItemMenuBg2Tilemap:
	.incbin "baserom.gba", 0x78C5B4, 0x19C

	.global gItemMenuBg3Tilemap
gItemMenuBg3Tilemap:
	.incbin "baserom.gba", 0x78C750, 0x314

	.global gSaveScreenBgPalettes
gSaveScreenBgPalettes:
	.incbin "baserom.gba", 0x78CA64, 0x200

	.global gSaveScreenBgTiles
gSaveScreenBgTiles:
	.incbin "baserom.gba", 0x78CC64, 0x11AC

	.global gSaveScreenBg1Tilemap
gSaveScreenBg1Tilemap:
	.incbin "baserom.gba", 0x78DE10, 0x1D0

	.global gSaveScreenBg2Tilemap
gSaveScreenBg2Tilemap:
	.incbin "baserom.gba", 0x78DFE0, 0x124

	.global gSaveScreenBg3Tilemap
gSaveScreenBg3Tilemap:
	.incbin "baserom.gba", 0x78E104, 0x2F0

	.global gTitleMenuBgPalette
gTitleMenuBgPalette:
	.incbin "baserom.gba", 0x78E3F4, 0x200

	.global gTitleMenuBgTiles
gTitleMenuBgTiles:
	.incbin "baserom.gba", 0x78E5F4, 0x15C0

	.global gTitleMenuBg0Tilemap
gTitleMenuBg0Tilemap:
	.incbin "baserom.gba", 0x78FBB4, 0x1D0

	.global gTitleMenuBg1Tilemap
gTitleMenuBg1Tilemap:
	.incbin "baserom.gba", 0x78FD84, 0x244

	.global gTitleMenuBg2Tilemap
gTitleMenuBg2Tilemap:
	.incbin "baserom.gba", 0x78FFC8, 0x160

	.global gTitleMenuBg3Tilemap
gTitleMenuBg3Tilemap:
	.incbin "baserom.gba", 0x790128, 0x2D8

	.global gTestModeBgPalette
gTestModeBgPalette:
	.incbin "baserom.gba", 0x790400, 0x200

	.global gTestModeBgTiles
gTestModeBgTiles:
	.incbin "baserom.gba", 0x790600, 0x1094

	.global gTestModeBg1Tilemap
gTestModeBg1Tilemap:
	.incbin "baserom.gba", 0x791694, 0x160

	.global gTestModeBg2Tilemap
gTestModeBg2Tilemap:
	.incbin "baserom.gba", 0x7917F4, 0x1D0

	.global gTestModeBg3Tilemap
gTestModeBg3Tilemap:
	.incbin "baserom.gba", 0x7919C4, 0x2E4

	.global gSaveLostBgPalette
gSaveLostBgPalette:
	.incbin "baserom.gba", 0x791CA8, 0xE0

	.global gSaveLostBgTiles
gSaveLostBgTiles:
	.incbin "baserom.gba", 0x791D88, 0xF48

	.global gSaveLostBg0Tilemap
gSaveLostBg0Tilemap:
	.incbin "baserom.gba", 0x792CD0, 0x19C

	.global gSaveLostBg1Tilemap
gSaveLostBg1Tilemap:
	.incbin "baserom.gba", 0x792E6C, 0x158

	.global gSaveLostBg3Tilemap
gSaveLostBg3Tilemap:
	.incbin "baserom.gba", 0x792FC4, 0x464

	.global gNameEntryBgPalettes
gNameEntryBgPalettes:
	.incbin "baserom.gba", 0x793428, 0x200

	.global gNameEntryBgTiles
gNameEntryBgTiles:
	.incbin "baserom.gba", 0x793628, 0x1844

	.global gNameEntryBg1Tilemap
gNameEntryBg1Tilemap:
	.incbin "baserom.gba", 0x794E6C, 0x2E0

	.global gNameEntryBg2Tilemap
gNameEntryBg2Tilemap:
	.incbin "baserom.gba", 0x79514C, 0x2CC

	.global gNameEntryBg3Tilemap
gNameEntryBg3Tilemap:
	.incbin "baserom.gba", 0x795418, 0x184

	.global gGameOverBgPalette
gGameOverBgPalette:
	.incbin "baserom.gba", 0x79559C, 0x200

	.global gGameOverBgTiles
gGameOverBgTiles:
	.incbin "baserom.gba", 0x79579C, 0xB4C

	.global gGameOverBg0Tilemap
gGameOverBg0Tilemap:
	.incbin "baserom.gba", 0x7962E8, 0x18C

	.global gGameOverBg2Tilemap
gGameOverBg2Tilemap:
	.incbin "baserom.gba", 0x796474, 0x124

	.global gGameOverBg3Tilemap
gGameOverBg3Tilemap:
	.incbin "baserom.gba", 0x796598, 0x184

	.global gShopMenuBgPalettes
gShopMenuBgPalettes:
	.incbin "baserom.gba", 0x79671C, 0x200

	.global gShopMenuBgTiles
gShopMenuBgTiles:
	.incbin "baserom.gba", 0x79691C, 0x1CEC

	.global gShopMenuBg1Tilemap
gShopMenuBg1Tilemap:
	.incbin "baserom.gba", 0x798608, 0x21C

	.global gShopMenuBg2Tilemap
gShopMenuBg2Tilemap:
	.incbin "baserom.gba", 0x798824, 0x210

	.global gShopMenuBg3Tilemap
gShopMenuBg3Tilemap:
	.incbin "baserom.gba", 0x798A34, 0x2F8

	.global gShopListBgPalettes
gShopListBgPalettes:
	.incbin "baserom.gba", 0x798D2C, 0x200

	.global gShopMenuBgTiles2
gShopMenuBgTiles2:
	.incbin "baserom.gba", 0x798F2C, 0x90C

	.global gShopMenuPanelTilemap1
gShopMenuPanelTilemap1:
	.incbin "baserom.gba", 0x799838, 0x1B4

	.global gShopMenuPanelTilemap2
gShopMenuPanelTilemap2:
	.incbin "baserom.gba", 0x7999EC, 0x1AC

	.global gMedalRenameBgPalettes
gMedalRenameBgPalettes:
	.incbin "baserom.gba", 0x799B98, 0x200

	.global gMedalRenameBgTiles
gMedalRenameBgTiles:
	.incbin "baserom.gba", 0x799D98, 0x89C

	.global gMedalRenameBg1Tilemap
gMedalRenameBg1Tilemap:
	.incbin "baserom.gba", 0x79A634, 0x158

	.global gMedalRenameBg2Tilemap
gMedalRenameBg2Tilemap:
	.incbin "baserom.gba", 0x79A78C, 0x130

	.global gMedalRenameBg3Tilemap
gMedalRenameBg3Tilemap:
	.incbin "baserom.gba", 0x79A8BC, 0x184

	.global gLinkMenuBgPalette
gLinkMenuBgPalette:
	.incbin "baserom.gba", 0x79AA40, 0x200

	.global gLinkMenuBgTiles
gLinkMenuBgTiles:
	.incbin "baserom.gba", 0x79AC40, 0x142C

	.global gLinkMenuBg1Tilemap
gLinkMenuBg1Tilemap:
	.incbin "baserom.gba", 0x79C06C, 0x1F4

	.global gLinkMenuBg2Tilemap
gLinkMenuBg2Tilemap:
	.incbin "baserom.gba", 0x79C260, 0x140

	.global gLinkMenuBg3Tilemap
gLinkMenuBg3Tilemap:
	.incbin "baserom.gba", 0x79C3A0, 0x2FC

	.global gPartTradeBgPalette
gPartTradeBgPalette:
	.incbin "baserom.gba", 0x79C69C, 0x200

	.global gPartTradeBgTiles
gPartTradeBgTiles:
	.incbin "baserom.gba", 0x79C89C, 0x1530

	.global gPartTradeBg1Tilemap
gPartTradeBg1Tilemap:
	.incbin "baserom.gba", 0x79DDCC, 0x178

	.global gPartTradeAnimFramesTilemap
gPartTradeAnimFramesTilemap:
	.incbin "baserom.gba", 0x79DF44, 0x298

	.global gPartTradeBg3Tilemap
gPartTradeBg3Tilemap:
	.incbin "baserom.gba", 0x79E1DC, 0x2FC

	.global gMedalTradeBgPalettes
gMedalTradeBgPalettes:
	.incbin "baserom.gba", 0x79E4D8, 0x140

	.global gMedalTradeBgTiles
gMedalTradeBgTiles:
	.incbin "baserom.gba", 0x79E618, 0x14F8

	.global gMedalTradeAnimFramesTilemap
gMedalTradeAnimFramesTilemap:
	.incbin "baserom.gba", 0x79FB10, 0x2B0

	.global gMedalTradeBg1Tilemap
gMedalTradeBg1Tilemap:
	.incbin "baserom.gba", 0x79FDC0, 0x13C

	.global gMedalTradeBg2Tilemap
gMedalTradeBg2Tilemap:
	.incbin "baserom.gba", 0x79FEFC, 0x154

	.global gMedalTradeBg3Tilemap
gMedalTradeBg3Tilemap:
	.incbin "baserom.gba", 0x7A0050, 0x2FC

	.global gScrollBannerBgPalette
gScrollBannerBgPalette:
	.incbin "baserom.gba", 0x7A034C, 0x120

	.global gScrollBannerBgTiles2
gScrollBannerBgTiles2:
	.incbin "baserom.gba", 0x7A046C, 0xC18

	.global gScrollBannerBg3Tilemap
gScrollBannerBg3Tilemap:
	.incbin "baserom.gba", 0x7A1084, 0x32C

	.global gTextScrollBgPalettes
gTextScrollBgPalettes:
	.incbin "baserom.gba", 0x7A13B0, 0x60

	.global gTextScrollBgTiles
gTextScrollBgTiles:
	.incbin "baserom.gba", 0x7A1410, 0x28EC

	.global gTextScrollBg0Tilemap
gTextScrollBg0Tilemap:
	.incbin "baserom.gba", 0x7A3CFC, 0x168

	.global gTextScrollBg2Tilemap
gTextScrollBg2Tilemap:
	.incbin "baserom.gba", 0x7A3E64, 0x23C

	.global gTextScrollBg3Tilemap
gTextScrollBg3Tilemap:
	.incbin "baserom.gba", 0x7A40A0, 0x458

	.global gMedalSceneObjPalettes
gMedalSceneObjPalettes:
	.incbin "baserom.gba", 0x7A44F8, 0x200

	.global gMedalSceneBgTiles
gMedalSceneBgTiles:
	.incbin "baserom.gba", 0x7A46F8, 0x38A0

	.global gMedalSceneBg1Tilemap
gMedalSceneBg1Tilemap:
	.incbin "baserom.gba", 0x7A7F98, 0x150

	.global gMedalSceneBg2Tilemap
gMedalSceneBg2Tilemap:
	.incbin "baserom.gba", 0x7A80E8, 0x23C

	.global gMedalSceneBg3Tilemap
gMedalSceneBg3Tilemap:
	.incbin "baserom.gba", 0x7A8324, 0x5A8

	.global gScrollBannerStripTiles
gScrollBannerStripTiles:
	.incbin "baserom.gba", 0x7A88CC, 0xA08

	.global gScrollBannerBgTiles
gScrollBannerBgTiles:
	.incbin "baserom.gba", 0x7A92D4, 0xEC8

	.global gBombGameObjTiles
gBombGameObjTiles:
	.incbin "baserom.gba", 0x7AA19C, 0x3348

	.global gRaceObjTiles
gRaceObjTiles:
	.incbin "baserom.gba", 0x7AD4E4, 0x8F8

	.global gTitleObjTiles
gTitleObjTiles:
	.incbin "baserom.gba", 0x7ADDDC, 0x3F10

	.global gWeeklyObjTiles
gWeeklyObjTiles:
	.incbin "baserom.gba", 0x7B1CEC, 0xFE0

	.global gRaceBgTiles
gRaceBgTiles:
	.incbin "baserom.gba", 0x7B2CCC, 0xA44

	.global gRaceBg2Tilemap
gRaceBg2Tilemap:
	.incbin "baserom.gba", 0x7B3710, 0x13C

	.global gRaceBg3Tilemap
gRaceBg3Tilemap:
	.incbin "baserom.gba", 0x7B384C, 0x2A4

	.global gRaceBgPalette
gRaceBgPalette:
	.incbin "baserom.gba", 0x7B3AF0, 0x40

	.global gBombGameBgTiles
gBombGameBgTiles:
	.incbin "baserom.gba", 0x7B3B30, 0x157C

	.global gBombGameBgTilemap1
gBombGameBgTilemap1:
	.incbin "baserom.gba", 0x7B50AC, 0x168

	.global gBombGameBgTilemap2
gBombGameBgTilemap2:
	.incbin "baserom.gba", 0x7B5214, 0xD0

	.global gBombGameBgTilemap3
gBombGameBgTilemap3:
	.incbin "baserom.gba", 0x7B52E4, 0x238

	.global gBombGameBgPalettes
gBombGameBgPalettes:
	.incbin "baserom.gba", 0x7B551C, 0xA0

	.global gTitleBgTiles
gTitleBgTiles:
	.incbin "baserom.gba", 0x7B55BC, 0x45B0

	.global gTitleBg2Tiles
gTitleBg2Tiles:
	.incbin "baserom.gba", 0x7B9B6C, 0x240

	.global gTitleBgPalettes
gTitleBgPalettes:
	.incbin "baserom.gba", 0x7B9DAC, 0xC0

	.global gTitleBg0Tilemap
gTitleBg0Tilemap:
	.incbin "baserom.gba", 0x7B9E6C, 0x240

	.global gTitleBg1Tilemap
gTitleBg1Tilemap:
	.incbin "baserom.gba", 0x7BA0AC, 0x540

	.global gTitleBg2Tilemap
gTitleBg2Tilemap:
	.incbin "baserom.gba", 0x7BA5EC, 0x280

	.global gIntroSilhouetteBgTiles
gIntroSilhouetteBgTiles:
	.incbin "baserom.gba", 0x7BA86C, 0x33A4

	.global gIntroSilhouetteBgPalettes
gIntroSilhouetteBgPalettes:
	.incbin "baserom.gba", 0x7BDC10, 0x200

	.global gIntroSilhouetteBg1Tilemap
gIntroSilhouetteBg1Tilemap:
	.incbin "baserom.gba", 0x7BDE10, 0x37C

	.global gIntroSilhouetteBg3Tilemap
gIntroSilhouetteBg3Tilemap:
	.incbin "baserom.gba", 0x7BE18C, 0x308

	.global gIntroScanBgTiles
gIntroScanBgTiles:
	.incbin "baserom.gba", 0x7BE494, 0x252C

	.global gIntroScanBgPalettes
gIntroScanBgPalettes:
	.incbin "baserom.gba", 0x7C09C0, 0x200

	.global gIntroScanBg2Tilemap
gIntroScanBg2Tilemap:
	.incbin "baserom.gba", 0x7C0BC0, 0x24C

	.global gIntroScanBg3Tilemap
gIntroScanBg3Tilemap:
	.incbin "baserom.gba", 0x7C0E0C, 0x3B8

	.global gWeeklyStudioBgTiles
gWeeklyStudioBgTiles:
	.incbin "baserom.gba", 0x7C11C4, 0x13D4

	.global gWeeklyLectureBgTiles
gWeeklyLectureBgTiles:
	.incbin "baserom.gba", 0x7C2598, 0x1390

	.global gWeeklyStudioBg1Tilemap
gWeeklyStudioBg1Tilemap:
	.incbin "baserom.gba", 0x7C3928, 0x1CC

	.global gWeeklyStudioBg2Tilemap
gWeeklyStudioBg2Tilemap:
	.incbin "baserom.gba", 0x7C3AF4, 0x24C

	.global gWeeklyStudioBg3Tilemap
gWeeklyStudioBg3Tilemap:
	.incbin "baserom.gba", 0x7C3D40, 0x370

	.global gWeeklyLectureBg1Tilemap
gWeeklyLectureBg1Tilemap:
	.incbin "baserom.gba", 0x7C40B0, 0x160

	.global gWeeklyLectureBg2Tilemap
gWeeklyLectureBg2Tilemap:
	.incbin "baserom.gba", 0x7C4210, 0x288

	.global gWeeklyLectureBg3Tilemap
gWeeklyLectureBg3Tilemap:
	.incbin "baserom.gba", 0x7C4498, 0x384

	.global gWeeklyAnimTilesLz
gWeeklyAnimTilesLz:
	.incbin "baserom.gba", 0x7C481C, 0x440

	.global gWeeklyStudioBgPalettes
gWeeklyStudioBgPalettes:
	.incbin "baserom.gba", 0x7C4C5C, 0x1A0

	.global gWeeklyLectureBgPalettes
gWeeklyLectureBgPalettes:
	.incbin "baserom.gba", 0x7C4DFC, 0xC0

	.global gRaceFieldBgTiles
gRaceFieldBgTiles:
	.incbin "baserom.gba", 0x7C4EBC, 0x8C

	.global gRaceFieldBgTiles2
gRaceFieldBgTiles2:
	.incbin "baserom.gba", 0x7C4F48, 0x94

	.global gRaceFieldBgTiles3
gRaceFieldBgTiles3:
	.incbin "baserom.gba", 0x7C4FDC, 0x1E4

	.global gRaceFieldBgTiles4
gRaceFieldBgTiles4:
	.incbin "baserom.gba", 0x7C51C0, 0x88

	.global gRaceFieldBgPalettes
gRaceFieldBgPalettes:
	.incbin "baserom.gba", 0x7C5248, 0x20

	.global gRaceFieldBgPalettes2
gRaceFieldBgPalettes2:
	.incbin "baserom.gba", 0x7C5268, 0x20

	.global gRaceFieldBgPalettes3
gRaceFieldBgPalettes3:
	.incbin "baserom.gba", 0x7C5288, 0x20

	.global gRaceFieldBgPalettes4
gRaceFieldBgPalettes4:
	.incbin "baserom.gba", 0x7C52A8, 0x20

	.global gRaceStatusBarTiles
gRaceStatusBarTiles:
	.incbin "baserom.gba", 0x7C52C8, 0x250

	.global gRaceStatusBarTiles2
gRaceStatusBarTiles2:
	.incbin "baserom.gba", 0x7C5518, 0xB8

	.global gRaceStatusBarPalettes
gRaceStatusBarPalettes:
	.incbin "baserom.gba", 0x7C55D0, 0x20

	.global gRaceStatusBarPalettes2
gRaceStatusBarPalettes2:
	.incbin "baserom.gba", 0x7C55F0, 0x2D78

	.global gIntroSilhouetteBg2Tiles
gIntroSilhouetteBg2Tiles:
	.incbin "baserom.gba", 0x7C8368, 0x4B0

	.global gIntroSilhouetteBg2Palette
gIntroSilhouetteBg2Palette:
	.incbin "baserom.gba", 0x7C8818, 0x20

	.global gIntroSilhouetteBg2Tilemap
gIntroSilhouetteBg2Tilemap:
	.incbin "baserom.gba", 0x7C8838, 0xBC

	.global gIntroScanFontTiles
gIntroScanFontTiles:
	.incbin "baserom.gba", 0x7C88F4, 0x2E4

	.global gIntroPartNameFontTiles
gIntroPartNameFontTiles:
	.incbin "baserom.gba", 0x7C8BD8, 0xBC

	.global gIntroCounterDigitTiles
gIntroCounterDigitTiles:
	.incbin "baserom.gba", 0x7C8C94, 0x50

	.global gIntroPointerLineTiles
gIntroPointerLineTiles:
	.incbin "baserom.gba", 0x7C8CE4, 0x10

	.global gIntroScanTextPalette
gIntroScanTextPalette:
	.incbin "baserom.gba", 0x7C8CF4, 0x20

	.global gIntroScanLabelPalette
gIntroScanLabelPalette:
	.incbin "baserom.gba", 0x7C8D14, 0x20

	.global gIntroScanBgPalette0
gIntroScanBgPalette0:
	.incbin "baserom.gba", 0x7C8D34, 0x20

	.global gIntroScanTextGlyphs
gIntroScanTextGlyphs:
	.incbin "baserom.gba", 0x7C8D54, 0xAC

	.global gIntroUnusedArtTilesLz
gIntroUnusedArtTilesLz:
	.incbin "baserom.gba", 0x7C8E00, 0x39BC

	.global gIntroUnusedArtTilemapLz
gIntroUnusedArtTilemapLz:
	.incbin "baserom.gba", 0x7CC7BC, 0x330

	.global gIntroUnusedArtPalette
gIntroUnusedArtPalette:
	.incbin "baserom.gba", 0x7CCAEC, 0x200

	.global gIntroVersusArtTilesLz
gIntroVersusArtTilesLz:
	.incbin "baserom.gba", 0x7CCCEC, 0x3C68

	.global gIntroVersusArtTilemapLz
gIntroVersusArtTilemapLz:
	.incbin "baserom.gba", 0x7D0954, 0x32C

	.global gIntroVersusArtPalette
gIntroVersusArtPalette:
	.incbin "baserom.gba", 0x7D0C80, 0x200

	.global gIntroCloseupArtTilesLz
gIntroCloseupArtTilesLz:
	.incbin "baserom.gba", 0x7D0E80, 0x33CC

	.global gIntroCloseupArtTilemapLz
gIntroCloseupArtTilemapLz:
	.incbin "baserom.gba", 0x7D424C, 0x318

	.global gIntroCloseupArtPalette
gIntroCloseupArtPalette:
	.incbin "baserom.gba", 0x7D4564, 0x1D5E8

	.global gLicensedByLogoTiles
gLicensedByLogoTiles:
	.incbin "baserom.gba", 0x7F1B4C, 0x300

	.global gLicensedByLogoTilemap
gLicensedByLogoTilemap:
	.incbin "baserom.gba", 0x7F1E4C, 0xEC

	.global gLicensedByLogoPalette
gLicensedByLogoPalette:
	.incbin "baserom.gba", 0x7F1F38, 0x20

	.global gNatsumeLogoTiles
gNatsumeLogoTiles:
	.incbin "baserom.gba", 0x7F1F58, 0x700

	.global gNatsumeLogoTilemap
gNatsumeLogoTilemap:
	.incbin "baserom.gba", 0x7F2658, 0x180

	.global gNatsumeLogoPalette
gNatsumeLogoPalette:
	.incbin "baserom.gba", 0x7F27D8, 0x20

	.global gBootOverlayTiles
gBootOverlayTiles:
	.incbin "baserom.gba", 0x7F27F8, 0x878

	.global gBootOverlayTilemap
gBootOverlayTilemap:
	.incbin "baserom.gba", 0x7F3070, 0x1E0

	.global gBootOverlayPalette
gBootOverlayPalette:
	.incbin "baserom.gba", 0x7F3250, 0x20
