# Expansion branch

This branch extends the Medabots - Rokusho Version (USA) decompilation for the Medabots Expansion project:
16-bit Medabot ids (more than 252 bots), new battles and characters, the Koishimaru battle from Medarot 2 Core,
extra random encounters with a minimum story phase, and other engine changes used by the expansion.

It is built by the Medabots Expansion project, not on its own. The project copies this tree, then generates the
area graphics (`graphics/maps/`), area data (`asm/maps_*.s`) and event scripts from **your own ROM** plus the
project's changes. Those files are game data, so they are not in this repository.

The `main` branch (upstream, rommer-gba contributors) still builds the original ROM byte for byte.

## Credits

- Decompilation: [rommerhacks/medabots-rokusho](https://github.com/rommerhacks/medabots-rokusho), rommer-gba
  contributors, MIT License (see `LICENSE`).
- Expansion: jvsdm, made with heavy AI use (see the project's README for the full disclaimer).
