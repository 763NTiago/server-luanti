local sttalis_reaper = rawget(_G, "sttalis_reaper")

sttalis_reaper.mode_spirit = "#83D9FF"
sttalis_reaper.state = sttalis_reaper.load_state()

local function apply_skin(player, enabled)
	local texture = enabled and sttalis_reaper.reaper_skin or sttalis_reaper.normal_skin
	mcl_skins.player_skins[player] = {simple_skins_id = texture}
	mcl_skins.save(player)
	mcl_skins.update_player_skin(player)
end

-- Scale only the native cape, keeping Mineclonia's animated rotation.
local previous_cape = setmetatable({}, {__mode = "k"})
local function set_cape(player, enabled)
	if enabled then
		local current = player:get_bone_override("Cape") or {}
		if not previous_cape[player] then
			previous_cape[player] = current
		end
		player:set_bone_override("Cape", {
			position = current.position,
			rotation = current.rotation,
			scale = {vec = vector.new(1.65, 1.78, 1.15), absolute = false},
		})
	elseif previous_cape[player] then
		player:set_bone_override("Cape", previous_cape[player])
		previous_cape[player] = nil
	end
end

function sttalis_reaper.activate(player)
	if not player or player:get_player_name() ~= sttalis_reaper.name then
		return
	end
	sttalis_reaper.state.enabled = true
	sttalis_reaper.save_state(sttalis_reaper.state)
	apply_skin(player, true)
	set_cape(player, true)
	core.log("action", "[sttalis_reaper] Activated for STTaLIs")
end

function sttalis_reaper.deactivate(player)
	if not player or player:get_player_name() ~= sttalis_reaper.name then
		return
	end
	sttalis_reaper.state.enabled = false
	sttalis_reaper.save_state(sttalis_reaper.state)
	set_cape(player, false)
	apply_skin(player, false)
	core.log("action", "[sttalis_reaper] Deactivated for STTaLIs")
end

function sttalis_reaper.set_mode(player, mode)
	if not player or player:get_player_name() ~= sttalis_reaper.name then
		return false
	end
	sttalis_reaper.state.mode = mode
	sttalis_reaper.save_state(sttalis_reaper.state)
	return true
end

function sttalis_reaper.toggle_aura(player)
	if not player or player:get_player_name() ~= sttalis_reaper.name then
		return false
	end
	sttalis_reaper.state.aura = not sttalis_reaper.state.aura
	sttalis_reaper.save_state(sttalis_reaper.state)
	return sttalis_reaper.state.aura
end

core.register_on_joinplayer(function(player)
	if player:get_player_name() ~= sttalis_reaper.name then
		return
	end
	core.after(0.4, function()
		if not player:is_valid() then
			return
		end
		if sttalis_reaper.state.enabled then
			sttalis_reaper.activate(player)
		else
			sttalis_reaper.deactivate(player)
		end
	end)
end)

core.register_on_respawnplayer(function(player)
	if player:get_player_name() == sttalis_reaper.name and sttalis_reaper.state.enabled then
		core.after(0.2, function()
			if player:is_valid() and sttalis_reaper.state.enabled then
				sttalis_reaper.activate(player)
			end
		end)
	end
end)
