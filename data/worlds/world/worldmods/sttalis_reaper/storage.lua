local sttalis_reaper = rawget(_G, "sttalis_reaper")

local storage = core.get_mod_storage()

function sttalis_reaper.load_state()
	local raw = storage:get_string("state")
	local state = raw ~= "" and core.deserialize(raw) or nil
	if type(state) ~= "table" then
		state = {enabled = true, aura = true, mode = "abyss"}
	end
	state.enabled = state.enabled ~= false
	state.aura = state.aura ~= false
	state.mode = state.mode == "normal" and "normal" or "abyss"
	return state
end

function sttalis_reaper.save_state(state)
	storage:set_string("state", core.serialize({
		enabled = state.enabled,
		aura = state.aura,
		mode = state.mode,
	}))
end
