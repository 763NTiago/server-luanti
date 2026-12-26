local sttalis_reaper = rawget(_G, "sttalis_reaper")

local active_transform = {}
local aura_last = {}

local function emit_at(pos, amount, radius, spirit)
	local base = spirit and sttalis_reaper.mode_spirit or "#15151C"
	core.add_particlespawner({
		amount = amount,
		time = 0.35,
		minpos = vector.new(pos.x - radius, pos.y + 0.15, pos.z - radius),
		maxpos = vector.new(pos.x + radius, pos.y + 1.55, pos.z + radius),
		minvel = vector.new(-0.10, 0.18, -0.10),
		maxvel = vector.new(0.10, 0.48, 0.10),
		minacc = vector.new(0, 0.02, 0),
		maxacc = vector.new(0, 0.10, 0),
		minexptime = 0.7,
		maxexptime = 1.5,
		minsize = 0.18,
		maxsize = spirit and 0.50 or 0.34,
		texture = spirit and "sttalis_spirit.png" or "sttalis_smoke.png",
		glow = spirit and 8 or 2,
		collisiondetection = false,
	})
end

core.register_globalstep(function(dtime)
	if not core.get_player_by_name then
		return
	end
	local player = core.get_player_by_name(sttalis_reaper.name)
	if not player or not player:is_valid() then
		return
	end
	local state = sttalis_reaper.state
	if not state or not state.enabled or not state.aura then
		return
	end
	local now = core.get_us_time and core.get_us_time() or 0
	local last = aura_last[sttalis_reaper.name] or 0
	if now - last < 900000 then
		return
	end
	aura_last[sttalis_reaper.name] = now
	local pos = player:get_pos()
	if state.mode == "abyss" then
		emit_at(pos, 5, 0.50, true)
	else
		emit_at(pos, 3, 0.38, false)
	end
end)

function sttalis_reaper.transform()
	local player = core.get_player_by_name(sttalis_reaper.name)
	if not player then
		return
	end
	active_transform[sttalis_reaper.name] = true
	for i = 1, 3 do
		core.after(i * 0.12, function()
			local current = core.get_player_by_name(sttalis_reaper.name)
			if current then
				emit_at(current:get_pos(), 18, 0.70, true)
			end
		end)
	end
	core.after(1.0, function()
		active_transform[sttalis_reaper.name] = nil
	end)
end
