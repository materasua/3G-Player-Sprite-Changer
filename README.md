# 3G Player Sprite Changer

An experimental Gen 3 Recomp mod for changing the controlled player's
overworld character sprite.

## Initial scope

- Pokémon Ruby and Sapphire first.
- Replace only the controlled player's overworld graphics ID.
- Keep the engine's normal facing, movement, walk phase and frame selection.
- No character-selection menu or NPC modifications yet.

## Current prototype

**Experimental Team Aqua female sprite test — awaiting in-game validation.**

The mod wraps `OwSprites.playerGraphicsId` and returns a replacement graphics
ID. The renderer continues to use its normal animation code.

The current test uses graphics ID **118** (`OBJ_EVENT_GFX_AQUA_MEMBER_F`), the
female Team Aqua member sprite in the Ruby object-event graphics table. Its
source definition uses the standard 16×32 walking animation and footstep
tracking. The engine
must find the extracted sprite and its standard walking frames (at least 9
frames) before the replacement is used. If validation fails, the original
player sprite is kept.

The replacement ID can be changed through `REPLACEMENT_GRAPHICS_ID` in
`main.lua` for later tests.

## Compatibility

- Target: Gen1Recomp Gen 3 engine, Pokémon Ruby and Sapphire.
- Uses the internal `src.core.game3.ow_sprites` module and therefore requests
  the `engine_internals` permission.
- Internal APIs may change between Gen1Recomp revisions.

## Testing checklist

- [x] Mod loads without errors.
- [x] Team Aqua member replacement appears in the overworld.
- [x] Stand and walk animations work facing up, down, left and right.
- [ ] No changes are made to NPC sprites.
- [ ] Confirm behaviour when changing maps and loading a save.

## Previous in-game validation

- Boy 1 (graphics ID 7): confirmed working, including walking in all four directions.
- Team Aqua male (graphics ID 117): confirmed working, including walking in all four directions.
- Team Magma male (graphics ID 119): confirmed working, including walking in all four directions.

The `Experimental` branch is for implementation and testing. The `main`
branch remains the project scaffold.
