# 3G Player Sprite Changer

Experimental Gen 3 Recomp mod for changing the controlled player's overworld
sprite in Pokémon Ruby and Sapphire.

## Version 0.5.0 — expanded character and Pokémon selection

Open the in-game mod manager (F10), select this mod, then open **OPTIONS**.
Choose a category, then select a character from the second option.

| Category | Contents |
| --- | --- |
| Players | Brendan, May |
| Rivals and main characters | Rival Brendan, Rival May, Birch, Wally, Steven |
| Generic trainers | Boy 1/2, Girl 1/2, Camper, Picnicker, Youngster, Bug Catcher, Hex Maniac, Swimmers, Beauty, Lass, Gentleman, Sailor, Fisherman, Hiker |
| Other residents | Children, men, women, older residents, specialists, service staff and other named overworld human characters |
| Team Aqua | Aqua M, Aqua F, Archie |
| Team Magma | Magma M, Magma F, Maxie |
| Elite Four | Sidney, Phoebe, Glacia, Drake |
| Gym Leaders | Roxanne, Brawly, Wattson, Flannery, Norman, Winona, Liza, Tate, Wallace |
| Pokémon | Poochyena, Latias, Latios, Kyogre, Groudon, Regirock, Regice, Registeel, Skitty, Kecleon, Rayquaza, Zigzagoon, Pikachu, Azumarill, Wingull, Azurill |

The default category remains **Team Aqua**, with **Aqua F** selected.

## Validation and fallback

Every selected ID is checked against the extracted overworld sprite manifest.
The mod uses a sprite only when metadata exists, it has at least 9 frames, and
it is not marked inanimate. If the check fails, the original player sprite
is kept and a warning is logged. The metadata check is only a preliminary
filter; it does not prove that every new character or Pokémon has been
visually validated in-game. Some Pokémon may have unusual movement or
animation frames and need individual testing.

Graphics IDs are based on the Ruby/Sapphire object-event graphics constants
in pret/pokeruby. Only human characters and Pokémon are included; objects,
vehicles, dolls, decorations and scenery are excluded.

## Scope

- Ruby and Sapphire only.
- Replaces only the controlled player's overworld sprite.
- The engine continues to handle movement, facing and animation timing.
- Does not change NPCs, bike, surfing, fishing or battle sprites.
- Uses the internal `src.core.game3.ow_sprites` module and requests
  `engine_internals`; internal APIs may change between engine revisions.

The `Experimental` branch is for testing. The `main` branch remains unchanged.
