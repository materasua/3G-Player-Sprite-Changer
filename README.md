# 3G Player Sprite Changer

An experimental Gen 3 Recomp mod for changing the controlled player's
overworld character sprite.

## Initial scope

- Pokémon Ruby and Sapphire first.
- Replace only the controlled player's overworld graphics ID.
- Keep the engine's normal facing, movement, walk phase and frame selection.
- Require at least 9 sprite frames for the standard four-direction walking
  animation.
- No character-selection menu or NPC modifications yet.

## Current prototype

**Experimental proof of concept — not yet tested in-game.**

The mod wraps `OwSprites.playerGraphicsId` and returns a replacement graphics
ID. The renderer continues to use its normal animation code.

By default, the prototype uses the opposite-gender NORMAL player avatar as a
safe test asset. This verifies the replacement path without guessing an NPC
graphics ID.

To test a specific NPC later, set `REPLACEMENT_GRAPHICS_ID` in `main.lua` to
a graphics ID present in the extracted `ow/manifest.lua`. The sprite must
have at least 9 frames and must not be marked inanimate. Invalid IDs fall
back to the original player sprite.

## Compatibility

- Target: Gen1Recomp Gen 3 engine, Pokémon Ruby and Sapphire.
- Uses the internal `src.core.game3.ow_sprites` module and therefore requests
  the `engine_internals` permission.
- Internal APIs may change between Gen1Recomp revisions.

## Testing checklist

- [ ] Mod loads without errors.
- [ ] Replacement sprite appears in the overworld.
- [ ] Stand and walk animations work facing up, down, left and right.
- [ ] No changes are made to NPC sprites.
- [ ] Confirm behaviour when changing maps and loading a save.

The `Experimental` branch is for implementation and testing. The `main`
branch remains the project scaffold.
