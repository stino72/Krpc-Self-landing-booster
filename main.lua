require 'vector_math'

require 'boostback'
require 'orbit'
require 'manauver'

STD_GRAV = 9.80665

---@type krpc
KRPC = require 'krpc'
SOCKET = require 'socket'

---@type Connection
CONN = KRPC.connect('Launch')

---@type SpaceCenter
SP = CONN.space_center
STD_LIB = CONN.std_lib

---@type Vessel
VESSEL = SP.active_vessel
AP = VESSEL.auto_pilot
CONTROL = VESSEL.control
BODY = VESSEL.orbit.body
RF = BODY.reference_frame
FLIGHT = VESSEL:flight(RF)
G = BODY.surface_gravity

require 'landing'

---@return number
function Max_twr()
	return VESSEL.max_thrust / VESSEL.mass / G
end

---@param twr number
function Throttle_to_twr(twr)
	CONTROL.throttle = twr / Max_twr()
end

---@param time number
---@return number
function To_ut(time)
	return SP.ut + time
end

require 'launch'

---@type Vessel
local payload

for _, value in ipairs(SP.vessels) do
	if value.name == "space shit Probe" then
		payload = value
		break
	end
end

payload.control.throttle = 0.3
payload.auto_pilot.engaged = true
payload.auto_pilot:target_pitch_and_heading(0, 90)

SOCKET.sleep(1.5)

payload.control.throttle = 1

AP.engaged = true

local alt_target = 78
local lon_target = -74.630708204978
local lat_target = -0.0056130452319583

Return_to_pad(lat_target, alt_target, 200, lon_target)

AP.engaged = false
AP.sas = true
AP.sas_mode = SP.SASMode.stability_assist

SOCKET.sleep(3)

SP.active_vessel = payload
payload.control.throttle = 0
Raise_periapsis(payload, 100000)
Fly_maneuver(payload, payload.control.nodes[1], SP)
