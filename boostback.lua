require 'rocket_equation'

---@param from_lat number
---@param from_lon number
---@param to_lat number
---@param to_lon number
---@return number
function Coord_angle_to(from_lat, from_lon, to_lat, to_lon)
	local lat = to_lat - from_lat
	local lon = to_lon - from_lon
	return math.deg(math.atan(lon, lat))
end

---@param from_lat number
---@param from_lon number
---@param to_lat number
---@param to_lon number
---@return number
function Coord_dist(from_lat, from_lon, to_lat, to_lon)
	local lat = to_lat - from_lat
	local lon = to_lon - from_lon
	return math.sqrt(lon * lon + lat * lat)
end

---@return number pitch
---@return number heading
function Get_pitch_heading_retrograde()
	local v = Scale(VESSEL:velocity(RF), -1)
	v = Normalize(v)
	v = SP.transform_direction(v, RF, VESSEL.surface_reference_frame)

	local heading = math.deg(math.atan(v[3], v[2]))
	local pitch = math.deg(math.asin(v[1]))

	return pitch, heading
end

local last_dist = 99999

---@param pad_lat number
---@param pad_alt number
---@param alt_offset number
---@param pad_lon number
function Return_to_pad(pad_lat, pad_alt, alt_offset, pad_lon)
	local drawing = CONN.drawing
	local target = drawing.add_sphere({0, 0, 0}, 500, RF, true)
	target.color = STD_LIB.ColorRGB(1, 0, 0)

	CONTROL.throttle = 0.1
	CONTROL.rcs = true

	local throttle = 0.1

	-- Boostback
	while true do
		local pos = Get_landing_location(VESSEL, pad_alt + alt_offset, 2, 300)
		target.center = pos

		local lat = BODY:latitude_at_position(pos, RF)
		local lon = BODY:longitude_at_position(pos, RF)

		AP:target_pitch_and_heading(-30, Coord_angle_to(lat, lon, pad_lat, pad_lon))

		local dist = Coord_dist(lat, lon, pad_lat, pad_lon)
		print(dist)

		if dist < 4 then
			CONTROL.brakes = true
		end

		if AP.error < 5 then
			throttle = 1
		end

		if dist < 0.3 then
			throttle = 0.2
		end

		if dist < 0.2 and last_dist < dist then
			break
		end
		last_dist = dist

		CONTROL.throttle = throttle
		SOCKET.sleep(0.1)
	end

	target.radius = 50
	CONTROL.throttle = 0
	print("returning")

	-- Glide back
	while FLIGHT.mean_altitude > 3000 do
		local pos = Get_landing_location(VESSEL, pad_alt + alt_offset, 2, 300)
		target.center = pos

		local lat = BODY:latitude_at_position(pos, RF)
		local lon = BODY:longitude_at_position(pos, RF)

		local lat_error = pad_lat - lat
		local lon_error = pad_lon - lon

		print(lat_error, lon_error)

		local pitch, heading = Get_pitch_heading_retrograde()
		local pitch_target = math.min(pitch + lon_error * 1500, 90)
		local heading_target = heading + lat_error * 2500

		AP:target_pitch_and_heading(pitch_target, heading_target)

		print("heading", heading, heading_target)
		print("pitch  ", pitch, pitch_target)
		SOCKET.sleep(0.1)
	end

	CONTROL.rcs = false
	CONTROL.gear = true

	-- Landing burn
	while FLIGHT.vertical_speed < -25 do
		local pos, t, vel = Get_landing_location(VESSEL, pad_alt - 8, 2, 300)
		target.center = pos

		local dv = Len(vel)
		local burn_time = Get_burn_time_vessel(dv, VESSEL)
		if burn_time - 1 > t then
			CONTROL.throttle = 1
			AP:reset()
			AP.engaged = true
		end

		local pad_dist = Coord_dist(FLIGHT.latitude, FLIGHT.longitude, pad_lat, pad_lon)

		local v = Scale(VESSEL:velocity(RF), -1)
		v = SP.transform_direction(v, RF, VESSEL.surface_reference_frame)
		local hor_vel = math.sqrt(v[2] ^ 2 + v[3] ^ 2)
		v = Normalize(v)
		print(hor_vel, pad_dist)

		-- kinda weird but it works ig
		local p_scale = math.min(math.max(pad_dist ^ 2 * hor_vel * 70, 1.1), 2)
		print(p_scale)
		local heading = math.deg(math.atan(v[3], v[2]))
		local pitch = math.deg(math.asin(v[1]))
		if pitch < 82 then
			pitch = (90 - pitch) * p_scale + 90
		else
			pitch = 90
		end

		AP:target_pitch_and_heading(pitch, heading)

		SOCKET.sleep(0.1)
	end

	CONTROL.throttle = 0
	require 'hover'
	CONTROL.throttle = 0
end
