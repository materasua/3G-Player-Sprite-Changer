# 3G Player Sprite Changer

Experimental Gen 3 Recomp mod for changing the controlled player's overworld
sprite in Pokémon Ruby and Sapphire.

## Version 0.8.0 — dynamic character selectors and optional Surf boat

Open the in-game mod manager (F10), select this mod, then open **OPTIONS**.
The menu contains three dynamic selector rows. The available choices in SEX and CHARACTER update when the preceding selection changes:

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
   the player's surfing mount is replaced with Mr. Briney's boat (graphics ID
   88). The selected walking character is unchanged. When disabled, the
   game's original surfing sprite is used. The replacement is applied only
   while the player is actively surfing; it does not affect walking, bikes,
   fishing or other field states.

The boat has its own nine extracted image frames. Its orientation and
animation still need in-game verification; this option is experimental and
may be disabled at any time from the same F10 options menu.

## Validation and fallback

Every selected ID is checked against the extracted overworld sprite manifest.
The mod uses a sprite only when metadata exists, it has at least 9 frames, and
it is not marked inanimate. If the check fails, the original player sprite
is kept and a warning is logged. The metadata check is only a preliminary
filter; it does not prove that every character or Pokémon has been visually
validated in-game. Some Pokémon may have unusual movement or animation frames
and need individual testing.

Graphics IDs are based on the Ruby/Sapphire object-event graphics constants
in pret/pokeruby. Only human characters and Pokémon are included; objects,
vehicles, dolls, decorations and scenery are excluded.

## Scope

- Ruby and Sapphire only.
- Replaces only the controlled player's overworld sprite.
- The engine continues to handle movement, facing and animation timing.
- Does not change NPCs, bike, fishing or battle sprites. Surfing can optionally use Mr. Briney's boat.
- Uses the internal `src.core.game3.ow_sprites` module and requests
  `engine_internals`; internal APIs may change between engine revisions.

The `Experimental` branch is for testing. The `main` branch remains unchanged.
