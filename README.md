# 3G Player Sprite Changer

Experimental Gen 3 Recomp mod for changing the controlled player's overworld
sprite in Pokémon Ruby and Sapphire.

## Version 0.9.0 — Surf Blob replacement

Open the in-game mod manager (F10), select this mod, then open **OPTIONS**.
The menu contains three dynamic selector rows. The available choices in SEX and
CHARACTER update when the preceding selection changes:

1. **Category** — Players, Rivals and main characters, Generic trainers,
   Other residents, Team Aqua, Team Magma, Elite Four, Gym Leaders or Pokémon.
2. **Sex** — Male, Female, or No distinction when applicable to that category.
3. **Character** — Only the entries matching the selected category and sex.

The Pokémon category uses **No distinction**. Human characters are grouped
according to the male/female presentation of their overworld sprite. Some
named characters exist only in one group.

The default selection remains **Team Aqua > Female > Aqua F**.

A fourth, independent option is available:

4. **Use Mr. Briney's Boat While Surfing** — off by default. When enabled,
   the normal player character is hidden during Surf and the Surf Blob support
   is replaced by Mr. Briney's boat (overworld graphics ID 88). The boat is
   drawn in the same position as the original Surf support and follows the
   player's facing direction. The selected walking character is unchanged.
   When disabled, the game's original player and Surf Blob are used.

This replaces the Surf Blob field effect itself; it does not merely change the
player's graphics ID. The boat's visual alignment and orientation still need
in-game verification. The option remains experimental and can be disabled
from the same F10 options menu.

## Validation and fallback

Human character selections are checked against the extracted overworld sprite
manifest and must have at least 9 frames and not be marked inanimate. If a
selected character is unavailable or unsuitable, the original player sprite
is kept and a warning is logged. The metadata check is only a preliminary
filter; it does not prove that every character or Pokémon has been visually
validated in-game. Some Pokémon may have unusual movement or animation frames
and need individual testing.

The boat uses the extracted object-event sprite separately from the human
walking-character selector. Until its image sheet is loaded, the original
player and Surf Blob remain visible; once ready, the player is hidden and the
boat is drawn in place of the Surf Blob.

Graphics IDs are based on the Ruby/Sapphire object-event graphics constants
in pret/pokeruby. Only human characters and Pokémon are included in the
character selector; objects, vehicles, dolls, decorations and scenery are
excluded from that selector. The boat is available only through the separate
Surf option.

## Scope

- Ruby and Sapphire only.
- Replaces only the controlled player's walking sprite.
- The engine continues to handle movement, facing and animation timing.
- Does not change NPCs, bike, fishing or battle sprites.
- Surf can optionally hide the player and replace the Surf Blob with Mr. Briney's boat.
- Uses internal Game3 modules and requests `engine_internals`; internal APIs
  may change between engine revisions.

The `Experimental` branch is for testing. The `main` branch remains unchanged.
