-- 3G Player Sprite Changer
-- Experimental Ruby/Sapphire sprite selector.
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

  -- These are known Ruby/Sapphire overworld graphics IDs. The option value
  -- is read at runtime, so changing it in the in-game mod manager takes
  -- effect without editing this file.
  local SPRITES = {
    { "Boy 1", 7 },
    { "Aqua M", 117 },
    { "Aqua F", 118 },
    { "Magma M", 119 },
  }

  local choices = {}
  for _, sprite in ipairs(SPRITES) do
    choices[#choices + 1] = { sprite[1], sprite[2] }
  end

  mod.options:define({
    {
      key = "player_sprite",
      type = "choice",
      label = "PLAYER SPRITE",
      default = 118,
      choices = choices,
    },
  })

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
    local replacement = tonumber(mod.options:get("player_sprite"))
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

  mod.log:info("3G Player Sprite Changer loaded (sprite selector enabled)")
end
