require 'vector_math'

local alt_target = 78

CONTROL.gear = true

local time = os.clock()

local alt_d = {i = 0, e = 0}

---@param Kp number
---@param Ki number
---@param Kd number
---@param data {i: number, e: number}
---@param dt number
---@param error number
---@return number
function Pid(Kp, Ki, Kd, data, dt, error)
	local change = (error - data.e) / dt
	local p = error * Kp
	data.i = data.i + error * dt * Ki
	local d = change * Kd
	data.e = error

	return p + data.i + d
end

AP:reset()
AP.engaged = true

while true do
	local t = os.clock()
	local delta = t - time
	time = t

	local throttle = Pid(3, 20, 0.05, alt_d, delta, (FLIGHT.mean_altitude - alt_target) * -0.01)

	Throttle_to_twr(throttle)

	AP:target_pitch_and_heading(90, 90)

	if FLIGHT.mean_altitude < alt_target + 2 then
		break
	end

	SOCKET.sleep(0.1)
end
