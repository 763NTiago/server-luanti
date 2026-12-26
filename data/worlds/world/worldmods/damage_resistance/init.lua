local damage_reduction = {
	IsisTalia = 0.60,
	TaisEloa = 0.50,
	Rangel = 0.40,
	STTaLIs = 0.90,
}

core.log("action", "[damage_resistance] Loaded")

core.register_on_player_hpchange(function(player, hp_change)
	if hp_change >= 0 then
		return hp_change
	end

	local reduction = damage_reduction[player:get_player_name()]
	if reduction then
		return hp_change * (1 - reduction)
	end

	return hp_change
end, true)
