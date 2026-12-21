-- 3G Player Sprite Changer
-- Experimental Ruby/Sapphire sprite selector with category-based options.
--
-- The engine keeps control of movement, facing, walk phase and frame
-- selection. This mod only changes the graphics ID used for the player.

return function(mod)
  local ok, OwSprites = pcall(require, "src.core.game3.ow_sprites")
  if not ok or type(OwSprites) ~= "table"
      or type(OwSprites.playerGraphicsId) ~= "function" then
    mod.log:warn("Could not access the Gen 3 overworld sprite module: %s",
      tostring(OwSprites))
    return
  end

  -- IDs follow pret/pokeruby Ruby/Sapphire object-event graphics constants.
  -- Each category gets its own choice row, shown only while selected.
  -- Runtime metadata checks reject sprites without walking-frame data.
  local CATEGORIES = {
    { "Players", "players", "sprite_players", 0, {
      { "Brendan", 0 }, { "May", 89 },
    } },
    { "Rivals and main characters", "main", "sprite_main", 100, {
      { "Rival B", 100 }, { "Rival M", 105 }, { "Birch", 64 },
      { "Wally", 135 }, { "Steven", 134 },
    } },
    { "Generic trainers", "trainers", "sprite_trainers", 7, {
      { "Boy 1", 7 }, { "Girl 1", 8 }, { "Boy 2", 9 }, { "Girl 2", 10 },
      { "Camper", 31 }, { "Picnicker", 32 }, { "Youngster", 35 },
      { "Bug Catcher", 36 }, { "Hex Maniac", 40 }, { "Swimmer M", 42 },
      { "Swimmer F", 43 }, { "Beauty", 45 }, { "Lass", 47 },
      { "Gentleman", 48 }, { "Sailor", 49 }, { "Fisherman", 50 },
      { "Hiker", 55 },
    } },
    { "Other residents", "residents", "sprite_residents", 16, {
      { "Little Boy 1", 5 }, { "Little Girl 1", 6 },
      { "Little Boy 2", 11 }, { "Little Girl 2", 12 },
      { "Boy 3", 13 }, { "Girl 3", 14 }, { "Boy 4", 15 },
      { "Woman 1", 16 }, { "Fat Man", 17 }, { "Woman 2", 18 },
      { "Man 1", 19 }, { "Woman 3", 20 }, { "Old Man 1", 21 },
      { "Old Woman 1", 22 }, { "Man 2", 23 }, { "Woman 4", 24 },
      { "Man 3", 25 }, { "Woman 5", 26 }, { "Cook", 27 },
      { "Woman 6", 28 }, { "Old Man 2", 29 }, { "Old Woman 2", 30 },
      { "Man 4", 33 }, { "Woman 7", 34 }, { "Psychic M", 37 },
      { "School Kid M", 38 }, { "Maniac", 39 }, { "Woman 8", 41 },
      { "Black Belt", 44 }, { "Scientist 1", 46 },
      { "Running Triathlete M", 51 }, { "Running Triathlete F", 52 },
      { "Tuber F", 53 }, { "Tuber M", 54 }, { "Cycling Triathlete M", 56 },
      { "Cycling Triathlete F", 57 }, { "Nurse", 58 },
      { "Man 5", 65 }, { "Man 6", 66 }, { "Reporter M", 67 },
      { "Reporter F", 68 }, { "Bard", 69 }, { "Hipster", 70 },
      { "Trader", 71 }, { "Storyteller", 72 }, { "Giddy", 73 },
      { "Teala", 85 }, { "Artist", 99 }, { "Cameraman", 110 },
      { "Scientist 2", 115 }, { "Man 7", 116 }, { "Little Boy 3", 136 },
      { "Hot Springs Old Woman", 139 }, { "Boy 5", 189 },
      { "Contest Judge", 190 }, { "Mom", 215 },
      { "Link Brendan", 216 }, { "Link May", 217 },
    } },
    { "Team Aqua", "aqua", "sprite_aqua", 118, {
      { "Aqua M", 117 }, { "Aqua F", 118 }, { "Archie", 195 },
    } },
    { "Team Magma", "magma", "sprite_magma", 119, {
      { "Magma M", 119 }, { "Magma F", 120 }, { "Maxie", 196 },
    } },
    { "Elite Four", "elite_four", "sprite_elite_four", 121, {
      { "Sidney", 121 }, { "Phoebe", 122 }, { "Glacia", 123 }, { "Drake", 124 },
    } },
    { "Gym Leaders", "gym_leaders", "sprite_gym_leaders", 125, {
      { "Roxanne", 125 }, { "Brawly", 126 }, { "Wattson", 127 },
      { "Flannery", 128 }, { "Norman", 129 }, { "Winona", 130 },
      { "Liza", 131 }, { "Tate", 132 }, { "Wallace", 133 },
    } },
    { "Pokémon", "pokemon", "sprite_pokemon", 98, {
      { "Poochyena", 98 }, { "Latias", 187 }, { "Latios", 188 },
      { "Kyogre 1", 197 }, { "Groudon 1", 198 },
      { "Regirock", 200 }, { "Regice", 201 }, { "Registeel", 202 },
      { "Skitty", 203 }, { "Kecleon 1", 204 },
      { "Kyogre 2", 205 }, { "Groudon 2", 206 },
      { "Rayquaza", 207 }, { "Zigzagoon", 208 }, { "Pikachu", 209 },
      { "Azumarill", 210 }, { "Wingull", 211 }, { "Kecleon 2", 212 },
      { "Azurill", 214 },
    } },
  }

  local categoryChoices = {}
  local schema = {
    {
      key = "category",
      type = "choice",
      label = "CATEGORY",
      default = "aqua",
      choices = categoryChoices,
    },
  }

  for _, category in ipairs(CATEGORIES) do
    categoryChoices[#categoryChoices + 1] = { category[1], category[2] }
    local choices = {}
    for _, sprite in ipairs(category[5]) do
      choices[#choices + 1] = { sprite[1], sprite[2] }
    end
    schema[#schema + 1] = {
      key = category[3],
      type = "choice",
      label = "CHARACTER",
      default = category[4],
      choices = choices,
      visible_if = { key = "category", equals = category[2] },
    }
  end

  mod.options:define(schema)

  local originalPlayerGraphicsId = OwSprites.playerGraphicsId
  local warnedInvalidId

  local function hasWalkingFrames(graphicsId)
    graphicsId = tonumber(graphicsId)
    if not graphicsId then return false end

    local manifest = OwSprites._manifest
    local sprites = manifest and manifest.sprites
    local meta = sprites and (sprites[graphicsId] or sprites[tostring(graphicsId)])
    return meta ~= nil and (tonumber(meta.frameCount) or 0) >= 9
      and meta.inanimate ~= true
  end

  OwSprites.playerGraphicsId = function(game, player)
    local selectedCategory = mod.options:get("category") or "aqua"
    local selectedKey = "sprite_aqua"
    for _, category in ipairs(CATEGORIES) do
      if category[2] == selectedCategory then
        selectedKey = category[3]
        break
      end
    end

    local replacement = tonumber(mod.options:get(selectedKey))
    if replacement and hasWalkingFrames(replacement) then
      warnedInvalidId = nil
      return replacement
    end

    if not warnedInvalidId then
      mod.log:warn("Selected player sprite %s is unavailable or has no walking frames; keeping the original sprite",
        tostring(replacement))
      warnedInvalidId = true
    end
    return originalPlayerGraphicsId(game, player)
  end

  mod.log:info("3G Player Sprite Changer loaded (expanded category selector)")
end
