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

  -- Graphics IDs follow the Ruby/Sapphire object-event graphics constants.
  -- Each category gets its own choice row, shown only while selected.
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

  mod.log:info("3G Player Sprite Changer loaded (category-based selector)")
end
