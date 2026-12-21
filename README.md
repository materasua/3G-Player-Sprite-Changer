# 3G Player Sprite Changer

Experimental Gen 3 Recomp mod for changing the controlled player's overworld
character sprite in Pokémon Ruby and Sapphire.

## Version 0.3.0 — expanded in-game selection

Open the in-game mod manager (F10), select this mod, then open **OPTIONS**.
The **PLAYER SPRITE** choice now contains a broader set of characters.

| Menu label | Graphics ID |
| --- | ---: |
| Brendan | 0 |
| May | 89 |
| Rival B | 100 |
| Rival M | 105 |
| Birch | 64 |
| Boy 1 | 7 |
| Girl 1 | 8 |
| Boy 2 | 9 |
| Girl 2 | 10 |
| Camper | 31 |
| Picnicker | 32 |
| Youngster | 35 |
| Bug Catcher | 36 |
| Hex Maniac | 40 |
| Swimmer M | 42 |
| Swimmer F | 43 |
| Beauty | 45 |
| Lass | 47 |
| Gentleman | 48 |
| Sailor | 49 |
| Fisherman | 50 |
| Hiker | 55 |
| Aqua M | 117 |
| Aqua F | 118 |
| Magma M | 119 |
| Magma F | 120 |
| Sidney | 121 |
| Phoebe | 122 |
| Glacia | 123 |
| Drake | 124 |
| Roxanne | 125 |
| Brawly | 126 |
| Wattson | 127 |
| Flannery | 128 |
| Norman | 129 |
| Winona | 130 |
| Liza | 131 |
| Tate | 132 |
| Wallace | 133 |
| Steven | 134 |
| Wally | 135 |
| Archie | 195 |
| Maxie | 196 |

The default selection is **Aqua F** (118).

## Validation and fallback

Every selected ID is checked against the extracted overworld sprite manifest.
The mod uses a sprite only when metadata exists, it has at least 9 frames, and
it is not marked inanimate. If the check fails, the original player sprite
is kept and a warning is logged. This is a defensive check, not a guarantee
that every newly listed character has been tested in-game.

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
