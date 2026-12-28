local heading = 90

---@class TurnParms
---@field target number
---@field angle number
---@field curve number
local TurnParms = {}
TurnParms.__index = TurnParms

---@type TurnParms[]
local turns = {
	{
		target = 10000,
		angle = 30,
		curve = 1.2,
	},
	{
		target = 30000,
		angle = 25,
		curve = 1.2,
	}
}

local apoapsis_target = 85000

for i = 3, 1, -1 do
	if i == 1 then
		print("Engine ignition")
		VESSEL.control.throttle = 1
		VESSEL.control:activate_next_stage()
	end
	print(string.format("Launch T -%d", i))

	SOCKET.sleep(1)
end

VESSEL.auto_pilot:target_pitch_and_heading(90, heading)
VESSEL.auto_pilot.engaged = true
print("Auto pilot engaged")

VESSEL.control:activate_next_stage()
print("Liftoff")

local last_alt = FLIGHT.mean_altitude
local total_angle = 0

for index, turn in ipairs(turns) do
	while FLIGHT.mean_altitude < turn.target do
		local alt_dif = FLIGHT.mean_altitude - last_alt
		local end_dif = turn.target - last_alt
		local frac = alt_dif / end_dif
		local angle = frac ^ turn.curve * turn.angle + total_angle
		VESSEL.auto_pilot:target_pitch_and_heading(90 - angle, heading)

		-- print("target angle:", 90 - angle)
		Throttle_to_twr(3)
		if VESSEL.orbit.apoapsis_altitude > apoapsis_target then
			break
		end

		SOCKET.sleep(0.05)
	end

	total_angle = total_angle + turn.angle
	last_alt = turn.target
	print("reached altitude target ", index)
end

VESSEL.control.throttle = 1

while VESSEL.orbit.apoapsis_altitude < apoapsis_target do
	SOCKET.sleep(0.05)
end

VESSEL.control.throttle = 0
print("reached target apoapsis")

SOCKET.sleep(1)

VESSEL.control:activate_next_stage()
print("Staging")
