local allowed_players = {
	IsisTalia = true,
	TaisEloa = true,
	Rangel = true,
	Lulu = true,
	STTaLIs = true,
}

local storage = core.get_mod_storage()
local saved_players = storage:get_string("allowed_players")
if saved_players ~= "" then
	local restored = core.deserialize(saved_players)
	if type(restored) ~= "table" then
		error("Invalid saved family player list")
	end
	for name, allowed in pairs(restored) do
		if type(name) == "string" and allowed == true then
			allowed_players[name] = true
		end
	end
else
	storage:set_string("allowed_players", core.serialize(allowed_players))
end

local skin_texture = "family_access_sttalis.png"
mcl_skins.register_simple_skin({texture = skin_texture})

core.log("action", "[family_access] Loaded")

core.register_chatcommand("addplayer", {
	params = "<nome> <senha>",
	description = "Cria uma conta e libera o acesso ao servidor",
	privs = {server = true},
	func = function(caller, param)
		local name, password = param:match("^(%S+)%s+(%S+)$")
		if not name or #name > 20 or not name:match("^[A-Za-z0-9_-]+$") then
			return false, "Use /addplayer <nome_sem_espacos> <senha>."
		end
		if allowed_players[name] or core.get_auth_handler().get_auth(name) then
			return false, "Essa conta já existe ou já está autorizada."
		end

		core.set_player_password(name, core.get_password_hash(name, password))
		core.set_player_privs(name, {interact = true, shout = true, fly = true})
		if not core.get_auth_handler().get_auth(name) then
			error("Failed to create account " .. name)
		end

		allowed_players[name] = true
		storage:set_string("allowed_players", core.serialize(allowed_players))
		core.log("action", "[family_access] " .. caller .. " added player " .. name)
		return true, "Conta criada e acesso liberado para " .. name .. "."
	end,
})

core.register_on_joinplayer(function(player)
	if player:get_player_name() == "STTaLIs" then
		mcl_skins.player_skins[player] = {simple_skins_id = skin_texture}
		mcl_skins.save(player)
		mcl_skins.update_player_skin(player)
		core.log("action", "[family_access] Applied spectral skin to STTaLIs")
	end
end)
