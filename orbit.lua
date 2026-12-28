
---@param alt number
---@param semi_major_axis number
---@param body CelestialBody
---@return number
function Vis_viva(alt, semi_major_axis, body)
	local inv_sma = 1 / semi_major_axis
	local r = 2 / (alt + body.equatorial_radius)
	return math.sqrt(body.gravitational_parameter * (r - inv_sma))
end


---@param apoapsis number
---@param periapsis number
---@param body CelestialBody?
---@return number
function Get_semi_major_axis(apoapsis, periapsis, body)
	local r = 0
	if body then
		r = body.equatorial_radius
	end

	return (periapsis + apoapsis) / 2 + r
end


---@param vessel Vessel
---@param height number
function Raise_periapsis(vessel, height)
	local orbit = vessel.orbit

	local cur_v = Vis_viva(orbit.apoapsis_altitude,
		orbit.semi_major_axis,
		orbit.body)

	local target_v = Vis_viva(orbit.apoapsis_altitude,
		Get_semi_major_axis(orbit.apoapsis_altitude, height, orbit.body),
		orbit.body)

	local v = target_v - cur_v

	vessel.control:add_node(To_ut(orbit.time_to_apoapsis), v, 0, 0)
end


---@param vessel Vessel
---@param height number
function Raise_apoapsis(vessel, height)
	local orbit = vessel.orbit

	local cur_v = Vis_viva(orbit.periapsis_altitude,
		orbit.semi_major_axis,
		orbit.body)

	local target_v = Vis_viva(orbit.periapsis_altitude,
		Get_semi_major_axis(height, orbit.periapsis_altitude, orbit.body),
		orbit.body)

	local v = target_v - cur_v

	vessel.control:add_node(To_ut(orbit.time_to_periapsis), v, 0, 0)
end
