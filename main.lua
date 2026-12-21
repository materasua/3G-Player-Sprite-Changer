-- 3G Player Sprite Changer
-- Experimental Ruby/Sapphire sprite selector: category > sex > character.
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
  -- Each category has its own sex selector and character selector. Unique
  -- sex values prevent hidden rows from becoming visible across categories.
  local CATEGORIES = {
    {
      label = "Players", key = "players",
      sexes = {
        { label = "Male", value = "players_male", option = "sex_players", default = 0,
          sprites = { { "Brendan", 0 } } },
        { label = "Female", value = "players_female", option = "sex_players", default = 89,
          sprites = { { "May", 89 } } },
      },
    },
    {
      label = "Rivals and main characters", key = "main",
      sexes = {
        { label = "Male", value = "main_male", option = "sex_main", default = 100,
          sprites = { { "Rival Brendan", 100 }, { "Birch", 64 }, { "Wally", 135 }, { "Steven", 134 } } },
        { label = "Female", value = "main_female", option = "sex_main", default = 105,
          sprites = { { "Rival May", 105 } } },
      },
    },
    {
      label = "Generic trainers", key = "trainers",
      sexes = {
        { label = "Male", value = "trainers_male", option = "sex_trainers", default = 7,
          sprites = {
            { "Boy 1", 7 }, { "Boy 2", 9 }, { "Camper", 31 }, { "Youngster", 35 },
            { "Bug Catcher", 36 }, { "Swimmer M", 42 }, { "Gentleman", 48 },
            { "Sailor", 49 }, { "Fisherman", 50 }, { "Hiker", 55 },
          } },
        { label = "Female", value = "trainers_female", option = "sex_trainers", default = 8,
          sprites = {
            { "Girl 1", 8 }, { "Girl 2", 10 }, { "Picnicker", 32 }, { "Hex Maniac", 40 },
            { "Swimmer F", 43 }, { "Beauty", 45 }, { "Lass", 47 },
          } },
      },
    },
    {
      label = "Other residents", key = "residents",
      sexes = {
        { label = "Male", value = "residents_male", option = "sex_residents", default = 5,
          sprites = {
            { "Little Boy 1", 5 }, { "Little Boy 2", 11 }, { "Boy 3", 13 }, { "Boy 4", 15 },
            { "Fat Man", 17 }, { "Man 1", 19 }, { "Man 2", 23 }, { "Man 3", 25 },
            { "Cook", 27 }, { "Old Man 2", 29 }, { "Man 4", 33 }, { "Psychic M", 37 },
            { "School Kid M", 38 }, { "Maniac", 39 }, { "Black Belt", 44 },
            { "Scientist 1", 46 }, { "Running Triathlete M", 51 }, { "Tuber M", 54 },
            { "Cycling Triathlete M", 56 }, { "Man 5", 65 }, { "Man 6", 66 },
            { "Reporter M", 67 }, { "Bard", 69 }, { "Hipster", 70 }, { "Trader", 71 },
            { "Storyteller", 72 }, { "Giddy", 73 }, { "Cameraman", 110 },
            { "Scientist 2", 115 }, { "Man 7", 116 }, { "Contest Judge", 190 },
            { "Link Brendan", 216 },
          } },
        { label = "Female", value = "residents_female", option = "sex_residents", default = 6,
          sprites = {
            { "Little Girl 1", 6 }, { "Little Girl 2", 12 }, { "Girl 3", 14 },
            { "Woman 1", 16 }, { "Woman 2", 18 }, { "Woman 3", 20 },
            { "Old Woman 1", 22 }, { "Woman 4", 24 }, { "Woman 5", 26 },
            { "Woman 6", 28 }, { "Old Woman 2", 30 }, { "Woman 7", 34 },
            { "Woman 8", 41 }, { "Running Triathlete F", 52 }, { "Tuber F", 53 },
            { "Cycling Triathlete F", 57 }, { "Nurse", 58 }, { "Reporter F", 68 },
            { "Teala", 85 }, { "Artist", 99 }, { "Hot Springs Old Woman", 139 },
            { "Mom", 215 }, { "Link May", 217 },
          } },
      },
    },
    {
      label = "Team Aqua", key = "aqua", defaultSex = "aqua_female",
      sexes = {
        { label = "Male", value = "aqua_male", option = "sex_aqua", default = 117,
          sprites = { { "Aqua M", 117 }, { "Archie", 195 } } },
        { label = "Female", value = "aqua_female", option = "sex_aqua", default = 118,
          sprites = { { "Aqua F", 118 } } },
      },
    },
    {
      label = "Team Magma", key = "magma",
      sexes = {
        { label = "Male", value = "magma_male", option = "sex_magma", default = 119,
          sprites = { { "Magma M", 119 }, { "Maxie", 196 } } },
        { label = "Female", value = "magma_female", option = "sex_magma", default = 120,
          sprites = { { "Magma F", 120 } } },
      },
    },
    {
      label = "Elite Four", key = "elite_four",
      sexes = {
        { label = "Male", value = "elite_four_male", option = "sex_elite_four", default = 121,
          sprites = { { "Sidney", 121 }, { "Drake", 124 } } },
        { label = "Female", value = "elite_four_female", option = "sex_elite_four", default = 122,
          sprites = { { "Phoebe", 122 }, { "Glacia", 123 } } },
      },
    },
    {
      label = "Gym Leaders", key = "gym_leaders",
      sexes = {
        { label = "Male", value = "gym_leaders_male", option = "sex_gym_leaders", default = 126,
          sprites = { { "Brawly", 126 }, { "Wattson", 127 }, { "Norman", 129 }, { "Tate", 132 }, { "Wallace", 133 } } },
        { label = "Female", value = "gym_leaders_female", option = "sex_gym_leaders", default = 125,
          sprites = { { "Roxanne", 125 }, { "Flannery", 128 }, { "Winona", 130 }, { "Liza", 131 } } },
      },
    },
    {
      label = "Pokémon", key = "pokemon",
      sexes = {
        { label = "No distinction", value = "pokemon_unspecified", option = "sex_pokemon", default = 98,
          sprites = {
            { "Poochyena", 98 }, { "Latias", 187 }, { "Latios", 188 },
            { "Kyogre 1", 197 }, { "Groudon 1", 198 }, { "Regirock", 200 },
            { "Regice", 201 }, { "Registeel", 202 }, { "Skitty", 203 },
            { "Kecleon 1", 204 }, { "Kyogre 2", 205 }, { "Groudon 2", 206 },
            { "Rayquaza", 207 }, { "Zigzagoon", 208 }, { "Pikachu", 209 },
            { "Azumarill", 210 }, { "Wingull", 211 }, { "Kecleon 2", 212 },
            { "Azurill", 214 },
          } },
      },
    },
  }

  -- Exactly three option rows. Their choices tables are updated in place
  -- when CATEGORY or SEX changes; the manager reads these tables live.
  local categoryChoices, sexChoices, characterChoices = {}, {}, {}
  local schema = {
    {
      key = "category", type = "choice", label = "CATEGORY",
      default = "aqua", choices = categoryChoices,
    },
    {
      key = "sex", type = "choice", label = "SEX",
      default = "female", choices = sexChoices,
      visible_if = { key = "category", not_equals = "__never__" },
    },
    {
      key = "character", type = "choice", label = "CHARACTER",
      default = 118, choices = characterChoices,
      visible_if = { key = "sex", not_equals = "__never__" },
    },
    {
      key = "surf_boat", type = "toggle",
      label = "USE MR. BRINEY'S BOAT WHILE SURFING",
      default = false,
    },
  }

  local function replaceChoices(target, source)
    for i = #target, 1, -1 do target[i] = nil end
    for i, choice in ipairs(source) do target[i] = choice end
  end

  local function findCategory(key)
    for _, category in ipairs(CATEGORIES) do
      if category.key == key then return category end
    end
  end

  local function findSex(category, sexKey)
    if not category then return nil end
    for _, sex in ipairs(category.sexes) do
      local normalized = sex.label == "Male" and "male"
        or sex.label == "Female" and "female" or "none"
      if normalized == sexKey then return sex end
    end
  end

  local function effectiveSexKey(category, requested)
    if findSex(category, requested) then return requested end
    local first = category and category.sexes[1]
    if not first then return nil end
    return first.label == "Male" and "male"
      or first.label == "Female" and "female" or "none"
  end

  local function refreshSexChoices(category)
    local choices = {}
    for _, sex in ipairs(category and category.sexes or {}) do
      local value = sex.label == "Male" and "male"
        or sex.label == "Female" and "female" or "none"
      choices[#choices + 1] = { sex.label, value }
    end
    replaceChoices(sexChoices, choices)
  end

  local function refreshCharacterChoices(category, sexKey)
    local sex = findSex(category, sexKey)
    local choices = {}
    for _, sprite in ipairs(sex and sex.sprites or {}) do
      choices[#choices + 1] = { sprite[1], sprite[2] }
    end
    replaceChoices(characterChoices, choices)
  end

  for _, category in ipairs(CATEGORIES) do
    categoryChoices[#categoryChoices + 1] = { category.label, category.key }
  end

  mod.options:define(schema)

  local function refreshDependentChoices()
    local category = findCategory(mod.options:get("category") or "aqua")
    refreshSexChoices(category)
    local sexKey = effectiveSexKey(category, mod.options:get("sex") or "female")
    refreshCharacterChoices(category, sexKey)
  end

  refreshDependentChoices()
  mod.events:on("mod.options_changed", function(event)
    if type(event) ~= "table" or event.mod ~= mod.id then return end
    if event.key == "category" then
      local category = findCategory(event.value)
      refreshSexChoices(category)
      local sexKey = effectiveSexKey(category, mod.options:get("sex") or "female")
      refreshCharacterChoices(category, sexKey)
    elseif event.key == "sex" then
      local category = findCategory(mod.options:get("category") or "aqua")
      refreshCharacterChoices(category, event.value)
    end
  end)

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

  local SURF_BOAT_GRAPHICS_ID = 88
  local warnedMissingSurfBoat = false
  local loggedSurfBoat = false
  local loggedInactiveSurfState = false

  local function hasSurfBoatSprite()
    -- The boat is an object sprite, not a walking character. Do not apply
    -- the human-sprite inanimate/frame-count filter to it.
    local manifest = OwSprites._manifest
    local sprites = manifest and manifest.sprites
    local meta = sprites and (sprites[SURF_BOAT_GRAPHICS_ID]
      or sprites[tostring(SURF_BOAT_GRAPHICS_ID)])
    return meta ~= nil and (tonumber(meta.frameCount) or 0) >= 1
  end

  local function optionEnabled(value)
    return value == true or value == 1 or value == "true"
  end

  OwSprites.playerGraphicsId = function(game, player)
    local P = player or package.loaded["src.core.game3.player"]
    local save = game and game.save
    local session = game and game.session
    -- The live Player module is authoritative during movement; save/session
    -- flags are fallbacks for builds where the avatar state is mirrored there.
    local isSurfing = (P and (P.surfing == true or P.surfHopping == true
      or P.dismounting == true))
      or (save and save.surfing == true)
      or (session and session.surfing == true)

    -- Independent override: the selected walking character remains untouched.
    if optionEnabled(mod.options:get("surf_boat")) then
      if isSurfing then
        if hasSurfBoatSprite() then
          warnedMissingSurfBoat = false
          loggedInactiveSurfState = false
          if not loggedSurfBoat then
            mod.log:info("Surf boat override active (graphics ID %d)", SURF_BOAT_GRAPHICS_ID)
            loggedSurfBoat = true
          end
          return SURF_BOAT_GRAPHICS_ID
        end
        if not warnedMissingSurfBoat then
          mod.log:warn("Surf boat enabled and Surf detected, but graphics ID %d is absent from the overworld manifest", SURF_BOAT_GRAPHICS_ID)
          warnedMissingSurfBoat = true
        end
      elseif not loggedInactiveSurfState then
        mod.log:warn("Surf boat option is ON, but no Surf state was detected (player=%s, save=%s, session=%s)",
          tostring(P and (P.surfing or P.surfHopping or P.dismounting)),
          tostring(save and save.surfing), tostring(session and session.surfing))
        loggedInactiveSurfState = true
      end
    else
      loggedSurfBoat = false
      loggedInactiveSurfState = false
    end

    local selectedCategory = findCategory(mod.options:get("category") or "aqua")
    local selectedSex = effectiveSexKey(selectedCategory, mod.options:get("sex") or "female")
    local sex = findSex(selectedCategory, selectedSex)
    local selectedId = tonumber(mod.options:get("character"))
    if sex then
      local found = false
      for _, sprite in ipairs(sex.sprites) do
        if sprite[2] == selectedId then found = true break end
      end
      if not found and sex.sprites[1] then selectedId = sex.sprites[1][2] end
    end

    if selectedId and hasWalkingFrames(selectedId) then
      warnedInvalidId = nil
      return selectedId
    end

    if not warnedInvalidId then
      mod.log:warn("Selected player sprite %s is unavailable or has no walking frames; keeping the original sprite",
        tostring(selectedId))
      warnedInvalidId = true
    end
    return originalPlayerGraphicsId(game, player)
  end

  mod.log:info("3G Player Sprite Changer loaded (category > sex > character, with optional Surf boat)")
end
