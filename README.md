# 3G Player Sprite Changer

Experimental Gen 3 Recomp mod for changing the controlled player's overworld
character sprite in Pokémon Ruby and Sapphire.

## Version 0.4.0 — category-based selection

Open the in-game mod manager (F10), select this mod, then open **OPTIONS**.

The first option selects a category. The second option then shows only the
characters belonging to that category.

| Category | Characters |
| --- | --- |
| Players | Brendan, May |
| Rivals and main characters | Rival B, Rival M, Birch, Wally, Steven |
| Generic trainers | Boy 1, Girl 1, Boy 2, Girl 2, Camper, Picnicker, Youngster, Bug Catcher, Hex Maniac, Swimmer M, Swimmer F, Beauty, Lass, Gentleman, Sailor, Fisherman, Hiker |
| Team Aqua | Aqua M, Aqua F, Archie |
| Team Magma | Magma M, Magma F, Maxie |
| Elite Four | Sidney, Phoebe, Glacia, Drake |
| Gym Leaders | Roxanne, Brawly, Wattson, Flannery, Norman, Winona, Liza, Tate, Wallace |

The default category is **Team Aqua**, with **Aqua F** selected.

## Validation and fallback

Every selected ID is checked against the extracted overworld sprite manifest.
The mod uses a sprite only when metadata exists, it has at least 9 frames, and
it is not marked inanimate. If the check fails, the original player sprite
is kept and a warning is logged. This defensive check is not a guarantee that
every listed character has been tested in-game.

The graphics IDs are based on the Ruby/Sapphire object-event graphics
constants in pret/pokeruby. Some characters may have different animation
behavior or visual proportions; please report any unexpected results.

## Scope

- Ruby and Sapphire only.
- Replaces only the controlled player's overworld sprite.
- The engine continues to handle movement, facing and animation timing.
- Does not change NPCs, bike, surfing, fishing or battle sprites.
- Uses the internal `src.core.game3.ow_sprites` module and requests
  `engine_internals`; internal APIs may change between engine revisions.

The `Experimental` branch is for testing. The `main` branch remains unchanged.
