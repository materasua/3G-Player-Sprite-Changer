# 3G Player Sprite Changer

An experimental Gen 3 Recomp mod for changing the controlled player's
overworld character sprite.

## Version 0.2.0 — in-game selection

The mod now exposes a **PLAYER SPRITE** choice in the Gen1Recomp mod manager.
Open the in-game mod manager (F10), select this mod, open **OPTIONS**, and
choose a sprite. The choice is stored by Gen1Recomp's mod options system and
is read by the sprite hook at runtime.

Available choices:

| Menu label | Graphics ID | Character |
| --- | ---: | --- |
| Boy 1 | 7 | Standard male NPC |
| Aqua M | 117 | Team Aqua male |
| Aqua F | 118 | Team Aqua female |
| Magma M | 119 | Team Magma male |

The default selection is **Aqua F**. A selected sprite is used only when its
extracted metadata exists and reports at least 9 frames with no inanimate
flag. Otherwise the original player sprite is retained and a warning is logged.

## Scope and compatibility

- Pokémon Ruby and Sapphire.
- Only the controlled player's overworld sprite is replaced.
- The engine continues to handle movement, facing and animation frame timing.
- No NPC sprites, bike, surfing, fishing or battle sprites are changed.
- Uses the internal `src.core.game3.ow_sprites` module and requests
  `engine_internals`; internal APIs may change between engine revisions.

## Previous in-game validation

The following fixed-ID prototypes were confirmed by the user to appear and
walk in all four directions:

- Boy 1 (graphics ID 7).
- Team Aqua male (graphics ID 117).
- Team Magma male (graphics ID 119).
- Team Aqua female (graphics ID 118).

The new menu-based selection itself still needs an in-game test.

The `Experimental` branch is for implementation and testing. The `main`
branch remains the project scaffold.
