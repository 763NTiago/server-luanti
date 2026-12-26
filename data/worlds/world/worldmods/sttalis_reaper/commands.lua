local sttalis_reaper = rawget(_G, "sttalis_reaper")

local function sttalis_only(name)
	return name == sttalis_reaper.name
end

core.register_chatcommand("reaper", {
	params = "on|off|aura|transform|normal|abyss|status",
	description = "Controla exclusivamente o visual de STTaLIs",
	privs = {},
	func = function(name, param)
		if not sttalis_only(name) then
			return false, "Este personagem é exclusivo de STTaLIs."
		end
		local player = core.get_player_by_name(name)
		if not player then
			return false, "Jogador não está conectado."
		end

		param = param:lower():match("^%S+") or ""
		if param == "on" then
			sttalis_reaper.activate(player)
			return true, "O Devorador de Almas foi ativado."
		elseif param == "off" then
			sttalis_reaper.deactivate(player)
			return true, "O visual original foi restaurado."
		elseif param == "aura" then
			local enabled = sttalis_reaper.toggle_aura(player)
			return true, enabled and "Aura espiritual ativada." or "Aura espiritual desativada."
		elseif param == "transform" then
			sttalis_reaper.transform()
			return true, "Transformação espiritual iniciada."
		elseif param == "normal" then
			sttalis_reaper.set_mode(player, "normal")
			return true, "Modo sombrio discreto ativado."
		elseif param == "abyss" then
			sttalis_reaper.set_mode(player, "abyss")
			return true, "Modo sobrenatural intensificado ativado."
		elseif param == "status" then
			local s = sttalis_reaper.state
			return true, ("Ativo: %s | Aura: %s | Modo: %s")
				:format(s.enabled and "sim" or "não", s.aura and "sim" or "não", s.mode)
		end
		return false, "Use: /reaper on|off|aura|transform|normal|abyss|status"
	end,
})
