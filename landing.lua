require 'vector_math'

---@param vessel Vessel
---@param alt number
---@param draw Sphere?
---@return number lat
---@return number lon
---@return number time
function Get_landing_location_vacuum(vessel, alt, draw)
	local orbit = vessel.orbit
	local body = orbit.body

	local r = body.equatorial_radius + alt
	local t = -orbit:true_anomaly_at_radius(r)
	local ut = orbit:ut_at_true_anomaly(t)

	local pos = orbit:position_at(ut, body.reference_frame)

	-- local lat = math.deg(math.asin(pos[2] / r))
	-- local lon = math.deg(math.atan(pos[3], pos[1]))

	local lat = body:latitude_at_position(pos, body.reference_frame)
	local lon = body:longitude_at_position(pos, body.reference_frame)

	lon = lon - math.deg(body.rotational_speed * (ut - SP.ut))
    lon = (lon + 180) % 360 - 180

	if draw then
		draw.center = body:position_at_altitude(lat, lon, alt, body.reference_frame)
	end

	return lat, lon, ut
end

local Map = require 'pl.Map'

-- Welcome to hell
---@param vessel_ Vessel
---@return Expression
function Get_landing_location_expr(vessel_)
	---@type Type
	local T = CONN.krpc.Type
	---@type Expression
	local E = CONN.krpc.Expression

	local c = E.constant_double

	--- Helper:
	---@param x number
	---@param y number
	---@param z number
	---@return Expression
	function Vec(x, y, z)
		return E.create_tuple({c(x), c(y), c(z)})
	end

	---@param f function
	---@param ... any
	---@return Expression
	function Call(f, ...)
		local args = {}
		for i, a in ipairs({...}) do args[i - 1] = a end
		return E.call_with_arguments(f, Map(args))
	end

	---@param a Expression
	---@param b Expression
	---@return Expression
	function Vec_add(a, b) return Call(STD_LIB.vector_add, a, b) end

	---@param a Expression
	---@param b Expression
	---@return Expression
	function Vec_scale(a, b) return Call(STD_LIB.vector_scale, a, b) end

	---@param a Expression
	---@param b Expression
	---@return Expression
	function Vec_cross(a, b) return Call(STD_LIB.vector_cross, a, b) end

	---@param a Expression
	---@return Expression
	function Vec_mag(a) return Call(STD_LIB.vector_magnitude, a) end

	---@param a Expression
	---@return Expression
	function Vec_norm(a) return Call(STD_LIB.vector_normalize, a) end

	local vec3 = T.tuple_type({T.double(), T.double(), T.double()})

	---@param name string
	---@param type Type?
	---@return Expression
	function Var(name, type)
		 return E.variable(name, type or vec3)
	end

	--- Param:
	local vessel = E.parameter("vessel", T.class_type("SpaceCenter", "Vessel"))
	local alt_target = E.parameter("alt_target", T.double())
	local step = E.parameter("step", T.double())
	local limit = E.parameter("limit", T.double())

	--- Main Variables:
	local body = Var("body", T.class_type("SpaceCenter", "CelestialBody"))
	local rf = Var("rf", T.class_type("SpaceCenter", "ReferenceFrame"))

	local pos = Var("pos")
	local last_pos = Var("last_pos")
	local lerp_t = Var("lerp_t", T.double())
	local vel = Var("vel")
	local last_vel = Var("last_vel")
	local dt = Var("dt", T.double())
	local half_step = Var("half_step", T.double())
	local t = Var("t", T.double())

	local alt = Var("alt", T.double())
	local alt_last = Var("alt_last", T.double())

	local flight = Var("flight", T.class_type("SpaceCenter", "Flight"))
	local inv_mass = Var("inv_mass", T.double())

	local mu = Var("mu", T.double())
	local omega = Var("omega")
	local radius = Var("radius", T.double())

	--- Loop variables:
	local k1 = Var("k1")
	local p2, v2, k2 = Var("p2"), Var("v2"), Var("k2")
	local p3, v3, k3 = Var("p3"), Var("v3"), Var("k3")
	local p4, v4, k4 = Var("p4"), Var("v4"), Var("k4")

	--- Get accel variables:
	local _pos = E.parameter("_pos", vec3)
	local _vel = E.parameter("_vel", vec3)
	local r = Var("r", T.double())
	local f = Var("f")

	local accel = E.lambda({_pos, _vel}, E.block_with_variables({r, f}, {
		E.assign(r, Vec_mag(_pos)),
		E.assign(f, Vec_add(
			Vec_add(
				Vec_scale(Vec_cross(omega, _vel), c(-2)),
				Vec_scale(Vec_cross(omega, Vec_cross(omega, _pos)), c(-1))
			),
			Vec_add(
				Vec_scale(_pos, E.divide(mu, E.power(r, c(3)))),
				Vec_scale(
					Call(CONN.space_center.Flight.simulate_aerodynamic_force_at,
						flight, body, _pos, _vel,
						Call(STD_LIB.quaternion_from_to_rotation,
							Vec(0, 1, 0),
							Vec_scale(Vec_norm(_vel), c(-1))
						)
					),
					inv_mass
				)
			)
		))
	}))

	function Get_accel(p, v)
		return E.invoke(accel, Map({_pos = p, _vel = v}))
	end

	---@param p Expression
	---@return Expression
	function Alt_at(p) return E.subtract(Vec_mag(p), radius) end

	local loop = E['while'](
		E['and'](
			E.less_than(t, limit),
			E.greater_than(Alt_at(pos), alt_target)
		),
		E.block({
			E.assign(last_pos, pos),
			E.assign(last_vel, vel),
			E.assign(k1, Get_accel(pos, vel)),

			E.assign(p2, Vec_add(pos, Vec_scale(vel, half_step))),
			E.assign(v2, Vec_add(vel, Vec_scale(k1, half_step))),
			E.assign(k2, Get_accel(p2, v2)),

			E.assign(p3, Vec_add(pos, Vec_scale(v2, half_step))),
			E.assign(v3, Vec_add(vel, Vec_scale(k2, half_step))),
			E.assign(k3, Get_accel(p3, v3)),

			E.assign(p4, Vec_add(pos, Vec_scale(v3, step))),
			E.assign(v4, Vec_add(vel, Vec_scale(k3, step))),
			E.assign(k4, Get_accel(p4, v4)),

			E.assign(pos, Vec_add(pos,
				Vec_scale(
					Vec_add(
						Vec_add(vel, Vec_scale(v2, c(2))),
						Vec_add(Vec_scale(v3, c(2)), v4)),
					dt))),

			E.assign(vel, Vec_add(vel,
				Vec_scale(
					Vec_add(
						Vec_add(k1, Vec_scale(k2, c(2))),
						Vec_add(Vec_scale(k3, c(2)), k4)),
					dt))),
			E.assign(t, E.add(t, step)),
		})
	)

	local orbit_ = SP.active_vessel.orbit
	local body_ = orbit_.body
	local program = E.block_with_variables(
		{
			body, rf, flight, pos, last_pos, vel, last_vel, lerp_t,
			t, dt, half_step, inv_mass, mu, omega, radius, alt, alt_last,
			k1, k2, k3, k4, p2, p3, p4, v2, v3, v4
		},
		{
			E.assign(body, Call(orbit_.get_body, Call(vessel_.get_orbit, vessel))),
			E.assign(rf, Call(body_.get_reference_frame, body)),

			E.assign(pos, Call(vessel_.position, vessel, rf)),
			E.assign(vel, Call(vessel_.velocity, vessel, rf)),
			E.assign(dt, E.divide(step, c(6))),
			E.assign(half_step, E.multiply(step, c(0.5))),
			E.assign(t, c(0)),

			E.assign(flight, Call(SP.active_vessel.flight, vessel, rf)),
			E.assign(inv_mass, E.divide(c(1), Call(vessel_.get_mass, vessel))),

			E.assign(mu, E.multiply(c(-1),
				Call(body_.get_gravitational_parameter, body))),
			E.assign(omega, Call(body_.angular_velocity, body,
				Call(body_.get_non_rotating_reference_frame, body))),
			E.assign(radius, Call(body_.get_equatorial_radius, body)),

			loop,

			E.conditional(
				E.greater_than_or_equal(t, limit),
				E.block({
					E.create_tuple({pos, c(-1), vel})
				}),
				E.block({
					E.assign(alt, E.subtract(Alt_at(pos), alt_target)),
					E.assign(alt_last, E.subtract(Alt_at(last_pos), alt_target)),
					E.assign(lerp_t, E.divide(alt_last, E.subtract(alt_last, alt))),

					E.create_tuple({
						Call(STD_LIB.vector_lerp, last_pos, pos, lerp_t),
						Call(STD_LIB.lerp, E.subtract(t, step), t, lerp_t),
						Call(STD_LIB.vector_lerp, last_vel, vel, lerp_t),
					}),
				})
			)

		}
	)

	return E.lambda({vessel, alt_target, step, limit}, program)
end

local expr = Get_landing_location_expr(VESSEL)
local e = CONN:compile(expr)

---@param vessel Vessel
---@param alt_target number
---@param step number
---@param limit number
---@return vec3 pos
---@return number time
---@return vec3 vel
function Get_landing_location(vessel, alt_target, step, limit)
	local out = CONN:run(e, vessel, alt_target, step, limit)
	return out[1], out[2], out[3]
end
