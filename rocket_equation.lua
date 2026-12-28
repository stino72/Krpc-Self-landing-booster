---@param isp number
---@param wet_mass number
---@param dry_mass number
---@return number
function Get_delta_v(isp, wet_mass, dry_mass)
	return isp * STD_GRAV * math.log(wet_mass / dry_mass)
end


---@param delta_v number
---@param isp number
---@param thrust number
---@param wet_mass number
---@return number
function Get_burn_time(delta_v, isp, thrust, wet_mass)
	if isp == 0 or thrust == 0 or delta_v == 0 then
		return 0
	end

	local ve = isp * STD_GRAV
	local m1 = 1 - math.exp(-(delta_v / ve))
	return wet_mass * ve / thrust * m1
end


---@param delta_v number
---@param vessel Vessel
---@return number
function Get_burn_time_vessel(delta_v, vessel)
	local total = 0

	local stage_count = #vessel.stages
	for i = stage_count, 1, -1 do
		local stage = vessel.stages[i]

		local dv = math.min(stage.delta_v, delta_v)
		local isp = stage.specific_impulse
		local thrust = stage.thrust
		local m0 = stage.start_mass

		total = total + Get_burn_time(dv, isp, thrust, m0)
		delta_v = delta_v - dv

		if delta_v <= 0 then break end
	end

	return total
end


---@param node Node
---@param vessel Vessel
---@return number
function Get_burn_time_node(node, vessel)
	return Get_burn_time_vessel(node.remaining_delta_v, vessel)
end

