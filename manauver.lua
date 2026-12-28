function Disp_time(time)
	local days = math.floor(time / 21600)
	local hours = math.floor(math.fmod(time, 21600) / 3600)
	local minutes = math.floor(math.fmod(time, 3600) / 60)
	local seconds = math.floor(math.fmod(time, 60))
	return string.format("%d:%02d:%02d:%02d",days,hours,minutes,seconds)
end

require 'rocket_equation'

---@param vessel Vessel
---@param node Node
---@param space_center SpaceCenter
function Fly_maneuver(vessel, node, space_center)

	local burn_time = Get_burn_time_node(node, vessel)
	local thrust_limit = math.min(burn_time / 2, 1)
	burn_time = burn_time / thrust_limit

	local dv = node.delta_v

	print("Maneuver Node: ")
	print(string.format(" Delta V : %.2f m/s", dv))
	print(string.format("  Prograde : %.2f m/s", node.prograde))
	print(string.format("  Normal   : %.2f m/s", node.normal))
	print(string.format("  Radial   : %.2f m/s", node.radial))
	print(" Burn Time: " .. Disp_time(burn_time))
	print(" Time to Node: T-" .. Disp_time(node.time_to))
	print()

	vessel.auto_pilot.reference_frame = node.reference_frame
	vessel.auto_pilot.target_direction = {0, 1, 0}
	vessel.auto_pilot.engaged = true

	local half_burn_time = burn_time / 2

	while node.time_to > half_burn_time + 1 do
		SOCKET.sleep(0.1)
	end

	local last_time = space_center.ut
	local time_left = burn_time
	local offset = 0
	local steps_since_update = 0
	local steps = 0
	local dt = 0

	vessel.control.throttle = 1
	while time_left - offset > 0 do
		local throttle = math.min(math.sqrt(time_left - offset), 1)
		vessel.control.throttle = throttle * thrust_limit

		if last_time == space_center.ut then
			if steps_since_update ~= 0 then
				offset = offset + dt / steps_since_update * throttle
			end
			steps = steps + 1
		else
			offset = 0
			steps_since_update = steps
			steps = 0
			dt = space_center.ut - last_time
			last_time = space_center.ut
			time_left = time_left - dt * throttle
		end
		SOCKET.sleep(0.01)
	end

	vessel.control.throttle = 0
	vessel.auto_pilot.engaged = false

	print(string.format("Error: %.3f", node.remaining_delta_v))
end


