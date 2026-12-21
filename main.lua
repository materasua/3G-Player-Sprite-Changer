-- 3G Player Sprite Changer
-- Experimental Ruby/Sapphire prototype.
--
-- The engine still owns movement, facing, walk phase and frame selection.
-- This mod changes only the graphics ID returned for the player, allowing
-- OwSprites.pose() and OwSprites.draw() to keep handling the animation.

return function(mod)
  local ok, OwSprites = pcall(require, "src.core.game3.ow_sprites")
  if not ok or type(OwSprites) ~= "table"
      or type(OwSprites.playerGraphicsId) ~= "function" then
    mod.log:warn("Could not access the Gen 3 overworld sprite module: %s",
      tostring(OwSprites))
    return
  end

  -- Set this to a graphicsId from the extracted overworld sprite manifest
  -- to test a specific NPC. The sprite must have at least 9 frames for the
  -- standard four-direction walking animation.
  -- nil uses the opposite-gender NORMAL player avatar as a safe first test.
  local REPLACEMENT_GRAPHICS_ID = nil

  local originalPlayerGraphicsId = OwSprites.playerGraphicsId
  local warnedInvalidId = false

  local function hasWalkingFrames(graphicsId)
    graphicsId = tonumber(graphicsId)
    if not graphicsId then return false end

    local avatars = OwSprites.avatars()
    local manifest = OwSprites._manifest
    local sprites = manifest and manifest.sprites
    local meta = sprites and (sprites[graphicsId] or sprites[tostring(graphicsId)])
    return meta ~= nil and (tonumber(meta.frameCount) or 0) >= 9
      and meta.inanimate ~= true
  end

  OwSprites.playerGraphicsId = function(game, player)
    if REPLACEMENT_GRAPHICS_ID ~= nil then
      if hasWalkingFrames(REPLACEMENT_GRAPHICS_ID) then
        return tonumber(REPLACEMENT_GRAPHICS_ID)
      end
      if not warnedInvalidId then
        mod.log:warn("Replacement graphics ID %s is missing or has no walking frames",
          tostring(REPLACEMENT_GRAPHICS_ID))
        warnedInvalidId = true
      end
      return originalPlayerGraphicsId(game, player)
    end

    -- First proof of concept: use the other gender's normal player avatar.
    -- This confirms the hook and walking-frame pipeline before selecting an
    -- NPC graphicsId from the extracted Ruby/Sapphire manifest.
    local P = player or package.loaded["src.core.game3.player"]
    local save = game and game.save
    local session = game and game.session
    local gender = (session and session.gender)
      or (save and (save.gender or (save.player and save.player.gender)))
    local isFemale = gender == "female" or gender == "F" or gender == 1

    if gender ~= nil then
      local avatars = OwSprites.avatars()
      if avatars then
        local state = OwSprites.avatarState(P)
        local alternate = OwSprites.avatarGraphicsId(state, not isFemale, avatars)
        if hasWalkingFrames(alternate) then return alternate end
      end
    end

    return originalPlayerGraphicsId(game, player)
  end

  mod.log:info("3G Player Sprite Changer loaded (experimental sprite hook)")
end
