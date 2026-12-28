---@meta
-- Auto generated docs

---@alias vec3 {x: number, y: number, z: number}
---@alias quaternion {x: number, y: number, z: number, w: number}

---@class krpc
local krpc = {}

---@param name string?
---@param address string?
---@param port number?
---@param handshake_timeout (number | false)?
---@return Connection
function krpc.connect(name, address, port, handshake_timeout) end

---@param name string?
---@param path string?
---@param handshake_timeout (number | false)?
---@return Connection
function krpc.connect_local(name, path, handshake_timeout) end

---@class Connection
---@field std_lib StdLib
---@field krpc KRPC
---@field debug Debug
---@field drawing Drawing
---@field space_center SpaceCenter
---@field ui UI
local Connection = {}

function Connection:close() end

-- ============================================================================
-- Service: StdLib
-- ============================================================================

-- A standard library of mathematics and printing for server side functions, and of the
-- colors other services use.
--
-- Vectors are position and direction tuples, and rotations are unit quaternion tuples
-- in the order x, y, z, w the SpaceCenter service uses. Angles are in radians unless
-- stated otherwise.
--
---@class StdLib
---@field ImageFormat ImageFormat
---@field AxisAngle AxisAngle
---@field ColorRGB ColorRGB
---@field ColorRGBA ColorRGBA
-- The constant pi.
---@field pi number
-- The constant e, the base of the natural logarithm.
---@field e number
local StdLib = {}

-- The absolute value of a number.
--  x: The number.
---@param x number
---@return number
function StdLib.abs(x) end

-- The sign of a number: -1 if it is negative, 1 if it is positive,
-- and 0 if it is zero or not a number.
--  x: The number.
---@param x number
---@return integer
function StdLib.sign(x) end

-- The magnitude of the first number with the sign of the second.
--  x: The number giving the magnitude.
--  y: The number giving the sign.
---@param x number
---@param y number
---@return number
function StdLib.copy_sign(x, y) end

-- Whether a number is not a number.
--  x: The number.
---@param x number
---@return boolean
function StdLib.is_nan(x) end

-- Whether a number is neither infinite nor not a number.
--  x: The number.
---@param x number
---@return boolean
function StdLib.is_finite(x) end

-- The largest whole number less than or equal to the given number.
--  x: The number.
---@param x number
---@return number
function StdLib.floor(x) end

-- The smallest whole number greater than or equal to the given number.
--  x: The number.
---@param x number
---@return number
function StdLib.ceiling(x) end

-- The given number rounded to the given number of decimal places,
-- with a halfway value rounded to the nearer even number.
--
-- Throws an exception if the rounded value is too large for a double.
--  x: The number.
--  digits: The number of decimal places to round to.
-- Negative to round to tens, hundreds and beyond.
---@param x number
---@param digits integer
---@return number
function StdLib.round(x, digits) end

-- The given number rounded to the given number of decimal places,
-- with a halfway value rounded away from zero.
--
-- Throws an exception if the rounded value is too large for a double.
--  x: The number.
--  digits: The number of decimal places to round to.
-- Negative to round to tens, hundreds and beyond.
---@param x number
---@param digits integer
---@return number
function StdLib.round_half_away_from_zero(x, digits) end

-- The given number rounded to the given number of decimal places,
-- with a halfway value rounded toward positive infinity.
--
-- Throws an exception if the rounded value is too large for a double.
--  x: The number.
--  digits: The number of decimal places to round to.
-- Negative to round to tens, hundreds and beyond.
---@param x number
---@param digits integer
---@return number
function StdLib.round_half_up(x, digits) end

-- The square root of a number.
--  x: The number.
---@param x number
---@return number
function StdLib.sqrt(x) end

-- The length of the hypotenuse of a right triangle with the given sides.
--  x: The first side.
--  y: The second side.
---@param x number
---@param y number
---@return number
function StdLib.hypot(x, y) end

-- The sine of an angle, in radians.
--  x: The angle.
---@param x number
---@return number
function StdLib.sin(x) end

-- The cosine of an angle, in radians.
--  x: The angle.
---@param x number
---@return number
function StdLib.cos(x) end

-- The tangent of an angle, in radians.
--  x: The angle.
---@param x number
---@return number
function StdLib.tan(x) end

-- The angle, in radians, whose sine is the given number.
--  x: The number.
---@param x number
---@return number
function StdLib.asin(x) end

-- The angle, in radians, whose cosine is the given number.
--  x: The number.
---@param x number
---@return number
function StdLib.acos(x) end

-- The angle, in radians, whose tangent is the given number.
--  x: The number.
---@param x number
---@return number
function StdLib.atan(x) end

-- The angle, in radians, between the positive x axis and the point (x, y).
--  y: The y coordinate.
--  x: The x coordinate.
---@param y number
---@param x number
---@return number
function StdLib.atan2(y, x) end

-- The logarithm of a number, natural unless another base is given.
--  x: The number.
--  newBase: The base of the logarithm.
---@param x number
---@param newBase number
---@return number
function StdLib.log(x, newBase) end

-- The base 10 logarithm of a number.
--  x: The number.
---@param x number
---@return number
function StdLib.log10(x) end

-- The number e raised to the given power.
--  x: The power.
---@param x number
---@return number
function StdLib.exp(x) end

-- The smaller of two numbers.
--  x: The first number.
--  y: The second number.
---@param x number
---@param y number
---@return number
function StdLib.min(x, y) end

-- The larger of two numbers.
--  x: The first number.
--  y: The second number.
---@param x number
---@param y number
---@return number
function StdLib.max(x, y) end

-- The given number limited to the given range.
--
-- Throws an exception if the minimum is greater than the maximum.
--  x: The number.
--  min: The minimum of the range.
--  max: The maximum of the range.
---@param x number
---@param min number
---@param max number
---@return number
function StdLib.clamp(x, min, max) end

-- Linear interpolation between two numbers.
--
-- The parameter is not limited to the range 0 to 1, and a value outside it
-- extrapolates.
--  a: The number when t is 0.
--  b: The number when t is 1.
--  t: The interpolation parameter.
---@param a number
---@param b number
---@param t number
---@return number
function StdLib.lerp(a, b, t) end

-- The interpolation parameter of a number between two others,
-- limited to the range 0 to 1.
--
-- Returns 0 if the two numbers are equal.
--  a: The number at 0.
--  b: The number at 1.
--  x: The number.
---@param a number
---@param b number
---@param x number
---@return number
function StdLib.inverse_lerp(a, b, x) end

-- The angle in radians of an angle in degrees.
--  x: The angle in degrees.
---@param x number
---@return number
function StdLib.degrees_to_radians(x) end

-- The angle in degrees of an angle in radians.
--  x: The angle in radians.
---@param x number
---@return number
function StdLib.radians_to_degrees(x) end

-- The sum of two vectors.
--  u: The first vector.
--  v: The second vector.
---@param u vec3
---@param v vec3
---@return vec3
function StdLib.vector_add(u, v) end

-- The difference of two vectors.
--  u: The first vector.
--  v: The second vector.
---@param u vec3
---@param v vec3
---@return vec3
function StdLib.vector_subtract(u, v) end

-- A vector scaled by a number.
--  v: The vector.
--  scale: The scaling factor.
---@param v vec3
---@param scale number
---@return vec3
function StdLib.vector_scale(v, scale) end

-- The dot product of two vectors.
--  u: The first vector.
--  v: The second vector.
---@param u vec3
---@param v vec3
---@return number
function StdLib.vector_dot(u, v) end

-- The cross product of two vectors.
--  u: The first vector.
--  v: The second vector.
---@param u vec3
---@param v vec3
---@return vec3
function StdLib.vector_cross(u, v) end

-- The magnitude (length) of a vector.
--  v: The vector.
---@param v vec3
---@return number
function StdLib.vector_magnitude(v) end

-- A vector scaled to a magnitude of 1.
--
-- Throws an exception if the vector is zero.
--  v: The vector.
---@param v vec3
---@return vec3
function StdLib.vector_normalize(v) end

-- The distance between two positions.
--  u: The first position.
--  v: The second position.
---@param u vec3
---@param v vec3
---@return number
function StdLib.vector_distance(u, v) end

-- The angle between two vectors, in radians, between 0 and \pi.
--
-- Throws an exception if either vector is zero.
--  u: The first vector.
--  v: The second vector.
---@param u vec3
---@param v vec3
---@return number
function StdLib.vector_angle(u, v) end

-- Linear interpolation between two vectors.
--
-- The parameter is not limited to the range 0 to 1, and a value outside it
-- extrapolates.
--  u: The vector when t is 0.
--  v: The vector when t is 1.
--  t: The interpolation parameter.
---@param u vec3
---@param v vec3
---@param t number
---@return vec3
function StdLib.vector_lerp(u, v, t) end

-- The composition of two rotations: the rotation r followed by the
-- rotation q.
--
-- Throws an exception if either quaternion is zero.
--  q: The second rotation.
--  r: The first rotation.
---@param q quaternion
---@param r quaternion
---@return quaternion
function StdLib.quaternion_multiply(q, r) end

-- The inverse of a rotation.
--
-- Throws an exception if the quaternion is zero.
--  q: The rotation.
---@param q quaternion
---@return quaternion
function StdLib.quaternion_inverse(q) end

-- A vector rotated by a rotation.
--
-- Throws an exception if the quaternion is zero.
--  q: The rotation.
--  v: The vector.
---@param q quaternion
---@param v vec3
---@return vec3
function StdLib.quaternion_rotate_vector(q, v) end

-- The rotation about an axis by an angle.
--
-- Throws an exception if the axis is zero.
--  axis: The axis of rotation.
--  angle: The angle of rotation, in radians.
---@param axis vec3
---@param angle number
---@return quaternion
function StdLib.quaternion_from_axis_angle(axis, angle) end

-- The axis and angle of a rotation.
--
-- Throws an exception if the quaternion is zero.
--  q: The rotation.
---@param q quaternion
---@return AxisAngle
function StdLib.quaternion_to_axis_angle(q) end

-- The shortest rotation that takes one direction onto another.
--
-- Opposite directions give a half turn about an arbitrary perpendicular axis.
-- Throws an exception if either vector is zero.
--  u: The direction to rotate from.
--  v: The direction to rotate to.
---@param u vec3
---@param v vec3
---@return quaternion
function StdLib.quaternion_from_to_rotation(u, v) end

-- The rotation that takes the z axis onto a forward direction, and the y axis
-- toward an up direction.
--
-- The up direction need not be perpendicular to the forward direction. Throws an
-- exception if either vector is zero, or if they are parallel.
--  forward: The direction of the z axis.
--  up: The direction the y axis points toward.
---@param forward vec3
---@param up vec3
---@return quaternion
function StdLib.quaternion_look_rotation(forward, up) end

-- The angle of the rotation that takes one rotation to another,
-- in radians, between 0 and \pi.
--
-- Throws an exception if either quaternion is zero.
--  q: The first rotation.
--  r: The second rotation.
---@param q quaternion
---@param r quaternion
---@return number
function StdLib.quaternion_angle(q, r) end

-- Spherical linear interpolation between two rotations.
--
-- The parameter is not limited to the range 0 to 1, and a value outside it
-- extrapolates. Throws an exception if either quaternion is zero.
--  q: The rotation when t is 0.
--  r: The rotation when t is 1.
--  t: The interpolation parameter.
---@param q quaternion
---@param r quaternion
---@param t number
---@return quaternion
function StdLib.quaternion_slerp(q, r, t) end

-- Writes a message to the game's log, for debugging.
--
-- A function evaluated by a stream or an event prints on every update. The message is
-- written at the Info level, so a server log level of Warning or Error hides it.
--  message: The message.
---@param message string
function StdLib.print(message) end

-- The file format of an image.
---@enum ImageFormat
ImageFormat = {
	-- PNG, which is lossless.
	PNG = 0,
	-- JPEG, which is lossy, and smaller and faster to encode than PNG.
	JPEG = 1,
}

-- A rotation as an axis and an angle.
--
-- See `StdLib.QuaternionToAxisAngle`.
---@class AxisAngle
-- The axis of the rotation, as a unit vector, or zero for no rotation.
---@field axis vec3
-- The angle of the rotation, in radians between 0 and \pi.
---@field angle number
---@overload fun(axis: vec3, angle: number): AxisAngle
local AxisAngle = {}

-- A color, as red, green and blue components between 0 and 1.
---@class ColorRGB
-- The red component.
---@field r number
-- The green component.
---@field g number
-- The blue component.
---@field b number
---@overload fun(r: number, g: number, b: number): ColorRGB
local ColorRGB = {}

-- A color, as red, green, blue and alpha components between 0 and 1.
--
-- An alpha of 0 is fully transparent and 1 is fully opaque.
---@class ColorRGBA
-- The red component.
---@field r number
-- The green component.
---@field g number
-- The blue component.
---@field b number
-- The alpha component.
---@field a number
---@overload fun(r: number, g: number, b: number, a: number): ColorRGBA
local ColorRGBA = {}

-- ============================================================================
-- Service: KRPC
-- ============================================================================

-- Main kRPC service, used by clients to interact with basic server functionality.
--
---@class KRPC
---@field GameScene GameScene
---@field TypeCode TypeCode
---@field ClientInfo ClientInfo
---@field ServerSettings ServerSettings
---@field ServerStatistics ServerStatistics
---@field ServerStatus ServerStatus
-- The clients that are currently connected to the server.
---@field clients ClientInfo[]
-- The current game scene. Setting this switches the game to the given
-- scene, or opens/closes the corresponding facility for the pseudo-scenes.
-- Scene changes happen asynchronously: setting this property returns
-- immediately, and clients should poll it until it reports the requested
-- scene. Setting it to `KRPC.GameScene.Flight` resumes the save's
-- active vessel, and fails if there is none. Moving between
-- `KRPC.GameScene.EditorVAB` and `KRPC.GameScene.EditorSPH`
-- keeps the vessel that is being constructed, as the game's own switch
-- editor button does. Leaving flight saves the game first, unless the game
-- cannot be saved, e.g. while under acceleration.
---@field game_scene GameScene
-- Whether the game is paused.
---@field paused boolean
-- The number of game states that have finished loading.
--
-- Increases once a game load, quickload, revert or scene change has finished.
---@field game_state_loads integer
local KRPC = {}

-- Returns the identifier for the current client.
---@return any
function KRPC.get_client_id() end

-- Returns the name of the current client.
-- This is an empty string if the client has no name.
---@return string
function KRPC.get_client_name() end

-- Returns the status of the server, with its version, settings and performance statistics.
---@return ServerStatus
function KRPC.get_status() end

-- The services the server provides, with their procedures, classes, enumerations,
-- structures and exceptions.
---@return any
function KRPC.get_services() end

-- Hold the game on its current physics tick until `KRPC.ReleaseTick` is called
-- or the hold times out. Every call made in between is executed before the game
-- advances, so a read, compute and write all happen in the state of one tick.
--
-- The game renders no frame, takes no input and runs no physics while the tick is
-- held. Keep a hold as short as possible, and release it even when the code between
-- the two calls fails.
--
-- A tick is held once, so this waits for the next tick when the current one has
-- already been released. One client holds the tick at a time, and only a client
-- making a call can hold it: a stream or an event cannot.
--
-- A hold ends by itself when it times out, when the client disconnects, and when the
-- client calls a procedure that takes more than one tick to finish, such as staging
-- or warping. Stream updates are sent once the tick is released, so waiting for a
-- stream or an event inside a hold waits out the timeout.
function KRPC.hold_tick() end

-- Let the game move on from the tick that `KRPC.HoldTick` held it on. Does
-- nothing when no tick is held, which is the case once a hold has timed out.
function KRPC.release_tick() end

-- Let the game move on from the tick being held and hold the one after it, so that a
-- program acts on consecutive physics ticks. Holds the soonest tick it can if no tick
-- is currently being held.
--
-- A release and a hold made as two separate calls let the game advance between them.
-- This takes the next tick without that gap. Call it at the top of a loop that has to
-- act on every tick, work, and come back to it.
--
-- The game advances one tick per call, so it runs at the rate of the loop for as long
-- as the loop runs. End the loop with `KRPC.ReleaseTick`.
--
-- Every limit of `KRPC.HoldTick` applies, the timeout included. A hold lost to
-- the timeout is not reported, and the next call takes whatever tick it lands on.
function KRPC.next_tick() end

-- The game scene. See `KRPC.GameScene`.
---@enum GameScene
GameScene = {
	-- The game scene showing the Kerbal Space Center buildings.
	SpaceCenter = 0,
	-- The game scene showing a vessel in flight (or on the launchpad/runway).
	Flight = 1,
	-- The tracking station.
	TrackingStation = 2,
	-- The Vehicle Assembly Building.
	EditorVAB = 3,
	-- The Space Plane Hangar.
	EditorSPH = 4,
	-- The mission builder.
	MissionBuilder = 5,
	-- The astronaut complex. This is a pseudo-scene, shown when the
	-- astronaut complex facility is open within the space center scene.
	AstronautComplex = 6,
	-- Mission control. This is a pseudo-scene, shown when the
	-- mission control facility is open within the space center scene.
	MissionControl = 7,
	-- Research and development. This is a pseudo-scene, shown when the
	-- research and development facility is open within the space center scene.
	ResearchAndDevelopment = 8,
	-- The administration facility. This is a pseudo-scene, shown when the
	-- administration facility is open within the space center scene.
	Administration = 9,
}

-- The kind of a type, with the values of the communication protocol's type codes.
---@enum TypeCode
TypeCode = {
	-- A double precision floating point number.
	Double = 1,
	-- A single precision floating point number.
	Float = 2,
	-- A signed 32-bit integer.
	SInt32 = 3,
	-- A signed 64-bit integer.
	SInt64 = 4,
	-- An unsigned 32-bit integer.
	UInt32 = 5,
	-- An unsigned 64-bit integer.
	UInt64 = 6,
	-- A boolean.
	Bool = 7,
	-- A string.
	String = 8,
	-- A sequence of bytes.
	Bytes = 9,
	-- A class defined by a service.
	Class = 100,
	-- An enumeration defined by a service.
	Enumeration = 101,
	-- A structure defined by a service.
	Struct = 102,
	-- A tuple, with the types of its values in `KRPC.Type.Types`.
	Tuple = 300,
	-- A list, with the type of its values in `KRPC.Type.Types`.
	List = 301,
	-- A set, with the type of its values in `KRPC.Type.Types`.
	Set = 302,
	-- A dictionary, with the types of its keys and values in `KRPC.Type.Types`.
	Dictionary = 303,
}

-- A client connected to the server.
--
-- See `KRPC.Clients`.
---@class ClientInfo
-- The identifier of the client.
---@field id any
-- The name of the client, or an empty string if it has no name.
---@field name string
-- The address of the client.
---@field address string
---@overload fun(id: any, name: string, address: string): ClientInfo
local ClientInfo = {}

-- The settings that control how the server executes calls.
--
-- See `KRPC.ServerStatus.Settings`.
---@class ServerSettings
-- Whether the server adapts its time per frame to hold the frame rate at
-- `KRPC.ServerSettings.TargetFrameRate`.
---@field adaptive_rate_control boolean
-- The lowest frame rate the server's work pushes the game to, in frames per second.
---@field target_frame_rate integer
-- The server's budget per frame, or its ceiling with adaptive rate control, in microseconds.
---@field max_time_per_frame integer
-- The longest the server waits for a client's next call, in microseconds.
---@field max_call_wait integer
-- The longest time a client may hold the game on one physics tick, in microseconds.
--
-- See `KRPC.HoldTick`.
---@field tick_hold_timeout integer
---@overload fun(adaptive_rate_control: boolean, target_frame_rate: integer, max_time_per_frame: integer, max_call_wait: integer, tick_hold_timeout: integer): ServerSettings
local ServerSettings = {}

-- The performance statistics of the server.
--
-- See `KRPC.ServerStatus.Statistics`.
---@class ServerStatistics
-- The number of bytes received from clients.
---@field bytes_read integer
-- The number of bytes sent to clients.
---@field bytes_written integer
-- The rate bytes are received from clients, in bytes per second.
---@field bytes_read_rate number
-- The rate bytes are sent to clients, in bytes per second.
---@field bytes_written_rate number
-- The number of calls executed.
---@field rpcs_executed integer
-- The number of calls executed per second.
---@field rpc_rate number
-- The game's frame rate, in frames per second.
---@field frame_rate number
-- The server's time per frame, in seconds: executing calls, waiting for them and
-- updating streams.
---@field time_per_frame number
-- The time spent executing calls per frame, in seconds.
---@field exec_time_per_frame number
-- The time spent waiting for calls per frame, in seconds.
---@field wait_time_per_frame number
-- The time spent updating streams per frame, in seconds.
---@field stream_time_per_frame number
-- The time the server may spend per frame, in seconds.
--
-- Adaptive rate control adjusts it, up to `KRPC.ServerSettings.MaxTimePerFrame`.
---@field budget_per_frame number
-- The median time between a response and the client's next call, over the
-- clients' recent calls, in seconds.
---@field median_turnaround number
-- The number of calls left for the next update, because the update ran out of time
-- or the call yielded.
---@field deferred_calls integer
-- The number of open streams, events included.
---@field streams integer
-- The number of stream evaluations, one per stream per update.
---@field stream_evaluations integer
-- The number of stream evaluations per second.
---@field stream_evaluation_rate number
-- The number of stream updates sent to clients.
---@field stream_updates_sent integer
---@overload fun(bytes_read: integer, bytes_written: integer, bytes_read_rate: number, bytes_written_rate: number, rpcs_executed: integer, rpc_rate: number, frame_rate: number, time_per_frame: number, exec_time_per_frame: number, wait_time_per_frame: number, stream_time_per_frame: number, budget_per_frame: number, median_turnaround: number, deferred_calls: integer, streams: integer, stream_evaluations: integer, stream_evaluation_rate: number, stream_updates_sent: integer): ServerStatistics
local ServerStatistics = {}

-- The status of the server.
--
-- See `KRPC.GetStatus`.
---@class ServerStatus
-- The version of the server, or unknown.
---@field version string
-- The protocol version of the connection.
---@field protocol_version integer
-- The settings of the server.
---@field settings ServerSettings
-- The performance statistics of the server.
---@field statistics ServerStatistics
---@overload fun(version: string, protocol_version: integer, settings: ServerSettings, statistics: ServerStatistics): ServerStatus
local ServerStatus = {}

-- A server side expression.
--
-- Numeric operands of differing types are converted to a common type.
---@class Expression
-- The type of the value the expression evaluates to. Throws an exception if the
-- value cannot be sent to a client.
--
-- A function created with `KRPC.Expression.Lambda` evaluates to the value it returns. A
-- lazily evaluated collection, such as from `KRPC.Expression.Select`, is sent once
-- converted by `KRPC.Expression.ToList` or `KRPC.Expression.ToSet`.
---@field return_type Type
-- The types of the function's parameters.
--
-- Empty for a function that is not created with `KRPC.Expression.Lambda`.
---@field parameter_types Type[]
-- Whether the expression evaluates to a value.
--
-- An expression with no value has no `KRPC.Expression.ReturnType`. An empty
-- collection and no value both encode to an empty sequence of bytes.
---@field has_return_type boolean
local Expression = {}

-- A collection as a list.
-- The collection as a list.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.to_list(arg) end

-- A collection as a set.
--
-- Throws an exception if a value is null.
-- The collection as a set.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.to_set(arg) end

-- An element of a tuple, list or dictionary.
--
-- A tuple takes a constant integer index, a list a zero indexed integer and a
-- dictionary a key. Throws an exception if the index is out of range or the key is
-- missing, and for a tuple when the expression is created.
-- The element.
--  arg: The tuple, list or dictionary.
--  index: The index or key of the element.
---@param arg Expression
---@param index Expression
---@return Expression
function Expression.get(arg, index) end

-- The number of values in a collection.
-- The number of elements in the collection.
--  arg: The list, set or dictionary.
---@param arg Expression
---@return Expression
function Expression.count(arg) end

-- The sum of the values of a collection.
-- The sum of the elements in the collection.
--  arg: The list or set.
---@param arg Expression
---@return Expression
function Expression.sum(arg) end

-- The largest value of a collection.
--
-- Throws an exception if the collection is empty and its values are not nullable.
-- The largest value in the collection.
--  arg: The list or set.
---@param arg Expression
---@return Expression
function Expression.max(arg) end

-- The smallest value of a collection.
--
-- Throws an exception if the collection is empty and its values are not nullable.
-- The smallest value in the collection.
--  arg: The list or set.
---@param arg Expression
---@return Expression
function Expression.min(arg) end

-- The average of the values of a collection.
--
-- Throws an exception if the collection is empty and its values are not nullable.
-- The average of the elements in the collection.
--  arg: The list or set.
---@param arg Expression
---@return Expression
function Expression.average(arg) end

-- The result of a function for each value of a collection.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The collection of function results.
--  arg: The list or set.
--  func: The function, taking an element of the collection.
---@param arg Expression
---@param func Expression
---@return Expression
function Expression.select(arg, func) end

-- The values of a collection for which a predicate function returns true.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The filtered collection.
--  arg: The list or set.
--  func: The predicate function, taking an element of the collection.
---@param arg Expression
---@param func Expression
---@return Expression
function Expression.where(arg, func) end

-- A collection without its first count values.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The collection without its first count values.
--  arg: The collection.
--  count: The number of values to skip.
---@param arg Expression
---@param count Expression
---@return Expression
function Expression.skip(arg, count) end

-- The first count values of a collection.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The first count values of the collection.
--  arg: The collection.
--  count: The number of values to take.
---@param arg Expression
---@param count Expression
---@return Expression
function Expression.take(arg, count) end

-- The values of the collections a function returns for each value of a collection,
-- flattened into one.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The flattened collection of function results.
--  arg: The list or set.
--  func: The function, taking an element of the collection
-- and returning a collection.
---@param arg Expression
---@param func Expression
---@return Expression
function Expression.select_many(arg, func) end

-- A dictionary built from a collection, with a key and a value computed from each
-- element.
--
-- A repeated key takes the last of its values.
-- The dictionary.
--  arg: The list or set.
--  keyFunc: The function computing an element's key.
--  valueFunc: The function computing an element's value.
---@param arg Expression
---@param keyFunc Expression
---@param valueFunc Expression
---@return Expression
function Expression.build_dictionary(arg, keyFunc, valueFunc) end

-- The keys of a dictionary, as a list.
--
-- The collection operations take the keys of a dictionary from here, and its values
-- from `KRPC.Expression.DictionaryValues`.
-- The keys of the dictionary.
--  dictionary: The dictionary.
---@param dictionary Expression
---@return Expression
function Expression.dictionary_keys(dictionary) end

-- The values of a dictionary, as a list.
-- The values of the dictionary.
--  dictionary: The dictionary.
---@param dictionary Expression
---@return Expression
function Expression.dictionary_values(dictionary) end

-- The first value of a collection.
--
-- Throws an exception if the collection is empty.
-- The first value.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.first(arg) end

-- The last value of a collection.
--
-- Throws an exception if the collection is empty.
-- The last value.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.last(arg) end

-- The value at the given position in a collection.
--
-- Throws an exception if the index is out of range.
-- The value at the given position.
--  arg: The collection.
--  index: The position of the value, counting from zero.
---@param arg Expression
---@param index Expression
---@return Expression
function Expression.element_at(arg, index) end

-- The value of a collection with the smallest key.
--
-- Throws an exception if the collection is empty.
-- The value with the smallest key.
--  arg: The collection.
--  key: A function producing the key to compare values by.
---@param arg Expression
---@param key Expression
---@return Expression
function Expression.min_by(arg, key) end

-- The value of a collection with the largest key.
--
-- Throws an exception if the collection is empty.
-- The value with the largest key.
--  arg: The collection.
--  key: A function producing the key to compare values by.
---@param arg Expression
---@param key Expression
---@return Expression
function Expression.max_by(arg, key) end

-- The values of a collection with duplicates removed, keeping the first
-- occurrence of each.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The distinct values of the collection.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.distinct(arg) end

-- The values of a collection in the opposite order.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The reversed collection.
--  arg: The collection.
---@param arg Expression
---@return Expression
function Expression.reverse(arg) end

-- The values in either of two collections, with duplicates removed.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The union of the two collections.
--  arg1: The first collection.
--  arg2: The second collection.
---@param arg1 Expression
---@param arg2 Expression
---@return Expression
function Expression.union(arg1, arg2) end

-- The values in both of two collections, with duplicates removed.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The intersection of the two collections.
--  arg1: The first collection.
--  arg2: The second collection.
---@param arg1 Expression
---@param arg2 Expression
---@return Expression
function Expression.intersect(arg1, arg2) end

-- The values of the first collection that are not in the second, with
-- duplicates removed.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The difference between the two collections.
--  arg1: The first collection.
--  arg2: The second collection.
---@param arg1 Expression
---@param arg2 Expression
---@return Expression
function Expression.except(arg1, arg2) end

-- The results of a function applied to the values of two collections in pairs.
--
-- The result is as long as the shorter of the two collections. It is lazily
-- evaluated, and `KRPC.Expression.ToList` makes it concrete.
-- The combined collection.
--  arg1: The first collection.
--  arg2: The second collection.
--  func: A function combining a value from each collection.
---@param arg1 Expression
---@param arg2 Expression
---@param func Expression
---@return Expression
function Expression.zip(arg1, arg2, func) end

-- The values of a collection grouped by the key a function produces for each of them.
-- A dictionary of each key to the values that produced it.
--  arg: The collection.
--  key: A function producing the key to group values by.
---@param arg Expression
---@param key Expression
---@return Expression
function Expression.group_by(arg, key) end

-- Whether a collection contains a value.
-- Whether the collection contains the value.
--  arg: The collection.
--  value: The value to look for.
---@param arg Expression
---@param value Expression
---@return Expression
function Expression.contains(arg, value) end

-- Whether a dictionary contains a key.
-- Whether the dictionary contains the key.
--  dictionary: The dictionary.
--  key: The key to look for.
---@param dictionary Expression
---@param key Expression
---@return Expression
function Expression.contains_key(dictionary, key) end

-- The result of applying an accumulator function over a collection.
--
-- Throws an exception if the collection is empty.
-- The accumulated value.
--  arg: The collection.
--  func: The accumulator function.
---@param arg Expression
---@param func Expression
---@return Expression
function Expression.aggregate(arg, func) end

-- The result of applying an accumulator function over a collection, starting from a seed.
--
-- The seed widens to the type of the accumulated value, the function's result.
-- The accumulated value.
--  arg: The collection.
--  seed: The seed value.
--  func: The accumulator function.
---@param arg Expression
---@param seed Expression
---@param func Expression
---@return Expression
function Expression.aggregate_with_seed(arg, seed, func) end

-- The values of one collection followed by those of another.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The first collection followed by the second.
--  arg1: The first collection.
--  arg2: The second collection.
---@param arg1 Expression
---@param arg2 Expression
---@return Expression
function Expression.concat(arg1, arg2) end

-- The values of a collection ordered by the key a function produces for each of them.
--
-- The result is lazily evaluated. `KRPC.Expression.ToList` makes it concrete.
-- The ordered collection.
--  arg: The collection to order.
--  key: A function producing the key to order values by.
---@param arg Expression
---@param key Expression
---@return Expression
function Expression.order_by(arg, key) end

-- Whether a predicate function returns true for every value of a collection.
-- Whether all items satisfy the predicate.
--  arg: The collection.
--  predicate: The predicate function.
---@param arg Expression
---@param predicate Expression
---@return Expression
function Expression.all(arg, predicate) end

-- Whether a predicate function returns true for any value of a collection.
-- Whether any item satisfies the predicate.
--  arg: The collection.
--  predicate: The predicate function.
---@param arg Expression
---@param predicate Expression
---@return Expression
function Expression.any(arg, predicate) end

-- A throw statement, which raises the named exception.
--
-- The client receives the exception as an error from the function, or from the stream
-- or event evaluating it. For example, the service KRPC and the name
-- Error raise `KRPC.Error`. Throws an exception if the service does not
-- declare it.
--  service: The name of the service the exception is defined in.
--  name: The name of the exception.
--  message: The message of the exception.
---@param service string
---@param name string
---@param message Expression
---@return Expression
function Expression.throw(service, name, message) end

-- A throw statement, which raises the exception with the given ids.
--
-- Raises the exception as `KRPC.Expression.Throw` does. Throws an exception if the
-- service does not declare it.
--  serviceId: The id of the service the exception is defined in.
--  exceptionId: The id of the exception.
--  message: The message of the exception.
---@param serviceId integer
---@param exceptionId integer
---@param message Expression
---@return Expression
function Expression.throw_by_id(serviceId, exceptionId, message) end

-- A try-catch statement that handles the named exception.
--
-- Only an exception a service declares can be named, and `KRPC.Expression.TryCatchAll`
-- handles any exception. Throws an exception if the service does not declare it.
--  body: The statement to evaluate.
--  service: The name of the service the exception is defined in.
--  name: The name of the exception.
--  message: A string variable assigned the exception's message, or null.
--  handler: The statement evaluated when the exception is caught.
---@param body Expression
---@param service string
---@param name string
---@param message Expression?
---@param handler Expression
---@return Expression
function Expression.try_catch(body, service, name, message, handler) end

-- A try-catch statement that handles the exception with the given ids.
--
-- Handles the exception as `KRPC.Expression.TryCatch` does. Throws an exception if the
-- service does not declare it.
--  body: The statement to evaluate.
--  serviceId: The id of the service the exception is defined in.
--  exceptionId: The id of the exception.
--  message: A string variable assigned the exception's message, or null.
--  handler: The statement evaluated when the exception is caught.
---@param body Expression
---@param serviceId integer
---@param exceptionId integer
---@param message Expression?
---@param handler Expression
---@return Expression
function Expression.try_catch_by_id(body, serviceId, exceptionId, message, handler) end

-- A try-catch statement that handles any exception.
--  body: The statement to evaluate.
--  message: A string variable assigned the exception's message, or null.
--  handler: The statement evaluated when an exception is caught.
---@param body Expression
---@param message Expression?
---@param handler Expression
---@return Expression
function Expression.try_catch_all(body, message, handler) end

-- A try-finally statement.
--
-- The finalizer is evaluated after the body, whether or not the body raises an
-- exception. A break, continue or return cannot leave the finalizer.
--  body: The statement to evaluate.
--  finalizer: The statement evaluated after the body.
---@param body Expression
---@param finalizer Expression
---@return Expression
function Expression.try_finally(body, finalizer) end

-- A statement adding a value to a list or a set.
--
-- The value goes on the end of a list. A set holding the value is left unchanged.
--  collection: The list or set to add to.
--  value: The value to add.
---@param collection Expression
---@param value Expression
---@return Expression
function Expression.append(collection, value) end

-- A statement setting an element of a list, or an entry of a dictionary.
--
-- A key the dictionary does not hold is added. Throws an exception if the index
-- is out of range for the list.
--  collection: The list or dictionary.
--  index: The index of the element, counting from zero, or the key of the entry.
--  value: The value to set.
---@param collection Expression
---@param index Expression
---@param value Expression
---@return Expression
function Expression.set(collection, index, value) end

-- A removal of a value from a list or a set, or of an entry from a dictionary.
--
-- The first occurrence is removed from a list.
-- Whether the collection held the value.
--  collection: The list, set or dictionary.
--  value: The value to remove, or the key of the entry to
-- remove.
---@param collection Expression
---@param value Expression
---@return Expression
function Expression.remove(collection, value) end

-- A statement removing the element at an index of a list.
--
-- Throws an exception if the index is out of range.
--  list: The list.
--  index: The index of the element, counting from zero.
---@param list Expression
---@param index Expression
---@return Expression
function Expression.remove_at(list, index) end

-- A statement removing every value from a list or a set, or every entry from a dictionary.
--  collection: The list, set or dictionary.
---@param collection Expression
---@return Expression
function Expression.clear(collection) end

-- A local variable, declared by `KRPC.Expression.BlockWithVariables`.
-- A local variable.
--  name: The name of the variable.
--  type: The type of the variable.
---@param name string
---@param type Type
---@return Expression
function Expression.variable(name, type) end

-- A variable that keeps its value between evaluations of a function.
--
-- The initial value is evaluated once, when the variable is created, and gives the
-- variable its type. The value belongs to the variable, so every function that
-- contains it shares it.
-- A state variable.
--  name: The name of the variable.
--  initialValue: The initial value of the variable.
---@param name string
---@param initialValue Expression
---@return Expression
function Expression.state_variable(name, initialValue) end

-- An assignment to a local variable, state variable or function parameter.
--
-- The value's type must be assignable to the variable's type. A numeric value of a
-- different type is widened, and narrowing it requires a cast.
--  variable: The variable to assign to.
--  value: The value to assign.
---@param variable Expression
---@param value Expression
---@return Expression
function Expression.assign(variable, value) end

-- A block of statements, whose value is that of its last statement.
--  statements: The statements.
---@param statements Expression[]
---@return Expression
function Expression.block(statements) end

-- A block of statements with local variables.
--
-- The value of the block is that of its last statement. The variables are in scope
-- for the statements of the block, including within nested functions.
--  variables: The local variables of the block.
--  statements: The statements.
---@param variables Expression[]
---@param statements Expression[]
---@return Expression
function Expression.block_with_variables(variables, statements) end

-- An if statement, with no value.
--
-- Use `KRPC.Expression.Conditional` for an if-then-else that produces a value.
--  condition: The boolean condition.
--  body: The statement evaluated when the condition is true.
---@param condition Expression
---@param body Expression
---@return Expression
function Expression.if_then(condition, body) end

-- An if-else statement, with no value.
--
-- Use `KRPC.Expression.Conditional` for an if-then-else that produces a value.
--  condition: The boolean condition.
--  body: The statement evaluated when the condition is true.
--  elseBody: The statement evaluated when the condition is false.
---@param condition Expression
---@param body Expression
---@param elseBody Expression
---@return Expression
function Expression.if_then_else(condition, body, elseBody) end

-- A break statement, which ends the enclosing loop or `KRPC.Expression.Switch`.
---@return Expression
function Expression._break_() end

-- A continue statement, which skips to the next iteration of the enclosing loop.
---@return Expression
function Expression.continue() end

-- A return statement, which ends the enclosing function with a value.
--  value: The value to return.
---@param value Expression
---@return Expression
function Expression._return_(value) end

-- A return statement, which ends the enclosing function with no value.
---@return Expression
function Expression.return_nothing() end

-- A while loop, which evaluates the body while the condition is true.
--
-- A `KRPC.Expression.Break` or `KRPC.Expression.Continue` in the body applies to this loop.
--  condition: The boolean condition.
--  body: The statement evaluated on each iteration.
---@param condition Expression
---@param body Expression
---@return Expression
function Expression._while_(condition, body) end

-- A loop that evaluates the body once for each value of a collection.
--
-- The loop variable is a local variable declared by an enclosing
-- `KRPC.Expression.BlockWithVariables`, or a parameter of an enclosing `KRPC.Expression.Lambda`.
-- A `KRPC.Expression.Break` or `KRPC.Expression.Continue` in the body applies to this loop.
--  variable: The loop variable.
--  collection: The collection to iterate over.
--  body: The statement evaluated on each iteration.
---@param variable Expression
---@param collection Expression
---@param body Expression
---@return Expression
function Expression.for_each(variable, collection, body) end

-- A match statement, which evaluates the first matching case.
--
-- Test values compare as for `KRPC.Expression.Equal`, and a case with none is the default.
-- A `KRPC.Expression.Break` in a body ends the enclosing loop.
--  value: The value to match.
--  cases: The test values of each case.
--  bodies: The statement of each case.
---@param value Expression
---@param cases Expression[][]
---@param bodies Expression[]
---@return Expression
function Expression.match(value, cases, bodies) end

-- A switch statement, which evaluates from the first matching case on.
--
-- Test values compare as for `KRPC.Expression.Equal`, and a case with none is the default.
-- A `KRPC.Expression.Break` in a body ends the switch.
--  value: The value to match.
--  cases: The test values of each case.
--  bodies: The statement of each case.
---@param value Expression
---@param cases Expression[][]
---@param bodies Expression[]
---@return Expression
function Expression.switch(value, cases, bodies) end

-- The string representation of a value.
--
-- A value other than a number, boolean, string or enumeration converts as .NET
-- formats it, which for a collection is the name of its type. Throws an exception if
-- the value is null.
-- The string representation of the value.
--  arg: The value to convert.
---@param arg Expression
---@return Expression
function Expression.convert_to_string(arg) end

-- The concatenation of strings.
--
-- Use `KRPC.Expression.ConvertToString` to convert other values to strings.
-- The concatenated string.
--  args: The strings to concatenate, in order.
---@param args Expression[]
---@return Expression
function Expression.string_concat(args) end

-- The number of characters in a string.
-- The length of the string.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_length(arg) end

-- The character at the given position in a string, as a string of length one.
--
-- Throws an exception if the index is out of range.
-- The character at the given position.
--  arg: The string.
--  index: The position of the character, counting from zero.
---@param arg Expression
---@param index Expression
---@return Expression
function Expression.string_get(arg, index) end

-- Part of a string.
--
-- Throws an exception if the start or the length is out of range.
-- The substring.
--  arg: The string.
--  start: The position to start at, counting from zero.
--  length: The number of characters to take.
---@param arg Expression
---@param start Expression
---@param length Expression
---@return Expression
function Expression.string_substring(arg, start, length) end

-- The position of the first occurrence of one string within another.
-- The position of the value, counting from zero, or -1 if it does not occur.
--  arg: The string to search.
--  value: The string to search for.
---@param arg Expression
---@param value Expression
---@return Expression
function Expression.string_index_of(arg, value) end

-- Whether one string occurs within another.
-- Whether the value occurs in the string.
--  arg: The string to search.
--  value: The string to search for.
---@param arg Expression
---@param value Expression
---@return Expression
function Expression.string_contains(arg, value) end

-- Whether a string starts with another.
-- Whether the string starts with the value.
--  arg: The string to test.
--  value: The string to test for.
---@param arg Expression
---@param value Expression
---@return Expression
function Expression.string_starts_with(arg, value) end

-- Whether a string ends with another.
-- Whether the string ends with the value.
--  arg: The string to test.
--  value: The string to test for.
---@param arg Expression
---@param value Expression
---@return Expression
function Expression.string_ends_with(arg, value) end

-- A string in upper case, independently of the game's language.
-- The string in upper case.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_to_upper(arg) end

-- A string in lower case, independently of the game's language.
-- The string in lower case.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_to_lower(arg) end

-- A string with white space removed from both ends.
-- The trimmed string.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_trim(arg) end

-- A string with white space removed from its start.
-- The trimmed string.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_trim_start(arg) end

-- A string with white space removed from its end.
-- The trimmed string.
--  arg: The string.
---@param arg Expression
---@return Expression
function Expression.string_trim_end(arg) end

-- A string with every occurrence of one string replaced by another.
--
-- Throws an exception if the string to replace is empty.
-- The string with the replacements made.
--  arg: The string to search.
--  oldValue: The string to replace.
--  newValue: The string to replace it with.
---@param arg Expression
---@param oldValue Expression
---@param newValue Expression
---@return Expression
function Expression.string_replace(arg, oldValue, newValue) end

-- The parts of a string separated by another string.
-- The parts of the string.
--  arg: The string to split.
--  separator: The string that separates the parts.
---@param arg Expression
---@param separator Expression
---@return Expression
function Expression.string_split(arg, separator) end

-- Strings joined together, separated by another string.
-- The joined string.
--  separator: The string to put between the values.
--  values: The strings to join.
---@param separator Expression
---@param values Expression
---@return Expression
function Expression.string_join(separator, values) end

-- A tuple of the given elements. Throws an exception if there are no elements or more
-- than seven.
-- The tuple.
--  elements: The elements.
---@param elements Expression[]
---@return Expression
function Expression.create_tuple(elements) end

-- A structure with the given field values. Throws an exception if the field values do
-- not match its fields.
-- The structure.
--  type: The type of the structure.
--  fieldValues: The values of the structure's fields,
-- in the order the structure declares them.
---@param type Type
---@param fieldValues Expression[]
---@return Expression
function Expression.create_struct(type, fieldValues) end

-- A list of the given values, with numbers widened to their common type. Throws an
-- exception if there are no values.
-- The list.
--  values: The values.
---@param values Expression[]
---@return Expression
function Expression.create_list(values) end

-- A set of the given values, with numbers widened to their common type. Throws an
-- exception if there are no values, or a value is null.
--
-- The values are evaluated in an unspecified order.
-- The set.
--  values: The values.
---@param values Expression[]
---@return Expression
function Expression.create_set(values) end

-- A dictionary of the given keys and corresponding values, with numbers widened to
-- their common type. Throws an exception if there are no keys, the counts differ, the
-- keys are not of a valid key type, or a key is null.
--
-- A repeated key takes the last of its values.
-- The dictionary.
--  keys: The keys.
--  values: The values.
---@param keys Expression[]
---@param values Expression[]
---@return Expression
function Expression.create_dictionary(keys, values) end

-- An empty list of the given value type.
-- The empty list.
--  valueType: The type of the values the list holds.
---@param valueType Type
---@return Expression
function Expression.create_empty_list(valueType) end

-- An empty set of the given value type. Throws an exception if the value type is
-- nullable.
-- The empty set.
--  valueType: The type of the values the set holds.
---@param valueType Type
---@return Expression
function Expression.create_empty_set(valueType) end

-- An empty dictionary of the given key and value types. Throws an exception if the
-- key type is nullable or not a valid key type.
-- The empty dictionary.
--  keyType: The type of the dictionary's keys.
--  valueType: The type of the dictionary's values.
---@param keyType Type
---@param valueType Type
---@return Expression
function Expression.create_empty_dictionary(keyType, valueType) end

-- The value of a field of a structure. Throws an exception if the value is not a
-- structure, or has no field of the given name.
-- The value of the field.
--  arg: The structure.
--  name: The name of the field to access.
---@param arg Expression
---@param name string
---@return Expression
function Expression.get_field(arg, name) end

-- The value of a field of a structure, named by its position. Throws an exception if
-- the value is not a structure, or the index is out of range.
--
-- The fields are numbered from 0, in the order the structure defines them.
-- The value of the field.
--  arg: The structure.
--  index: The position of the field to access.
---@param arg Expression
---@param index integer
---@return Expression
function Expression.get_field_by_index(arg, index) end

-- A constant value of double precision floating point type.
--  value: The value.
---@param value number
---@return Expression
function Expression.constant_double(value) end

-- A constant value of single precision floating point type.
--  value: The value.
---@param value number
---@return Expression
function Expression.constant_float(value) end

-- A constant value of integer type.
--  value: The value.
---@param value integer
---@return Expression
function Expression.constant_int(value) end

-- A constant value of long integer type.
--  value: The value.
---@param value integer
---@return Expression
function Expression.constant_long(value) end

-- A constant value of unsigned integer type.
--  value: The value.
---@param value integer
---@return Expression
function Expression.constant_uint(value) end

-- A constant value of unsigned long integer type.
--  value: The value.
---@param value integer
---@return Expression
function Expression.constant_ulong(value) end

-- A constant value of boolean type.
--  value: The value.
---@param value boolean
---@return Expression
function Expression.constant_bool(value) end

-- A constant value of string type.
--  value: The value.
---@param value string
---@return Expression
function Expression.constant_string(value) end

-- A constant value of bytes type.
--  value: The value.
---@param value any
---@return Expression
function Expression.constant_bytes(value) end

-- A constant value of an enumeration a service defines.
--  service: The name of the service the enumeration is defined in.
--  name: The name of the enumeration.
--  value: The value of the member of the enumeration.
---@param service string
---@param name string
---@param value integer
---@return Expression
function Expression.constant_enum(service, name, value) end

-- A constant value of an enumeration a service defines, named by ids.
--  serviceId: The id of the service the enumeration is defined in.
--  enumerationId: The id of the enumeration.
--  value: The value of the member of the enumeration.
---@param serviceId integer
---@param enumerationId integer
---@param value integer
---@return Expression
function Expression.constant_enum_by_id(serviceId, enumerationId, value) end

-- A null constant of the given type.
--
-- The type is made nullable, as by `KRPC.Type.NullableType`.
--  type: The type of the value.
---@param type Type
---@return Expression
function Expression.constant_null(type) end

-- A constant object, an instance of a class a service defines.
--
-- The object is given by its object identifier.
--  value: The object identifier of the object.
---@param value integer
---@return Expression
function Expression.constant_object(value) end

-- Whether a value is null. Throws an exception if the type of the value cannot be null.
--  value: The value.
---@param value Expression
---@return Expression
function Expression.is_null(value) end

-- An RPC call.
--
-- The instance the call is made on, and the values of its arguments, are fixed
-- when the expression is created. A call to a procedure with no return value is
-- evaluated for its effects, as a statement in a `KRPC.Expression.Block`. A collection the
-- procedure returns is copied, as a client would receive it.
--  call: The procedure call.
---@param call any
---@return Expression
function Expression.call(call) end

-- An RPC call, with its arguments computed by expressions.
--
-- The call is a call template, which names the procedure and carries no arguments.
-- Position 0 is the instance of a class method or property. A position with no
-- expression takes the parameter's default. A collection the procedure returns is
-- copied, as a client would receive it. Throws an exception if the call carries an
-- argument.
--  call: The call template.
--  args: Expressions computing the call's arguments, by position.
---@param call any
---@param args any
---@return Expression
function Expression.call_with_arguments(call, args) end

-- Equality comparison.
--
-- Collections, tuples, bytes and structures compare by their contents. Throws an
-- exception if the operands are of unrelated types.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.equal(arg0, arg1) end

-- Inequality comparison.
--
-- Collections, tuples, bytes and structures compare by their contents. Throws an
-- exception if the operands are of unrelated types.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.not_equal(arg0, arg1) end

-- Greater than numerical comparison.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.greater_than(arg0, arg1) end

-- Greater than or equal numerical comparison.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.greater_than_or_equal(arg0, arg1) end

-- Less than numerical comparison.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.less_than(arg0, arg1) end

-- Less than or equal numerical comparison.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.less_than_or_equal(arg0, arg1) end

-- Logical or bitwise and, which evaluates both operands.
--
-- Also takes two values of a flags enumeration, and gives the values they share.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression._and_(arg0, arg1) end

-- Logical or bitwise or, which evaluates both operands.
--
-- Also takes two values of a flags enumeration, and gives their combination.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression._or_(arg0, arg1) end

-- Logical and, which evaluates the second operand only when the first is true.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.conditional_and(arg0, arg1) end

-- Logical or, which evaluates the second operand only when the first is false.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.conditional_or(arg0, arg1) end

-- Logical or bitwise exclusive or.
--
-- Also takes two values of a flags enumeration, and gives the values in only one of them.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.exclusive_or(arg0, arg1) end

-- Logical or bitwise negation.
--
-- Also takes a value of a flags enumeration, and gives the declared values it does not hold.
--  arg: The operand.
---@param arg Expression
---@return Expression
function Expression._not_(arg) end

-- Numerical negation, which negates a uint as a long.
--  arg: The operand.
---@param arg Expression
---@return Expression
function Expression.negate(arg) end

-- The second argument if the condition is true, and the third argument otherwise.
--
-- Throws an exception if the two values have no common type.
--  condition: The boolean condition.
--  ifTrue: The value when the condition is true.
--  ifFalse: The value when the condition is false.
---@param condition Expression
---@param ifTrue Expression
---@param ifFalse Expression
---@return Expression
function Expression.conditional(condition, ifTrue, ifFalse) end

-- Numerical addition.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.add(arg0, arg1) end

-- Numerical subtraction.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.subtract(arg0, arg1) end

-- Numerical multiplication.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.multiply(arg0, arg1) end

-- Numerical division.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.divide(arg0, arg1) end

-- Numerical modulo operator.
--  arg0: The first operand.
--  arg1: The second operand.
-- The remainder of arg0 divided by arg1
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.modulo(arg0, arg1) end

-- Numerical power operator.
--  arg0: The first operand.
--  arg1: The second operand.
-- arg0 raised to the power of arg1, at the common type of the operands
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.power(arg0, arg1) end

-- Bitwise left shift.
--
-- Only the low 5 bits of the count are used for a 32-bit value, and the low 6 bits
-- for a 64-bit value.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.left_shift(arg0, arg1) end

-- Bitwise right shift.
--
-- Only the low 5 bits of the count are used for a 32-bit value, and the low 6 bits
-- for a 64-bit value.
--  arg0: The first operand.
--  arg1: The second operand.
---@param arg0 Expression
---@param arg1 Expression
---@return Expression
function Expression.right_shift(arg0, arg1) end

-- A value cast to the given type.
--
-- A tuple or collection is cast element by element.
--  arg: The value to cast.
--  type: Type to cast the argument to.
---@param arg Expression
---@param type Type
---@return Expression
function Expression.cast(arg, type) end

-- A named parameter of a function.
--
-- A value is bound to it by name with `KRPC.Expression.Invoke`, or by its position in
-- the parameters of a `KRPC.Expression.Lambda`.
-- A named parameter.
--  name: The name of the parameter.
--  type: The type of the parameter.
---@param name string
---@param type Type
---@return Expression
function Expression.parameter(name, type) end

-- A function with the given parameters and body.
--
-- The body is an expression or a block of statements, and a body with no value is
-- evaluated for its effects. A `KRPC.Expression.Return` or `KRPC.Expression.ReturnNothing`
-- statement ends the evaluation.
-- A function.
--  parameters: The parameters of the function.
--  body: The body of the function.
---@param parameters Expression[]
---@param body Expression
---@return Expression
function Expression.lambda(parameters, body) end

-- A function call.
-- A function call.
--  function: The function to call.
--  args: The arguments to call the function with.
---@param _function_ Expression
---@param args any
---@return Expression
function Expression.invoke(_function_, args) end

-- The type of a value a procedure takes or returns.
---@class Type
-- The kind of the type.
---@field code TypeCode
-- The service a class, enumeration or structure type is defined in, or an empty string.
---@field service string
-- The name of a class, enumeration or structure type, or an empty string.
---@field name string
-- The types of the elements of a tuple, list, set or dictionary type.
--
-- The value types of a tuple, the value type of a list or set, or the key and value
-- types of a dictionary. An empty list for any other type.
---@field types Type[]
-- Whether a value of the type may be null.
--
-- Any type can be nullable. A string or class value of a type that is not nullable
-- is never null.
---@field nullable boolean
local Type = {}

-- A double precision floating point number type.
---@return Type
function Type.double() end

-- A single precision floating point number type.
---@return Type
function Type.float() end

-- A signed 32-bit integer type.
---@return Type
function Type.int() end

-- A signed 64-bit integer type.
---@return Type
function Type.long() end

-- An unsigned 32-bit integer type.
---@return Type
function Type.uint() end

-- An unsigned 64-bit integer type.
---@return Type
function Type.ulong() end

-- A boolean type.
---@return Type
function Type.bool() end

-- A string type.
---@return Type
function Type.string() end

-- A byte sequence type.
---@return Type
function Type.bytes() end

-- The type of a class defined by a service.
--  service: The name of the service the class is defined in.
--  name: The name of the class.
---@param service string
---@param name string
---@return Type
function Type.class_type(service, name) end

-- The type of an enumeration defined by a service.
--  service: The name of the service the enumeration is defined in.
--  name: The name of the enumeration.
---@param service string
---@param name string
---@return Type
function Type.enumeration_type(service, name) end

-- The type of a structure defined by a service.
--  service: The name of the service the structure is defined in.
--  name: The name of the structure.
---@param service string
---@param name string
---@return Type
function Type.struct_type(service, name) end

-- The type of a class defined by a service, named by ids.
--  serviceId: The id of the service the class is defined in.
--  classId: The id of the class.
---@param serviceId integer
---@param classId integer
---@return Type
function Type.class_type_by_id(serviceId, classId) end

-- The type of an enumeration defined by a service, named by ids.
--  serviceId: The id of the service the enumeration is defined in.
--  enumerationId: The id of the enumeration.
---@param serviceId integer
---@param enumerationId integer
---@return Type
function Type.enumeration_type_by_id(serviceId, enumerationId) end

-- The type of a structure defined by a service, named by ids.
--  serviceId: The id of the service the structure is defined in.
--  structId: The id of the structure.
---@param serviceId integer
---@param structId integer
---@return Type
function Type.struct_type_by_id(serviceId, structId) end

-- A tuple type. Throws an exception if there are no element types or more than seven.
--  valueTypes: The types of the elements of the tuple.
---@param valueTypes Type[]
---@return Type
function Type.tuple_type(valueTypes) end

-- A list type.
--  valueType: The type of the elements of the list.
---@param valueType Type
---@return Type
function Type.list_type(valueType) end

-- A set type. Throws an exception if the element type is nullable.
--  valueType: The type of the elements of the set.
---@param valueType Type
---@return Type
function Type.set_type(valueType) end

-- A dictionary type. Throws an exception if the key type is nullable or not a valid
-- key type.
--  keyType: The type of the keys of the dictionary.
--  valueType: The type of the values of the dictionary.
---@param keyType Type
---@param valueType Type
---@return Type
function Type.dictionary_type(keyType, valueType) end

-- A nullable type, holding a value of the given type or null.
--  valueType: The type of the value.
---@param valueType Type
---@return Type
function Type.nullable_type(valueType) end

-- ============================================================================
-- Service: Debug
-- ============================================================================

-- Provides functionality to modify the state of the simulation directly, in ways
-- the game normally does not allow: teleporting a vessel, setting its attitude,
-- applying forces to its parts, refilling its tanks and enabling the game's cheat
-- options.
--
-- Everything in this service is cheating. It has the same effect on a save as the
-- game's own debug menu (Alt+F12), and the same consequences: contracts, records and
-- career progress made with it are not earned. It is intended for setting up a
-- scenario to fly or a script to test, without flying there first.
--
---@class Debug
-- Whether engines and RCS thrusters draw no propellant.
---@field infinite_propellant boolean
-- Whether parts draw no electric charge.
---@field infinite_electricity boolean
-- Whether parts survive collisions that would otherwise destroy them.
---@field no_crash_damage boolean
-- Whether the joints between parts are rigid and cannot break.
---@field unbreakable_joints boolean
-- Whether parts survive temperatures above their maximum, instead of exploding.
---@field ignore_max_temperature boolean
-- Whether parts may be placed so that they intersect one another in the editor.
---@field allow_part_clipping boolean
-- Whether parts may be attached in any orientation, rather than only the ones their
-- attachment nodes allow.
---@field non_strict_attachment_orientation boolean
-- Whether a kerbal's inventory may hold more than its slot and mass limits allow.
---@field ignore_kerbal_inventory_limits boolean
-- Whether EVA construction may move parts heavier than a kerbal can normally carry.
---@field ignore_eva_construction_mass_limit boolean
-- Whether contracts are offered regardless of the agency mindset that normally
-- restricts which ones appear.
---@field ignore_agency_mindset_on_contracts boolean
-- Whether the game pauses whenever a vessel comes off rails.
---@field pause_on_vessel_unpack boolean
-- Whether biome boundaries are drawn on the surface of bodies.
---@field biomes_visible boolean
-- Multiplier applied to the force of gravity on every vessel. 1 is normal gravity,
-- 0 is weightlessness.
---@field gravity_multiplier number
-- The number of funds the player has. Only available in career mode.
---@field funds number
-- The amount of science the player has. Only available in career and science mode.
---@field science number
-- The player's reputation. Only available in career mode.
---@field reputation number
local Debug = {}

-- Move the active vessel onto a circular orbit around a body.
--  body: Body to orbit.
--  altitude: Altitude of the orbit, in meters above sea level.
---@param body CelestialBody
---@param altitude number
function Debug.set_circular_orbit(body, altitude) end

-- Move the active vessel onto the orbit with the given orbital elements. The angles use
-- the same units and conventions as `SpaceCenter.Orbit`.
--  body: Body to orbit.
--  semiMajorAxis: Semi-major axis of the orbit, in meters.
--  eccentricity: Eccentricity of the orbit.
--  inclination: Inclination of the orbit, in radians.
--  longitudeOfAscendingNode: Longitude of the ascending node, in radians.
--  argumentOfPeriapsis: Argument of periapsis, in radians.
--  meanAnomalyAtEpoch: Mean anomaly at epoch, in radians.
--  epoch: Universal time of the epoch, in seconds.
---@param body CelestialBody
---@param semiMajorAxis number
---@param eccentricity number
---@param inclination number
---@param longitudeOfAscendingNode number
---@param argumentOfPeriapsis number
---@param meanAnomalyAtEpoch number
---@param epoch number
function Debug.set_orbit(body, semiMajorAxis, eccentricity, inclination, longitudeOfAscendingNode, argumentOfPeriapsis, meanAnomalyAtEpoch, epoch) end

-- Place the active vessel on the surface of a body at the given latitude and longitude,
-- and wait for it to come to rest.
--  body: Body to land on.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  altitude: Height above the terrain to settle at, in meters.
-- Defaults to 0, resting on the surface.
---@param body CelestialBody
---@param latitude number
---@param longitude number
---@param altitude number
function Debug.set_landed(body, latitude, longitude, altitude) end

-- Place the active vessel in atmospheric flight over the given point: at the given altitude
-- and airspeed, pointing along the given heading at the given pitch and roll, and
-- let physics resume so that it is flying. Use this to set up an in-air scenario
-- without flying the craft up from the runway.
--
-- The pitch, heading and roll match those reported by the vessel's
-- `SpaceCenter.Flight`.
--  body: Body to fly over.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  altitude: Altitude in meters above sea level.
--  speed: Airspeed in m/s, relative to the surface.
--  heading: Compass heading to point along, in degrees (90 is east).
--  pitch: Pitch above the horizon, in degrees. Defaults to 0 (level).
--  roll: Roll, in degrees. Defaults to 0 (wings level).
--  angleOfAttack: Angle of attack in degrees: how far the airspeed vector sits
-- below the nose, in the pitch plane. 0 (the default) puts the airspeed along the nose;
-- a positive value gives a nose-up attitude relative to the flight path, so the
-- flight-path angle is `pitch` minus this.
---@param body CelestialBody
---@param latitude number
---@param longitude number
---@param altitude number
---@param speed number
---@param heading number
---@param pitch number
---@param roll number
---@param angleOfAttack number
function Debug.set_flight(body, latitude, longitude, altitude, speed, heading, pitch, roll, angleOfAttack) end

-- Move the active vessel to the given position, leaving its velocity as it is. To put it
-- alongside another vessel, pass a position in that vessel's reference frame.
--
-- This is the inverse of `SpaceCenter.Vessel.Position` in the same
-- reference frame.
--  position: Position of the vessel's center of mass, in meters.
--  referenceFrame: Reference frame the position is in. Defaults to the
-- reference frame of the body being orbited.
---@param position vec3
---@param referenceFrame ReferenceFrame?
function Debug.set_position(position, referenceFrame) end

-- Set the velocity of the active vessel, leaving it where it is. The vessel is moved onto the
-- orbit that passes through its current position at the new velocity, so this works
-- in orbit and in the atmosphere alike.
--
-- This is the inverse of `SpaceCenter.Vessel.Velocity` in the same
-- reference frame.
--  velocity: Velocity in m/s.
--  referenceFrame: Reference frame the velocity is in. Defaults to the
-- reference frame of the body being orbited, which rotates with it, so a zero velocity
-- leaves the vessel at rest relative to the ground.
---@param velocity vec3
---@param referenceFrame ReferenceFrame?
function Debug.set_velocity(velocity, referenceFrame) end

-- Set the attitude of a vessel to the given pitch, heading and roll in the given
-- reference frame, and stop it rotating. Lets a script start from a fixed, still
-- pose without first flying the autopilot there.
--
-- The angles match those reported by the vessel's
-- `SpaceCenter.Flight`.
--  pitch: Target pitch, in degrees.
--  heading: Target heading, in degrees.
--  roll: Target roll, in degrees.
--  referenceFrame: Reference frame the angles are in. Defaults to the
-- vessel's surface reference frame.
--  vessel: Vessel to rotate. Defaults to the active vessel.
---@param pitch number
---@param heading number
---@param roll number
---@param referenceFrame ReferenceFrame?
---@param vessel Vessel?
function Debug.set_pitch_heading_roll(pitch, heading, roll, referenceFrame, vessel) end

-- Point a vessel along the given direction in the given reference frame, and stop it
-- rotating. This is `Debug.SetPitchHeadingRoll` with a pointing vector instead
-- of a pitch and heading, matching the attitude the autopilot holds for the same
-- target direction and roll.
--  direction: Direction to point the nose of the vessel in.
--  roll: Target roll, in degrees, or NaN to leave the roll
-- uncontrolled.
--  referenceFrame: Reference frame the direction and roll are in. Defaults
-- to the vessel's surface reference frame.
--  vessel: Vessel to rotate. Defaults to the active vessel.
---@param direction vec3
---@param roll number
---@param referenceFrame ReferenceFrame?
---@param vessel Vessel?
function Debug.set_direction(direction, roll, referenceFrame, vessel) end

-- Rotate a vessel about the given axis, in its own reference frame, by the given angle.
--  angle: Angle to rotate by, in degrees.
--  axis: Axis to rotate about.
--  vessel: Vessel to rotate. Defaults to the active vessel.
---@param angle number
---@param axis vec3
---@param vessel Vessel?
function Debug.apply_rotation(angle, axis, vessel) end

-- Set the angular velocity of a vessel, expressed in the given reference frame. Pass a
-- zero vector to stop the vessel rotating.
--
-- The whole vessel is put into a rigid rotation about its center of mass, so it spins in
-- place rather than shearing apart or translating.
--  angularVelocity: Angular velocity, in rad/s. The direction
-- is the axis of rotation and the magnitude is the rate.
--  referenceFrame: Reference frame the angular velocity is in. Defaults to
-- the vessel's surface reference frame.
--  vessel: Vessel to rotate. Defaults to the active vessel.
---@param angularVelocity vec3
---@param referenceFrame ReferenceFrame?
---@param vessel Vessel?
function Debug.set_angular_velocity(angularVelocity, referenceFrame, vessel) end

-- Exert a constant force on a part, acting at the given position.
-- An object that can be used to remove or modify the force.
--  part: The part to apply the force to.
--  force: A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  position: The position at which the force acts, as a vector.
--  referenceFrame: The reference frame that the
-- force and position are in.
--
-- The force is removed when the client that added it disconnects.
---@param part Part
---@param force vec3
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return Force
function Debug.add_force(part, force, position, referenceFrame) end

-- Exert an instantaneous force on a part, acting at the given position.
--  part: The part to apply the force to.
--  force: A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  position: The position at which the force acts, as a vector.
--  referenceFrame: The reference frame that the
-- force and position are in.
-- The force is applied instantaneously in a single physics update.
---@param part Part
---@param force vec3
---@param position vec3
---@param referenceFrame ReferenceFrame
function Debug.instantaneous_force(part, force, position, referenceFrame) end

-- Fill every resource tank on a vessel to its maximum capacity.
--  vessel: Vessel to fill. Defaults to the active vessel.
---@param vessel Vessel?
function Debug.fill_all_resources(vessel) end

-- Fill the tanks of a single resource on a vessel to their maximum capacity.
--  resourceName: Name of the resource to fill, for example
-- "LiquidFuel".
--  vessel: Vessel to fill. Defaults to the active vessel.
---@param resourceName string
---@param vessel Vessel?
function Debug.fill_resources(resourceName, vessel) end

-- Research every node in the technology tree and purchase every part in it.
-- Only available in career and science mode.
function Debug.unlock_technology_tree() end

-- Upgrade every building at the space center to its highest level.
-- Only available in career mode.
function Debug.upgrade_facilities() end

-- Raise every kerbal in the roster to the highest experience level.
function Debug.max_kerbal_experience() end

-- ============================================================================
-- Service: Drawing
-- ============================================================================

-- Provides functionality for drawing objects in the flight scene, the map view, the editor
-- and the tracking station.
--
-- For drawing and interacting with the user interface, see the UI service.
-- Objects drawn by a client are removed when that client disconnects.
--
---@class Drawing
---@field MapMarkerIcon MapMarkerIcon
local Drawing = {}

-- Draw a line in the scene.
--  start: Position of the start of the line.
--  end: Position of the end of the line.
--  referenceFrame: Reference frame that the positions are in.
--  visible: Whether the line is visible.
---@param start vec3
---@param _end_ vec3
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Line
function Drawing.add_line(start, _end_, referenceFrame, visible) end

-- Draw a direction vector in the scene, starting from the origin of the given reference frame.
--  direction: Direction to draw the line in.
--  referenceFrame: Reference frame that the direction is in and defines the start position.
--  length: The length of the line.
--  visible: Whether the line is visible.
---@param direction vec3
---@param referenceFrame ReferenceFrame
---@param length number
---@param visible boolean
---@return Line
function Drawing.add_direction(direction, referenceFrame, length, visible) end

-- Draw a direction vector in the scene, from the center of mass of the active vessel.
--  direction: Direction to draw the line in.
--  referenceFrame: Reference frame that the direction is in.
--  length: The length of the line.
--  visible: Whether the line is visible.
---@param direction vec3
---@param referenceFrame ReferenceFrame
---@param length number
---@param visible boolean
---@return Line
function Drawing.add_direction_from_com(direction, referenceFrame, length, visible) end

-- Draw the axes of a reference frame in the scene, as arrows from its origin.
--  referenceFrame: The reference frame.
--  length: The length of each axis.
--  visible: Whether the axes are visible.
-- The lines for the x, y and z axes, colored red, green and blue.
---@param referenceFrame ReferenceFrame
---@param length number
---@param visible boolean
---@return Line[]
function Drawing.add_axes(referenceFrame, length, visible) end

-- Draw a polygon in the scene, defined by a list of vertices.
--  vertices: Vertices of the polygon.
--  referenceFrame: Reference frame that the vertices are in.
--  visible: Whether the polygon is visible.
---@param vertices vec3[]
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Polygon
function Drawing.add_polygon(vertices, referenceFrame, visible) end

-- Draw an open line through a list of vertices in the scene.
--  vertices: Vertices of the line.
--  referenceFrame: Reference frame that the vertices are in.
--  visible: Whether the line is visible.
---@param vertices vec3[]
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Polyline
function Drawing.add_polyline(vertices, referenceFrame, visible) end

-- Draw a circle in the scene.
--  center: Position of the center of the circle.
--  normal: Normal of the plane of the circle.
--  radius: Radius of the circle, in meters.
--  referenceFrame: Reference frame that the position and normal are in.
--  visible: Whether the circle is visible.
--
-- Throws an exception if the normal is zero.
---@param center vec3
---@param normal vec3
---@param radius number
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Circle
function Drawing.add_circle(center, normal, radius, referenceFrame, visible) end

-- Draw an arc of a circle in the scene.
--  center: Position of the center of the arc.
--  normal: Normal of the plane of the arc.
--  startDirection: Direction from the center to the start of the arc.
--  angle: Angle of the arc, in radians.
--  radius: Radius of the arc, in meters.
--  referenceFrame: Reference frame that the position and directions are in.
--  visible: Whether the arc is visible.
--
-- The arc turns counterclockwise about the normal, seen from the side it points to.
-- Throws an exception if the normal is zero, or the start direction is parallel to it.
---@param center vec3
---@param normal vec3
---@param startDirection vec3
---@param angle number
---@param radius number
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Arc
function Drawing.add_arc(center, normal, startDirection, angle, radius, referenceFrame, visible) end

-- Draw the path of an orbit in the scene.
--  orbit: The orbit.
--  visible: Whether the path is visible.
--
-- The path follows the orbit as it changes, and ends where the orbit leaves the
-- sphere of influence of its body.
---@param orbit Orbit
---@param visible boolean
---@return OrbitPath
function Drawing.add_orbit(orbit, visible) end

-- Draw the edges of a box in the scene.
--  center: Position of the center of the box.
--  size: Lengths of the sides of the box along its x, y and z axes, in meters.
--  referenceFrame: Reference frame that the position and rotation are in.
--  rotation: Rotation of the box, as a quaternion.
--  visible: Whether the box is visible.
---@param center vec3
---@param size vec3
---@param referenceFrame ReferenceFrame
---@param rotation quaternion
---@param visible boolean
---@return Box
function Drawing.add_box(center, size, referenceFrame, rotation, visible) end

-- Draw a point in the scene, as a dot that keeps its size on screen.
--  position: Position of the point.
--  referenceFrame: Reference frame that the position is in.
--  visible: Whether the point is visible.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Point
function Drawing.add_point(position, referenceFrame, visible) end

-- Draw a solid sphere in the scene.
--  center: Position of the center of the sphere.
--  radius: Radius of the sphere, in meters.
--  referenceFrame: Reference frame that the position is in.
--  visible: Whether the sphere is visible.
---@param center vec3
---@param radius number
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return Sphere
function Drawing.add_sphere(center, radius, referenceFrame, visible) end

-- Draw text in the scene.
--  text: The string to draw.
--  referenceFrame: Reference frame that the text position is in.
--  position: Position of the text.
--  rotation: Rotation of the text, as a quaternion.
--  visible: Whether the text is visible.
---@param text string
---@param referenceFrame ReferenceFrame
---@param position vec3
---@param rotation quaternion
---@param visible boolean
---@return Text
function Drawing.add_text(text, referenceFrame, position, rotation, visible) end

-- Draw a marker on the navball, pointing in the given direction.
--  direction: Direction that the marker points in.
--  referenceFrame: Reference frame that the direction is in.
--  visible: Whether the marker is visible.
---@param direction vec3
---@param referenceFrame ReferenceFrame
---@param visible boolean
---@return NavballMarker
function Drawing.add_navball_marker(direction, referenceFrame, visible) end

-- Draw a marker in the map view, with one of the game's own map icons.
--  position: Position of the marker.
--  referenceFrame: Reference frame that the position is in.
--  icon: The icon that the marker is drawn with.
--  caption: The caption shown when the mouse is over the marker.
--  visible: Whether the marker is visible.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@param icon MapMarkerIcon
---@param caption string
---@param visible boolean
---@return MapMarker
function Drawing.add_map_marker(position, referenceFrame, icon, caption, visible) end

-- Load an image that markers can be drawn with, from the contents of a PNG or JPEG
-- file. The transparency of a PNG image is kept.
--  data: The contents of the image file.
--
-- Throws an exception if the data is not a PNG or JPEG image.
---@param data any
---@return Image
function Drawing.add_image(data) end

-- Remove all objects being drawn.
--  clientOnly: If true, only remove objects created by the calling client.
---@param clientOnly boolean
function Drawing.clear(clientOnly) end

-- The icon a `Drawing.MapMarker` is drawn with, from the game's own map icons.
---@enum MapMarkerIcon
MapMarkerIcon = {
	-- A plain marker.
	Generic = 0,
	-- A celestial body.
	CelestialBody = 1,
	-- An apoapsis.
	Apoapsis = 2,
	-- A periapsis.
	Periapsis = 3,
	-- An ascending node.
	AscendingNode = 4,
	-- A descending node.
	DescendingNode = 5,
	-- A maneuver node.
	ManeuverNode = 6,
	-- An encounter with a sphere of influence.
	Encounter = 7,
	-- An escape from a sphere of influence.
	Escape = 8,
	-- An impact with the surface.
	Impact = 9,
	-- A closest approach to a target.
	CloseApproach = 10,
	-- An intersection with the orbit of a target.
	Intersect = 11,
	-- A ship.
	Ship = 12,
	-- A probe.
	Probe = 13,
	-- A relay.
	Relay = 14,
	-- A station.
	Station = 15,
	-- A base.
	Base = 16,
	-- A lander.
	Lander = 17,
	-- A rover.
	Rover = 18,
	-- A plane.
	Plane = 19,
	-- A kerbal on EVA.
	EVA = 20,
	-- A flag.
	Flag = 21,
	-- Debris.
	Debris = 22,
	-- An asteroid or comet.
	SpaceObject = 23,
	-- Deployed science equipment.
	DeployedScience = 24,
	-- A launch site.
	LaunchSite = 25,
	-- A runway.
	Runway = 26,
	-- The Kerbal Space Center.
	KSC = 27,
}

-- A solid sphere. Created using `Drawing.AddSphere`.
--
-- The sphere is drawn with an additive material, so a darker color draws it more
-- transparent.
---@class Sphere
-- Position of the center of the sphere.
---@field center vec3
-- Radius of the sphere, in meters.
---@field radius number
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the object.
---@field color ColorRGB
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Sphere = {}

-- Remove the object.
function Sphere:remove() end

-- A circle. Created using `Drawing.AddCircle`.
---@class Circle
-- Position of the center of the circle.
---@field center vec3
-- Normal of the plane of the circle.
---@field normal vec3
-- Radius of the circle, in meters.
---@field radius number
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Circle = {}

-- Remove the object.
function Circle:remove() end

-- An image that markers can be drawn with. Created using `Drawing.AddImage`.
--
-- An image is kept across scene changes, until it is removed or the client that
-- created it disconnects.
---@class Image
-- The width of the image, in pixels.
---@field width integer
-- The height of the image, in pixels.
---@field height integer
local Image = {}

-- Remove the image. A marker drawn with it goes back to its own icon.
function Image:remove() end

-- A line. Created using `Drawing.AddLine`.
---@class Line
-- Start position of the line.
---@field start vec3
-- End position of the line.
---@field end vec3
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Line = {}

-- Remove the object.
function Line:remove() end

-- Text. Created using `Drawing.AddText`.
---@class Text
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- Position of the text.
---@field position vec3
-- Rotation of the text as a quaternion.
---@field rotation quaternion
-- Whether the text turns to face the camera, in place of its `Drawing.Text.Rotation`.
---@field face_camera boolean
-- The text string
---@field content string
-- Name of the font
---@field font string
-- Font size.
---@field size integer
-- Character size.
---@field character_size number
-- Font style.
---@field style FontStyle
-- Alignment.
---@field alignment TextAlignment
-- Line spacing.
---@field line_spacing number
-- Anchor.
---@field anchor TextAnchor
-- Set the color
---@field color ColorRGB
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Text = {}

-- A list of all available fonts.
---@return string[]
function Text.available_fonts() end

-- Remove the object.
function Text:remove() end

-- A line through a list of vertices, open at its ends. Created using
-- `Drawing.AddPolyline`.
---@class Polyline
-- Vertices for the polyline.
---@field vertices vec3[]
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Polyline = {}

-- Remove the object.
function Polyline:remove() end

-- A polygon. Created using `Drawing.AddPolygon`.
---@class Polygon
-- Vertices for the polygon.
---@field vertices vec3[]
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Polygon = {}

-- Remove the object.
function Polygon:remove() end

-- A marker drawn in the map view, with one of the game's own map icons. Created using
-- `Drawing.AddMapMarker`.
---@class MapMarker
-- Reference frame that the position of the marker is in.
---@field reference_frame ReferenceFrame
-- Whether the marker is visible.
---@field visible boolean
-- Position of the marker.
---@field position vec3
-- The icon that the marker is drawn with.
---@field icon MapMarkerIcon
-- The image that the marker is drawn with in place of its icon, or null to draw the
-- icon.
---@field image Image?
-- The caption shown when the mouse is over the marker.
---@field caption string
-- The color of the marker.
---@field color ColorRGB
local MapMarker = {}

-- Remove the marker.
function MapMarker:remove() end

-- The path of an orbit. Created using `Drawing.AddOrbit`.
---@class OrbitPath
-- The orbit.
---@field orbit Orbit
-- Whether the whole orbit is drawn, up to where it leaves the sphere of influence of
-- its body. When false, the orbit is drawn from `Drawing.OrbitPath.StartTrueAnomaly`
-- to `Drawing.OrbitPath.EndTrueAnomaly`.
---@field whole_orbit boolean
-- The true anomaly at which the path starts, in radians.
--
-- Setting this sets `Drawing.OrbitPath.WholeOrbit` to false.
---@field start_true_anomaly number
-- The true anomaly at which the path ends, in radians.
--
-- Setting this sets `Drawing.OrbitPath.WholeOrbit` to false.
---@field end_true_anomaly number
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local OrbitPath = {}

-- Remove the object.
function OrbitPath:remove() end

-- A marker drawn on the navball. Created using `Drawing.AddNavballMarker`.
---@class NavballMarker
-- Reference frame that the direction of the marker is in.
---@field reference_frame ReferenceFrame
-- Whether the marker is visible.
--
-- A visible marker is still hidden while it is on the far side of the navball.
---@field visible boolean
-- Direction that the marker is drawn at.
---@field direction vec3
-- Set the color
---@field color ColorRGB
-- The icon that the marker is drawn with.
-- See `Drawing.NavballMarker.AvailableIcons` for the icons that can be used.
---@field icon string
-- The image that the marker is drawn with in place of its icon, or null to draw the
-- icon.
---@field image Image?
-- Size of the marker, relative to the size of the navball's own markers.
---@field size number
local NavballMarker = {}

-- Remove the marker.
function NavballMarker:remove() end

-- A list of all available icons, taken from "GameData/Squad/Contracts/Icons/".
---@return string[]
function NavballMarker.available_icons() end

-- A point, drawn as a dot that keeps its size on screen. Created using
-- `Drawing.AddPoint`.
---@class Point
-- Position of the point.
---@field position vec3
-- Diameter of the point, in pixels.
---@field size number
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the object.
---@field color ColorRGB
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Point = {}

-- Remove the object.
function Point:remove() end

-- An arc of a circle. Created using `Drawing.AddArc`.
---@class Arc
-- Position of the center of the arc.
---@field center vec3
-- Normal of the plane of the arc.
---@field normal vec3
-- Direction from the center to the start of the arc.
---@field start_direction vec3
-- Angle of the arc, in radians.
---@field angle number
-- Radius of the arc, in meters.
---@field radius number
-- Reference frame for the positions of the object.
---@field reference_frame ReferenceFrame
-- The color of the path.
--
-- For a path drawn with more than one color, this is the color at its start.
---@field color ColorRGB
-- The colors of the path, blended evenly from its start to its end.
--
-- Throws an exception if the list is empty or holds more than 8 colors.
---@field colors ColorRGB[]
-- Whether an arrow head is drawn at the start.
---@field start_arrow boolean
-- Whether an arrow head is drawn at the end.
---@field end_arrow boolean
-- The size of the arrow heads, relative to the thickness.
---@field arrow_size number
-- Text drawn halfway along the path, facing the camera. Empty for no label.
---@field label string
-- Whether the path is drawn as a dashed line.
---@field dashed boolean
-- The thickness of the path.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Arc = {}

-- Remove the object.
function Arc:remove() end

-- The edges of a box. Created using `Drawing.AddBox`.
---@class Box
-- Reference frame for the position and rotation of the box.
---@field reference_frame ReferenceFrame
-- Position of the center of the box.
---@field center vec3
-- Lengths of the sides of the box along its x, y and z axes, in meters.
---@field size vec3
-- Rotation of the box, as a quaternion.
---@field rotation quaternion
-- The color of the edges.
---@field color ColorRGB
-- The thickness of the edges.
---@field thickness number
-- Whether the object is visible.
---@field visible boolean
-- Material used to render the object.
-- Creates the material from a shader with the given name.
---@field material string
local Box = {}

-- Remove the object.
function Box:remove() end

-- ============================================================================
-- Service: SpaceCenter
-- ============================================================================

-- Provides functionality to interact with Kerbal Space Program. This includes controlling
-- the active vessel, managing its resources, planning maneuver nodes and auto-piloting.
--
---@class SpaceCenter
---@field GameMode GameMode
---@field MapFilterType MapFilterType
---@field WarpMode WarpMode
---@field AlarmMessageAction AlarmMessageAction
---@field AlarmType AlarmType
---@field AlarmWarpAction AlarmWarpAction
---@field AltimeterMode AltimeterMode
---@field AutoPilotUpdateMode AutoPilotUpdateMode
---@field CameraMode CameraMode
---@field CommLinkType CommLinkType
---@field ContractState ContractState
---@field ControlInputMode ControlInputMode
---@field ControlSource ControlSource
---@field ControlState ControlState
---@field CrewMemberGender CrewMemberGender
---@field CrewMemberType CrewMemberType
---@field DeltaVSituation DeltaVSituation
---@field EditorFacility EditorFacility
---@field MitigationMode MitigationMode
---@field RateFilterMode RateFilterMode
---@field ResourceFlowMode ResourceFlowMode
---@field RosterStatus RosterStatus
---@field SASMode SASMode
---@field SpeedMode SpeedMode
---@field SuitType SuitType
---@field VesselSituation VesselSituation
---@field VesselType VesselType
---@field AntennaTargetMode AntennaTargetMode
---@field AutoStrutMode AutoStrutMode
---@field DeployableState DeployableState
---@field DockingPortState DockingPortState
---@field DrainMode DrainMode
---@field FieldType FieldType
---@field MotorState MotorState
---@field ParachuteSafeState ParachuteSafeState
---@field ParachuteState ParachuteState
---@field ResourceConverterState ResourceConverterState
---@field AxisRange AxisRange
---@field BoundingBox BoundingBox
---@field CommNode CommNode
---@field FlightLogEntry FlightLogEntry
---@field LaunchSite LaunchSite
---@field Wrench Wrench
---@field ActionGroupAction ActionGroupAction
---@field RoboticAxis RoboticAxis
---@field ScienceData ScienceData
---@field ScienceSubject ScienceSubject
-- The current mode the game is in.
---@field game_mode GameMode
-- The names of the installed expansions, for example "Serenity" (Breaking Ground)
-- or "MakingHistory" (Making History).
---@field expansions string[]
-- The current amount of science.
---@field science number
-- The current amount of funds.
---@field funds number
-- The current amount of reputation.
---@field reputation number
-- The currently active vessel.
---@field active_vessel Vessel?
-- A list of all the vessels in the game.
---@field vessels Vessel[]
-- A list of available launch sites.
---@field launch_sites LaunchSite[]
-- A dictionary of all celestial bodies (planets, moons, etc.) in the game,
-- keyed by the name of the body.
---@field bodies any
-- The currently targeted celestial body.
---@field target_body CelestialBody?
-- The currently targeted vessel.
---@field target_vessel Vessel?
-- The currently targeted docking port.
---@field target_docking_port DockingPort?
-- The waypoint manager.
---@field waypoint_manager WaypointManager
-- The contract manager.
---@field contract_manager ContractManager
-- The alarm manager.
---@field alarm_manager AlarmManager
-- The editor, for inspecting the vessel that is being constructed.
---@field editor Editor
-- Whether the game can be saved.
--
-- The game cannot be saved in some flight states, e.g. while under acceleration
-- or moving over the surface. Setting
-- `KRPC.GameScene` to leave flight saves the
-- game only when this is true.
---@field can_save boolean
-- An object that can be used to control the camera.
---@field camera Camera
-- Whether the UI is visible.
---@field ui_visible boolean
-- Whether the navball is visible.
---@field navball boolean
-- The current mode of the altimeter.
---@field altimeter_mode AltimeterMode
-- The current universal time in seconds.
---@field ut number
-- The value of the <a href="https://en.wikipedia.org/wiki/Gravitational_constant:
-- gravitational constant G in N(m/kg)^2.
---@field g number
-- The multiplier the game applies to every buoyant force.
--
-- Stock KSP sets it to 1.2. A buoyant force is a fifth larger than
-- <a href="https://en.wikipedia.org/wiki/Archimedes%27_principle: Archimedes'
-- principle alone gives.
---@field buoyancy_scalar number
-- The current time warp mode. Returns `SpaceCenter.WarpMode.None` if time
-- warp is not active, `SpaceCenter.WarpMode.Rails` if regular "on-rails" time warp
-- is active, or `SpaceCenter.WarpMode.Physics` if physical time warp is active.
---@field warp_mode WarpMode
-- The current warp rate. This is the rate at which time is passing for
-- either on-rails or physical time warp. For example, a value of 10 means
-- time is passing 10x faster than normal. Returns 1 if time warp is not
-- active.
---@field warp_rate number
-- The current warp factor. This is the index of the rate at which time
-- is passing for either regular "on-rails" or physical time warp. Returns 0
-- if time warp is not active. When in on-rails time warp, this is equal to
-- `SpaceCenter.RailsWarpFactor`, and in physics time warp, this is equal to
-- `SpaceCenter.PhysicsWarpFactor`.
---@field warp_factor number
-- The time warp rate, using regular "on-rails" time warp. A value between
-- 0 and 7 inclusive. 0 means no time warp. Returns 0 if physical time warp
-- is active.
--
-- If requested time warp factor cannot be set, it will be set to the next
-- lowest possible value. For example, if the vessel is too close to a
-- planet. See <a href="https://wiki.kerbalspaceprogram.com/wiki/Time_warp:
-- the KSP wiki for details.
--
-- Outside the flight scene, every factor can be set.
---@field rails_warp_factor integer
-- The physical time warp rate. A value between 0 and 3 inclusive. 0 means
-- no time warp. Returns 0 if regular "on-rails" time warp is active.
---@field physics_warp_factor integer
-- The current maximum regular "on-rails" warp factor that can be set.
-- A value between 0 and 7 inclusive. See
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Time_warp: the KSP wiki
-- for details.
--
-- Outside the flight scene, this is the highest factor.
---@field maximum_rails_warp_factor integer
-- The Kerbals in the roster.
---@field kerbals CrewMember[]
-- The visible objects in map mode.
---@field map_filter MapFilterType
-- Whether Ferram Aerospace Research is installed.
---@field far_available boolean
-- Whether Action Groups Extended is installed.
---@field ag_ext_available boolean
-- Whether RealFuels is installed.
---@field real_fuels_available boolean
-- Whether RealChute is installed.
---@field real_chute_available boolean
-- Whether Procedural Fairings is installed.
---@field procedural_fairings_available boolean
-- Whether Near Future Solar is installed.
---@field near_future_solar_available boolean
-- Whether DMagic's DMModuleScienceAnimateGeneric is installed.
---@field d_magic_available boolean
-- Whether Firespitter is installed.
---@field firespitter_available boolean
-- Whether KerbalActuators is installed.
---@field kerbal_actuators_available boolean
-- Whether KSPCommunityPartModules is installed.
---@field ksp_community_part_modules_available boolean
-- Whether kOS is installed.
---@field kos_available boolean
-- Whether B9PartSwitch is installed.
---@field b9_part_switch_available boolean
-- Whether TweakScale Rescaled is installed.
---@field tweak_scale_rescaled_available boolean
-- Whether RealAntennas is installed.
---@field real_antennas_available boolean
local SpaceCenter = {}

-- Clears the current target.
function SpaceCenter.clear_target() end

-- Returns a list of vessels from the given `craftDirectory`
-- that can be launched.
--  craftDirectory: Name of the directory in the current saves
-- "Ships" directory. For example "VAB" or "SPH".
---@param craftDirectory string
---@return string[]
function SpaceCenter.launchable_vessels(craftDirectory) end

-- Launch a vessel.
--  craftDirectory: Name of the directory in the current saves
-- "Ships" directory, that contains the craft file.
-- For example "VAB" or "SPH".
--  name: Name of the vessel to launch. This is the name of the ".craft" file
-- in the save directory, without the ".craft" file extension.
--  launchSite: Name of the launch site. For example "LaunchPad" or
-- "Runway".
--  crew: The Kerbals to place in the craft, by name. Controls how the craft is
-- crewed, as described in the remarks.
--  recover: If true and there is a vessel on the launch site,
-- recover it before launching.
--  flagUrl: If not null, the asset URL of the mission flag to use for the launch.
--
-- The `crew` parameter controls how the craft is crewed:
-- <list type="bullet: If null, the craft's default crew assignments are used.
-- If an empty list, the craft is launched with no crew.
-- Otherwise, the named Kerbals are placed in the craft in the order
-- given: the first name takes the first seat, the second name the next seat, and so on,
-- scanning the craft's parts in order. No other Kerbals are hired to fill remaining seats.
-- Throws an exception, without launching, if a name does not match an available Kerbal
-- or the craft has too few seats for the requested crew.
-- Throws an exception if any of the games pre-flight checks fail.
---@param craftDirectory string
---@param name string
---@param launchSite string
---@param crew string[]?
---@param recover boolean
---@param flagUrl string
function SpaceCenter.launch_vessel(craftDirectory, name, launchSite, crew, recover, flagUrl) end

-- Launch a new vessel from the VAB onto the launchpad.
--  name: Name of the vessel to launch.
--  recover: If true and there is a vessel on the launch pad,
-- recover it before launching.
--
-- This is equivalent to calling `SpaceCenter.LaunchVessel` with the craft directory
-- set to "VAB" and the launch site set to "LaunchPad".
-- Throws an exception if any of the games pre-flight checks fail.
---@param name string
---@param recover boolean
function SpaceCenter.launch_vessel_from_vab(name, recover) end

-- Launch a new vessel from the SPH onto the runway.
--  name: Name of the vessel to launch.
--  recover: If true and there is a vessel on the runway,
-- recover it before launching.
--
-- This is equivalent to calling `SpaceCenter.LaunchVessel` with the craft directory
-- set to "SPH" and the launch site set to "Runway".
-- Throws an exception if any of the games pre-flight checks fail.
---@param name string
---@param recover boolean
function SpaceCenter.launch_vessel_from_sph(name, recover) end

-- Save the game with a given name.
-- This will create a save file called name.sfs in the folder of the
-- current save game.
--  name: Name of the save.
---@param name string
function SpaceCenter.save(name) end

-- Load the game with the given name.
-- This will create a load a save file called name.sfs from the folder of the
-- current save game.
--  name: Name of the save.
---@param name string
function SpaceCenter.load(name) end

-- Save a quicksave.
--
-- This is the same as calling `SpaceCenter.Save` with the name "quicksave".
function SpaceCenter.quicksave() end

-- Load a quicksave.
--
-- This is the same as calling `SpaceCenter.Load` with the name "quicksave".
function SpaceCenter.quickload() end

-- Whether the current flight can be reverted to launch.
---@return boolean
function SpaceCenter.can_revert_to_launch() end

-- Revert the current flight to launch.
function SpaceCenter.revert_to_launch() end

-- Transfers a crew member to a different part.
--  crewMember: The crew member to transfer.
--  targetPart: The part to move them to.
---@param crewMember CrewMember
---@param targetPart Part
function SpaceCenter.transfer_crew(crewMember, targetPart) end

-- Returns true if regular "on-rails" time warp can be used, at the specified warp
-- `factor`. The maximum time warp rate is limited by various things,
-- including how close the active vessel is to a planet. See
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Time_warp: the KSP wiki
-- for details.
--
-- Outside the flight scene, every valid factor can be used.
--  factor: The warp factor to check.
---@param factor integer
---@return boolean
function SpaceCenter.can_rails_warp_at(factor) end

-- Uses time acceleration to warp forward to a time in the future, specified
-- by universal time `ut`. This call blocks until the desired
-- time is reached. Uses regular "on-rails" or physical time warp as appropriate.
-- For example, physical time warp is used when the active vessel is traveling
-- through an atmosphere. When using regular "on-rails" time warp, the warp
-- rate is limited by `maxRailsRate`, and when using physical
-- time warp, the warp rate is limited by `maxPhysicsRate`.
--
-- Outside the flight scene, only regular "on-rails" time warp is used.
-- Throws an exception if the game scene changes during the time warp.
--  ut: The universal time to warp to, in seconds.
--  maxRailsRate: The maximum warp rate in regular "on-rails" time warp.
--
--  maxPhysicsRate: The maximum warp rate in physical time warp.
---@param ut number
---@param maxRailsRate number
---@param maxPhysicsRate number
function SpaceCenter.warp_to(ut, maxRailsRate, maxPhysicsRate) end

-- Converts a position from one reference frame to another.
--  position: Position, as a vector, in reference frame
-- `from`.
--  from: The reference frame that the position is in.
--  to: The reference frame to covert the position to.
-- The corresponding position, as a vector, in reference frame
-- `to`.
---@param position vec3
---@param from ReferenceFrame
---@param to ReferenceFrame
---@return vec3
function SpaceCenter.transform_position(position, from, to) end

-- Converts a direction from one reference frame to another.
--  direction: Direction, as a vector, in reference frame
-- `from`.
--  from: The reference frame that the direction is in.
--  to: The reference frame to covert the direction to.
-- The corresponding direction, as a vector, in reference frame
-- `to`.
---@param direction vec3
---@param from ReferenceFrame
---@param to ReferenceFrame
---@return vec3
function SpaceCenter.transform_direction(direction, from, to) end

-- Converts a rotation from one reference frame to another.
--  rotation: Rotation, as a quaternion of the form (x, y, z, w),
-- in reference frame `from`.
--  from: The reference frame that the rotation is in.
--  to: The reference frame to covert the rotation to.
-- The corresponding rotation, as a quaternion of the form
-- (x, y, z, w), in reference frame `to`.
---@param rotation quaternion
---@param from ReferenceFrame
---@param to ReferenceFrame
---@return quaternion
function SpaceCenter.transform_rotation(rotation, from, to) end

-- Converts a velocity (acting at the specified position) from one reference frame
-- to another. The position is required to take the relative angular velocity of the
-- reference frames into account.
--  position: Position, as a vector, in reference frame
-- `from`.
--  velocity: Velocity, as a vector that points in the direction of travel and
-- whose magnitude is the speed in m/s, in reference frame
-- `from`.
--  from: The reference frame that the position and velocity are in.
--  to: The reference frame to covert the velocity to.
-- The corresponding velocity, as a vector, in reference frame
-- `to`.
---@param position vec3
---@param velocity vec3
---@param from ReferenceFrame
---@param to ReferenceFrame
---@return vec3
function SpaceCenter.transform_velocity(position, velocity, from, to) end

-- Cast a ray from a given position in a given direction, and return the distance to the hit point.
-- If no hit occurs, returns infinity.
--  position: Position, as a vector, of the origin of the ray.
--  direction: Direction of the ray, as a unit vector.
--  referenceFrame: The reference frame that the position and direction are in.
-- The distance to the hit, in meters, or infinity if there was no hit.
---@param position vec3
---@param direction vec3
---@param referenceFrame ReferenceFrame
---@return number
function SpaceCenter.raycast_distance(position, direction, referenceFrame) end

-- Cast a ray from a given position in a given direction, and return the part that it hits.
-- If no hit occurs, returns null.
--  position: Position, as a vector, of the origin of the ray.
--  direction: Direction of the ray, as a unit vector.
--  referenceFrame: The reference frame that the position and direction are in.
-- The part that was hit or null if there was no hit.
---@param position vec3
---@param direction vec3
---@param referenceFrame ReferenceFrame
---@return Part?
function SpaceCenter.raycast_part(position, direction, referenceFrame) end

-- Creates a Kerbal.
--  name:
--  job:
--  male:
---@param name string
---@param job string
---@param male boolean
function SpaceCenter.create_kerbal(name, job, male) end

-- Find a Kerbal by name.
--  name:
-- null if no Kerbal with the given name exists.
---@param name string
---@return CrewMember?
function SpaceCenter.get_kerbal(name) end

-- Saves a screenshot.
--  filePath: The path of the file to save.
--  scale: Resolution scaling factor
---@param filePath string
---@param scale integer
function SpaceCenter.screenshot(filePath, scale) end

-- The game mode.
-- Returned by `SpaceCenter.GameMode`
---@enum GameMode
GameMode = {
	-- Sandbox mode.
	Sandbox = 0,
	-- Career mode.
	Career = 1,
	-- Science career mode.
	Science = 2,
	-- Science sandbox mode.
	ScienceSandbox = 3,
	-- Mission mode.
	Mission = 4,
	-- Mission builder mode.
	MissionBuilder = 5,
	-- Scenario mode.
	Scenario = 6,
	-- Scenario mode that cannot be resumed.
	ScenarioNonResumable = 7,
}

-- The set of things that are visible in map mode.
--
-- The values may be combined.
---@enum MapFilterType
MapFilterType = {
	-- Everything.
	All = 32767,
	-- Nothing.
	None = 0,
	-- Debris.
	Debris = 1,
	-- Unknown.
	Unknown = 2,
	-- SpaceObjects.
	SpaceObjects = 4,
	-- Probes.
	Probes = 8,
	-- Rovers.
	Rovers = 16,
	-- Landers.
	Landers = 32,
	-- Ships.
	Ships = 64,
	-- Stations.
	Stations = 128,
	-- Bases.
	Bases = 256,
	-- EVAs.
	EVAs = 512,
	-- Flags.
	Flags = 1024,
	-- Planes.
	Plane = 2048,
	-- Relays.
	Relay = 4096,
	-- Launch Sites.
	Site = 8192,
	-- Deployed Science Controllers.
	DeployedScienceController = 16384,
}

-- The time warp mode.
-- Returned by `SpaceCenter.WarpMode`
---@enum WarpMode
WarpMode = {
	-- Time warp is active, and in regular "on-rails" mode.
	Rails = 0,
	-- Time warp is active, and in physical time warp mode.
	Physics = 1,
	-- Time warp is not active.
	None = 2,
}

-- The on-screen message action taken when an alarm fires.
-- See `SpaceCenter.Alarm.MessageAction`.
---@enum AlarmMessageAction
AlarmMessageAction = {
	-- Do not display a message when the alarm fires.
	NoMessage = 0,
	-- Display a message when the alarm fires.
	Message = 1,
	-- Display a message only if the alarm's vessel is not the currently active vessel.
	MessageIfNotActiveVessel = 2,
}

-- The type of an alarm. See `SpaceCenter.Alarm.Type`.
---@enum AlarmType
AlarmType = {
	-- An alarm for a specific date/time or a specific period in the future.
	Raw = 0,
	-- An alarm for the next apoapsis of a vessel.
	Apoapsis = 1,
	-- An alarm for the next periapsis of a vessel.
	Periapsis = 2,
	-- An alarm based on a maneuver node on the vessel's flight path.
	Maneuver = 3,
	-- An alarm for the next sphere of influence change on the vessel's flight path.
	SOIChange = 4,
	-- An alarm for the next planetary transfer window from the vessel's current
	-- orbit to a target body.
	TransferWindow = 5,
	-- The alarm is of a type not recognized by kRPC. Typically this is a type
	-- introduced by a mod.
	Unknown = 6,
}

-- The warp action taken when an alarm fires.
-- See `SpaceCenter.Alarm.WarpAction`.
---@enum AlarmWarpAction
AlarmWarpAction = {
	-- Do not change time warp when the alarm fires.
	NoChange = 0,
	-- Drop out of time warp when the alarm fires.
	StopWarp = 1,
	-- Pause the game when the alarm fires.
	PauseGame = 2,
}

-- The mode of the altitude reported on the altimeter.
-- See `SpaceCenter.AltimeterMode`.
---@enum AltimeterMode
AltimeterMode = {
	-- The altimeter is in the default mode.
	DEFAULT = 0,
	-- The altimeter is in the "Above Sea Level" mode.
	ASL = 1,
	-- The altimeter is in the "Above Ground Level" mode.
	AGL = 2,
}

-- When the auto-pilot's control loop runs within a server update, relative to the calls
-- the update executes. See `SpaceCenter.AutoPilot.UpdateMode`.
---@enum AutoPilotUpdateMode
AutoPilotUpdateMode = {
	-- The default. The control loop runs once the update has executed the calls it
	-- received, so a target set during a tick is flown on that tick.
	AfterCalls = 0,
	-- The control loop runs before the update executes any calls, so calls made during a
	-- tick see the attitude error and control output it computed for that tick.
	BeforeCalls = 1,
	-- The control loop runs only when `SpaceCenter.AutoPilot.Update` is called, so a
	-- program chooses where among its own calls it runs.
	Manual = 2,
}

-- See `SpaceCenter.Camera.Mode`.
---@enum CameraMode
CameraMode = {
	-- The camera is showing the active vessel, in "auto" mode.
	Automatic = 0,
	-- The camera is showing the active vessel, in "free" mode.
	Free = 1,
	-- The camera is showing the active vessel, in "chase" mode.
	Chase = 2,
	-- The camera is showing the active vessel, in "locked" mode.
	Locked = 3,
	-- The camera is showing the active vessel, in "orbital" mode.
	Orbital = 4,
	-- The Intra-Vehicular Activity view is being shown.
	IVA = 5,
	-- The map view is being shown.
	Map = 6,
}

-- The type of a communication link.
-- See `SpaceCenter.CommLink.Type`.
---@enum CommLinkType
CommLinkType = {
	-- Link is to a base station on Kerbin.
	Home = 0,
	-- Link is to a control source, for example a manned spacecraft.
	Control = 1,
	-- Link is to a relay satellite.
	Relay = 2,
}

-- The state of a contract. See `SpaceCenter.Contract.State`.
---@enum ContractState
ContractState = {
	-- The contract is active.
	Active = 0,
	-- The contract has been canceled.
	Canceled = 1,
	-- The contract has been completed.
	Completed = 2,
	-- The deadline for the contract has expired.
	DeadlineExpired = 3,
	-- The contract has been declined.
	Declined = 4,
	-- The contract has been failed.
	Failed = 5,
	-- The contract has been generated.
	Generated = 6,
	-- The contract has been offered to the player.
	Offered = 7,
	-- The contract was offered to the player, but the offer expired.
	OfferExpired = 8,
	-- The contract has been withdrawn.
	Withdrawn = 9,
}

-- See `SpaceCenter.Control.InputMode`.
---@enum ControlInputMode
ControlInputMode = {
	-- Control inputs are added to the vessels current control inputs.
	Additive = 0,
	-- Control inputs (when they are non-zero) override the vessels current control inputs.
	Override = 1,
}

-- The control source of a vessel.
-- See `SpaceCenter.Control.Source`.
---@enum ControlSource
ControlSource = {
	-- Vessel is controlled by a Kerbal.
	Kerbal = 0,
	-- Vessel is controlled by a probe core.
	Probe = 1,
	-- Vessel is not controlled.
	None = 2,
}

-- The control state of a vessel.
-- See `SpaceCenter.Control.State`.
---@enum ControlState
ControlState = {
	-- Full controllable.
	Full = 0,
	-- Partially controllable.
	Partial = 1,
	-- Not controllable.
	None = 2,
}

-- A crew member's gender.
-- See `SpaceCenter.CrewMember.Gender`.
---@enum CrewMemberGender
CrewMemberGender = {
	-- Male.
	Male = 0,
	-- Female.
	Female = 1,
}

-- The type of a crew member.
-- See `SpaceCenter.CrewMember.Type`.
---@enum CrewMemberType
CrewMemberType = {
	-- An applicant for crew.
	Applicant = 0,
	-- Rocket crew.
	Crew = 1,
	-- A tourist.
	Tourist = 2,
	-- An unowned crew member.
	Unowned = 3,
}

-- The situation the game's own delta-v readout shows figures for.
-- See `SpaceCenter.Editor.DeltaVSituation`.
---@enum DeltaVSituation
DeltaVSituation = {
	-- At sea level on the selected body.
	SeaLevel = 0,
	-- At the selected altitude on the selected body.
	Altitude = 1,
	-- In vacuum.
	Vacuum = 2,
}

-- Editor facility.
-- See `SpaceCenter.LaunchSite.EditorFacility`.
---@enum EditorFacility
EditorFacility = {
	-- Vehicle Assembly Building.
	VAB = 1,
	-- Space Plane Hanger.
	SPH = 2,
	-- None.
	None = 0,
}

-- Controls one of the auto-pilot's individually-toggleable oscillation mitigations
-- (`SpaceCenter.AutoPilot.OscillationBandwidthFloorMode`,
-- `SpaceCenter.AutoPilot.OscillationFeedforwardMode`,
-- `SpaceCenter.AutoPilot.OscillationOutputFilterMode`).
---@enum MitigationMode
MitigationMode = {
	-- The default: the mitigation engages automatically, driven by the runtime oscillation
	-- detector and the hold gate. Rigid vessels are left untouched.
	Automatic = 0,
	-- The mitigation never engages. The other mitigations are unaffected.
	Off = 1,
	-- The mitigation is fully engaged at all times, regardless of what the oscillation
	-- detector reports.
	Forced = 2,
}

-- Controls the auto-pilot's rate-feedback filtering for an axis group, the mitigation that
-- removes a structural oscillation (wobble) from the measured angular velocity before the
-- control loops consume it.
-- See `SpaceCenter.AutoPilot.PitchYawRateFilterMode` and `SpaceCenter.AutoPilot.RollRateFilterMode`.
---@enum RateFilterMode
RateFilterMode = {
	-- The default. The auto-pilot detects structural oscillation at runtime, estimates its
	-- frequency and routes it to the appropriate filter: a notch for a low-frequency mode
	-- near the control band, a low-pass for a high-frequency mode, or a broadband low-pass
	-- while the frequency is not yet known. Rigid vessels are left untouched.
	Automatic = 0,
	-- No rate filtering. The other oscillation mitigations are unaffected.
	Off = 1,
	-- Force a notch filter at the manually set frequency
	-- (`SpaceCenter.AutoPilot.PitchYawOscillationFrequency` /
	-- `SpaceCenter.AutoPilot.RollOscillationFrequency`), for a vessel whose structural mode
	-- is known in advance.
	Notch = 2,
	-- Force a low-pass filter derived from the manually set frequency.
	LowPass = 3,
}

-- The way in which a resource flows between parts. See `SpaceCenter.Resources.FlowMode`.
---@enum ResourceFlowMode
ResourceFlowMode = {
	-- The resource flows to any part in the vessel. For example, electric charge.
	Vessel = 0,
	-- The resource flows from parts in the first stage, followed by the second,
	-- and so on. For example, mono-propellant.
	Stage = 1,
	-- The resource flows between adjacent parts within the vessel. For example,
	-- liquid fuel or oxidizer.
	Adjacent = 2,
	-- The resource does not flow. For example, solid fuel.
	None = 3,
}

-- A crew member's roster status.
-- See `SpaceCenter.CrewMember.RosterStatus`.
---@enum RosterStatus
RosterStatus = {
	-- Available.
	Available = 0,
	-- Assigned.
	Assigned = 1,
	-- Dead.
	Dead = 2,
	-- Missing.
	Missing = 3,
}

-- The behavior of the SAS auto-pilot. See `SpaceCenter.AutoPilot.SASMode`.
---@enum SASMode
SASMode = {
	-- Stability assist mode. Dampen out any rotation.
	StabilityAssist = 0,
	-- Point in the burn direction of the next maneuver node.
	Maneuver = 1,
	-- Point in the prograde direction.
	Prograde = 2,
	-- Point in the retrograde direction.
	Retrograde = 3,
	-- Point in the orbit normal direction.
	Normal = 4,
	-- Point in the orbit anti-normal direction.
	AntiNormal = 5,
	-- Point in the orbit radial direction.
	Radial = 6,
	-- Point in the orbit anti-radial direction.
	AntiRadial = 7,
	-- Point in the direction of the current target.
	Target = 8,
	-- Point away from the current target.
	AntiTarget = 9,
}

-- The mode of the speed reported in the navball.
-- See `SpaceCenter.Control.SpeedMode`.
---@enum SpeedMode
SpeedMode = {
	-- Speed is relative to the vessel's orbit.
	Orbit = 0,
	-- Speed is relative to the surface of the body being orbited.
	Surface = 1,
	-- Speed is relative to the current target.
	Target = 2,
}

-- A crew member's suit type.
-- See `SpaceCenter.CrewMember.SuitType`.
---@enum SuitType
SuitType = {
	-- Default.
	Default = 0,
	-- Vintage.
	Vintage = 1,
	-- Future.
	Future = 2,
	-- Slim.
	Slim = 3,
}

-- The situation a vessel is in.
-- See `SpaceCenter.Vessel.Situation`.
---@enum VesselSituation
VesselSituation = {
	-- Vessel is awaiting launch.
	PreLaunch = 0,
	-- Vessel is orbiting a body.
	Orbiting = 1,
	-- Vessel is on a sub-orbital trajectory.
	SubOrbital = 2,
	-- Escaping.
	Escaping = 3,
	-- Vessel is flying through an atmosphere.
	Flying = 4,
	-- Vessel is landed on the surface of a body.
	Landed = 5,
	-- Vessel has splashed down in an ocean.
	Splashed = 6,
	-- Vessel is docked to another.
	Docked = 7,
}

-- The type of a vessel.
-- See `SpaceCenter.Vessel.Type`.
---@enum VesselType
VesselType = {
	-- Base.
	Base = 0,
	-- Debris.
	Debris = 1,
	-- Lander.
	Lander = 2,
	-- Plane.
	Plane = 3,
	-- Probe.
	Probe = 4,
	-- Relay.
	Relay = 5,
	-- Rover.
	Rover = 6,
	-- Ship.
	Ship = 7,
	-- Station.
	Station = 8,
	-- SpaceObject.
	SpaceObject = 9,
	-- Unknown.
	Unknown = 10,
	-- EVA.
	EVA = 11,
	-- Flag.
	Flag = 12,
	-- DeployedScienceController.
	DeployedScienceController = 13,
	-- DeploedSciencePart.
	DeployedSciencePart = 14,
	-- DroppedPart.
	DroppedPart = 15,
	-- DeployedGroundPart.
	DeployedGroundPart = 16,
}

-- The kind of target a RealAntennas antenna points at. See `SpaceCenter.Antenna.TargetMode`.
---@enum AntennaTargetMode
AntennaTargetMode = {
	-- The antenna has no target. Omnidirectional antennas have none.
	None = 0,
	-- A vessel. See `SpaceCenter.Antenna.TargetVessel`.
	Vessel = 1,
	-- The center of a body. See `SpaceCenter.Antenna.TargetBody`.
	Body = 2,
	-- A position on or above a body. See `SpaceCenter.Antenna.SetTargetPosition`.
	Position = 3,
	-- An azimuth and elevation from the vessel's position. See
	-- `SpaceCenter.Antenna.SetTargetAzimuthElevation`.
	AzimuthElevation = 4,
	-- A direction relative to the vessel's orbital velocity. See
	-- `SpaceCenter.Antenna.SetTargetOrbitRelative`.
	OrbitRelative = 5,
}

-- The state of an auto-strut. `SpaceCenter.Part.AutoStrutMode`
---@enum AutoStrutMode
AutoStrutMode = {
	-- Off
	Off = 0,
	-- Root
	Root = 1,
	-- Heaviest
	Heaviest = 2,
	-- Grandparent
	Grandparent = 3,
	-- ForceRoot
	ForceRoot = 4,
	-- ForceHeaviest
	ForceHeaviest = 5,
	-- ForceGrandparent
	ForceGrandparent = 6,
}

-- The state of a deployable part.
-- `SpaceCenter.Antenna.State`, `SpaceCenter.CargoBay.State`,
-- `SpaceCenter.Leg.State`, `SpaceCenter.Radiator.State`,
-- `SpaceCenter.ResourceHarvester.State`, `SpaceCenter.SolarPanel.State`,
-- `SpaceCenter.Wheel.State`
---@enum DeployableState
DeployableState = {
	-- The part is fully deployed. A cargo bay in this state is fully open.
	-- Parts that cannot be retracted, such as fixed radiators, solar panels,
	-- antennas, landing legs and wheels, are always in this state.
	Deployed = 0,
	-- The part is fully retracted. A cargo bay in this state is closed and locked.
	Retracted = 1,
	-- The part is being deployed. A cargo bay in this state is opening.
	Deploying = 2,
	-- The part is being retracted. A cargo bay in this state is closing.
	Retracting = 3,
	-- The part is broken. Cargo bays and resource harvesters never report
	-- this state, as the game does not track damage for them.
	Broken = 4,
}

-- The state of a docking port. See `SpaceCenter.DockingPort.State`.
---@enum DockingPortState
DockingPortState = {
	-- The docking port is ready to dock to another docking port.
	Ready = 0,
	-- The docking port is docked to another docking port, or docked to
	-- another part (from the VAB/SPH).
	Docked = 1,
	-- The docking port is very close to another docking port,
	-- but has not docked. It is using magnetic force to acquire a solid dock.
	Docking = 2,
	-- The docking port has just been undocked from another docking port,
	-- and is disabled until it moves away by a sufficient distance
	-- (`SpaceCenter.DockingPort.ReengageDistance`).
	Undocking = 3,
	-- The docking port has a shield, and the shield is closed.
	Shielded = 4,
	-- The docking ports shield is currently opening/closing.
	Moving = 5,
}

-- Resource drain mode.
-- See `SpaceCenter.ResourceDrain.DrainMode`.
---@enum DrainMode
DrainMode = {
	-- Drains from the parent part.
	Part = 0,
	-- Drains from all available parts.
	Vessel = 1,
}

-- The type of a part module field. See `SpaceCenter.PartField.Type`.
---@enum FieldType
FieldType = {
	-- A boolean field. Access using `SpaceCenter.PartField.BoolValue`.
	Boolean = 0,
	-- An integer field. Access using `SpaceCenter.PartField.IntValue`.
	Integer = 1,
	-- A single precision floating point field. Access using `SpaceCenter.PartField.FloatValue`.
	Float = 2,
	-- A double precision floating point field. Access using `SpaceCenter.PartField.DoubleValue`.
	Double = 3,
	-- A string field. Access using `SpaceCenter.PartField.Value`.
	String = 4,
	-- A field whose type is not one of the above. Its value can still be read as a
	-- string using `SpaceCenter.PartField.Value`.
	Unknown = 5,
}

-- The state of the motor on a powered wheel. See `SpaceCenter.Wheel.MotorState`.
---@enum MotorState
MotorState = {
	-- The motor is idle.
	Idle = 0,
	-- The motor is running.
	Running = 1,
	-- The motor is disabled.
	Disabled = 2,
	-- The motor is inoperable.
	Inoperable = 3,
	-- The motor does not have enough resources to run.
	NotEnoughResources = 4,
}

-- The safety state of deploying a parachute. See `SpaceCenter.Parachute.SafeState`.
---@enum ParachuteSafeState
ParachuteSafeState = {
	-- The parachute is safe to deploy.
	Safe = 0,
	-- Deploying the parachute is risky, and it may break off.
	Risky = 1,
	-- The parachute is unsafe to deploy, and will break off.
	Unsafe = 2,
	-- The safety state is not available, because the vessel is not in an
	-- atmosphere or the parachute has already been deployed or cut.
	None = 3,
}

-- The state of a parachute. See `SpaceCenter.Parachute.State`.
---@enum ParachuteState
ParachuteState = {
	-- The parachute is safely tucked away inside its housing.
	Stowed = 0,
	-- The parachute is armed for deployment.
	Armed = 1,
	-- The parachute has been deployed and is providing some drag,
	-- but is not fully deployed yet. (Stock parachutes only)
	SemiDeployed = 2,
	-- The parachute is fully deployed.
	Deployed = 3,
	-- The parachute has been cut.
	Cut = 4,
}

-- The state of a resource converter. See `SpaceCenter.ResourceConverter.State`.
---@enum ResourceConverterState
ResourceConverterState = {
	-- Converter is running.
	Running = 0,
	-- Converter is idle.
	Idle = 1,
	-- Converter is missing a required resource.
	MissingResource = 2,
	-- No available storage for output resource.
	StorageFull = 3,
	-- At preset resource capacity.
	Capacity = 4,
	-- Unknown state. Possible with modified resource converters.
	-- In this case, check `SpaceCenter.ResourceConverter.StatusInfo` for more information.
	Unknown = 5,
}

-- The largest value of a quantity, such as a torque or a force, in the positive and the
-- negative direction of each of three axes.
---@class AxisRange
-- The value in the positive direction of each axis.
---@field positive vec3
-- The value in the negative direction of each axis, which is zero or less.
---@field negative vec3
---@overload fun(positive: vec3, negative: vec3): AxisRange
local AxisRange = {}

-- An axis-aligned bounding box, as the positions of its minimum and maximum vertices.
---@class BoundingBox
-- The position of the minimum vertex of the box.
---@field min vec3
-- The position of the maximum vertex of the box.
---@field max vec3
---@overload fun(min: vec3, max: vec3): BoundingBox
local BoundingBox = {}

-- Represents a communication node in the network. For example, a vessel or the KSC.
---@class CommNode
-- Name of the communication node.
---@field name string
-- Whether the communication node is on Kerbin.
---@field is_home boolean
-- Whether the communication node is a control point, for example a manned vessel.
---@field is_control_point boolean
-- Whether the communication node is a vessel.
---@field is_vessel boolean
-- The vessel for this communication node, or null if the node is not a vessel.
---@field vessel Vessel?
---@overload fun(name: string, is_home: boolean, is_control_point: boolean, is_vessel: boolean, vessel: Vessel?): CommNode
local CommNode = {}

-- An entry in a crew member's career flight log.
--
-- See `SpaceCenter.CrewMember.CareerLog`.
---@class FlightLogEntry
-- The flight identifier of the entry.
---@field flight integer
-- The type of the entry, e.g. Orbit or Land.
---@field type string
-- The name of the body the entry is for.
---@field target string
---@overload fun(flight: integer, type: string, target: string): FlightLogEntry
local FlightLogEntry = {}

-- A place where craft can be launched from.
-- More of these can be added with mods like Kerbal Konstructs.
---@class LaunchSite
-- The name of the launch site.
---@field name string
-- The celestial body the launch site is on.
---@field body CelestialBody
-- Which editor is normally used for this launch site.
---@field editor_facility EditorFacility
-- The latitude of the point vessels launch from, in degrees, or NaN if the
-- site has no spawn point.
---@field latitude number
-- The longitude of the point vessels launch from, in degrees, or NaN if the
-- site has no spawn point.
---@field longitude number
-- The altitude above sea level of the point vessels launch from, in meters, or
-- NaN if the site has no spawn point.
---@field altitude number
---@overload fun(name: string, body: CelestialBody, editor_facility: EditorFacility, latitude: number, longitude: number, altitude: number): LaunchSite
local LaunchSite = {}

-- A force and a torque that act together.
---@class Wrench
-- The force, in Newtons.
---@field force vec3
-- The torque, in N.m.
---@field torque vec3
---@overload fun(force: vec3, torque: vec3): Wrench
local Wrench = {}

-- An action, belonging to a part module, that is assigned to an action group.
-- Obtained by calling `SpaceCenter.Control.GetActionGroupActions`.
---@class ActionGroupAction
-- The part that the action acts on.
---@field part Part
-- The part module that the action belongs to. Returns null for a
-- part-level action that is not associated with a module. This only occurs when
-- Extended Action Groups is installed, as it can assign actions defined
-- directly on a part, rather than on one of its modules, to an action group.
---@field module Module?
-- The human-readable name of the action, as shown in the action group editor.
---@field name string
-- The non-localized identifier for the action.
---@field id string
---@overload fun(part: Part, module: Module?, name: string, id: string): ActionGroupAction
local ActionGroupAction = {}

-- An axis of a robotic controller.
--
-- See `SpaceCenter.RoboticController.Axes`.
---@class RoboticAxis
-- The part module the axis belongs to.
---@field module Module
-- The name of the field the axis controls.
---@field field_name string
---@overload fun(module: Module, field_name: string): RoboticAxis
local RoboticAxis = {}

-- Obtained by calling `SpaceCenter.Experiment.Data`.
---@class ScienceData
-- Data amount.
---@field data_amount number
-- Science value.
---@field science_value number
-- Transmit value.
---@field transmit_value number
---@overload fun(data_amount: number, science_value: number, transmit_value: number): ScienceData
local ScienceData = {}

-- Obtained by calling `SpaceCenter.Experiment.ScienceSubject`.
---@class ScienceSubject
-- The identifier of the subject, e.g. crewReport@KerbinSrfLandedLaunchPad.
---@field id string
-- The title of the subject, as shown in the science archives.
---@field title string
-- Whether the subject has been fully researched. This is true once the science banked for
-- the subject reaches the science cap. As the banked science (see `SpaceCenter.ScienceSubject.Science`) is
-- only updated after transmission/recovery, this reflects fully mining the subject over
-- repeated experiments, not whether a single run has produced data. To check whether a run
-- has produced data, and how valuable it is, use `SpaceCenter.Experiment.HasData` and
-- `SpaceCenter.ScienceData.TransmitValue`.
---@field is_complete boolean
-- Amount of science already earned from this subject, not updated until after
-- transmission/recovery.
---@field science number
-- Total science allowable for this subject.
---@field science_cap number
-- Multiply science value by this to determine data amount in mits.
---@field data_scale number
-- Multiplier for specific Celestial Body/Experiment Situation combination.
---@field subject_value number
-- Diminishing value multiplier for decreasing the science value returned from repeated
-- experiments.
---@field scientific_value number
---@overload fun(id: string, title: string, is_complete: boolean, science: number, science_cap: number, data_scale: number, subject_value: number, scientific_value: number): ScienceSubject
local ScienceSubject = {}

-- A wheel. Includes landing gear and rover wheels.
-- Obtained by calling `SpaceCenter.Part.Wheel`.
-- Can be used to control the motors, steering and deployment of wheels, among other things.
---@class Wheel
-- The part object for this wheel.
---@field part Part
-- The current state of the wheel.
---@field state DeployableState
-- Radius of the wheel, in meters.
---@field radius number
-- Whether the wheel is touching the ground.
---@field grounded boolean
-- Whether the wheel has brakes.
---@field has_brakes boolean
-- The braking force, as a percentage of maximum, when the brakes are applied.
---@field brakes number
-- Whether automatic friction control is enabled.
---@field auto_friction_control boolean
-- Manual friction control value. Only has an effect if automatic friction control is disabled.
-- A value between 0 and 5 inclusive.
---@field manual_friction_control number
-- Whether the wheel is deployable.
---@field deployable boolean
-- Whether the wheel is deployed.
---@field deployed boolean
-- Whether the wheel is powered by a motor.
---@field powered boolean
-- Whether the motor is enabled.
---@field motor_enabled boolean
-- Whether the direction of the motor is inverted.
---@field motor_inverted boolean
-- Whether the direction of the motor is inverted.
---@field motor_state MotorState
-- The output of the motor. This is the torque currently being generated, in
-- N.m.
---@field motor_output number
-- Whether automatic traction control is enabled.
-- A wheel only has traction control if it is powered.
---@field traction_control_enabled boolean
-- Setting for the traction control.
-- Only takes effect if the wheel has automatic traction control enabled.
-- A value between 0 and 5 inclusive.
---@field traction_control number
-- Manual setting for the motor limiter.
-- Only takes effect if the wheel has automatic traction control disabled.
-- A value between 0 and 100 inclusive.
---@field drive_limiter number
-- Whether the wheel has steering.
---@field steerable boolean
-- Whether the wheel steering is enabled.
---@field steering_enabled boolean
-- Whether the wheel steering is inverted.
---@field steering_inverted boolean
-- Whether the steering angle is automatically limited based on the vessel's speed,
-- reducing the maximum angle as the vessel moves faster. See also
-- `SpaceCenter.Wheel.SteeringAngleLimit`.
---@field steering_angle_auto boolean
-- The steering angle limit.
---@field steering_angle_limit number
-- Steering response time.
---@field steering_response_time number
-- Whether the wheel has suspension.
---@field has_suspension boolean
-- Suspension spring strength, as set in the editor.
---@field suspension_spring_strength number
-- Suspension damper strength, as set in the editor.
---@field suspension_damper_strength number
-- The spring constant of the suspension, in kN/m, or null while
-- the wheel is not grounded.
-- Throws an exception if the wheel has no suspension.
--
-- The game updates it while the wheel is grounded, from
-- `SpaceCenter.Wheel.SuspensionSpringStrength`, the vessel's mass, the wheel's compression and
-- the local gravity.
---@field suspension_spring number?
-- The damping constant of the suspension, in kN.s/m, or null
-- while the wheel is not grounded.
-- Throws an exception if the wheel has no suspension.
--
-- The game updates it while the wheel is grounded, from
-- `SpaceCenter.Wheel.SuspensionDamperStrength` and `SpaceCenter.Wheel.SuspensionSpring`.
---@field suspension_damper number?
-- The travel of the suspension, in meters.
---@field suspension_travel number
-- The force pressing the wheel into the ground, in kN.
--
-- The game raises the load of a grounded wheel to at least 0.5 kN, or 10 kN for a wheel
-- with the old friction model. `SpaceCenter.Wheel.ImpactTolerance` applies to the rise in
-- this value.
---@field load number
-- Whether the wheel is broken.
---@field broken boolean
-- Whether the wheel is repairable.
---@field repairable boolean
-- Current stress on the wheel.
---@field stress number
-- Stress tolerance of the wheel.
---@field stress_tolerance number
-- The rise in `SpaceCenter.Wheel.Load` over one physics tick that breaks the wheel, in
-- kN.
-- Throws an exception if the wheel is not breakable.
--
-- The game scales the rise by the local gravity divided by standard gravity before
-- comparing it with this tolerance.
---@field impact_tolerance number
-- The multiple of `SpaceCenter.Wheel.ImpactTolerance` that destroys the wheel, in place of
-- breaking it.
-- Throws an exception if the wheel is not breakable.
---@field explode_multiplier number
-- Current stress on the wheel as a percentage of its stress tolerance.
---@field stress_percentage number
-- Current deflection of the wheel.
---@field deflection number
-- Current slip of the wheel.
---@field slip number
local Wheel = {}

-- The position of the bottom of the wheel, in the given reference frame. While the
-- wheel is grounded, this is where it touches the ground.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Wheel:contact_position(referenceFrame) end

-- An alarm. Can be accessed using `SpaceCenter.AlarmManager`.
---@class Alarm
-- Unique identifier of the alarm.
-- KSP destroys and recreates an alarm when it is edited.
-- This id will remain constant between the old and new alarms.
---@field id integer
-- Type of alarm.
---@field type AlarmType
-- Title of the alarm.
---@field title string
-- Description of the alarm.
---@field description string
-- Time the alarm will trigger, in seconds since epoch.
---@field time number
-- Time until the alarm triggers, in seconds.
---@field time_until number
-- Seconds between the alarm going off and the event it references.
--
-- For a maneuver alarm that includes the burn time, setting this sets the margin
-- before the start of the burn, and the value read back includes half the burn time.
---@field event_offset number
-- Vessel the alarm references. null if it does not reference a vessel.
---@field vessel Vessel?
-- Maneuver node the alarm references. Only valid for alarms of type
-- `SpaceCenter.AlarmType.Maneuver`.
--
-- Throws an exception if the alarm is not of
-- type `SpaceCenter.AlarmType.Maneuver`.
---@field node Node
-- Origin body for the transfer window. Only valid for alarms of type
-- `SpaceCenter.AlarmType.TransferWindow`.
--
-- Throws an exception if the alarm is not of
-- type `SpaceCenter.AlarmType.TransferWindow`.
---@field origin_body CelestialBody
-- Destination body for the transfer window. Only valid for alarms of type
-- `SpaceCenter.AlarmType.TransferWindow`.
--
-- Throws an exception if the alarm is not of
-- type `SpaceCenter.AlarmType.TransferWindow`.
---@field destination_body CelestialBody
-- The action taken on time warp when the alarm fires.
---@field warp_action AlarmWarpAction
-- The on-screen message behavior when the alarm fires.
---@field message_action AlarmMessageAction
-- Whether the alarm plays a sound when it fires.
---@field play_sound boolean
-- Whether the alarm is deleted automatically once the player has dismissed
-- the triggered message.
---@field delete_on_dismiss boolean
-- Whether the time of the alarm has passed and its actions have been triggered.
---@field triggered boolean
-- Whether the alarm's actions were triggered and then completed or closed.
---@field actioned boolean
local Alarm = {}

-- Removes the alarm.
--
-- Any further use of this object throws an exception.
function Alarm:remove() end

-- A contract parameter. See `SpaceCenter.Contract.Parameters`.
---@class ContractParameter
-- Title of the parameter.
---@field title string
-- Notes for the parameter.
---@field notes string
-- Child contract parameters.
---@field children ContractParameter[]
-- Whether the parameter has been completed.
---@field completed boolean
-- Whether the parameter has been failed.
---@field failed boolean
-- Whether the contract parameter is optional.
---@field optional boolean
-- Funds received on completion of the contract parameter.
---@field funds_completion number
-- Funds lost if the contract parameter is failed.
---@field funds_failure number
-- Reputation gained on completion of the contract parameter.
---@field reputation_completion number
-- Reputation lost if the contract parameter is failed.
---@field reputation_failure number
-- Science gained on completion of the contract parameter.
---@field science_completion number
local ContractParameter = {}

-- A solar panel. Obtained by calling `SpaceCenter.Part.SolarPanel`.
--
-- Includes the curved solar panels of Near Future Solar.
---@class SolarPanel
-- The part object for this solar panel.
---@field part Part
-- Whether the solar panel is deployable.
---@field deployable boolean
-- Whether the solar panel is extended.
---@field deployed boolean
-- The current state of the solar panel.
---@field state DeployableState
-- The current amount of energy being generated by the solar panel, in
-- units of charge per second.
---@field energy_flow number
-- The current amount of sunlight that is incident on the solar panel,
-- as a percentage. A value between 0 and 1.
---@field sun_exposure number
local SolarPanel = {}

-- Obtained by calling `SpaceCenter.Part.Experiment`.
--
-- Includes the experiments of DMagic's DMModuleScienceAnimateGeneric.
---@class Experiment
-- The part object for this experiment.
---@field part Part
-- Internal name of the experiment, as used in
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/CFG_File_Documentation: part cfg files.
---@field name string
-- Title of the experiment, as shown on the in-game UI.
---@field title string
-- Whether the experiment is inoperable.
---@field inoperable boolean
-- Whether the experiment has been deployed.
---@field deployed boolean
-- Whether the experiment can be re-run.
---@field rerunnable boolean
-- Whether the experiment contains data.
---@field has_data boolean
-- The data contained in this experiment.
---@field data ScienceData[]
-- Determines if the experiment is available given the current conditions.
---@field available boolean
-- The name of the biome the experiment is currently in.
---@field biome string
-- Containing information on the corresponding specific science result for the current
-- conditions. Returns null if the experiment is unavailable.
---@field science_subject ScienceSubject?
local Experiment = {}

-- Run the experiment.
function Experiment:run() end

-- Transmit all experimental data contained by this part.
function Experiment:transmit() end

-- Dump the experimental data contained by the experiment.
function Experiment:dump() end

-- Reset the experiment.
function Experiment:reset() end

-- A robotic piston part. Obtained by calling `SpaceCenter.Part.RoboticPiston`.
---@class RoboticPiston
-- The part object for this robotic piston.
---@field part Part
-- Target extension of the piston.
---@field target_extension number
-- Current extension of the piston.
---@field current_extension number
-- The minimum extension of the piston, in meters.
---@field min_extension number
-- The maximum extension of the piston, in meters.
---@field max_extension number
-- Target movement rate in m/s.
---@field rate number
-- Damping percentage.
---@field damping number
-- Lock movement.
---@field locked boolean
-- Whether the motor is engaged.
---@field motor_engaged boolean
-- Whether the servo is currently moving.
---@field is_moving boolean
local RoboticPiston = {}

-- Move piston to its built position.
function RoboticPiston:move_home() end

-- A fairing. Obtained by calling `SpaceCenter.Part.Fairing`.
--
-- Includes the fairings of ProceduralFairings.
---@class Fairing
-- The part object for this fairing.
---@field part Part
-- Whether the fairing has been jettisoned.
---@field jettisoned boolean
local Fairing = {}

-- Jettison the fairing. Has no effect if it has already been jettisoned.
function Fairing:jettison() end

-- A robotic rotation servo. Obtained by calling `SpaceCenter.Part.RoboticRotation`.
---@class RoboticRotation
-- The part object for this robotic rotation servo.
---@field part Part
-- Target angle.
---@field target_angle number
-- Current angle.
---@field current_angle number
-- The minimum angle the servo can rotate to, in degrees.
---@field min_angle number
-- The maximum angle the servo can rotate to, in degrees.
---@field max_angle number
-- Whether the servo is allowed to rotate freely through a full revolution,
-- ignoring the angle limits.
---@field allow_full_rotation boolean
-- Target movement rate in \degree/s.
---@field rate number
-- Damping percentage.
---@field damping number
-- Lock Movement
---@field locked boolean
-- Whether the motor is engaged.
---@field motor_engaged boolean
-- Whether the servo is currently moving.
---@field is_moving boolean
local RoboticRotation = {}

-- Move rotation servo to its built position.
function RoboticRotation:move_home() end

-- A robotic rotor. Obtained by calling `SpaceCenter.Part.RoboticRotor`.
---@class RoboticRotor
-- The part object for this robotic rotor.
---@field part Part
-- Target RPM.
---@field target_rpm number
-- Current RPM.
---@field current_rpm number
-- Whether the rotor direction is inverted.
---@field inverted boolean
-- Lock movement.
---@field locked boolean
-- Whether the motor is engaged.
---@field motor_engaged boolean
-- Torque limit percentage.
---@field torque_limit number
-- The maximum torque the rotor can generate, in kilonewtons.
---@field max_torque number
-- The percentage of braking force applied to the rotor.
---@field brake_percentage number
-- Whether the rotor is currently moving.
---@field is_moving boolean
local RoboticRotor = {}

-- A resource drain. Obtained by calling `SpaceCenter.Part.ResourceDrain`.
---@class ResourceDrain
-- The part object for this resource drain.
---@field part Part
-- List of available resources.
---@field available_resources Resource[]
-- The drain mode.
---@field drain_mode DrainMode
-- Maximum possible drain rate.
---@field max_rate number
-- Minimum possible drain rate
---@field min_rate number
-- Current drain rate.
---@field rate number
local ResourceDrain = {}

-- Whether the given resource should be drained.
---@param resource Resource
---@param enabled boolean
function ResourceDrain:set_resource(resource, enabled) end

-- Whether the provided resource is enabled for draining.
---@param resource Resource
---@return boolean
function ResourceDrain:check_resource(resource) end

-- Activates resource draining for all enabled parts.
function ResourceDrain:start() end

-- Turns off resource draining.
function ResourceDrain:stop() end

-- Provides access to the vehicle assembly building and space plane hangar.
-- Obtained by calling `SpaceCenter.Editor`.
---@class Editor
-- The editor that is currently open.
---@field facility EditorFacility
-- The vessel that is being constructed.
--
-- An editor that has not had a vessel loaded into it holds an empty vessel, with
-- no parts, rather than nothing at all.
---@field vessel EditorVessel
-- The body whose gravity and atmosphere the vessel's delta-v, thrust, TWR and
-- specific impulse figures assume.
--
-- This and `SpaceCenter.Editor.DeltaVAltitude` are what `SpaceCenter.EditorVessel.DeltaV`,
-- `SpaceCenter.Stage.DeltaV` and the other current-situation figures are
-- computed for. The body sets the gravity the thrust-to-weight ratios are
-- against, and, with the altitude, the atmospheric pressure and density the
-- specific impulses and thrusts are against.
-- This is global game state rather than editor state: the same setting backs
-- the game's delta-v readout in flight, and it persists across scene changes.
-- Setting it asks the game to re-run the simulation and returns straight away;
-- the figures are out of date until `SpaceCenter.EditorVessel.DeltaVReady` is
-- true again.
---@field delta_v_body CelestialBody
-- The altitude above `SpaceCenter.Editor.DeltaVBody`, in meters, that the vessel's
-- delta-v, thrust, TWR and specific impulse figures assume. The atmospheric
-- pressure and density at this altitude are what the figures are computed for,
-- so raising it from zero to above the body's atmosphere moves them from the
-- vessel's sea-level figures to its vacuum ones.
-- Setting it asks the game to re-run the simulation and returns straight away;
-- the figures are out of date until `SpaceCenter.EditorVessel.DeltaVReady` is
-- true again.
---@field delta_v_altitude number
-- Which situation the game's own delta-v readout shows figures for.
--
-- This selects which column the game's own delta-v app displays, and nothing
-- else. It does not affect anything kRPC reports: the current-situation
-- figures follow `SpaceCenter.Editor.DeltaVBody` and `SpaceCenter.Editor.DeltaVAltitude`
-- whatever this is set to, and the sea-level and vacuum figures are reported
-- directly as `SpaceCenter.EditorVessel.SeaLevelDeltaV` and
-- `SpaceCenter.EditorVessel.VacuumDeltaV`. It is here for completeness with the
-- app.
---@field delta_v_situation DeltaVSituation
local Editor = {}

-- Load a vessel from a craft file into the editor, replacing the vessel that
-- is currently being constructed.
--  craftDirectory: Name of the directory in the current saves
-- "Ships" directory, that contains the craft file.
-- For example "VAB" or "SPH".
--  name: Name of the vessel to load. This is the name of the ".craft"
-- file in the save directory, without the ".craft" file extension.
--
-- The vessel is loaded into whichever editor is open, regardless of which
-- directory it came from. Its delta-v figures are recalculated in the
-- background afterwards; see `SpaceCenter.EditorVessel.DeltaVReady`.
---@param craftDirectory string
---@param name string
function Editor:load_vessel(craftDirectory, name) end

-- Launch the vessel that is being constructed, from the given launch site.
--  launchSite: Name of the launch site. For example "LaunchPad" or
-- "Runway".
--  crew: The Kerbals to place in the vessel, by name. Controls how the
-- vessel is crewed, as described in the remarks.
--  recover: If true and there is a vessel on the launch site,
-- recover it before launching.
--  flagUrl: If not null, the asset URL of the mission flag to use for
-- the launch.
--
-- The vessel being constructed is not a craft file, so it is written to the editor's
-- auto-saved craft file and that is launched, as the game's own launch button does.
-- The vessel's own craft file, if it was loaded from one, is left alone.
-- The `crew` parameter works as it does for
-- `SpaceCenter.LaunchVessel`, and takes precedence over the crew assigned
-- in the editor.
-- Throws an exception if any of the games pre-flight checks fail.
---@param launchSite string
---@param crew string[]?
---@param recover boolean
---@param flagUrl string
function Editor:launch_vessel(launchSite, crew, recover, flagUrl) end

-- An aerodynamic control surface. Obtained by calling `SpaceCenter.Part.ControlSurface`.
---@class ControlSurface
-- The part object for this control surface.
---@field part Part
-- Whether the control surface has pitch control enabled.
---@field pitch_enabled boolean
-- Whether the control surface has yaw control enabled.
---@field yaw_enabled boolean
-- Whether the control surface has roll control enabled.
---@field roll_enabled boolean
-- The authority limiter for the control surface, which controls how far the
-- control surface will move.
---@field authority_limiter number
-- Whether the control surface movement is inverted.
---@field inverted boolean
-- Whether the control surface has been fully deployed. Throws an exception if set
-- while `SpaceCenter.ControlSurface.DeflectionOverride` is enabled, which holds the surface deployed.
---@field deployed boolean
-- The deploy angle of the control surface, in degrees.
--
-- Applied when `SpaceCenter.ControlSurface.Deployed` is true, and clamped to the range given by
-- `SpaceCenter.ControlSurface.MinDeployAngle` and `SpaceCenter.ControlSurface.MaxDeployAngle`. While
-- `SpaceCenter.ControlSurface.DeflectionOverride` is enabled, `SpaceCenter.ControlSurface.Deflection` drives the
-- angle. A value set here takes effect when the override is released.
---@field deploy_angle number
-- The minimum `SpaceCenter.ControlSurface.DeployAngle` of the control surface, in degrees.
---@field min_deploy_angle number
-- The maximum `SpaceCenter.ControlSurface.DeployAngle` of the control surface, in degrees.
---@field max_deploy_angle number
-- Whether the control surface deflection is being set directly, bypassing the vessel's
-- normal flight control. When enabled, the surface holds the deflection set by
-- `SpaceCenter.ControlSurface.Deflection` instead of responding to pitch, yaw and roll control inputs.
-- The prior state is restored when the override is released, when the
-- controlling client disconnects, or when the vessel changes.
---@field deflection_override boolean
-- The deflection command applied when `SpaceCenter.ControlSurface.DeflectionOverride` is enabled, as a
-- value between -1 and 1, mapped onto the surface's deploy angle range.
---@field deflection number
-- The current angle of the control surface from its neutral position, in degrees.
-- Includes the `SpaceCenter.ControlSurface.DeployAngle` while the surface is deployed.
---@field deflection_angle number
-- The angle the control surface deflects by for a full control input, in degrees,
-- before the `SpaceCenter.ControlSurface.AuthorityLimiter` is applied.
---@field control_range number
-- The rate the control surface deflects at, in degrees per second.
---@field actuator_speed number
-- Surface area of the control surface in m^2.
---@field surface_area number
-- The available torque, in N.m, that can be produced by this control surface,
-- in the positive and negative pitch, roll and yaw axes of the vessel. These axes
-- correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
---@field available_torque AxisRange
local ControlSurface = {}

-- An air intake. Obtained by calling `SpaceCenter.Part.Intake`.
---@class Intake
-- The part object for this intake.
---@field part Part
-- Whether the intake is open.
---@field open boolean
-- Speed of the flow into the intake, in m/s.
---@field speed number
-- The rate of flow into the intake, in units of resource per second.
---@field flow number
-- The area of the intake's opening, in m^2.
---@field area number
local Intake = {}

-- A decoupler. Obtained by calling `SpaceCenter.Part.Decoupler`
---@class Decoupler
-- The part object for this decoupler.
---@field part Part
-- Whether the decoupler has fired.
---@field decoupled boolean
-- Whether the decoupler is enabled in the staging sequence.
---@field staged boolean
-- The impulse that the decoupler imparts when it is fired, in N.s.
---@field impulse number
-- Whether the decoupler is an omni-decoupler (e.g. stack separator)
---@field is_omni_decoupler boolean
-- The part attached to this decoupler's explosive node.
---@field attached_part Part?
local Decoupler = {}

-- Fires the decoupler. Returns the new vessel created when the decoupler fires.
-- Throws an exception if the decoupler has already fired.
--
-- When called, the active vessel may change. It is therefore possible that,
-- after calling this function, the object(s) returned by previous call(s) to
-- `SpaceCenter.ActiveVessel` no longer refer to the active vessel.
---@return Vessel
function Decoupler:decouple() end

-- Waypoints are the location markers you can see on the map view showing you where contracts are targeted for.
-- With this structure, you can obtain coordinate data for the locations of these waypoints.
-- Obtained by calling `SpaceCenter.WaypointManager`.
---@class WaypointManager
-- A list of all existing waypoints.
---@field waypoints Waypoint[]
-- Returns all available icons (from "GameData/Squad/Contracts/Icons/").
---@field icons string[]
-- An example map of known color - seed pairs.
-- Any other integers may be used as seed.
---@field colors any
local WaypointManager = {}

-- Creates a waypoint at the given position at ground level, and returns a
-- `SpaceCenter.Waypoint` object that can be used to modify it.
--  latitude: Latitude of the waypoint.
--  longitude: Longitude of the waypoint.
--  body: Celestial body the waypoint is attached to.
--  name: Name of the waypoint.
---@param latitude number
---@param longitude number
---@param body CelestialBody
---@param name string
---@return Waypoint
function WaypointManager:add_waypoint(latitude, longitude, body, name) end

-- Creates a waypoint at the given position and altitude, and returns a
-- `SpaceCenter.Waypoint` object that can be used to modify it.
--  latitude: Latitude of the waypoint.
--  longitude: Longitude of the waypoint.
--  altitude: Altitude (above sea level) of the waypoint.
--  body: Celestial body the waypoint is attached to.
--  name: Name of the waypoint.
---@param latitude number
---@param longitude number
---@param altitude number
---@param body CelestialBody
---@param name string
---@return Waypoint
function WaypointManager:add_waypoint_at_altitude(latitude, longitude, altitude, body, name) end

-- A robotic hinge. Obtained by calling `SpaceCenter.Part.RoboticHinge`.
---@class RoboticHinge
-- The part object for this robotic hinge.
---@field part Part
-- Target angle.
---@field target_angle number
-- Current angle.
---@field current_angle number
-- The minimum angle the hinge can move to, in degrees.
---@field min_angle number
-- The maximum angle the hinge can move to, in degrees.
---@field max_angle number
-- Target movement rate in \degree/s.
---@field rate number
-- Damping percentage.
---@field damping number
-- Lock movement.
---@field locked boolean
-- Whether the motor is engaged.
---@field motor_engaged boolean
-- Whether the servo is currently moving.
---@field is_moving boolean
local RoboticHinge = {}

-- Move hinge to its built position.
function RoboticHinge:move_home() end

-- A robotic controller. Obtained by calling `SpaceCenter.Part.RoboticController`.
---@class RoboticController
-- The part object for this controller.
---@field part Part
-- Whether the controller is enabled.
---@field enabled boolean
-- Whether the controller's sequence is currently playing.
---@field playing boolean
-- The current position along the sequence, in seconds.
---@field position number
-- The length of the sequence, in seconds.
---@field length number
-- The speed at which the sequence is played back, as a multiple of normal speed.
---@field play_speed number
local RoboticController = {}

-- Start playing the controller's sequence.
function RoboticController:play() end

-- Stop playing the controller's sequence.
function RoboticController:stop() end

-- Whether the controller has a part.
---@param part Part
---@return boolean
function RoboticController:has_part(part) end

-- The axes for the controller.
---@return RoboticAxis[]
function RoboticController:axes() end

-- Add an axis to the controller.
--  module: The part module that the axis belongs to.
--  fieldName: The name of the axis field, as returned by
-- `SpaceCenter.RoboticController.Axes`.
-- Returns true if the axis is added successfully.
---@param module Module
---@param fieldName string
---@return boolean
function RoboticController:add_axis(module, fieldName) end

-- Add key frame value for controller axis.
--  module: The part module that the axis belongs to.
--  fieldName: The name of the axis field, as returned by
-- `SpaceCenter.RoboticController.Axes`.
--  time: The time of the key frame.
--  value: The value of the key frame.
-- Returns true if the key frame is added successfully.
---@param module Module
---@param fieldName string
---@param time number
---@param value number
---@return boolean
function RoboticController:add_key_frame(module, fieldName, time, value) end

-- Clear axis.
--  module: The part module that the axis belongs to.
--  fieldName: The name of the axis field, as returned by
-- `SpaceCenter.RoboticController.Axes`.
-- Returns true if the axis is cleared successfully.
---@param module Module
---@param fieldName string
---@return boolean
function RoboticController:clear_axis(module, fieldName) end

-- A resource harvester (drill). Obtained by calling `SpaceCenter.Part.ResourceHarvester`.
---@class ResourceHarvester
-- The part object for this harvester.
---@field part Part
-- The deployment state of the harvester. Whether it is drilling is
-- reported separately by `SpaceCenter.ResourceHarvester.Active`.
--
-- A harvester is never `SpaceCenter.DeployableState.Broken`, as the game
-- does not track damage for them.
---@field state DeployableState
-- Whether the harvester is deployed.
---@field deployed boolean
-- Whether the harvester is actively drilling.
--
-- A value set while the harvester is deploying is applied when the
-- deploy completes, so it can be set immediately after setting
-- `SpaceCenter.ResourceHarvester.Deployed` without waiting for the deploy animation.
-- Setting it has no effect while the harvester is retracted or
-- retracting.
---@field active boolean
-- The rate at which the drill is extracting ore, in units/s.
---@field extraction_rate number
-- The thermal efficiency of the drill, as a percentage of its maximum.
---@field thermal_efficiency number
-- The core temperature of the drill, in Kelvin.
---@field core_temperature number
-- The core temperature at which the drill will operate with peak efficiency, in Kelvin.
---@field optimum_core_temperature number
local ResourceHarvester = {}

-- Used to simulate the vessel in the editor in flight. The counterpart of
-- `SpaceCenter.Flight`. All of the information returned by this class is given in
-- the reference frame passed to `SpaceCenter.EditorVessel.Flight`, or in
-- `SpaceCenter.SimulatedFlight.SurfaceReferenceFrame` if none was passed.
-- Obtained by calling `SpaceCenter.EditorVessel.Flight`.
--
-- The simulated attitude is set by `SpaceCenter.SimulatedFlight.SurfaceReferenceFrame`, and belongs to
-- this object. The vessel is read from the editor on each call, so the object follows
-- every edit.
---@class SimulatedFlight
-- The reference frame of the surface the vessel is simulated over. Its x-axis
-- points upwards, and gravity acts along the negative x-axis. Defaults to
-- `SpaceCenter.EditorVessel.SurfaceReferenceFrame`.
--
-- Only the rotation of the frame is used. A frame created relative to
-- `SpaceCenter.EditorVessel.ReferenceFrame` follows the vessel as it is edited.
---@field surface_reference_frame ReferenceFrame
-- The position of the center of mass of the vessel,
-- in the reference frame `SpaceCenter.ReferenceFrame`
-- The position as a vector.
---@field center_of_mass vec3
-- The rotation of the vessel, in the reference frame `SpaceCenter.ReferenceFrame`
-- The rotation as a quaternion of the form (x, y, z, w).
---@field rotation quaternion
-- The direction that the vessel is pointing in,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field direction vec3
-- The pitch of the vessel relative to the horizon, in degrees.
-- A value between -90° and +90°.
--
-- An absolute Euler angle, ill-conditioned when the vessel points near vertical (a pitch
-- near -90° or +90°). For an always-defined attitude use `SpaceCenter.SimulatedFlight.Rotation` or
-- `SpaceCenter.SimulatedFlight.Direction`.
---@field pitch number
-- The roll of the vessel relative to the horizon, in degrees.
-- A value between -180° and +180°.
--
-- An absolute Euler angle, ill-conditioned when the vessel points near vertical (a pitch
-- near -90° or +90°). For an always-defined attitude use `SpaceCenter.SimulatedFlight.Rotation`.
---@field roll number
-- The volume of water the vessel displaces when fully submerged, in
-- m^3.
---@field displacement number
-- The point the buoyant force acts through with the vessel fully submerged, in
-- reference frame `SpaceCenter.ReferenceFrame`. Returns null if no part of
-- the vessel displaces any water.
-- The position as a vector.
--
-- A hull at rest carries this on the same vertical line as
-- `SpaceCenter.SimulatedFlight.CenterOfMass`.
---@field fully_submerged_center_of_buoyancy vec3?
local SimulatedFlight = {}

-- The buoyant force on the vessel when fully submerged in a fluid of the given
-- density, in Newtons.
--  density: The density of the fluid, in kg/m^3.
--  gravity: The acceleration due to gravity, in m/s^2.
---@param density number
---@param gravity number
---@return number
function SimulatedFlight:buoyant_force_at(density, gravity) end

-- The torque the buoyant force exerts about the vessel's center of mass when fully
-- submerged in a fluid of the given density, in reference frame
-- `SpaceCenter.ReferenceFrame`. Gravity acts along the negative x-axis of
-- `SpaceCenter.SimulatedFlight.SurfaceReferenceFrame`.
-- A vector pointing along the axis of the torque, with its magnitude
-- equal to the strength of the torque in N.m.
--  density: The density of the fluid, in kg/m^3.
--  gravity: The acceleration due to gravity, in m/s^2.
---@param density number
---@param gravity number
---@return vec3
function SimulatedFlight:buoyant_torque_at(density, gravity) end

-- A Kerbal in the crew roster. Can be obtained using `SpaceCenter.Vessel.Crew`,
-- `SpaceCenter.Kerbals` or `SpaceCenter.GetKerbal`.
---@class CrewMember
-- The crew members name.
---@field name string
-- The type of crew member.
---@field type CrewMemberType
-- Whether the crew member is on a mission, assigned to a vessel.
---@field on_mission boolean
-- Whether the crew member is inactive, and so unavailable for a mission until
-- `SpaceCenter.CrewMember.InactiveUntil`.
---@field inactive boolean
-- The universal time at which the crew member stops being inactive, in seconds.
-- Returns null if the crew member is not inactive.
---@field inactive_until number?
-- The crew members courage.
---@field courage number
-- The crew members stupidity.
---@field stupidity number
-- The crew members experience.
---@field experience number
-- The crew member's experience level, the number of stars, from 0 to 5.
---@field experience_level integer
-- Whether the crew member is a badass.
---@field badass boolean
-- Whether the crew member is a veteran.
---@field veteran boolean
-- The crew member's job.
---@field trait string
-- The crew member's gender.
---@field gender CrewMemberGender
-- The crew member's current roster status.
---@field roster_status RosterStatus
-- The part containing the crew member. Returns null if the crew member is not
-- occupying a part, or the vessel containing the part is not loaded.
---@field part Part?
-- The crew member's suit type.
---@field suit_type SuitType
-- The entries in the crew member's career flight log.
---@field career_log FlightLogEntry[]
local CrewMember = {}

-- Send the crew member outside on EVA, through the hatch of the part it is in, and
-- return the vessel it becomes. The game switches to that vessel, which can then be
-- walked around and flown using its `SpaceCenter.Vessel.Control`, and brought back
-- in with `SpaceCenter.Control.Board`. The kerbal climbs out onto the ladder by the
-- hatch, if there is one.
--
-- Throws an exception if EVA is disabled for the game, if the crew member is not in
-- a loaded vessel, if it is already on EVA, or if every hatch out of the part it is
-- in is obstructed.
---@return Vessel
function CrewMember:eva() end

-- Provides basic auto-piloting utilities for a vessel.
-- Created by calling `SpaceCenter.Vessel.AutoPilot`.
--
-- If a client engages the auto-pilot and then closes its connection to the server,
-- the auto-pilot will be disengaged. Its configuration and target are left unchanged.
---@class AutoPilot
-- The state of SAS.
--
-- Equivalent to `SpaceCenter.Control.SAS`.
-- Throws an exception if set to true while the auto-pilot is engaged, as the
-- auto-pilot holds SAS off for as long as it is flying the vessel.
---@field sas boolean
-- The current `SpaceCenter.AutoPilot.SASMode`.
-- These modes are equivalent to the mode buttons to the left of the navball that appear
-- when SAS is enabled.
--
-- Equivalent to `SpaceCenter.Control.SASMode`.
-- Throws an exception if set to a mode not in `SpaceCenter.AutoPilot.AvailableSASModes`.
---@field sas_mode SASMode
-- The SAS modes that `SpaceCenter.AutoPilot.SASMode` can be set to.
--
-- Equivalent to `SpaceCenter.Control.AvailableSASModes`. The modes depend on the SAS
-- level of the vessel's pilot or probe core, the navball speed mode, and whether
-- there is a target and a maneuver node.
---@field available_sas_modes SASMode[]
-- Whether the auto-pilot is engaged.
-- Setting to true engages the auto-pilot; setting to false disengages it.
---@field engaged boolean
-- When the auto-pilot's control loop runs within a server update, relative to the
-- calls the update executes. Defaults to
-- `SpaceCenter.AutoPilotUpdateMode.AfterCalls`.
--
-- The loop runs once per physics tick; this chooses where in the tick that is.
-- Together with KRPC.HoldTick it lets a program place the loop exactly within
-- its own read, compute and write. When no server is running the loop runs at the
-- point the game takes control inputs at, whatever the mode, so a vessel is never left
-- without control input.
---@field update_mode AutoPilotUpdateMode
-- Whether an in-game window showing the auto-pilot's state (engagement, attitude error,
-- target, angular rate, inner-loop PID gains and oscillation suppression) is displayed for
-- this vessel. Defaults to false. This is a debugging aid; the window is reset to
-- hidden when the game is restarted.
---@field show_info_ui boolean
-- The reference frame for the target direction (`SpaceCenter.AutoPilot.TargetDirection`).
--
-- An error will be thrown if this property is set to a reference frame that rotates with
-- the vessel being controlled, as it is impossible to rotate the vessel in such a
-- reference frame.
--
-- The target and the `SpaceCenter.AutoPilot.UpReference` are held as vectors in this frame, so
-- changing it re-interprets them in the new frame rather than converting them: the
-- orientation the vessel is held in, and what a given `SpaceCenter.AutoPilot.TargetRoll` means,
-- both change. Set the frame first, then the target. With a
-- `SpaceCenter.AutoPilot.TargetSmoothingTime`, the vessel turns smoothly to the new target from the
-- orientation it was holding.
---@field reference_frame ReferenceFrame
-- The target pitch, in degrees, between -90° and +90°.
--
-- A convenience for aiming the nose by angle. Heading (and hence roll) is ill-defined when
-- the nose is near vertical (a pitch near -90° or +90°). Near the vertical prefer
-- `SpaceCenter.AutoPilot.TargetDirection` or `SpaceCenter.AutoPilot.SetDirectionAndUp`. The setter preserves the
-- current roll relative to `SpaceCenter.AutoPilot.UpReference`.
---@field target_pitch number
-- The target heading, in degrees, between 0° and 360°.
--
-- A convenience for aiming the nose by angle, ill-defined when the nose is near vertical
-- (a pitch near -90° or +90°). See `SpaceCenter.AutoPilot.TargetPitch`. The setter preserves the
-- current roll
-- relative to `SpaceCenter.AutoPilot.UpReference`.
---@field target_heading number
-- The target roll, in degrees, measured about the vessel's nose relative to the
-- `SpaceCenter.AutoPilot.UpReference` (roll 0 aligns the vessel's dorsal/roof axis with the reference;
-- positive roll banks right). NaN if no target roll is set.
--
-- When left unset (NaN) the auto-pilot suppresses roll rotation, driving the roll
-- rate to zero instead of holding a specific roll angle. Setting a value re-rolls the
-- current target to that angle relative to the up reference while keeping the nose direction.
-- With the default reference (the frame's up) this is the roll away from the vertical, and
-- is ill-defined only when the nose points along the reference (near straight up or down).
-- To hold a well-defined roll through the vertical, such as through a gravity turn, set
-- the up reference off the flight path (see
-- `SpaceCenter.AutoPilot.SetDirectionAndUp` / `SpaceCenter.AutoPilot.UpReference`).
---@field target_roll number
-- The reference direction, in the reference frame specified by `SpaceCenter.AutoPilot.ReferenceFrame`,
-- that `SpaceCenter.AutoPilot.TargetRoll` is measured against: at roll 0 the vessel's dorsal (roof)
-- axis is aligned with this vector's component perpendicular to the nose. Defaults to the
-- frame's up (the zenith / radial-out direction).
--
-- Setting this re-anchors how roll is measured without moving the current target, so
-- the reference can be set once and then rolls commanded against it with
-- `SpaceCenter.AutoPilot.TargetRoll` while the nose direction changes freely. It is also set as a side
-- effect of `SpaceCenter.AutoPilot.SetDirectionAndUp`. Setting the target rotation, target direction,
-- or the scalar pitch/heading leaves it unchanged. Choosing a reference off the flight path
-- keeps roll well-defined through the vertical.
--
-- Because roll is measured against this reference, changing it changes the angle that
-- `SpaceCenter.AutoPilot.TargetRoll` and `SpaceCenter.AutoPilot.CurrentTargetRoll` report, even though the
-- vessel is still being held in exactly the same orientation. Set the reference first and
-- the roll afterwards, or set both at once with `SpaceCenter.AutoPilot.SetDirectionAndUp`.
---@field up_reference vec3
-- Direction vector corresponding to the target pitch and heading.
-- This is in the reference frame specified by `SpaceCenter.AutoPilot.ReferenceFrame`.
--
-- The setter re-aims the nose and nothing else: it preserves the current
-- `SpaceCenter.AutoPilot.TargetRoll` relative to `SpaceCenter.AutoPilot.UpReference`, and leaves roll
-- suppressed if no target roll is set. Point the nose repeatedly and a commanded roll is
-- held throughout.
---@field target_direction vec3
-- The target rotation quaternion. Setting this also sets the target roll.
-- This is in the reference frame specified by `SpaceCenter.AutoPilot.ReferenceFrame`.
---@field target_rotation quaternion
-- The current target pitch the auto-pilot is tracking, in degrees. When
-- `SpaceCenter.AutoPilot.TargetSmoothingTime` is non-zero this lags the commanded
-- `SpaceCenter.AutoPilot.TargetPitch` while a change is slewed in; otherwise the two are equal.
-- A convenience scalar, ill-defined near the vertical. See `SpaceCenter.AutoPilot.TargetPitch`.
---@field current_target_pitch number
-- The current target heading the auto-pilot is tracking, in degrees. When
-- `SpaceCenter.AutoPilot.TargetSmoothingTime` is non-zero this lags the commanded
-- `SpaceCenter.AutoPilot.TargetHeading` while a change is slewed in; otherwise the two are equal.
-- A convenience scalar, ill-defined near the vertical. See `SpaceCenter.AutoPilot.TargetHeading`.
---@field current_target_heading number
-- The current target roll the auto-pilot is tracking, in degrees. When
-- `SpaceCenter.AutoPilot.TargetSmoothingTime` is non-zero this lags the commanded
-- `SpaceCenter.AutoPilot.TargetRoll` while a change is slewed in; otherwise the two are equal.
-- NaN if no target roll is set.
---@field current_target_roll number
-- Direction vector corresponding to the current target pitch and heading
-- (see `SpaceCenter.AutoPilot.CurrentTargetPitch`), in the reference frame specified by
-- `SpaceCenter.AutoPilot.ReferenceFrame`. Lags `SpaceCenter.AutoPilot.TargetDirection` while a change is
-- slewed in when `SpaceCenter.AutoPilot.TargetSmoothingTime` is non-zero.
---@field current_target_direction vec3
-- The current target rotation quaternion the auto-pilot is tracking, in the reference frame
-- specified by `SpaceCenter.AutoPilot.ReferenceFrame`. Lags `SpaceCenter.AutoPilot.TargetRotation` while a
-- change is slewed in when `SpaceCenter.AutoPilot.TargetSmoothingTime` is non-zero.
---@field current_target_rotation quaternion
-- The threshold, in degrees, below which the pointing error must fall for
-- `SpaceCenter.AutoPilot.Wait` to return. Defaults to 1 degree.
---@field stopping_angle_threshold number
-- The threshold angular velocity, in rad/s, below which the vessel's angular
-- velocity relative to the target must fall for `SpaceCenter.AutoPilot.Wait` to return.
-- Defaults to 0.05 rad/s.
---@field stopping_velocity_threshold number
-- The error, in degrees, between the direction the ship has been asked
-- to point in and the direction it is pointing in. Throws an exception if the auto-pilot
-- has not been engaged and SAS is not enabled or is in stability assist mode.
--
-- This is the error relative to the commanded target. While a change is being slewed in
-- (see `SpaceCenter.AutoPilot.TargetSmoothingTime`) it differs from `SpaceCenter.AutoPilot.CurrentError`, the
-- error relative to the target the auto-pilot is currently tracking.
---@field error number
-- The per-axis attitude error (pitch, yaw, roll), in degrees, between the vessel's current
-- attitude and the commanded target. All three components come from one singularity-free
-- residual decomposition, so they stay well-defined near the vertical (unlike a subtraction
-- of pitch/heading/roll angles). The scalar `SpaceCenter.AutoPilot.PitchError`,
-- `SpaceCenter.AutoPilot.HeadingError` and `SpaceCenter.AutoPilot.RollError` are the magnitudes of the pitch, yaw
-- and roll components respectively. Throws an exception if the auto-pilot has not been
-- engaged.
---@field attitude_error vec3
-- The error, in degrees, between the vessels current and target pitch.
-- Throws an exception if the auto-pilot has not been engaged.
--
-- The pitch component of `SpaceCenter.AutoPilot.AttitudeError`, the pitch part of the direction
-- error resolved in the roll-invariant frame, well-defined near the vertical.
---@field pitch_error number
-- The error, in degrees, between the vessels current and target heading.
-- Throws an exception if the auto-pilot has not been engaged.
--
-- The yaw component of `SpaceCenter.AutoPilot.AttitudeError`, the yaw part of the direction error
-- resolved in the roll-invariant frame, well-defined near the vertical, where the absolute
-- heading is undefined at the pole.
---@field heading_error number
-- The error, in degrees, between the vessels current and target roll.
-- Throws an exception if the auto-pilot has not been engaged or no target roll is set.
--
-- Measured about the vessel's nose axis, so it stays well-defined near the vertical
-- singularity. A subtraction of pitch, heading and roll angles has a roll term that is
-- ill-conditioned when the vessel points close to straight up or down.
---@field roll_error number
-- The error, in degrees, between the direction the auto-pilot is currently tracking and the
-- direction the ship is pointing in. Unlike `SpaceCenter.AutoPilot.Error` (which is relative to the
-- commanded target), this is relative to the slewed target the auto-pilot is currently
-- holding, so it stays small while a smoothed change (see `SpaceCenter.AutoPilot.TargetSmoothingTime`)
-- is fed in. Equal to `SpaceCenter.AutoPilot.Error` when smoothing is off. Throws an exception if the
-- auto-pilot has not been engaged.
---@field current_error number
-- The per-axis attitude error (pitch, yaw, roll), in degrees, between the vessel's current
-- attitude and the target the auto-pilot is currently tracking (the slewed target, see
-- `SpaceCenter.AutoPilot.CurrentTargetRotation`). Like `SpaceCenter.AutoPilot.AttitudeError` but relative to the
-- current target, so it stays small while a smoothed change (see
-- `SpaceCenter.AutoPilot.TargetSmoothingTime`) is fed in; equal to `SpaceCenter.AutoPilot.AttitudeError` when
-- smoothing is off. Throws an exception if the auto-pilot has not been engaged.
---@field current_attitude_error vec3
-- The error, in degrees, between the vessels current pitch and the pitch the auto-pilot is
-- currently tracking (see `SpaceCenter.AutoPilot.CurrentTargetPitch`). Throws an exception if the
-- auto-pilot has not been engaged.
--
-- The pitch component of `SpaceCenter.AutoPilot.CurrentAttitudeError`, well-defined near the vertical.
---@field current_pitch_error number
-- The error, in degrees, between the vessels current heading and the heading the auto-pilot
-- is currently tracking (see `SpaceCenter.AutoPilot.CurrentTargetHeading`). Throws an exception if the
-- auto-pilot has not been engaged.
--
-- The yaw component of `SpaceCenter.AutoPilot.CurrentAttitudeError`, well-defined near the vertical.
---@field current_heading_error number
-- The error, in degrees, between the vessels current roll and the roll the auto-pilot is
-- currently tracking (see `SpaceCenter.AutoPilot.CurrentTargetRoll`). Throws an exception if the
-- auto-pilot has not been engaged or no target roll is set.
--
-- Measured about the vessel's nose axis, so it stays well-defined near the vertical
-- singularity. See `SpaceCenter.AutoPilot.RollError`.
---@field current_roll_error number
-- The direction error, in degrees, above which roll blending is fully suppressed.
-- Defaults to 20 degrees.
---@field roll_start_angle number
-- The direction error, in degrees, below which roll is fully engaged.
-- Roll blends linearly between `SpaceCenter.AutoPilot.RollStartAngle` and this value.
-- Defaults to 15 degrees.
---@field roll_engage_angle number
-- The maximum angular velocity of the vessel, in rad/s, for each of the
-- pitch, roll and yaw axes. Limits the target angular velocity computed by the bang-bang
-- profile so that vessels with very high torque availability do not spin faster than
-- desired. Defaults to 1 rad/s for each axis.
---@field max_angular_velocity vec3
-- Whether to also limit the angular velocity to what the control surfaces hold against
-- the aerodynamic forces. Defaults to true.
--
-- When disabled, only `SpaceCenter.AutoPilot.MaxAngularVelocity` limits the angular velocity. Not
-- applied when Ferram Aerospace Research is installed.
---@field limit_angular_velocity boolean
-- The angle, in degrees, at which the autopilot considers the vessel to be pointing close
-- to the target direction. This sets the high angle of the pitch/yaw pointing deadband: at
-- or above this error the target velocity is at full, and below it the target velocity
-- ramps linearly to zero at half this angle, so the vessel coasts to a stop. Pitch and yaw
-- are controlled jointly, so a single angle applies to both. Defaults to 1°. The angle in
-- use shrinks in proportion to the share of the torque that comes from control surfaces.
---@field pitch_yaw_attenuation_angle number
-- The angle, in degrees, at which the autopilot considers the vessel to be pointing close
-- to the target roll. This sets the high angle of the roll-axis pointing deadband: at or
-- above this error the target velocity is at full, and below it the target velocity ramps
-- linearly to zero at half this angle, so the roll coasts to a stop. Defaults to 1°. The
-- angle in use shrinks in proportion to the share of the torque that comes from control
-- surfaces.
---@field roll_attenuation_angle number
-- Whether the rotation rate controllers PID parameters should be automatically tuned
-- using the vessels moment of inertia and available torque. Defaults to true.
-- See `SpaceCenter.AutoPilot.TimeToPeak` and `SpaceCenter.AutoPilot.Overshoot`.
---@field auto_tune boolean
-- The target time to peak used to autotune the PID controllers.
-- A vector of three times, in seconds, for each of the pitch, roll and yaw axes.
-- Defaults to 1 second for each axis.
---@field time_to_peak vec3
-- The duration, in seconds, over which the control output is faded in when the
-- autopilot is engaged. This soft-start spreads the engagement transient over many
-- physics ticks so engaging (on the pad or mid-flight) does not command a near-maximum
-- control deflection that can excite an oscillation. Defaults to 0.5 seconds.
-- Set to 0 to disable the fade-in.
---@field soft_start_time number
-- The duration, in seconds, over which a change to the target attitude is applied to the
-- control target. When set above zero, changing the target pitch, heading, roll, direction
-- or rotation makes the effective control target ramp smoothly (a constant-rate rotation)
-- from its current value to the new value over this many seconds, rather than jumping
-- instantly. This lets a slow control loop drive a smooth maneuver (for example a gravity
-- turn) without inducing oscillation from stepwise target changes. Defaults to 0
-- (instantaneous).
---@field target_smoothing_time number
-- The target overshoot percentage used to autotune the PID controllers.
-- A vector of three values, between 0 and 1, for each of the pitch, roll and yaw axes.
-- Defaults to 0.01 for each axis.
---@field overshoot vec3
-- Gains for the pitch PID controller.
--
-- When `SpaceCenter.AutoPilot.AutoTune` is true, these values are updated automatically,
-- which will overwrite any manual changes.
---@field pitch_pid_gains vec3
-- Gains for the roll PID controller.
--
-- When `SpaceCenter.AutoPilot.AutoTune` is true, these values are updated automatically,
-- which will overwrite any manual changes.
---@field roll_pid_gains vec3
-- Gains for the yaw PID controller.
--
-- When `SpaceCenter.AutoPilot.AutoTune` is true, these values are updated automatically,
-- which will overwrite any manual changes.
---@field yaw_pid_gains vec3
-- Controls the rate-feedback filtering (the wobble-suppression filter on the measured
-- angular velocity) for the pitch and yaw axes of a structurally flexible vessel. When
-- `SpaceCenter.RateFilterMode.Automatic` (the default) the auto-pilot detects the
-- oscillation at runtime, estimates its frequency and routes it to the appropriate tool
-- (a notch filter for a low-frequency mode near the control band, a low-pass for a
-- high-frequency mode). `SpaceCenter.RateFilterMode.Off` disables rate filtering only,
-- leaving the other oscillation mitigations unaffected. `SpaceCenter.RateFilterMode.Notch`
-- and `SpaceCenter.RateFilterMode.LowPass` force the respective tool unconditionally at
-- `SpaceCenter.AutoPilot.PitchYawOscillationFrequency`, for a vessel known in advance to be
-- flexible.
---@field pitch_yaw_rate_filter_mode RateFilterMode
-- Controls the rate-feedback filtering for the roll axis. Behaves as
-- `SpaceCenter.AutoPilot.PitchYawRateFilterMode` but for roll, using
-- `SpaceCenter.AutoPilot.RollOscillationFrequency`. Defaults to
-- `SpaceCenter.RateFilterMode.Automatic`.
---@field roll_rate_filter_mode RateFilterMode
-- The structural mode frequency, in Hz, for the pitch/yaw axis group. Used directly as the
-- filter frequency in `SpaceCenter.RateFilterMode.Notch` / `SpaceCenter.RateFilterMode.LowPass`
-- mode, and as the seed for the automatic frequency estimator before it acquires. Defaults
-- to 1.5 Hz.
---@field pitch_yaw_oscillation_frequency number
-- The structural mode frequency, in Hz, for the roll axis. Behaves as
-- `SpaceCenter.AutoPilot.PitchYawOscillationFrequency` but for roll. Defaults to 1.5 Hz.
---@field roll_oscillation_frequency number
-- The quality factor of the notch filter used to suppress a low-frequency structural mode.
-- A higher value gives a narrower notch (less in-band control lag but less tolerance to the
-- mode frequency drifting); a lower value gives a wider notch. Defaults to 2.5. This is an
-- advanced tuning parameter.
---@field oscillation_notch_q number
-- Controls the bandwidth-floor mitigation: the reduction of the inner control loop
-- bandwidth on a structurally flexible axis, the primary oscillation stabilizer. When
-- `SpaceCenter.MitigationMode.Automatic` (the default) it engages on a latched axis
-- while holding (and during a detected limit cycle). `SpaceCenter.MitigationMode.Off`
-- never reduces the bandwidth; `SpaceCenter.MitigationMode.Forced` keeps it fully
-- reduced at all times.
---@field oscillation_bandwidth_floor_mode MitigationMode
-- The inner control loop bandwidth, in rad/s, that an axis is reduced
-- towards while the bandwidth-floor mitigation is engaged on it. Lowering it suppresses
-- oscillation more strongly; raising it keeps more control authority at the cost of
-- allowing more wobble. Defaults to 1 rad/s. This is an advanced tuning
-- parameter.
---@field oscillation_bandwidth_floor number
-- Controls the feedforward-cut mitigation: removal of the acceleration feedforward on a
-- structurally flexible axis while holding, so it cannot re-excite a residual mode at
-- the reduced bandwidth. When `SpaceCenter.MitigationMode.Automatic` (the default) it
-- follows the hold gate on a latched axis. `SpaceCenter.MitigationMode.Off` never cuts
-- the feedforward; `SpaceCenter.MitigationMode.Forced` always cuts it fully.
---@field oscillation_feedforward_mode MitigationMode
-- Controls the output-smoothing mitigation: a low-pass on the delivered actuator
-- command that caps residual control chatter. When
-- `SpaceCenter.MitigationMode.Automatic` (the default) it engages on a latched axis
-- (and, lightly, while the oscillation detector is firing on an unlatched one).
-- `SpaceCenter.MitigationMode.Off` never smooths; `SpaceCenter.MitigationMode.Forced`
-- smooths fully at all times.
---@field oscillation_output_filter_mode MitigationMode
-- The current amplitude of control-output oscillation on the pitch/yaw axis group, measured as
-- the deviation of the delivered control about its slowly-varying trim. A settled hold sits
-- near zero; a sustained limit cycle drives it toward 1. Read-only.
---@field pitch_yaw_control_oscillation number
-- The current amplitude of control-output oscillation on the roll axis, measured as the
-- deviation of the delivered control about its slowly-varying trim. Read-only. See
-- `SpaceCenter.AutoPilot.PitchYawControlOscillation`.
---@field roll_control_oscillation number
-- A measure, between 0 and 1 for each of the pitch, roll and yaw axes, of how strongly the
-- auto-pilot currently detects structural oscillation (wobble) on that axis. 0 means none
-- detected; values approaching 1 mean a sustained structural oscillation. Read-only.
---@field oscillation_level vec3
-- Whether the auto-pilot has confirmed the pitch/yaw axes to be structurally flexible and
-- latched oscillation suppression on for them. Read-only. See
-- `SpaceCenter.AutoPilot.PitchYawRateFilterMode`.
---@field pitch_yaw_oscillation_latched boolean
-- Whether the auto-pilot has confirmed the roll axis to be structurally flexible and latched
-- oscillation suppression on for it. Read-only. See `SpaceCenter.AutoPilot.RollRateFilterMode`.
---@field roll_oscillation_latched boolean
-- The structural oscillation frequency, in Hz, estimated by the automatic detector for the
-- pitch/yaw axis group, or NaN until the estimator acquires. The estimator runs in
-- all modes, so this is observable even when suppression is off or forced. Read-only.
---@field pitch_yaw_oscillation_detected_frequency number
-- The structural oscillation frequency, in Hz, estimated by the automatic detector for the
-- roll axis, or NaN until the estimator acquires. Read-only. See
-- `SpaceCenter.AutoPilot.PitchYawOscillationDetectedFrequency`.
---@field roll_oscillation_detected_frequency number
-- When true, records one row of diagnostic data per physics tick to an
-- in-memory buffer (see `SpaceCenter.AutoPilot.DiagnosticLog`), and echoes each row to
-- Player.log prefixed with [KRPC.AP]. The data is CSV: the first row is a
-- header naming every column, and each subsequent row records the auto-pilot's full
-- control-loop state for one tick (setpoints, errors, measured rates, gains,
-- velocity-profile and feedforward internals, control outputs, and the oscillation
-- detector/gate/mitigation state). The buffer is capped at 3000 data rows (one minute
-- at the 50 Hz physics rate); when full, this property switches itself back to
-- false and the buffer holds the minute following the enable. Setting to
-- true clears the buffer. Defaults to false.
---@field diagnostic_logging boolean
-- The diagnostic log collected since `SpaceCenter.AutoPilot.DiagnosticLogging` was last set to
-- true: CSV text whose first line is the column header and each subsequent
-- line records one physics tick. Vector-valued channels use one column per component
-- (suffixed .p/.r/.y for pitch, roll, yaw); pitch-yaw-group/roll channel pairs
-- are suffixed .py/.roll. Returns an empty string if diagnostic logging has
-- not been enabled or no ticks have occurred.
---@field diagnostic_log string
local AutoPilot = {}

-- Run one tick of the auto-pilot's control loop now. Does nothing if it has already run
-- on this physics tick. Throws an exception if the auto-pilot is not engaged.
--
-- For `SpaceCenter.AutoPilotUpdateMode.Manual`, where the loop runs only when this is
-- called. In the other modes this runs it early; either way it runs once per tick. On a
-- tick it is not called for, the vessel keeps the control output of the last tick it did
-- run on, and after a tenth of a second of that the auto-pilot stops contributing any
-- control input at all.
function AutoPilot:update() end

-- Disengages the auto-pilot and resets all configuration parameters to their defaults.
-- Also resets the target pitch, heading and roll, and clears all internal controller
-- state, including the oscillation detector's structural level, which otherwise
-- persists across engagements so that a craft known to be flexible re-latches quickly.
function AutoPilot:reset() end

-- Set target pitch and heading angles.
--  pitch: Target pitch angle, in degrees between -90° and +90°.
--  heading: Target heading angle, in degrees between 0° and 360°.
--
-- A convenience for aiming the nose by angle; heading is ill-defined when the nose is near
-- vertical (a pitch near -90° or +90°), so near the vertical prefer
-- `SpaceCenter.AutoPilot.TargetDirection` or
-- `SpaceCenter.AutoPilot.SetDirectionAndUp`. Preserves the current roll relative to
-- `SpaceCenter.AutoPilot.UpReference`.
---@param pitch number
---@param heading number
function AutoPilot:target_pitch_and_heading(pitch, heading) end

-- Set the target attitude from a nose direction and an up vector: point the nose along
-- `direction` and roll so the vessel's dorsal (roof) axis aligns with
-- `up` (its component perpendicular to the nose), then apply an optional
-- `roll` offset about the nose. Both vectors are in the reference frame
-- specified by `SpaceCenter.AutoPilot.ReferenceFrame`.
--  direction: The direction to point the nose in.
--  up: The reference direction the roof is rolled towards. Need not be
-- normalized or perpendicular to `direction`, as its component
-- perpendicular to the nose is used. Stored as the `SpaceCenter.AutoPilot.UpReference`.
--  roll: An additional roll about the nose, in degrees (positive banks right).
-- Defaults to 0.
--
-- This is the way to hold a well-defined orientation through a maneuver such as a
-- gravity turn: pass a fixed `up` (say north) and the roll stays defined the
-- whole way, with no singularity at the vertical. It is well-defined for every nose direction
-- except `up` parallel to `direction` (asking the roof to
-- point where the nose already points), where it falls back to pointing the nose only.
-- Equivalent to setting `SpaceCenter.AutoPilot.UpReference` to `up`, aiming at
-- `direction` and setting `SpaceCenter.AutoPilot.TargetRoll` to
-- `roll`.
---@param direction vec3
---@param up vec3
---@param roll number
function AutoPilot:set_direction_and_up(direction, up, roll) end

-- Blocks until the vessel is pointing in the target direction and has
-- the target roll (if set). Throws an exception if the auto-pilot has not been engaged.
--  timeout: Maximum time to wait in seconds. If not specified, waits indefinitely.
---@param timeout number
function AutoPilot:wait(timeout) end

-- A resource converter. Obtained by calling `SpaceCenter.Part.ResourceConverter`.
---@class ResourceConverter
-- The part object for this converter.
---@field part Part
-- The number of converters in the part.
---@field count integer
-- The thermal efficiency of the converter, as a percentage of its maximum.
---@field thermal_efficiency number
-- The core temperature of the converter, in Kelvin.
---@field core_temperature number
-- The core temperature at which the converter will operate with peak efficiency, in Kelvin.
---@field optimum_core_temperature number
local ResourceConverter = {}

-- True if the specified converter is active.
--  index: Index of the converter.
---@param index integer
---@return boolean
function ResourceConverter:active(index) end

-- The name of the specified converter.
--  index: Index of the converter.
---@param index integer
---@return string
function ResourceConverter:name(index) end

-- Start the specified converter.
--  index: Index of the converter.
---@param index integer
function ResourceConverter:start(index) end

-- Stop the specified converter.
--  index: Index of the converter.
---@param index integer
function ResourceConverter:stop(index) end

-- The state of the specified converter.
--  index: Index of the converter.
---@param index integer
---@return ResourceConverterState
function ResourceConverter:state(index) end

-- Status information for the specified converter.
-- This is the full status message shown in the in-game UI.
--  index: Index of the converter.
---@param index integer
---@return string
function ResourceConverter:status_info(index) end

-- List of the names of resources consumed by the specified converter.
--  index: Index of the converter.
---@param index integer
---@return string[]
function ResourceConverter:inputs(index) end

-- List of the names of resources produced by the specified converter.
--  index: Index of the converter.
---@param index integer
---@return string[]
function ResourceConverter:outputs(index) end

-- This can be used to interact with a specific part module. This includes part modules in
-- stock KSP, and those added by mods.
--
-- In KSP, each part has zero or more
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/CFG_File_Documentation#MODULES: PartModules
-- associated with it. Each one contains some of the functionality of the part.
-- For example, an engine has a "ModuleEngines" part module that contains all the
-- functionality of an engine.
---@class Module
-- Name of the PartModule. For example, "ModuleEngines".
---@field name string
-- The part that contains this module.
---@field part Part
-- The static configuration of the module, as found in the part's
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/CFG_File_Documentation#MODULES: cfg file.
-- This provides access to data that is not exposed as a field, such as the
-- resources produced by a generator. Returns null if the module's
-- configuration node cannot be found.
---@field config ConfigNode
-- A list of all the fields of the module, including those not visible in the right-click
-- menu of the part. Filter by `SpaceCenter.PartField.Visible` to get just the visible ones.
---@field field_list PartField[]
-- A list of all the events of the module, including those not currently visible or active.
-- Events are the clickable buttons visible in the right-click menu of the part. Filter by
-- `SpaceCenter.PartEvent.Visible` and `SpaceCenter.PartEvent.Active` to get just the ones
-- shown in the menu.
---@field event_list PartEvent[]
-- A list of all the actions of the module. These are the parts actions that can be assigned
-- to action groups in the in-game editor.
---@field action_list PartAction[]
local Module = {}

-- A reaction wheel. Obtained by calling `SpaceCenter.Part.ReactionWheel`.
---@class ReactionWheel
-- The part object for this reaction wheel.
---@field part Part
-- Whether the reaction wheel is active.
---@field active boolean
-- Whether the reaction wheel is broken.
---@field broken boolean
-- The authority limiter for the reaction wheel, as a percentage of maximum torque.
-- A value between 0 and 1.
---@field authority_limiter number
-- The available torque, in N.m, that can be produced by this reaction wheel,
-- in the positive and negative pitch, roll and yaw axes of the vessel. These axes
-- correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
-- Returns zero if the reaction wheel is inactive or broken.
---@field available_torque AxisRange
-- The maximum torque, in N.m, that can be produced by this reaction wheel,
-- when it is active, in the positive and negative pitch, roll and yaw axes of the vessel.
-- These axes correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
---@field max_torque AxisRange
local ReactionWheel = {}

-- Represents a reference frame for positions, rotations and
-- velocities. Contains:
-- <list type="bullet: The position of the origin.The directions of the x, y and z axes.The linear velocity of the frame.The angular velocity of the frame.
--
-- Apart from being created and removed, a reference frame is only used as a
-- parameter to other functions.
---@class ReferenceFrame
local ReferenceFrame = {}

-- Create a relative reference frame. This is a custom reference frame
-- whose components offset the components of a parent reference frame.
--  referenceFrame: The parent reference frame on which to
-- base this reference frame.
--  position: The offset of the position of the origin,
-- as a position vector. Defaults to (0, 0, 0)
--  rotation: The rotation to apply to the parent frames rotation,
-- as a quaternion of the form (x, y, z, w).
-- Defaults to (0, 0, 0, 1) (i.e. no rotation)
--  velocity: The linear velocity to offset the parent frame by,
-- as a vector pointing in the direction of travel, whose magnitude is the speed in
-- m/s. Defaults to (0, 0, 0).
--  angularVelocity: The angular velocity to offset the parent frame by,
-- as a vector. This vector points in the direction of the axis of rotation,
-- and its magnitude is the speed of the rotation in rad/s.
-- Defaults to (0, 0, 0).
--
-- Each call returns a new frame, which is kept until `SpaceCenter.ReferenceFrame.Remove` is
-- called on it or the client that created it disconnects, so a script that
-- creates one repeatedly, for example once per update, should remove each one
-- when it is finished with it.
---@param referenceFrame ReferenceFrame
---@param position vec3
---@param rotation quaternion
---@param velocity vec3
---@param angularVelocity vec3
---@return ReferenceFrame
function ReferenceFrame.create_relative(referenceFrame, position, rotation, velocity, angularVelocity) end

-- Create a hybrid reference frame. This is a custom reference frame
-- whose components inherited from other reference frames.
--  position: The reference frame providing the position of the origin.
--  rotation: The reference frame providing the rotation of the frame.
--  velocity: The reference frame providing the linear velocity of the frame.
--
--  angularVelocity: The reference frame providing the angular velocity
-- of the frame.
--
-- The `position` reference frame is required but all other
-- reference frames are optional. If omitted, they are set to the
-- `position` reference frame.
--
-- Each call returns a new frame, which is kept until `SpaceCenter.ReferenceFrame.Remove` is
-- called on it or the client that created it disconnects, so a script that
-- creates one repeatedly, for example once per update, should remove each one
-- when it is finished with it.
---@param position ReferenceFrame
---@param rotation ReferenceFrame?
---@param velocity ReferenceFrame?
---@param angularVelocity ReferenceFrame?
---@return ReferenceFrame
function ReferenceFrame.create_hybrid(position, rotation, velocity, angularVelocity) end

-- Remove the reference frame, releasing the memory the server holds for it.
--
-- Only a frame created by `SpaceCenter.ReferenceFrame.CreateRelative` or
-- `SpaceCenter.ReferenceFrame.CreateHybrid` can be removed. Every other frame belongs to
-- something in the game, and the server holds one of each.
--
-- Any further use of this object throws an exception, as does use of a frame
-- built on it, which cannot be evaluated without it. A frame belongs to the
-- client that created it, and is removed when that client disconnects.
function ReferenceFrame:remove() end

-- Represents a configuration node, as found in a part's configuration file. A node has a
-- name, a set of named values and a set of child nodes. This is used to access the
-- static configuration of a part or part module, for example via
-- `SpaceCenter.Part.Config` and `SpaceCenter.Module.Config`.
---@class ConfigNode
-- The name of the configuration node. For example "MODULE".
---@field name string
-- The values stored in the node, as a dictionary mapping names to values.
--
-- If a name appears more than once, only the first value is included. Use
-- `SpaceCenter.ConfigNode.FindValues` to get all of the values with a given name.
---@field values any
-- The child nodes contained in this node.
---@field nodes ConfigNode[]
local ConfigNode = {}

-- Returns true if the node has a value with the given name.
--  name: Name of the value.
---@param name string
---@return boolean
function ConfigNode:has_value(name) end

-- Returns the value with the given name. If there is more than one value with
-- the given name, the first is returned. Throws an exception if there is no
-- value with the given name.
--  name: Name of the value.
---@param name string
---@return string
function ConfigNode:get_value(name) end

-- Returns all of the values with the given name, as a list.
--  name: Name of the values.
---@param name string
---@return string[]
function ConfigNode:find_values(name) end

-- Returns true if the node has a child node with the given name.
--  name: Name of the child node.
---@param name string
---@return boolean
function ConfigNode:has_node(name) end

-- Returns the child node with the given name. If there is more than one child
-- node with the given name, the first is returned. Throws an exception if there
-- is no child node with the given name.
--  name: Name of the child node.
---@param name string
---@return ConfigNode
function ConfigNode:get_node(name) end

-- Returns all of the child nodes with the given name, as a list.
--  name: Name of the child nodes.
---@param name string
---@return ConfigNode[]
function ConfigNode:find_nodes(name) end

-- A radiator. Obtained by calling `SpaceCenter.Part.Radiator`.
---@class Radiator
-- The part object for this radiator.
---@field part Part
-- Whether the radiator is deployable.
---@field deployable boolean
-- For a deployable radiator, true if the radiator is extended.
-- If the radiator is not deployable, this is always true.
---@field deployed boolean
-- The current state of the radiator.
--
-- A fixed radiator is always `SpaceCenter.DeployableState.Deployed`.
---@field state DeployableState
local Radiator = {}

-- An RCS block or thruster. Obtained by calling `SpaceCenter.Part.RCS`.
---@class RCS
-- The part object for this RCS.
---@field part Part
-- Whether the RCS thrusters are active.
-- An RCS thruster is inactive if the RCS action group is disabled
-- (`SpaceCenter.Control.RCS`), the RCS thruster itself is not enabled
-- (`SpaceCenter.RCS.Enabled`), or it is covered by a fairing
-- (`SpaceCenter.Part.Shielded`) and cannot thrust while shielded.
---@field active boolean
-- Whether the RCS thrusters are enabled.
---@field enabled boolean
-- Whether the RCS thruster will fire when pitch control input is given.
---@field pitch_enabled boolean
-- Whether the RCS thruster will fire when yaw control input is given.
---@field yaw_enabled boolean
-- Whether the RCS thruster will fire when roll control input is given.
---@field roll_enabled boolean
-- Whether the RCS thruster will fire when forward control input is given.
---@field forward_enabled boolean
-- Whether the RCS thruster will fire when up control input is given.
---@field up_enabled boolean
-- Whether the RCS thruster will fire when right control input is given.
---@field right_enabled boolean
-- Whether the RCS control is being set directly, bypassing the vessel's
-- normal flight controls. When enabled, the rotation and translation demand is set by
-- `SpaceCenter.RCS.RotationOverride` and `SpaceCenter.RCS.TranslationOverride` instead of the
-- normal control inputs. The override is automatically released if the
-- controlling client disconnects or the vessel changes.
-- Precision mode leaves an overridden block at full thrust.
---@field input_override boolean
-- The rotation demand applied when `SpaceCenter.RCS.InputOverride` is enabled, in the pitch,
-- roll and yaw axes. Each component is a normalized control input between -1 and 1.
--
-- The block ignores the component for an axis it is disabled for, such as pitch when
-- `SpaceCenter.RCS.PitchEnabled` is false.
---@field rotation_override vec3
-- The translation demand applied when `SpaceCenter.RCS.InputOverride` is enabled, in the
-- right, up and forward axes. Each component is a normalized control input between -1
-- and 1.
--
-- The block ignores the component for an axis it is disabled for, such as right when
-- `SpaceCenter.RCS.RightEnabled` is false.
---@field translation_override vec3
-- The available torque, in N.m, that can be produced by this RCS,
-- in the positive and negative pitch, roll and yaw axes of the vessel. These axes
-- correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
-- Returns zero if RCS is disable.
--
-- Precision mode weakens the block, and the available torque follows it. A block
-- driven by `SpaceCenter.RCS.InputOverride` is exempt, so `SpaceCenter.RCS.OverrideWrench`
-- can report the larger torque an override reaches.
---@field available_torque AxisRange
-- The available force, in Newtons, that can be produced by this RCS,
-- in the positive and negative x, y and z axes of the vessel. These axes
-- correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
-- Returns zero if RCS is disabled.
--
-- Precision mode weakens the block, and the available force follows it. A block
-- driven by `SpaceCenter.RCS.InputOverride` is exempt, so `SpaceCenter.RCS.OverrideWrench`
-- can report the larger force an override reaches.
---@field available_force AxisRange
-- The force being applied by the RCS thrusters, in Newtons. The vector is in the
-- vessel's reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- Returns zero if the RCS is inactive.
---@field force vec3
-- The torque being applied by the RCS thrusters about the vessel's center of mass,
-- in N.m. The vector is in the vessel's reference frame
-- (`SpaceCenter.Vessel.ReferenceFrame`). Returns zero if the RCS is inactive.
---@field torque vec3
-- The amount of thrust, in Newtons, that would be produced by the thruster when activated.
-- Returns zero if the thruster does not have any fuel.
-- Takes the thrusters current `SpaceCenter.RCS.ThrustLimit` and atmospheric conditions
-- into account.
---@field available_thrust number
-- The maximum amount of thrust that can be produced by the RCS thrusters when active,
-- in Newtons, with the `SpaceCenter.RCS.ThrustLimit` set to 100%.
-- Takes atmospheric conditions into account.
---@field max_thrust number
-- The maximum amount of thrust that can be produced by the RCS thrusters when active
-- in a vacuum, in Newtons.
---@field max_vacuum_thrust number
-- The thrust limiter of the thruster. A value between 0 and 1.
---@field thrust_limit number
-- A list of thrusters, one of each nozzel in the RCS part.
---@field thrusters Thruster[]
-- The current specific impulse of the RCS, in seconds. Returns zero
-- if the RCS is not active.
---@field specific_impulse number
-- The vacuum specific impulse of the RCS, in seconds.
---@field vacuum_specific_impulse number
-- The specific impulse of the RCS at sea level on Kerbin, in seconds.
---@field kerbin_sea_level_specific_impulse number
-- The names of resources that the RCS consumes.
---@field propellants string[]
-- The ratios of resources that the RCS consumes. A dictionary mapping resource names
-- to the ratios at which they are consumed by the RCS.
---@field propellant_ratios any
-- Whether the RCS has fuel available.
---@field has_fuel boolean
local RCS = {}

-- The force and torque the given demands would produce, in Newtons and N.m.
-- The force, and the torque about the vessel's center of mass, in the vessel's
-- reference frame (`SpaceCenter.Vessel.ReferenceFrame`), or zero if the RCS is
-- inactive.
--  rotation: A rotation demand, as set by
-- `SpaceCenter.RCS.RotationOverride`.
--  translation: A translation demand, as set by
-- `SpaceCenter.RCS.TranslationOverride`.
--
-- The demands do not have to be applied. The prediction leaves out full thrust, which
-- `SpaceCenter.RCS.Force` and `SpaceCenter.RCS.Torque` include.
---@param rotation vec3
---@param translation vec3
---@return Wrench
function RCS:override_wrench(rotation, translation) end

-- Describes an orbit. For example, the orbit of a vessel, obtained by calling
-- `SpaceCenter.Vessel.Orbit`, or a celestial body, obtained by calling
-- `SpaceCenter.CelestialBody.Orbit`.
---@class Orbit
-- The celestial body (e.g. planet or moon) around which the object is orbiting.
---@field body CelestialBody
-- The reference frame that moves along the orbit, and is orientated in a fixed
-- direction.
-- <list type="bullet: The origin is at the point the orbit has reached at the
-- current time.The axes do not rotate. They point in the same fixed
-- directions as those of
-- `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
--
-- For the orbit of a vessel, the origin is the point the vessel's orbit has
-- reached rather than the vessel's own center of mass. The two are a few meters
-- apart, as a vessel inside the physics bubble is simulated rather than being
-- held on its orbit.
---@field reference_frame ReferenceFrame
-- The reference frame that moves along the orbit, and is orientated with its
-- prograde/normal/radial directions.
-- <list type="bullet: The origin is at the point the orbit has reached at the
-- current time.The axes rotate with the orbital prograde/normal/radial
-- directions.The x-axis points in the orbital anti-radial direction.
-- The y-axis points in the orbital prograde direction.
-- The z-axis points in the orbital normal direction.
--
--
-- For the orbit of a vessel, the origin is the point the vessel's orbit has
-- reached rather than the vessel's own center of mass, which is what
-- `SpaceCenter.Vessel.OrbitalReferenceFrame` is centered on.
---@field orbital_reference_frame ReferenceFrame
-- Gets the apoapsis of the orbit, in meters, from the center of mass
-- of the body being orbited.
--
-- For the apoapsis altitude reported on the in-game map view,
-- use `SpaceCenter.Orbit.ApoapsisAltitude`.
---@field apoapsis number
-- The periapsis of the orbit, in meters, from the center of mass
-- of the body being orbited.
--
-- For the periapsis altitude reported on the in-game map view,
-- use `SpaceCenter.Orbit.PeriapsisAltitude`.
---@field periapsis number
-- The apoapsis of the orbit, in meters, above the sea level of the body being orbited.
--
-- This is equal to `SpaceCenter.Orbit.Apoapsis` minus the equatorial radius of the body.
---@field apoapsis_altitude number
-- The periapsis of the orbit, in meters, above the sea level of the body being orbited.
--
-- This is equal to `SpaceCenter.Orbit.Periapsis` minus the equatorial radius of the body.
---@field periapsis_altitude number
-- The semi-major axis of the orbit, in meters.
---@field semi_major_axis number
-- The semi-minor axis of the orbit, in meters.
---@field semi_minor_axis number
-- The semi-latus rectum of the orbit, in meters.
---@field semi_latus_rectum number
-- The current radius of the orbit, in meters. This is the distance between the center
-- of mass of the object in orbit, and the center of mass of the body around which it
-- is orbiting.
--
-- This value will change over time if the orbit is elliptical.
---@field radius number
-- The current altitude of the object, in meters above the sea level of the body
-- being orbited.
--
-- This is equal to `SpaceCenter.Orbit.Radius` minus the equatorial radius of the body.
---@field altitude number
-- The current orbital speed of the object in m/s.
--
-- This value will change over time if the orbit is elliptical.
---@field speed number
-- The specific orbital energy, in J/kg.
--
-- This is the sum of the orbit's specific kinetic and potential energy,
-- v^2/2 - \mu/r, where v is the orbital speed,
-- \mu the gravitational parameter of the body and r the
-- orbital radius. It is negative for a bound (elliptical) orbit.
---@field specific_energy number
-- The specific relative angular momentum, in m^2/s.
---@field specific_angular_momentum number
-- The orbital period, in seconds.
---@field period number
-- The mean motion, in rad/s.
---@field mean_motion number
-- The time until the object reaches apoapsis, in seconds.
---@field time_to_apoapsis number
-- The time until the object reaches periapsis, in seconds.
---@field time_to_periapsis number
-- The <a href="https://en.wikipedia.org/wiki/Orbital_eccentricity: eccentricity
-- of the orbit.
---@field eccentricity number
-- The <a href="https://en.wikipedia.org/wiki/Orbital_inclination: inclination
-- of the orbit,
-- in radians.
---@field inclination number
-- The <a href="https://en.wikipedia.org/wiki/Longitude_of_the_ascending_node: longitude of
-- the ascending node, in radians.
--
-- For a near-equatorial orbit, the ascending node is ill-defined and
-- this value may vary erratically over time.
---@field longitude_of_ascending_node number
-- The <a href="https://en.wikipedia.org/wiki/Argument_of_periapsis: argument of
-- periapsis, in radians.
--
-- For a near-circular orbit, the periapsis is ill-defined and
-- this value may vary erratically over time.
---@field argument_of_periapsis number
-- The <a href="https://en.wikipedia.org/wiki/Mean_anomaly: mean anomaly at epoch.
---@field mean_anomaly_at_epoch number
-- The universal time, in seconds, at which the
-- <a href="https://en.wikipedia.org/wiki/Mean_anomaly: mean anomaly at epoch
-- is measured.
---@field epoch number
-- The <a href="https://en.wikipedia.org/wiki/Mean_anomaly: mean anomaly.
---@field mean_anomaly number
-- The <a href="https://en.wikipedia.org/wiki/Eccentric_anomaly: eccentric anomaly.
---@field eccentric_anomaly number
-- The <a href="https://en.wikipedia.org/wiki/True_anomaly: true anomaly.
---@field true_anomaly number
-- If the object is going to change sphere of influence in the future, returns the new
-- orbit after the change. Otherwise returns null.
---@field next_orbit Orbit?
-- The time until the object changes sphere of influence, in seconds. Returns NaN
-- if the object is not going to change sphere of influence.
---@field time_to_soi_change number
-- WARN: deprecated
-- Use `SpaceCenter.Orbit.Speed` instead.
--
-- The current orbital speed in m/s.
---@field orbital_speed number
-- WARN: deprecated
-- Use `SpaceCenter.Orbit.SpecificEnergy` instead.
--
-- The specific orbital energy of the orbit, in J/kg.
---@field orbital_energy number
local Orbit = {}

-- Remove the orbit, releasing the memory the server holds for it.
--
-- Only an orbit created by `SpaceCenter.Orbit.CreateFromPositionAndVelocity` or
-- `SpaceCenter.Orbit.CreateFromOrbitalElements` can be removed. Every other orbit
-- belongs to something in the game, and the server holds one of each.
--
-- Any further use of this object throws an exception, as does use of a
-- reference frame defined against it. An orbit belongs to the client that
-- created it, and is removed when that client disconnects.
function Orbit:remove() end

-- Create the orbit that passes through a given position at a given velocity.
-- The orbit coasts freely under the gravity of the body being orbited, so it
-- describes where an object left to fall from that position and velocity would
-- be at any later time.
--  body: The celestial body being orbited.
--  position: The position, as a position vector.
--  velocity: The velocity, as a vector pointing in the direction of
-- travel, whose magnitude is the speed in m/s.
--  ut: The universal time, in seconds, at which the object is at
-- `position` traveling at `velocity`.
--  referenceFrame: The reference frame that
-- `position` and `velocity` are in. Defaults to
-- `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `body`.
--
-- The orbit is a single conic around `body`. It never changes
-- sphere of influence, so `SpaceCenter.Orbit.NextOrbit` is null, and no
-- atmosphere slows it. A vessel held on rails follows its own orbit exactly,
-- while one inside the physics bubble is simulated and drifts from it a little.
--
-- `SpaceCenter.Orbit.Radius`, `SpaceCenter.Orbit.Speed`, `SpaceCenter.Orbit.Position`,
-- `SpaceCenter.Orbit.Velocity` and the like describe the orbit at
-- `ut` and stay there. Use `SpaceCenter.Orbit.RadiusAt`,
-- `SpaceCenter.Orbit.SpeedAt`, `SpaceCenter.Orbit.PositionAt`, `SpaceCenter.Orbit.VelocityAt` and
-- `SpaceCenter.Orbit.TrueAnomalyAtUT` for another time, and
-- `SpaceCenter.Orbit.ReferenceFrame` and `SpaceCenter.Orbit.OrbitalReferenceFrame` to follow
-- the orbit as time passes.
--
-- The orbit is held until `SpaceCenter.Orbit.Remove` is called on it or the client
-- that created it disconnects. Remove each one created by a script that creates
-- them repeatedly, for example once per update.
---@param body CelestialBody
---@param position vec3
---@param velocity vec3
---@param ut number
---@param referenceFrame ReferenceFrame?
---@return Orbit
function Orbit.create_from_position_and_velocity(body, position, velocity, ut, referenceFrame) end

-- Create the orbit with the given
-- <a href="https://en.wikipedia.org/wiki/Orbital_elements: orbital elements
-- around a given body. The orbit coasts freely under the gravity of that body,
-- so it describes where an object on it would be at any time.
--  body: The celestial body being orbited.
--  semiMajorAxis: The semi-major axis of the orbit, in meters.
-- Positive for an ellipse and negative for a hyperbola.
--  eccentricity: The eccentricity of the orbit. Below one for an
-- ellipse and above one for a hyperbola.
--  inclination: The inclination of the orbit, in radians.
--  longitudeOfAscendingNode: The longitude of the ascending node,
-- in radians.
--  argumentOfPeriapsis: The argument of periapsis, in
-- radians.
--  meanAnomalyAtEpoch: The mean anomaly at
-- `epoch`, in radians.
--  epoch: The universal time, in seconds, that
-- `meanAnomalyAtEpoch` is measured at.
--
-- The orbit is a single conic around `body`. It never changes
-- sphere of influence, so `SpaceCenter.Orbit.NextOrbit` is null, and no
-- atmosphere slows it.
--
-- The angles are measured against the reference plane and direction that
-- `SpaceCenter.Orbit.Inclination`, `SpaceCenter.Orbit.LongitudeOfAscendingNode` and
-- `SpaceCenter.Orbit.ArgumentOfPeriapsis` report them against.
-- `SpaceCenter.Orbit.ReferencePlaneNormal` and `SpaceCenter.Orbit.ReferencePlaneDirection`
-- give these as vectors in a reference frame.
--
-- `SpaceCenter.Orbit.Radius`, `SpaceCenter.Orbit.Speed`, `SpaceCenter.Orbit.Position`,
-- `SpaceCenter.Orbit.Velocity` and the like describe the orbit at
-- `epoch` and stay there. Use `SpaceCenter.Orbit.RadiusAt`,
-- `SpaceCenter.Orbit.SpeedAt`, `SpaceCenter.Orbit.PositionAt`, `SpaceCenter.Orbit.VelocityAt` and
-- `SpaceCenter.Orbit.TrueAnomalyAtUT` for another time, and
-- `SpaceCenter.Orbit.ReferenceFrame` and `SpaceCenter.Orbit.OrbitalReferenceFrame` to follow
-- the orbit as time passes.
--
-- The orbit is held until `SpaceCenter.Orbit.Remove` is called on it or the client
-- that created it disconnects. Remove each one created by a script that creates
-- them repeatedly, for example once per update.
---@param body CelestialBody
---@param semiMajorAxis number
---@param eccentricity number
---@param inclination number
---@param longitudeOfAscendingNode number
---@param argumentOfPeriapsis number
---@param meanAnomalyAtEpoch number
---@param epoch number
---@return Orbit
function Orbit.create_from_orbital_elements(body, semiMajorAxis, eccentricity, inclination, longitudeOfAscendingNode, argumentOfPeriapsis, meanAnomalyAtEpoch, epoch) end

-- The direction that is normal to the orbits reference plane,
-- in the given reference frame.
-- The reference plane is the plane from which the orbits inclination is measured.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Orbit.reference_plane_normal(referenceFrame) end

-- The direction from which the orbits longitude of ascending node is measured,
-- in the given reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Orbit.reference_plane_direction(referenceFrame) end

-- The mean anomaly at the given time.
--  ut: The universal time in seconds.
---@param ut number
---@return number
function Orbit:mean_anomaly_at_ut(ut) end

-- The orbital radius at the point in the orbit given by the true anomaly.
--  trueAnomaly: The true anomaly.
---@param trueAnomaly number
---@return number
function Orbit:radius_at_true_anomaly(trueAnomaly) end

-- The true anomaly at the given orbital radius.
--  radius: The orbital radius in meters.
---@param radius number
---@return number
function Orbit:true_anomaly_at_radius(radius) end

-- The true anomaly at the given time.
--  ut: The universal time in seconds.
---@param ut number
---@return number
function Orbit:true_anomaly_at_ut(ut) end

-- The universal time, in seconds, corresponding to the given true anomaly.
--  trueAnomaly: True anomaly.
---@param trueAnomaly number
---@return number
function Orbit:ut_at_true_anomaly(trueAnomaly) end

-- The eccentric anomaly at the given universal time.
--  ut: The universal time, in seconds.
---@param ut number
---@return number
function Orbit:eccentric_anomaly_at_ut(ut) end

---@deprecated
-- Use `SpaceCenter.Orbit.SpeedAt` instead.
--
-- The orbital speed at the given time, in m/s.
--  ut: The universal time to measure the speed at.
---@param ut number
---@return number
function Orbit:orbital_speed_at(ut) end

-- The orbital radius at the given time, in meters.
--  ut: The universal time to measure the radius at.
---@param ut number
---@return number
function Orbit:radius_at(ut) end

-- The orbital speed at the given time, in m/s.
--  ut: The universal time to measure the speed at.
---@param ut number
---@return number
function Orbit:speed_at(ut) end

-- The orbital speed at the given orbital radius, in m/s.
--  radius: The orbital radius in meters.
--
-- This is the vis-viva speed. A radius the orbit never reaches is accepted. On
-- an ellipse the speed is NaN above twice the semi-major axis.
---@param radius number
---@return number
function Orbit:speed_at_radius(radius) end

-- The orbital speed at the point in the orbit given by the true anomaly, in
-- m/s.
--  trueAnomaly: The true anomaly.
---@param trueAnomaly number
---@return number
function Orbit:speed_at_true_anomaly(trueAnomaly) end

-- The position the orbit has reached at the current time, in the given reference
-- frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned position vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:position(referenceFrame) end

-- The velocity the orbit has reached at the current time, in the given reference
-- frame.
-- The velocity as a vector. The vector points in the direction of
-- travel, and its magnitude is the speed in m/s.
--  referenceFrame: The reference frame that the returned velocity vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:velocity(referenceFrame) end

-- The position at a given time, in the specified reference frame.
-- The position as a vector.
--  ut: The universal time to measure the position at.
--  referenceFrame: The reference frame that the returned position vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param ut number
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:position_at(ut, referenceFrame) end

-- The velocity at a given time, in the specified reference frame.
-- The velocity as a vector. The vector points in the direction of
-- travel, and its magnitude is the speed in m/s.
--  ut: The universal time to measure the velocity at.
--  referenceFrame: The reference frame that the returned velocity vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param ut number
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:velocity_at(ut, referenceFrame) end

-- The position at the point in the orbit given by the true anomaly, in the specified
-- reference frame.
-- The position as a vector.
--  trueAnomaly: The true anomaly.
--  referenceFrame: The reference frame that the returned position vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param trueAnomaly number
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:position_at_true_anomaly(trueAnomaly, referenceFrame) end

-- The velocity at the point in the orbit given by the true anomaly, in the specified
-- reference frame.
-- The velocity as a vector. The vector points in the direction of
-- travel, and its magnitude is the speed in m/s.
--  trueAnomaly: The true anomaly.
--  referenceFrame: The reference frame that the returned velocity vector
-- is in. Defaults to `SpaceCenter.CelestialBody.NonRotatingReferenceFrame` of
-- `SpaceCenter.Orbit.Body`.
---@param trueAnomaly number
---@param referenceFrame ReferenceFrame?
---@return vec3
function Orbit:velocity_at_true_anomaly(trueAnomaly, referenceFrame) end

-- The next closest approach to a target orbit.
--  target: Target orbit.
---@param target Orbit
---@return ClosestApproach
function Orbit:next_closest_approach(target) end

-- A list of the closest approaches to a target orbit, one for each of the next
-- `orbits` orbital periods.
--  target: Target orbit.
--  orbits: The number of future orbits to search.
---@param target Orbit
---@param orbits integer
---@return ClosestApproach[]
function Orbit:closest_approaches(target, orbits) end

-- The true anomaly of the ascending node with the given target orbit.
--  target: Target orbit.
---@param target Orbit
---@return number
function Orbit:true_anomaly_at_an(target) end

-- The true anomaly of the descending node with the given target orbit.
--  target: Target orbit.
---@param target Orbit
---@return number
function Orbit:true_anomaly_at_dn(target) end

-- Relative inclination of this orbit and the target orbit, in radians.
--  target: Target orbit.
---@param target Orbit
---@return number
function Orbit:relative_inclination(target) end

-- An individual resource stored within a part.
-- Created using methods in the `SpaceCenter.Resources` class.
---@class Resource
-- The name of the resource.
---@field name string
-- The part containing the resource.
---@field part Part
-- The total amount of the resource that can be stored in the part.
---@field max number
-- The amount of the resource that is currently stored in the part.
---@field amount number
-- The density of the resource, in kg/l.
---@field density number
-- The flow mode of the resource.
---@field flow_mode ResourceFlowMode
-- Whether use of this resource is enabled.
---@field enabled boolean
local Resource = {}

-- A propellant for an engine. Obtains by calling `SpaceCenter.Engine.Propellants`.
---@class Propellant
-- The name of the propellant.
---@field name string
-- The current amount of propellant consumed in the current physics update.
---@field current_amount number
-- The required amount of propellant for the current physics update.
---@field current_requirement number
-- The total amount of the underlying resource currently reachable given
-- resource flow rules.
---@field total_resource_available number
-- The total vehicle capacity for the underlying propellant resource,
-- restricted by resource flow rules.
---@field total_resource_capacity number
-- If this propellant should be ignored when calculating required mass flow
-- given specific impulse.
---@field ignore_for_isp boolean
-- If this propellant should be ignored for thrust curve calculations.
---@field ignore_for_thrust_curve boolean
-- If this propellant has a stack gauge or not.
---@field draw_stack_gauge boolean
-- If this propellant is deprived.
---@field is_deprived boolean
-- The propellant ratio.
---@field ratio number
local Propellant = {}

-- Obtained by calling Debug.AddForce.
---@class Force
-- The part that this force is applied to.
---@field part Part
-- The force vector, in Newtons.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
---@field force_vector vec3
-- The position at which the force acts, in reference frame `SpaceCenter.Force.ReferenceFrame`.
-- The position as a vector.
---@field position vec3
-- The reference frame of the force vector and position.
---@field reference_frame ReferenceFrame
local Force = {}

-- Remove the force.
--
-- Any further use of this object throws an exception.
function Force:remove() end

-- A landing leg. Obtained by calling `SpaceCenter.Part.Leg`.
---@class Leg
-- The part object for this landing leg.
---@field part Part
-- The current state of the landing leg.
---@field state DeployableState
-- Whether the leg is deployable.
---@field deployable boolean
-- Whether the landing leg is deployed.
--
-- Fixed landing legs are always deployed.
-- Throws `KRPC.InvalidOperationException` if set on a fixed landing leg.
---@field deployed boolean
-- Returns whether the leg is touching the ground.
---@field is_grounded boolean
-- Suspension spring strength, as set in the editor.
-- Throws an exception if the leg has no suspension.
---@field suspension_spring_strength number
-- Suspension damper strength, as set in the editor.
-- Throws an exception if the leg has no suspension.
---@field suspension_damper_strength number
-- The spring constant of the suspension, in kN/m, or null while
-- the leg is not grounded.
--
-- The game updates it while the leg is grounded, from
-- `SpaceCenter.Leg.SuspensionSpringStrength`, the vessel's mass, the leg's compression and
-- the local gravity.
---@field suspension_spring number?
-- The damping constant of the suspension, in kN.s/m, or null
-- while the leg is not grounded.
--
-- The game updates it while the leg is grounded, from
-- `SpaceCenter.Leg.SuspensionDamperStrength` and `SpaceCenter.Leg.SuspensionSpring`.
---@field suspension_damper number?
-- The travel of the suspension, in meters.
---@field suspension_travel number
-- The force pressing the leg's foot into the ground, in kN.
--
-- The game raises the load of a grounded leg to at least 10 kN.
-- `SpaceCenter.Leg.ImpactTolerance` applies to the rise in this value.
---@field load number
-- The rise in `SpaceCenter.Leg.Load` over one physics tick that breaks the leg, in
-- kN.
-- Throws an exception if the leg is not breakable.
--
-- The game scales the rise by the local gravity divided by standard gravity before
-- comparing it with this tolerance.
---@field impact_tolerance number
-- The multiple of `SpaceCenter.Leg.ImpactTolerance` that destroys the leg, in place of
-- breaking it.
-- Throws an exception if the leg is not breakable.
---@field explode_multiplier number
local Leg = {}

-- The position of the bottom of the leg's foot, in the given reference frame. While
-- the leg is grounded, this is where it touches the ground.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Leg:contact_position(referenceFrame) end

-- Instances of this class are used to interact with the parts of a vessel.
-- An instance can be obtained by calling `SpaceCenter.Vessel.Parts`.
---@class Parts
-- A list of all of the vessels parts.
---@field all Part[]
-- The vessels root part.
---@field root Part
-- The part from which the vessel is controlled.
-- Returns null if the vessel has no control point, in which case it is
-- oriented by its root part.
--
-- A vessel gets no control point when it is created by a decoupler or an undocking
-- and none of its parts is a command module with crew aboard. A probe core does not
-- give it one either. Assign this property to choose the control point, which is
-- equivalent to "Control From Here" in game.
---@field controlling Part?
-- A list of all antennas in the vessel.
--
-- A part with several antennas has an entry for each.
-- If RemoteTech is installed, this will always return an empty list.
-- To interact with RemoteTech antennas, use the RemoteTech service APIs.
---@field antennas Antenna[]
-- A list of all control surfaces in the vessel.
---@field control_surfaces ControlSurface[]
-- A list of all cargo bays in the vessel.
---@field cargo_bays CargoBay[]
-- A list of all decouplers in the vessel.
---@field decouplers Decoupler[]
-- A list of all docking ports in the vessel.
---@field docking_ports DockingPort[]
-- A list of all engines in the vessel.
--
-- This includes any part that generates thrust. This covers many different types
-- of engine, including liquid fuel rockets, solid rocket boosters, jet engines and
-- RCS thrusters.
---@field engines Engine[]
-- A list of all science experiments in the vessel.
---@field experiments Experiment[]
-- A list of all fairings in the vessel.
---@field fairings Fairing[]
-- A list of all intakes in the vessel.
---@field intakes Intake[]
-- A list of all landing legs attached to the vessel.
---@field legs Leg[]
-- A list of all launch clamps attached to the vessel.
---@field launch_clamps LaunchClamp[]
-- A list of all lights in the vessel.
---@field lights Light[]
-- A list of all parachutes in the vessel.
---@field parachutes Parachute[]
-- A list of all radiators in the vessel.
---@field radiators Radiator[]
-- A list of all RCS blocks/thrusters in the vessel.
---@field rcs RCS[]
-- A list of all reaction wheels in the vessel.
---@field reaction_wheels ReactionWheel[]
-- A list of all resource converters in the vessel.
---@field resource_converters ResourceConverter[]
-- A list of all resource harvesters in the vessel.
---@field resource_harvesters ResourceHarvester[]
-- A list of all sensors in the vessel.
---@field sensors Sensor[]
-- A list of all solar panels in the vessel.
---@field solar_panels SolarPanel[]
-- A list of all wheels in the vessel.
---@field wheels Wheel[]
-- A list of all robotic controllers in the vessel.
---@field robotic_controllers RoboticController[]
-- A list of all robotic hinges in the vessel.
---@field robotic_hinges RoboticHinge[]
-- A list of all robotic pistons in the vessel.
---@field robotic_pistons RoboticPiston[]
-- A list of all robotic rotations in the vessel.
---@field robotic_rotations RoboticRotation[]
-- A list of all robotic rotors in the vessel.
---@field robotic_rotors RoboticRotor[]
-- A list of all resource drains in the vessel.
---@field resource_drains ResourceDrain[]
local Parts = {}

-- A list of parts whose `SpaceCenter.Part.Name` is `name`.
--  name: The name of the part.
---@param name string
---@return Part[]
function Parts:with_name(name) end

-- A list of all parts whose `SpaceCenter.Part.Title` is `title`.
--  title: The title of the part.
---@param title string
---@return Part[]
function Parts:with_title(title) end

-- A list of all parts whose `SpaceCenter.Part.Tag` is `tag`.
--  tag: The name tag of the part.
---@param tag string
---@return Part[]
function Parts:with_tag(tag) end

-- A list of all parts that contain a `SpaceCenter.Module` whose
-- `SpaceCenter.Module.Name` is `moduleName`.
--  moduleName: The name of the module.
---@param moduleName string
---@return Part[]
function Parts:with_module(moduleName) end

-- A list of modules (combined across all parts in the vessel) whose
-- `SpaceCenter.Module.Name` is `moduleName`.
--  moduleName: The name of the module.
---@param moduleName string
---@return Module[]
function Parts:modules_with_name(moduleName) end

-- These objects are used to interact with vessels in KSP. This includes getting
-- orbital and flight data, manipulating control inputs and managing resources.
-- Created using `SpaceCenter.ActiveVessel` or `SpaceCenter.Vessels`.
---@class Vessel
-- The name of the vessel.
---@field name string
-- The type of the vessel.
---@field type VesselType
-- The situation the vessel is in.
---@field situation VesselSituation
-- Whether the vessel is loaded, i.e. its parts are instantiated in the scene
-- because it is within loading range of the active vessel. A vessel that is not
-- loaded exists only as orbital data and is always on-rails (see `SpaceCenter.Vessel.Packed`).
---@field loaded boolean
-- Whether the vessel is packed (on-rails). A packed vessel has its physics
-- simulation suspended and follows its orbit analytically. A vessel that is not
-- loaded (see `SpaceCenter.Vessel.Loaded`) is always packed.
---@field packed boolean
-- The distance from the active vessel, in meters, out to which this vessel keeps running
-- its physics simulation, and so stays controllable, able to burn its engines and
-- respond to its autopilot. Setting this raises the vessel out of the stock physics
-- bubble, so that it keeps flying while the active vessel is far away. Set to zero to
-- restore the game's default range.
--
-- This always reports the vessel's live range, so reading it when no range has been set
-- gives the game's default for the vessel's current `SpaceCenter.Vessel.Situation`, which is
-- much shorter than the distance at which the vessel unloads. In orbit a vessel is put
-- on rails just 350m away, long before it unloads at 2.5km, and a vessel on rails
-- produces no thrust and ignores control input even though it is still loaded.
--
-- There is a 10% margin below the range, so that a vessel hovering at the threshold does
-- not repeatedly drop out of the simulation and rejoin it. The vessel leaves the
-- simulation at the distance set here, and rejoins it at 90% of that distance; in
-- between it keeps whichever state it is already in.
--
-- The requested range applies in every situation. The game's own defaults are not
-- uniform, and a vessel flying in atmosphere stays loaded out to 22.5km, so setting a
-- small range can shorten the range such a vessel would otherwise have had.
--
-- A range lasts until it is set back to zero or the game is exited. Unlike most state a
-- client sets, it is not released when that client disconnects, because dropping a
-- distant vessel back to the default range would put it on-rails part way through a
-- maneuver.
--
-- Holding a vessel off-rails a long way from the active vessel costs performance, and
-- accumulates positional error that can destroy it. Raise the range on the vessels that
-- need it, by as little as they need.
---@field physics_range number
-- Whether the vessel is recoverable.
---@field recoverable boolean
-- The mission elapsed time in seconds.
---@field met number
-- The launch site the vessel was launched from, or null if the vessel was
-- not launched from a known launch site, such as a vessel spawned by a contract.
---@field launch_site LaunchSite?
-- The name of the biome the vessel is currently in.
---@field biome string
-- The current orbit of the vessel.
---@field orbit Orbit
-- Returns a `SpaceCenter.Vessel.Control` object that can be used to manipulate
-- the vessel's control inputs. For example, its pitch/yaw/roll controls,
-- RCS and thrust.
---@field control Control
-- Returns a `SpaceCenter.Vessel.Comms` object that can be used to interact
-- with CommNet for this vessel.
---@field comms Comms
-- An `SpaceCenter.Vessel.AutoPilot` object, that can be used to perform
-- simple auto-piloting of the vessel.
---@field auto_pilot AutoPilot
-- The number of crew that can occupy the vessel.
---@field crew_capacity integer
-- The number of crew that are occupying the vessel.
---@field crew_count integer
-- The crew in the vessel.
---@field crew CrewMember[]
-- A `SpaceCenter.Vessel.Resources` object, that can used to get information
-- about resources stored in the vessel.
---@field resources Resources
-- Activation (burn) stages for this vessel, in ascending stage order. This does
-- not include the -1 stage (parts with no staging icon), as it carries no
-- delta-v; use `SpaceCenter.Vessel.StageAt` with -1 to get those parts.
---@field stages Stage[]
-- Decouple stages for this vessel, in ascending stage order. The -1 stage,
-- containing the parts that are never decoupled and remain on the vessel, is
-- included first when any such parts exist.
---@field decouple_stages Stage[]
-- Whether the vessel's delta-v figures are current.
--
-- The game calculates delta-v for the active vessel alone, over the several ticks
-- after the vessel changes. A delta-v member reports the figures from the last
-- calculation, and waits only when the game has calculated none.
---@field delta_v_ready boolean
-- Total delta-v for the vessel in the current situation, in m/s.
---@field delta_v number
-- Total vacuum delta-v for the vessel, in m/s.
---@field vacuum_delta_v number
-- Total sea-level delta-v for the vessel, in m/s.
---@field sea_level_delta_v number
-- Total burn time for the vessel, in seconds.
---@field burn_time number
-- A `SpaceCenter.Parts` object, that can used to interact with the parts that make up this vessel.
---@field parts Parts
-- The total mass of the vessel, including resources, in kg.
---@field mass number
-- The total mass of the vessel, excluding resources, in kg.
---@field dry_mass number
-- The total thrust currently being produced by the vessel's engines, in
-- Newtons. This is computed by summing `SpaceCenter.Engine.Thrust` for
-- every engine in the vessel.
---@field thrust number
-- Gets the total available thrust that can be produced by the vessel's
-- active engines, in Newtons. This is computed by summing
-- `SpaceCenter.Engine.AvailableThrust` for every active engine in the vessel.
---@field available_thrust number
-- The total maximum thrust that can be produced by the vessel's active
-- engines, in Newtons. This is computed by summing
-- `SpaceCenter.Engine.MaxThrust` for every active engine.
---@field max_thrust number
-- The total maximum thrust that can be produced by the vessel's active
-- engines when the vessel is in a vacuum, in Newtons. This is computed by
-- summing `SpaceCenter.Engine.MaxVacuumThrust` for every active engine.
---@field max_vacuum_thrust number
-- The acceleration currently produced by the vessel's engines, in
-- m/s^2. This is `SpaceCenter.Vessel.Thrust` divided by the
-- vessel's `SpaceCenter.Vessel.Mass`.
---@field acceleration number
-- The total available acceleration that can be produced by the vessel's
-- active engines, in m/s^2. This is `SpaceCenter.Vessel.AvailableThrust`
-- divided by the vessel's `SpaceCenter.Vessel.Mass`.
---@field available_acceleration number
-- The total maximum acceleration that can be produced by the vessel's active
-- engines, in m/s^2. This is `SpaceCenter.Vessel.MaxThrust` divided by
-- the vessel's `SpaceCenter.Vessel.Mass`.
---@field max_acceleration number
-- The total maximum acceleration that can be produced by the vessel's active
-- engines when the vessel is in a vacuum, in m/s^2. This is
-- `SpaceCenter.Vessel.MaxVacuumThrust` divided by the vessel's `SpaceCenter.Vessel.Mass`.
---@field max_vacuum_acceleration number
-- The combined specific impulse of all active engines, in seconds. This is computed using the formula
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Specific_impulse#Multiple_engines: described here.
---@field specific_impulse number
-- The combined vacuum specific impulse of all active engines, in seconds. This is computed using the formula
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Specific_impulse#Multiple_engines: described here.
---@field vacuum_specific_impulse number
-- The combined specific impulse of all active engines at sea level on Kerbin, in seconds.
-- This is computed using the formula
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Specific_impulse#Multiple_engines: described here.
---@field kerbin_sea_level_specific_impulse number
-- The moment of inertia of the vessel around its center of mass in kg.m^2.
-- The inertia values in the returned 3-tuple are around the
-- pitch, roll and yaw directions respectively.
-- This corresponds to the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
---@field moment_of_inertia vec3
-- The inertia tensor of the vessel around its center of mass,
-- in the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- Returns the 3x3 matrix as a list of elements, in row-major order.
---@field inertia_tensor number[]
-- The maximum torque that the vessel generates. Includes contributions from
-- reaction wheels, RCS, gimballed engines and aerodynamic control surfaces.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_torque AxisRange
-- The maximum torque that the currently active and powered reaction wheels can generate.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_reaction_wheel_torque AxisRange
-- The maximum torque that the currently active RCS thrusters can generate.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_rcs_torque AxisRange
-- The maximum force that the currently active RCS thrusters can generate.
-- Returns the forces in N along each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the right, forward and bottom directions of the vessel.
---@field available_rcs_force AxisRange
-- The maximum acceleration that the currently active RCS thrusters can generate.
-- This is `SpaceCenter.Vessel.AvailableRCSForce` divided by the vessel's `SpaceCenter.Vessel.Mass`.
-- Returns the accelerations in m/s^2 along each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the right, forward and bottom directions of the vessel.
---@field available_rcs_acceleration AxisRange
-- The maximum torque that the currently active and gimballed engines can generate.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_engine_torque AxisRange
-- The maximum torque that the aerodynamic control surfaces can generate.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_control_surface_torque AxisRange
-- The maximum torque that parts (excluding reaction wheels, gimballed engines,
-- RCS and control surfaces) can generate.
-- Returns the torques in N.m around each of the coordinate axes of the
-- vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_other_torque AxisRange
-- The maximum angular acceleration that the vessel can generate. Includes contributions
-- from reaction wheels, RCS, gimballed engines and aerodynamic control surfaces.
-- This is `SpaceCenter.Vessel.AvailableTorque` divided by the vessel's `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_angular_acceleration AxisRange
-- The maximum angular acceleration that the currently active and powered reaction wheels
-- can generate. This is `SpaceCenter.Vessel.AvailableReactionWheelTorque` divided by the vessel's
-- `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_reaction_wheel_angular_acceleration AxisRange
-- The maximum angular acceleration that the currently active RCS thrusters can generate.
-- This is `SpaceCenter.Vessel.AvailableRCSTorque` divided by the vessel's `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_rcs_angular_acceleration AxisRange
-- The maximum angular acceleration that the currently active and gimballed engines can
-- generate. This is `SpaceCenter.Vessel.AvailableEngineTorque` divided by the vessel's
-- `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_engine_angular_acceleration AxisRange
-- The maximum angular acceleration that the aerodynamic control surfaces can generate.
-- This is `SpaceCenter.Vessel.AvailableControlSurfaceTorque` divided by the vessel's
-- `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_control_surface_angular_acceleration AxisRange
-- The maximum angular acceleration that parts (excluding reaction wheels, gimballed engines,
-- RCS and control surfaces) can generate. This is `SpaceCenter.Vessel.AvailableOtherTorque` divided
-- by the vessel's `SpaceCenter.Vessel.MomentOfInertia`.
-- Returns the angular accelerations in rad/s^2 around each of the coordinate
-- axes of the vessels reference frame (`SpaceCenter.Vessel.ReferenceFrame`).
-- These axes are equivalent to the pitch, roll and yaw axes of the vessel.
---@field available_other_angular_acceleration AxisRange
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the vessel.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes rotate with the vessel.The x-axis points out to the right of the vessel.The y-axis points in the forward direction of the vessel.The z-axis points out of the bottom off the vessel.
---@field reference_frame ReferenceFrame
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the vessels orbital prograde/normal/radial directions.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes rotate with the orbital prograde/normal/radial directions.The x-axis points in the orbital anti-radial direction.The y-axis points in the orbital prograde direction.The z-axis points in the orbital normal direction.
--
-- Be careful not to confuse this with 'orbit' mode on the navball.
---@field orbital_reference_frame ReferenceFrame
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the surface of the body being orbited.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes rotate with the north and up directions on the surface of the body.The x-axis points in the <a href="https://en.wikipedia.org/wiki/Zenith: zenith
-- direction (upwards, normal to the body being orbited, from the center of the body towards the center of
-- mass of the vessel).The y-axis points northwards towards the
-- <a href="https://en.wikipedia.org/wiki/Horizon: astronomical horizon (north, and tangential to the
-- surface of the body -- the direction in which a compass would point when on the surface).The z-axis points eastwards towards the
-- <a href="https://en.wikipedia.org/wiki/Horizon: astronomical horizon (east, and tangential to the
-- surface of the body -- east on a compass when on the surface).
--
-- Be careful not to confuse this with 'surface' mode on the navball.
---@field surface_reference_frame ReferenceFrame
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the velocity vector of the vessel relative
-- to the surface of the body being orbited.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes rotate with the vessel's velocity vector.The y-axis points in the direction of the vessel's velocity vector,
-- relative to the surface of the body being orbited.The z-axis is in the plane of the
-- <a href="https://en.wikipedia.org/wiki/Horizon: astronomical horizon.The x-axis is orthogonal to the other two axes.
---@field surface_velocity_reference_frame ReferenceFrame
-- The reference frame that the navball measures speed against in 'orbit' mode.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes are those of `SpaceCenter.Vessel.OrbitalReferenceFrame`, which are
-- the directions the navball marks in this mode: the x-axis points in the orbital
-- anti-radial direction, the y-axis in the orbital prograde direction and the z-axis in
-- the orbital normal direction.The frame moves with the body being orbited, but does not rotate
-- with it.
--
-- The velocity of the vessel in this frame is the one the navball shows in 'orbit' mode:
-- `SpaceCenter.Flight.Speed` is the speed it displays, and `SpaceCenter.Flight.Velocity`
-- points along the y-axis, towards its prograde marker.
---@field orbit_speed_reference_frame ReferenceFrame
-- The reference frame that the navball measures speed against in 'surface' mode.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes are the directions the navball marks in this mode, in the
-- same arrangement as `SpaceCenter.Vessel.OrbitalReferenceFrame`: the y-axis points in the
-- direction the vessel is moving relative to the surface, which is where the prograde
-- marker points; the z-axis is normal to the plane of that motion; and the x-axis is
-- anti-radial, pointing towards the body and perpendicular to the other
-- two.The frame moves with the surface of the body being orbited, so it
-- rotates with the body.
--
-- The velocity of the vessel in this frame is the one the navball shows in 'surface' mode:
-- `SpaceCenter.Flight.Speed` is the speed it displays, and `SpaceCenter.Flight.Velocity`
-- points along the y-axis, towards its prograde marker. The velocity gives the frame its
-- orientation, so, as with `SpaceCenter.Vessel.SurfaceVelocityReferenceFrame`, the frame is
-- singular and raises an error when the vessel is stationary relative to the surface.
---@field surface_speed_reference_frame ReferenceFrame
-- The reference frame that the navball measures speed against in 'target' mode.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes are the directions the navball marks in this mode, in the
-- same arrangement as `SpaceCenter.Vessel.OrbitalReferenceFrame`: the y-axis points in the
-- direction the vessel is moving relative to the target, which is where the prograde
-- marker points; the z-axis is normal to the plane of that motion; and the x-axis is
-- anti-radial, pointing towards the body being orbited and perpendicular to the other
-- two.The frame moves with the vessels target.
--
-- The velocity of the vessel in this frame is the one the navball shows in 'target' mode:
-- `SpaceCenter.Flight.Speed` is the speed it displays, and `SpaceCenter.Flight.Velocity`
-- points along the y-axis, towards its prograde marker.
-- The target is the one set for the active vessel, via for example
-- `SpaceCenter.TargetVessel` or `SpaceCenter.TargetBody`.
-- This is undefined when no target is set. The velocity gives the frame its orientation,
-- so it is also singular, and raises an error, when the vessel matches the velocity of
-- its target.
---@field target_speed_reference_frame ReferenceFrame
local Vessel = {}

-- Recover the vessel. The crew return to the astronaut complex, and the funds and
-- science the vessel is worth are awarded.
--
-- Recovering the active vessel ends the flight and returns to the space center, as
-- pressing recover in game does. When a non-active vessel is recovered the current scene
-- is unaffected, and the mission completion dialog is not shown, so a script flying
-- several vessels keeps control of the rest of them.
--
-- Returns immediately, does not wait for the vessel to be recovered.
function Vessel:recover() end

-- Terminate the vessel. The vessel and its parts are removed from the game, and its
-- crew are lost, as when the vessel is terminated from the tracking station. Nothing
-- is recovered: no funds, no science and no crew.
--
-- The crew are reported missing, and return to the astronaut complex once their
-- respawn timer expires, or never if the game is set up so that missing crews do
-- not respawn.
--
-- The active vessel cannot be terminated, because the vessel being flown cannot be
-- taken out of the scene it is being flown in. Switch to another vessel first, or
-- use `SpaceCenter.Vessel.Recover`, which ends the flight and returns to the space center.
--
-- Returns immediately, does not wait for the vessel to be terminated.
function Vessel:terminate() end

-- Returns a `SpaceCenter.Flight` object that can be used to get flight
-- telemetry for the vessel, in the specified reference frame.
--  referenceFrame:
-- Reference frame. Defaults to the vessel's surface reference frame
-- (`SpaceCenter.Vessel.SurfaceReferenceFrame`).
--
---@param referenceFrame ReferenceFrame?
---@return Flight
function Vessel:flight(referenceFrame) end

-- The activation stage with the given number. Pass -1 to get the parts that are
-- never activated (those with no staging icon).
--  stage: Get activation stage at this index.
---@param stage integer
---@return Stage
function Vessel:stage_at(stage) end

-- The decouple stage with the given number. Pass -1 to get the parts that are
-- never decoupled and remain on the vessel after all stages have fired.
--  stage: Get decouple stage at this index.
---@param stage integer
---@return Stage
function Vessel:decouple_stage_at(stage) end

-- Recalculates the vessel's delta-v figures, and waits until they are current.
-- Throws an exception if the vessel is not the active vessel.
function Vessel:recalculate_delta_v() end

-- Gets the total available thrust that can be produced by the vessel's
-- active engines, in Newtons. This is computed by summing
-- `SpaceCenter.Engine.AvailableThrustAt` for every active engine in the vessel.
-- Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Vessel:available_thrust_at(pressure) end

-- The total maximum thrust that can be produced by the vessel's active
-- engines, in Newtons. This is computed by summing
-- `SpaceCenter.Engine.MaxThrustAt` for every active engine.
-- Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Vessel:max_thrust_at(pressure) end

-- The total available acceleration that can be produced by the vessel's
-- active engines, in m/s^2. This is `SpaceCenter.Vessel.AvailableThrustAt`
-- divided by the vessel's `SpaceCenter.Vessel.Mass`. Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Vessel:available_acceleration_at(pressure) end

-- The total maximum acceleration that can be produced by the vessel's active
-- engines, in m/s^2. This is `SpaceCenter.Vessel.MaxThrustAt` divided by
-- the vessel's `SpaceCenter.Vessel.Mass`. Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Vessel:max_acceleration_at(pressure) end

-- The combined specific impulse of all active engines, in seconds. This is computed using the formula
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Specific_impulse#Multiple_engines: described here.
-- Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Vessel:specific_impulse_at(pressure) end

-- The position of the center of mass of the vessel, in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Vessel:position(referenceFrame) end

-- The axis-aligned bounding box of the vessel in the given reference frame.
-- The positions of the minimum and maximum vertices of the box.
--  referenceFrame: The reference frame that the returned
-- position vectors are in.
---@param referenceFrame ReferenceFrame
---@return BoundingBox
function Vessel:bounding_box(referenceFrame) end

-- The velocity of the center of mass of the vessel, in the given reference frame.
-- The velocity as a vector. The vector points in the direction of travel,
-- and its magnitude is the speed of the body in m/s.
--  referenceFrame: The reference frame that the returned
-- velocity vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Vessel:velocity(referenceFrame) end

-- The rotation of the vessel, in the given reference frame.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function Vessel:rotation(referenceFrame) end

-- The direction in which the vessel is pointing, in the given reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Vessel:direction(referenceFrame) end

-- The angular velocity of the vessel, in the given reference frame.
-- The angular velocity as a vector. The magnitude of the vector is the rotational
-- speed of the vessel, in rad/s. The direction of the vector indicates the
-- axis of rotation, using the right-hand rule.
--  referenceFrame: The reference frame the returned
-- angular velocity is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Vessel:angular_velocity(referenceFrame) end

-- Controls the game's camera.
-- Obtained by calling `SpaceCenter.Camera`.
---@class Camera
-- The current mode of the camera.
--
-- Setting the mode to `SpaceCenter.CameraMode.IVA` throws an exception if the
-- active vessel has no crew, or none of its crew can be viewed in an interior.
---@field mode CameraMode
-- The pitch of the camera, in degrees.
-- A value between `SpaceCenter.Camera.MinPitch` and `SpaceCenter.Camera.MaxPitch`
---@field pitch number
-- The heading of the camera, in degrees.
---@field heading number
-- The distance from the camera to the subject, in meters.
-- A value between `SpaceCenter.Camera.MinDistance` and `SpaceCenter.Camera.MaxDistance`.
---@field distance number
-- The Field of View of the camera, in degrees.
-- A value between `SpaceCenter.Camera.MinFoV` and `SpaceCenter.Camera.MaxFoV`.
---@field fov number
-- The minimum pitch of the camera.
---@field min_pitch number
-- The maximum pitch of the camera.
---@field max_pitch number
-- Minimum distance from the camera to the subject, in meters.
---@field min_distance number
-- Maximum distance from the camera to the subject, in meters.
---@field max_distance number
-- Default distance from the camera to the subject, in meters.
---@field default_distance number
-- The maximum field of view the camera in degrees.
---@field max_fov number
-- The minimum field of view the camera in degrees.
---@field min_fov number
-- The default field of view the camera in degrees.
---@field default_fov number
-- In map mode, the celestial body that the camera is focussed on.
-- Returns null if the camera is not focussed on a celestial body.
-- Throws `KRPC.InvalidOperationException` if the camera is not in map mode.
---@field focussed_body CelestialBody?
-- In map mode, the vessel that the camera is focussed on.
-- Returns null if the camera is not focussed on a vessel.
-- Throws `KRPC.InvalidOperationException` if the camera is not in map mode.
---@field focussed_vessel Vessel?
-- In map mode, the maneuver node that the camera is focussed on.
-- Returns null if the camera is not focussed on a maneuver node.
-- Throws `KRPC.InvalidOperationException` if the camera is not in map mode.
---@field focussed_node Node?
-- In IVA mode, the crew member whose view the camera is showing.
-- Returns null if no crew member is in view.
-- Throws `KRPC.InvalidOperationException` if the camera is not in IVA mode.
-- Setting this moves the view to the given crew member, switching the camera to
-- IVA mode if it is not already. The crew member must be in the active vessel,
-- and in a part whose interior the game has placed them in.
---@field focussed_crew_member CrewMember?
local Camera = {}

-- Switch to the next available camera.
-- In flight, this moves to the next flight camera mode. In IVA, it moves the
-- view to the next crew member in the active vessel.
function Camera:next_camera() end

-- Switch to the previous available camera.
-- In flight, this moves to the previous flight camera mode. In IVA, it moves
-- the view to the previous crew member in the active vessel.
function Camera:previous_camera() end

-- Used to manipulate the controls of a vessel. This includes adjusting the
-- throttle, enabling/disabling systems such as SAS and RCS, or altering the
-- direction in which the vessel is pointing.
-- Obtained by calling `SpaceCenter.Vessel.Control`.
--
-- Control inputs (pitch, yaw, roll, translation, wheel throttle, wheel steering
-- and the custom axes) are zeroed when all clients that have set one or more of
-- these inputs are no longer connected. The throttle is an exception: it keeps
-- its value when clients disconnect.
--
-- A kerbal on EVA is a vessel, and is driven by these same controls. The
-- translation inputs move it: `SpaceCenter.Control.Forward` and `SpaceCenter.Control.Right` walk
-- it about, relative to the direction it is facing, and all three translate its
-- jetpack once that is deployed. Walking is not throttled by the size of the
-- input, only started by it. The rotation inputs turn it, at a rate proportional
-- to the input: `SpaceCenter.Control.Yaw` steers it as it walks, and all three turn its
-- jetpack. Turning the jetpack releases the kerbal from the orientation it was
-- holding; it stops and holds its new orientation once the input returns to zero.
-- `SpaceCenter.Control.RCS` deploys and stows the jetpack and `SpaceCenter.Control.Lights`
-- switches the helmet lamp. The remaining controls do nothing for a kerbal.
-- A kerbal is also sent out and brought back in from here: with
-- `SpaceCenter.CrewMember.EVA` and `SpaceCenter.Control.Board`, and
-- `SpaceCenter.Control.GrabLadder` and `SpaceCenter.Control.ReleaseLadder` for the ladders it
-- passes on the way.
---@class Control
-- The control state of the vessel.
---@field state ControlState
-- The source of the vessels control, for example by a kerbal or a probe core.
---@field source ControlSource
-- The state of SAS.
--
-- Equivalent to `SpaceCenter.AutoPilot.SAS`.
-- Throws an exception if set to true while the auto-pilot is engaged, as the
-- auto-pilot holds SAS off for as long as it is flying the vessel.
---@field sas boolean
-- The current `SpaceCenter.Control.SASMode`.
-- These modes are equivalent to the mode buttons to
-- the left of the navball that appear when SAS is enabled.
--
-- Equivalent to `SpaceCenter.AutoPilot.SASMode`.
-- Throws an exception if set to a mode not in `SpaceCenter.Control.AvailableSASModes`.
---@field sas_mode SASMode
-- The SAS modes that `SpaceCenter.Control.SASMode` can be set to.
--
-- Equivalent to `SpaceCenter.AutoPilot.AvailableSASModes`. The modes depend on the SAS
-- level of the vessel's pilot or probe core, the navball speed mode, and whether
-- there is a target and a maneuver node.
---@field available_sas_modes SASMode[]
-- The current `SpaceCenter.Control.SpeedMode` of the navball.
-- This is the mode displayed next to the speed at the top of the navball.
---@field speed_mode SpeedMode
-- The state of RCS.
--
-- For a kerbal on EVA this is whether its jetpack is deployed. Deploying it
-- requires the kerbal to have one and to be the active vessel; otherwise
-- setting this does nothing.
---@field rcs boolean
-- Returns whether all reactive wheels on the vessel are active,
-- and sets the active state of all reaction wheels.
-- See `SpaceCenter.ReactionWheel.Active`.
---@field reaction_wheels boolean
-- Returns whether all gimballed engines on the vessel have gimbal enabled,
-- and sets the gimbal enabled state of all gimballed engines.
-- See `SpaceCenter.Engine.GimbalLocked`.
---@field engine_gimbals boolean
-- Returns whether all engines with a thrust reverser on the vessel have
-- their thrust reverser engaged, and sets the thrust reverser state of all
-- such engines.
-- See `SpaceCenter.Engine.ThrustReversed`.
---@field thrust_reversers boolean
-- Returns whether all control surfaces on the vessel have pitch, yaw and roll enabled,
-- and sets the pitch, yaw and roll enabled state of all control surfaces.
-- See `SpaceCenter.ControlSurface.PitchEnabled`,
-- `SpaceCenter.ControlSurface.YawEnabled` and
-- `SpaceCenter.ControlSurface.RollEnabled`.
---@field aero_surfaces boolean
-- The state of the landing gear/legs.
---@field gear boolean
-- Returns whether all landing legs on the vessel are deployed,
-- and sets the deployment state of all landing legs.
-- Does not include wheels (for example landing gear).
-- See `SpaceCenter.Leg.Deployed`.
---@field legs boolean
-- Returns whether all wheels on the vessel are deployed,
-- and sets the deployment state of all wheels.
-- Does not include landing legs.
-- See `SpaceCenter.Wheel.Deployed`.
---@field wheels boolean
-- The state of the lights.
--
-- For a kerbal on EVA this is its helmet lamp. Switching it requires the
-- kerbal to be the active vessel; otherwise setting this does nothing.
---@field lights boolean
-- The state of the wheel brakes.
---@field brakes boolean
-- Returns whether all antennas on the vessel are deployed,
-- and sets the deployment state of all antennas.
-- See `SpaceCenter.Antenna.Deployed`.
---@field antennas boolean
-- Returns whether any of the cargo bays on the vessel are open,
-- and sets the open state of all cargo bays.
-- See `SpaceCenter.CargoBay.Open`.
---@field cargo_bays boolean
-- Returns whether all of the air intakes on the vessel are open,
-- and sets the open state of all air intakes.
-- See `SpaceCenter.Intake.Open`.
---@field intakes boolean
-- Returns whether all parachutes on the vessel are deployed,
-- and sets the deployment state of all parachutes.
-- Cannot be set to false.
-- See `SpaceCenter.Parachute.Deployed`.
---@field parachutes boolean
-- Returns whether all radiators on the vessel are deployed,
-- and sets the deployment state of all radiators.
-- See `SpaceCenter.Radiator.Deployed`.
---@field radiators boolean
-- Returns whether all of the resource harvesters on the vessel are deployed,
-- and sets the deployment state of all resource harvesters.
-- See `SpaceCenter.ResourceHarvester.Deployed`.
---@field resource_harvesters boolean
-- Returns whether any of the resource harvesters on the vessel are active,
-- and sets the active state of all resource harvesters.
-- See `SpaceCenter.ResourceHarvester.Active`.
---@field resource_harvesters_active boolean
-- Returns whether all solar panels on the vessel are deployed,
-- and sets the deployment state of all solar panels.
-- See `SpaceCenter.SolarPanel.Deployed`.
---@field solar_panels boolean
-- The state of the abort action group.
---@field abort boolean
-- The state of the throttle. A value between 0 and 1.
-- Unlike the other control inputs, the throttle is not zeroed when the
-- clients that set it disconnect.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field throttle number
-- Sets the behavior of the pitch, yaw, roll and translation control inputs.
-- When set to additive, these inputs are added to the vessels current inputs.
-- This mode is the default.
-- When set to override, these inputs (if non-zero) override the vessels inputs.
-- This mode prevents keyboard control, or SAS, from interfering with the controls when
-- they are set.
---@field input_mode ControlInputMode
-- The state of the pitch control.
-- A value between -1 and 1.
-- Equivalent to the w and s keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field pitch number
-- The state of the yaw control.
-- A value between -1 and 1.
-- Equivalent to the a and d keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field yaw number
-- The state of the roll control.
-- A value between -1 and 1.
-- Equivalent to the q and e keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field roll number
-- The state of the pitch trim.
-- A value between -1 and 1.
-- Equivalent to the Alt+W and Alt+S keys.
-- This is a persistent trim that remains latched until changed or reset,
-- and can only be accessed for the active vessel.
-- Unlike the pitch, yaw and roll control inputs, the trim is not cleared
-- when clients disconnect.
---@field pitch_trim number
-- The state of the yaw trim.
-- A value between -1 and 1.
-- Equivalent to the Alt+A and Alt+D keys.
-- This is a persistent trim that remains latched until changed or reset,
-- and can only be accessed for the active vessel.
-- Unlike the pitch, yaw and roll control inputs, the trim is not cleared
-- when clients disconnect.
---@field yaw_trim number
-- The state of the roll trim.
-- A value between -1 and 1.
-- Equivalent to the Alt+Q and Alt+E keys.
-- This is a persistent trim that remains latched until changed or reset,
-- and can only be accessed for the active vessel.
-- Unlike the pitch, yaw and roll control inputs, the trim is not cleared
-- when clients disconnect.
---@field roll_trim number
-- Whether precision control mode is enabled.
-- Equivalent to the Caps Lock key.
-- This is a game setting rather than a vessel setting,
-- and can only be accessed for the active vessel.
-- Unlike the pitch, yaw and roll control inputs, precision mode is not cleared
-- when clients disconnect.
--
-- Precision mode weakens the RCS thrust that the control inputs produce. A block
-- driven by `SpaceCenter.RCS.InputOverride` is exempt.
---@field precision_mode boolean
-- The state of the forward translational control.
-- A value between -1 and 1.
-- Equivalent to the h and n keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field forward number
-- The state of the up translational control.
-- A value between -1 and 1.
-- Equivalent to the i and k keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field up number
-- The state of the right translational control.
-- A value between -1 and 1.
-- Equivalent to the j and l keys.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field right number
-- The state of the wheel throttle.
-- A value between -1 and 1.
-- A value of 1 rotates the wheels forwards, a value of -1 rotates
-- the wheels backwards.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field wheel_throttle number
-- The state of the wheel steering.
-- A value between -1 and 1.
-- A value of 1 steers to the left, and a value of -1 steers to the right.
--
-- The getter returns the input currently applied to the vessel, which
-- combines the input set by kRPC with any keyboard, SAS and trim input.
-- It refreshes one physics tick after a set, so a read immediately after
-- a set returns the previously applied value rather than the value just set.
---@field wheel_steering number
-- The state of CustomAxis01.
-- A value between -1 and 1.
---@field custom_axis01 number
-- The state of CustomAxis02.
-- A value between -1 and 1.
---@field custom_axis02 number
-- The state of CustomAxis03.
-- A value between -1 and 1.
---@field custom_axis03 number
-- The state of CustomAxis04.
-- A value between -1 and 1.
---@field custom_axis04 number
-- The current stage of the vessel. Corresponds to the stage number in
-- the in-game UI.
---@field current_stage integer
-- Whether staging is locked on the vessel.
--
-- This is equivalent to locking the staging using Alt+L
---@field stage_lock boolean
-- Returns a list of all existing maneuver nodes, ordered by time from first to last.
---@field nodes Node[]
-- The ladder the kerbal is holding on to, or null if it is not holding one
-- or the vessel is not a kerbal on EVA.
---@field ladder Part?
-- The part whose hatch the kerbal is standing at, and so the one
-- `SpaceCenter.Control.Board` would put it in. null if it is not at a hatch or the
-- vessel is not a kerbal on EVA.
---@field airlock Part?
local Control = {}

-- Activates the next stage. Equivalent to pressing the space bar in-game.
-- A list of vessel objects that are jettisoned from the active vessel.
--
-- When called, the active vessel may change. It is therefore possible that,
-- after calling this function, the object(s) returned by previous call(s) to
-- `SpaceCenter.ActiveVessel` no longer refer to the active vessel.
-- Throws an exception if staging is locked.
---@return Vessel[]
function Control:activate_next_stage() end

-- Returns true if the given action group is enabled.
--  group:
-- A number between 0 and 9 inclusive,
-- or between 0 and 250 inclusive when Extended Action Groups is installed.
--
---@param group integer
---@return boolean
function Control:get_action_group(group) end

-- Sets the state of the given action group.
--  group:
-- A number between 0 and 9 inclusive,
-- or between 0 and 250 inclusive when Extended Action Groups is installed.
--
--  state:
---@param group integer
---@param state boolean
function Control:set_action_group(group, state) end

-- Toggles the state of the given action group.
--  group:
-- A number between 0 and 9 inclusive,
-- or between 0 and 250 inclusive when Extended Action Groups is installed.
--
---@param group integer
function Control:toggle_action_group(group) end

-- Returns a list of all the part actions that are assigned to the given action group.
-- Each entry identifies the part, the part module, and the action's name and identifier.
-- Returns an empty list if no actions are assigned to the group.
--  group:
-- A number between 0 and 9 inclusive,
-- or between 0 and 250 inclusive when Extended Action Groups is installed.
--
--
-- For stock action groups, the assignments are read from each part action directly.
-- When Extended Action Groups is installed, the assignments are queried from
-- the mod instead, so that actions assigned to its additional groups are included.
---@param group integer
---@return ActionGroupAction[]
function Control:get_action_group_actions(group) end

-- Creates a maneuver node at the given universal time, and returns a
-- `SpaceCenter.Node` object that can be used to modify it.
-- Optionally sets the magnitude of the delta-v for the maneuver node
-- in the prograde, normal and radial directions.
--  ut: Universal time of the maneuver node.
--  prograde: Delta-v in the prograde direction.
--  normal: Delta-v in the normal direction.
--  radial: Delta-v in the radial direction.
---@param ut number
---@param prograde number
---@param normal number
---@param radial number
---@return Node
function Control:add_node(ut, prograde, normal, radial) end

-- Remove all maneuver nodes.
function Control:remove_nodes() end

-- Take hold of the ladder the kerbal is standing at, as pressing the grab key
-- in-game does. A kerbal can only take hold of a ladder it is already alongside;
-- it does not walk to one. `SpaceCenter.Control.Ladder` reports the one it ends up
-- holding. Does nothing if the kerbal is already holding a ladder.
--
-- Throws an exception if the vessel is not a kerbal on EVA, if there is no ladder
-- within reach, or if the kerbal is doing something it cannot grab a ladder from.
function Control:grab_ladder() end

-- Let go of the ladder the kerbal is holding, as pressing the jump key in-game
-- does. Does nothing if it is not holding one.
--
-- Throws an exception if the vessel is not a kerbal on EVA.
function Control:release_ladder() end

-- Climb into the part whose hatch the kerbal is standing at, ending the EVA. The
-- kerbal takes a seat in that part and its own vessel ceases to exist. If the
-- kerbal was the active vessel, the game switches to the vessel it boarded.
--
-- A kerbal can only board through a hatch it is already at, which
-- `SpaceCenter.Control.Airlock` reports; it does not walk to one. Throws an exception if
-- the vessel is not a kerbal on EVA, if the kerbal is not at a hatch, if boarding
-- is disabled for the game, if the part has no free seat, or if the kerbal is
-- carrying science data that the part cannot store, as the game asks what to do
-- with it in that case.
function Control:board() end

-- A cargo bay. Obtained by calling `SpaceCenter.Part.CargoBay`.
---@class CargoBay
-- The part object for this cargo bay.
---@field part Part
-- The state of the cargo bay.
--
-- This describes where the bay's doors are, which is not the same as whether the parts
-- inside are sheltered: a bay whose open end has nothing attached to it never shelters
-- anything, however tightly shut it is. Use `SpaceCenter.Part.Shielded` for that.
--
-- A cargo bay is never `SpaceCenter.DeployableState.Broken`, as the game
-- does not track damage for them.
---@field state DeployableState
-- Whether the cargo bay is open.
---@field open boolean
local CargoBay = {}

-- Alarm manager.
-- Obtained by calling `SpaceCenter.AlarmManager`.
---@class AlarmManager
-- A list of all alarms.
---@field alarms Alarm[]
local AlarmManager = {}

-- A list of all alarms of the given type.
--  type: The type of alarm to return.
---@param type AlarmType
---@return Alarm[]
function AlarmManager:alarms_with_type(type) end

-- Returns the first alarm with the given title, or null if no such
-- alarm exists. Alarm titles are not guaranteed to be unique; if more than
-- one alarm shares the given title, the first one found is returned.
--  name: The title of the alarm to return.
---@param name string
---@return Alarm?
function AlarmManager:alarm_with_name(name) end

-- Create an alarm.
--  time: Number of seconds from now that the alarm should trigger.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param time number
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_alarm(time, title, description) end

-- Create an alarm linked to a vessel.
--  time: Number of seconds from now that the alarm should trigger.
--  vessel: Vessel to link the alarm to.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param time number
---@param vessel Vessel
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_vessel_alarm(time, vessel, title, description) end

-- Create an alarm for the given vessel's next apoapsis.
--  vessel: The vessel.
--  offset: Time in seconds to offset the alarm by.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param vessel Vessel
---@param offset number
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_apoapsis_alarm(vessel, offset, title, description) end

-- Create an alarm for the given vessel's next periapsis.
--  vessel: The vessel.
--  offset: Time in seconds to offset the alarm by.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param vessel Vessel
---@param offset number
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_periapsis_alarm(vessel, offset, title, description) end

-- Create an alarm for the given vessel and maneuver node.
--  vessel: The vessel.
--  node: The maneuver node.
--  offset: Time in seconds to offset the alarm by.
--  addBurnTime: Whether the node's burn time should be included in the alarm.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param vessel Vessel
---@param node Node
---@param offset number
---@param addBurnTime boolean
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_maneuver_node_alarm(vessel, node, offset, addBurnTime, title, description) end

-- Create an alarm for the given vessel's next sphere of influence change.
--  vessel: The vessel.
--  offset: Time in seconds to offset the alarm by.
--  title: Title for the alarm.
--  description: Description for the alarm.
---@param vessel Vessel
---@param offset number
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_soi_alarm(vessel, offset, title, description) end

-- Create an alarm for the next planetary transfer window from the vessel's
-- current parent body to the target body.
--  vessel: The vessel.
--  target: The target body.
--  title: Title for the alarm.
--  description: Description for the alarm.
--
-- This relies on KSP's stock transfer-window alarm logic. If KSP cannot
-- compute a transfer from the vessel's current parent body to the target,
-- the resulting alarm may not fire at a useful time; in that case the
-- properties on the returned alarm can still be used to inspect or adjust it.
---@param vessel Vessel
---@param target CelestialBody
---@param title string
---@param description string
---@return Alarm
function AlarmManager.add_transfer_window_alarm(vessel, target, title, description) end

-- The vessel that is being constructed in the editor.
-- Obtained by calling `SpaceCenter.Editor.Vessel`.
---@class EditorVessel
-- The name of the vessel.
---@field name string
-- The description of the vessel.
---@field description string
-- The editor the vessel is in.
--
-- This is the editor the vessel is currently loaded into, not the one it was
-- designed in. A vessel moved from the vehicle assembly building to the space
-- plane hangar reports the space plane hangar.
---@field facility EditorFacility
-- The total mass of the vessel, including resources and crew, in kg.
---@field mass number
-- The total mass of the vessel, excluding resources, in kg.
---@field dry_mass number
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the vessel.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes rotate with the vessel.The x-axis points out to the right of the vessel.The y-axis points in the forward direction of the vessel.The z-axis points out of the bottom off the vessel.
--
-- The axes are those of the root part. This is the frame
-- `SpaceCenter.Vessel.ReferenceFrame` gives at launch, with the root part as the
-- control point.
---@field reference_frame ReferenceFrame
-- The reference frame that is fixed relative to the vessel,
-- and orientated with the vertical of the editor.
-- <list type="bullet: The origin is at the center of mass of the vessel.The axes are fixed in the editor.The x-axis points upwards.The y-axis and z-axis are horizontal.
--
-- This is the vessel as it stands in the editor, and as it stands at launch. The
-- editor has no north or east, so the horizontal axes are fixed in the editor.
---@field surface_reference_frame ReferenceFrame
-- The moment of inertia of the vessel around its center of mass in kg.m^2.
-- The inertia values in the returned 3-tuple are around the
-- pitch, roll and yaw directions respectively.
-- This corresponds to the vessels reference frame (`SpaceCenter.EditorVessel.ReferenceFrame`).
---@field moment_of_inertia vec3
-- The inertia tensor of the vessel around its center of mass,
-- in the vessels reference frame (`SpaceCenter.EditorVessel.ReferenceFrame`).
-- Returns the 3x3 matrix as a list of elements, in row-major order.
---@field inertia_tensor number[]
-- The total cost of the vessel, including resources, in funds.
---@field cost number
-- The total number of crew that the vessel can hold.
---@field crew_capacity integer
-- A `SpaceCenter.Parts` object, that can be used to interact with the parts
-- that make up the vessel.
---@field parts Parts
-- A `SpaceCenter.EditorVessel.Resources` object for the resources the vessel can hold.
---@field resources Resources
-- Whether the stock delta-v figures for the vessel have been calculated.
--
-- The game recalculates them in the background whenever the vessel changes, and
-- whenever `SpaceCenter.Editor.DeltaVBody` or `SpaceCenter.Editor.DeltaVAltitude`
-- is set, and they are out of date until it has finished. Reading
-- `SpaceCenter.EditorVessel.DeltaV`, or any delta-v member of a `SpaceCenter.Stage`, before
-- then raises an error rather than returning a stale figure. Poll this after
-- changing anything the figures depend on.
---@field delta_v_ready boolean
-- Activation (burn) stages for the vessel, in ascending stage order. This does
-- not include the -1 stage (parts with no staging icon), as it carries no
-- delta-v; use `SpaceCenter.EditorVessel.StageAt` with -1 to get those parts.
---@field stages Stage[]
-- Decouple stages for the vessel, in ascending stage order. The -1 stage,
-- containing the parts that are never decoupled and remain on the vessel, is
-- included first when any such parts exist.
---@field decouple_stages Stage[]
-- Total delta-v for the vessel in the situation the game's delta-v readout
-- assumes, in m/s. See `SpaceCenter.Editor.DeltaVBody`.
---@field delta_v number
-- Total vacuum delta-v for the vessel, in m/s.
---@field vacuum_delta_v number
-- Total sea-level delta-v for the vessel, in m/s.
---@field sea_level_delta_v number
-- Total burn time for the vessel, in seconds.
---@field burn_time number
local EditorVessel = {}

-- Returns a `SpaceCenter.SimulatedFlight` object that can be used to simulate the
-- vessel in flight, in the specified reference frame.
--  referenceFrame:
-- Reference frame. Defaults to the simulated surface reference frame
-- (`SpaceCenter.SimulatedFlight.SurfaceReferenceFrame`), and follows it when it is set.
--
--
-- Each call returns a new object, which is kept until the game leaves the editor.
---@param referenceFrame ReferenceFrame?
---@return SimulatedFlight
function EditorVessel:flight(referenceFrame) end

-- The position of the center of mass of the vessel, in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function EditorVessel:position(referenceFrame) end

-- The axis-aligned bounding box of the vessel in the given reference frame.
-- The positions of the minimum and maximum vertices of the box.
--  referenceFrame: The reference frame that the returned
-- position vectors are in.
---@param referenceFrame ReferenceFrame
---@return BoundingBox
function EditorVessel:bounding_box(referenceFrame) end

-- The rotation of the vessel, in the given reference frame.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function EditorVessel:rotation(referenceFrame) end

-- The direction in which the vessel is pointing, in the given reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function EditorVessel:direction(referenceFrame) end

-- The activation stage with the given number. Pass -1 to get the parts that are
-- never activated (those with no staging icon).
--  stage: Get activation stage at this index.
---@param stage integer
---@return Stage
function EditorVessel:stage_at(stage) end

-- The decouple stage with the given number. Pass -1 to get the parts that are
-- never decoupled and remain on the vessel after all stages have fired.
--  stage: Get decouple stage at this index.
---@param stage integer
---@return Stage
function EditorVessel:decouple_stage_at(stage) end

-- A field of a part module. Obtained by calling `SpaceCenter.Module.FieldList`.
--
-- Setting a field runs the callbacks that the right-click menu of the part runs.
---@class PartField
-- The part module that contains this field.
---@field module Module
-- The identifier of the field. This is stable and does not change between game versions,
-- unlike `SpaceCenter.PartField.GuiName`.
---@field name string
-- The name of the field, as displayed in the right-click menu of the part. This may be
-- empty for fields that are not visible in the menu.
---@field gui_name string
-- Whether the field is visible in the right-click menu of the part, in the current scene
-- (flight or editor).
---@field visible boolean
-- The type of the field.
---@field type FieldType
-- The value of the field, as a string. This works for fields of any type, and returns the
-- same string that is shown in the right-click menu of the part.
--
-- Setting the value using this property is only permitted for string fields. Use the typed
-- properties (`SpaceCenter.PartField.BoolValue`, `SpaceCenter.PartField.IntValue`, `SpaceCenter.PartField.FloatValue`,
-- `SpaceCenter.PartField.DoubleValue`) to set fields of other types.
---@field value string
-- The value of a boolean field.
--
-- The getter throws an exception if the field is not a boolean field
-- (see `SpaceCenter.PartField.Type`).
---@field bool_value boolean
-- The value of an integer field.
--
-- The getter throws an exception if the field is not an integer field
-- (see `SpaceCenter.PartField.Type`).
---@field int_value integer
-- The value of a single precision floating point field.
--
-- The getter throws an exception if the field is not a single precision floating point
-- field (see `SpaceCenter.PartField.Type`).
---@field float_value number
-- The value of a double precision floating point field.
--
-- The getter throws an exception if the field is not a double precision floating point
-- field (see `SpaceCenter.PartField.Type`).
---@field double_value number
local PartField = {}

-- Set the value of the field to its original value.
--
-- The original value is the value the field had when the part was loaded.
-- Works for any field, including those not visible in the right-click menu.
function PartField:reset() end

-- Used to get flight telemetry for a vessel, by calling `SpaceCenter.Vessel.Flight`.
-- All of the information returned by this class is given in the reference frame
-- passed to that method.
-- Obtained by calling `SpaceCenter.Vessel.Flight`.
--
-- To get orbital information, such as the apoapsis or inclination, see `SpaceCenter.Orbit`.
---@class Flight
-- The current G force acting on the vessel in g.
---@field g_force number
-- The altitude above sea level, in meters.
-- Measured from the center of mass of the vessel.
---@field mean_altitude number
-- The altitude above the surface of the body or sea level, whichever is closer, in meters.
-- Measured from the center of mass of the vessel.
---@field surface_altitude number
-- The altitude above the surface of the body, in meters. When over water, this is the altitude above the sea floor.
-- Measured from the center of mass of the vessel.
---@field bedrock_altitude number
-- The elevation of the terrain under the vessel, in meters. This is the height of the terrain above sea level,
-- and is negative when the vessel is over the sea.
---@field elevation number
-- The <a href="https://en.wikipedia.org/wiki/Latitude: latitude of the vessel for the body being orbited, in degrees.
---@field latitude number
-- The <a href="https://en.wikipedia.org/wiki/Longitude: longitude of the vessel for the body being orbited, in degrees.
---@field longitude number
-- The normal to the surface under the vessel, in the reference frame
-- `SpaceCenter.ReferenceFrame`. This describes the slope of the terrain,
-- and points straight up when the vessel is over water.
-- The normal as a unit vector.
---@field surface_normal vec3
-- The velocity of the vessel, in the reference frame `SpaceCenter.ReferenceFrame`.
-- The velocity as a vector. The vector points in the direction of travel,
-- and its magnitude is the speed of the vessel in m/s.
---@field velocity vec3
-- The speed of the vessel in m/s,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
---@field speed number
-- The horizontal speed of the vessel in m/s,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
---@field horizontal_speed number
-- The vertical speed of the vessel in m/s,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
---@field vertical_speed number
-- The acceleration of the vessel, in the reference frame `SpaceCenter.ReferenceFrame`.
-- This is the total acceleration, including the acceleration due to gravity, and is the
-- time derivative of `SpaceCenter.Flight.Velocity`.
-- The acceleration as a vector. The vector points in the direction of the
-- acceleration, and its magnitude is the acceleration of the vessel in
-- m/s^2.
---@field acceleration vec3
-- The position of the center of mass of the vessel,
-- in the reference frame `SpaceCenter.ReferenceFrame`
-- The position as a vector.
---@field center_of_mass vec3
-- The rotation of the vessel, in the reference frame `SpaceCenter.ReferenceFrame`
-- The rotation as a quaternion of the form (x, y, z, w).
---@field rotation quaternion
-- The direction that the vessel is pointing in,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field direction vec3
-- The pitch of the vessel relative to the horizon, in degrees.
-- A value between -90° and +90°.
--
-- An absolute Euler angle, ill-conditioned when the vessel points near vertical (a pitch
-- near -90° or +90°), where heading and roll become ambiguous. For an always-defined
-- attitude use
-- `SpaceCenter.Flight.Rotation` or `SpaceCenter.Flight.Direction`.
---@field pitch number
-- The heading of the vessel (its angle relative to north), in degrees.
-- A value between 0° and 360°.
--
-- An absolute Euler angle, undefined when the vessel points near vertical (a pitch near
-- -90° or +90°). For an always-defined attitude use `SpaceCenter.Flight.Rotation` or
-- `SpaceCenter.Flight.Direction`.
---@field heading number
-- The roll of the vessel relative to the horizon, in degrees.
-- A value between -180° and +180°.
--
-- An absolute Euler angle, ill-conditioned when the vessel points near vertical (a pitch
-- near -90° or +90°), where the vertical-plane reference vanishes. For an always-defined
-- attitude use
-- `SpaceCenter.Flight.Rotation`; for a well-defined roll use the auto-pilot's
-- TargetRoll / RollError against a chosen up reference.
---@field roll number
-- The prograde direction of the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field prograde vec3
-- The retrograde direction of the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field retrograde vec3
-- The direction of the vessels surface velocity,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- This is the prograde direction as shown on the navball when in surface mode.
--
-- Singular when surface speed is approximately zero.
-- The direction as a unit vector.
---@field surface_prograde vec3
-- The direction opposite to the vessels surface velocity,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- This is the retrograde direction as shown on the navball when in surface mode.
--
-- Singular when surface speed is approximately zero.
-- The direction as a unit vector.
---@field surface_retrograde vec3
-- The direction normal to the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field normal vec3
-- The direction opposite to the normal of the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field anti_normal vec3
-- The radial direction of the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field radial vec3
-- The direction opposite to the radial direction of the vessels orbit,
-- in the reference frame `SpaceCenter.ReferenceFrame`.
-- The direction as a unit vector.
---@field anti_radial vec3
-- The current density of the atmosphere around the vessel, in kg/m^3.
---@field atmosphere_density number
-- The dynamic pressure acting on the vessel, in Pascals. This is a measure of the
-- strength of the aerodynamic forces. It is equal to \frac{1}{2} \rho v^2,
-- where \rho is the air density and v the velocity.
-- It is commonly denoted Q.
---@field dynamic_pressure number
-- The static atmospheric pressure at mean sea level, in Pascals.
---@field static_pressure_at_msl number
-- The static pressure acting on the vessel, in Pascals.
--
-- Below the waterline this includes the pressure of the water above the vessel's
-- center of mass.
---@field static_pressure number
-- The volume of water the vessel displaces when fully submerged, in
-- m^3.
---@field displacement number
-- The volume of water the vessel is displacing, in m^3.
---@field displaced_volume number
-- The fraction of the vessel below the waterline, between 0 and 1. This is
-- `SpaceCenter.Flight.DisplacedVolume` over `SpaceCenter.Flight.Displacement`.
---@field submerged_portion number
-- The point the total buoyant force on the vessel acts through, in reference frame
-- `SpaceCenter.ReferenceFrame`. Returns null if no part of the vessel is in
-- the water.
-- The position as a vector.
--
-- A hull at rest carries this on the same vertical line as
-- `SpaceCenter.Flight.CenterOfMass`. A horizontal offset between the two turns the weight
-- and the buoyancy into a couple that rolls or pitches the vessel.
---@field center_of_buoyancy vec3?
-- The total buoyant force acting on the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--
-- A vessel floating at rest carries a buoyant force equal to its weight.
---@field buoyant_force vec3
-- The acceleration of the vessel due to the buoyant force acting on it
-- (`SpaceCenter.Flight.BuoyantForce` divided by the vessel's mass),
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the vessel is accelerated,
-- with its magnitude equal to the acceleration in m/s^2.
---@field buoyant_acceleration vec3
-- The torque the buoyant force exerts on the vessel about its center of mass,
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing along the axis of the torque, with its magnitude
-- equal to the strength of the torque in N.m.
---@field buoyant_torque vec3
-- The point the buoyant force acts through with the vessel fully submerged, in
-- reference frame `SpaceCenter.ReferenceFrame`. Returns null if no part of
-- the vessel displaces any water.
-- The position as a vector.
--
-- The point is fixed relative to the hull. `SpaceCenter.Flight.CenterOfBuoyancy` moves as
-- the vessel rides the waves.
---@field fully_submerged_center_of_buoyancy vec3?
-- The depth of the center of mass of the vessel below the waterline, in meters.
-- Negative above the waterline.
---@field depth number
-- The dynamic pressure of the water acting on the vessel, in Pascals.
-- Returns zero if no part of the vessel is below the waterline.
---@field submerged_dynamic_pressure number
-- The total aerodynamic forces acting on the vessel,
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--
-- This is the force the aerodynamics model actually applied to the vessel on the
-- last physics frame, summed over its parts, so it points where the air pushes the
-- vessel whatever the vessel's orientation. It equals `SpaceCenter.Flight.Lift` plus
-- `SpaceCenter.Flight.SideForce` plus `SpaceCenter.Flight.Drag`.
---@field aerodynamic_force vec3
-- The net aerodynamic torque currently acting on the vessel about its center of
-- mass, in reference frame `SpaceCenter.ReferenceFrame`. The magnitude is in
-- N.m.
-- A vector pointing along the axis of the torque, with its magnitude
-- equal to the strength of the torque in N.m.
--
-- This is the live counterpart to `SpaceCenter.Flight.AerodynamicForce`: it is the torque
-- the aerodynamics model applied on the current physics frame, taken about the
-- center of mass, rather than one re-simulated for hypothetical conditions the way
-- `SpaceCenter.Flight.SimulateAerodynamicTorqueAt` does. It is intended for validating the
-- simulator against the live game state.
---@field aerodynamic_torque vec3
-- The <a href="https://en.wikipedia.org/wiki/Aerodynamic_force: aerodynamic lift
-- currently acting on the vessel.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--
-- The part of `SpaceCenter.Flight.AerodynamicForce` that acts across the air stream and
-- towards the top of the vessel: perpendicular to the air stream, in the plane the
-- vessel's nose and its top sit in. A vessel flying with sideslip is also pushed out
-- of that plane, and that part of the force is `SpaceCenter.Flight.SideForce`. Zero for a
-- vessel flying exactly sideways, which has no such plane to speak of.
---@field lift vec3
-- The aerodynamic side force currently acting on the vessel.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--
-- The part of `SpaceCenter.Flight.AerodynamicForce` that acts across the air stream and out
-- of the vessel's side, which is what the air does to a vessel flying with sideslip.
-- It is perpendicular to both `SpaceCenter.Flight.Lift` and `SpaceCenter.Flight.Drag`, and the
-- three of them sum to `SpaceCenter.Flight.AerodynamicForce`.
---@field side_force vec3
-- The <a href="https://en.wikipedia.org/wiki/Aerodynamic_force: aerodynamic drag currently acting on the vessel.
-- A vector pointing in the direction of the force, with its magnitude
-- equal to the strength of the force in Newtons.
--
-- The part of `SpaceCenter.Flight.AerodynamicForce` along the air stream, opposing the
-- vessel's motion through the air.
---@field drag vec3
-- The acceleration of the vessel due to the total aerodynamic forces acting on it
-- (`SpaceCenter.Flight.AerodynamicForce` divided by the vessel's mass),
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the vessel is accelerated,
-- with its magnitude equal to the acceleration in m/s^2.
---@field aerodynamic_acceleration vec3
-- The acceleration of the vessel due to `SpaceCenter.Flight.Lift`
-- (the aerodynamic lift divided by the vessel's mass),
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the vessel is accelerated,
-- with its magnitude equal to the acceleration in m/s^2.
---@field lift_acceleration vec3
-- The acceleration of the vessel due to `SpaceCenter.Flight.Drag`
-- (the aerodynamic drag divided by the vessel's mass),
-- in reference frame `SpaceCenter.ReferenceFrame`.
-- A vector pointing in the direction that the vessel is accelerated,
-- with its magnitude equal to the acceleration in m/s^2.
---@field drag_acceleration vec3
-- The speed of sound, in the atmosphere around the vessel, in m/s.
---@field speed_of_sound number
-- The speed of the vessel, in multiples of the speed of sound.
---@field mach number
-- The vessels Reynolds number.
--
-- Requires Ferram Aerospace Research.
---@field reynolds_number number
-- The <a href="https://en.wikipedia.org/wiki/True_airspeed: true air speed
-- of the vessel, in m/s.
---@field true_air_speed number
-- The <a href="https://en.wikipedia.org/wiki/Equivalent_airspeed: equivalent air speed
-- of the vessel, in m/s.
---@field equivalent_air_speed number
-- An estimate of the current terminal velocity of the vessel, in m/s.
-- This is the speed at which the drag forces cancel out the force of gravity.
---@field terminal_velocity number
-- The pitch angle between the orientation of the vessel and its velocity vector,
-- in degrees.
---@field angle_of_attack number
-- The yaw angle between the orientation of the vessel and its velocity vector, in degrees.
---@field sideslip_angle number
-- The <a href="https://en.wikipedia.org/wiki/Total_air_temperature: total air temperature
-- of the atmosphere around the vessel, in Kelvin.
-- This includes the `SpaceCenter.Flight.StaticAirTemperature` and the vessel's kinetic energy.
---@field total_air_temperature number
-- The <a href="https://en.wikipedia.org/wiki/Total_air_temperature: static (ambient)
-- temperature of the atmosphere around the vessel, in Kelvin.
---@field static_air_temperature number
-- The current amount of stall, between 0 and 1. A value greater than 0.005 indicates
-- a minor stall and a value greater than 0.5 indicates a large-scale stall.
--
-- Requires Ferram Aerospace Research.
---@field stall_fraction number
-- The coefficient of drag. This is the amount of drag produced by the vessel.
-- It depends on air speed, air density and wing area.
--
-- Requires Ferram Aerospace Research.
---@field drag_coefficient number
-- The coefficient of lift. This is the amount of lift produced by the vessel, and
-- depends on air speed, air density and wing area.
--
-- Requires Ferram Aerospace Research.
---@field lift_coefficient number
-- The <a href="https://en.wikipedia.org/wiki/Ballistic_coefficient: ballistic coefficient.
--
-- Requires Ferram Aerospace Research.
---@field ballistic_coefficient number
-- The thrust specific fuel consumption for the jet engines on the vessel. This is a
-- measure of the efficiency of the engines, with a lower value indicating a more
-- efficient vessel. This value is the number of Newtons of fuel that are burned,
-- per hour, to produce one newton of thrust.
--
-- Requires Ferram Aerospace Research.
---@field thrust_specific_fuel_consumption number
local Flight = {}

-- The buoyant force on the vessel when fully submerged in a fluid of the given
-- density, in Newtons.
--  density: The density of the fluid, in kg/m^3.
--  gravity: The acceleration due to gravity, in m/s^2.
---@param density number
---@param gravity number
---@return number
function Flight:buoyant_force_at(density, gravity) end

-- The torque the buoyant force exerts about the vessel's center of mass when fully
-- submerged in a fluid of the given density, in reference frame
-- `SpaceCenter.ReferenceFrame`. Gravity acts towards the center of the body.
-- A vector pointing along the axis of the torque, with its magnitude
-- equal to the strength of the torque in N.m.
--  density: The density of the fluid, in kg/m^3.
--  gravity: The acceleration due to gravity, in m/s^2.
---@param density number
---@param gravity number
---@return vec3
function Flight:buoyant_torque_at(density, gravity) end

-- Simulate and return the total aerodynamic forces acting on the vessel,
-- if it were traveling with the given velocity, at the given position and
-- orientation, in the atmosphere of the given celestial body.
--  body: The celestial body whose atmosphere the forces are simulated in.
--  position: The position of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--  velocity: The velocity of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--  rotation: The orientation of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`, in the same form as `SpaceCenter.Vessel.Rotation`.
-- The angle of attack and sideslip follow from this orientation relative to the
-- velocity; the roll component sets the direction of any aerodynamic lift. Pass
-- the vessel's current rotation to evaluate the force at its current orientation.
-- A vector pointing in the direction that the force acts, with its
-- magnitude equal to the strength of the force in Newtons, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--
-- The position, velocity and rotation arguments, and the returned force, are all
-- expressed in reference frame `SpaceCenter.ReferenceFrame`. The result is the
-- force the vessel would experience if it were placed at that position and
-- orientation with the air flowing past it at that velocity; it is the force at
-- the requested orientation, not the force in the vessel's current orientation.
-- Atmospheric temperature and density are evaluated at the current universal time.
---@param body CelestialBody
---@param position vec3
---@param velocity vec3
---@param rotation quaternion
---@return vec3
function Flight:simulate_aerodynamic_force_at(body, position, velocity, rotation) end

-- Simulate and return the total aerodynamic force and torque acting on the vessel,
-- if its center of mass were traveling with the given velocity, at the given position,
-- orientation and angular velocity, in the atmosphere of the given celestial body.
--  body: The celestial body whose atmosphere the wrench is simulated in.
--  position: The position of the vessel's center of mass, in reference
-- frame `SpaceCenter.ReferenceFrame`.
--  velocity: The velocity of the vessel's center of mass, in reference
-- frame `SpaceCenter.ReferenceFrame`.
--  rotation: The orientation of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`, in the same form as `SpaceCenter.Vessel.Rotation`.
-- Pass the vessel's current rotation to evaluate the wrench at its current
-- orientation.
--  angularVelocity: The angular velocity of the vessel, in reference
-- frame `SpaceCenter.ReferenceFrame`. This adds the solid-body rotation term to each
-- part's local airflow and the per-part rigid-body angular drag the game applies,
-- together giving the aerodynamic damping force and torque. Pass a zero vector to
-- evaluate the static wrench relative to the reference frame.
--  ut: The universal time used for the atmospheric ephemeris. It
-- selects the body/Sun geometry used for temperature and density, but does not
-- change or propagate `SpaceCenter.ReferenceFrame` or any of the state arguments.
-- The aerodynamic force, and the aerodynamic torque about the vessel's
-- center of mass. Both are vectors in reference frame
-- `SpaceCenter.ReferenceFrame`.
--
-- The position and velocity describe the hypothetical center-of-mass state. The
-- position, velocity, rotation and angular velocity arguments, and both returned
-- vectors, are expressed in reference frame `SpaceCenter.ReferenceFrame`.
-- For future-state prediction, `SpaceCenter.CelestialBody.NonRotatingReferenceFrame`
-- is recommended so that the spatial state has unambiguous inertial semantics.
--
-- This is an instantaneous rigid-body result based on the vessel's current parts,
-- drag cubes and control-surface state. When Ferram Aerospace Research is installed
-- the angular velocity and `ut` arguments are ignored.
---@param body CelestialBody
---@param position vec3
---@param velocity vec3
---@param rotation quaternion
---@param angularVelocity vec3
---@param ut number
---@return Wrench
function Flight:simulate_aerodynamic_wrench_at(body, position, velocity, rotation, angularVelocity, ut) end

-- Simulate and return the total aerodynamic torque acting on the vessel about its
-- center of mass, if it were traveling with the given velocity, at the given
-- position, orientation and angular velocity, in the atmosphere of the given
-- celestial body.
--  body: The celestial body whose atmosphere the torque is simulated in.
--  position: The position of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--  velocity: The velocity of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--  rotation: The orientation of the vessel, in reference frame
-- `SpaceCenter.ReferenceFrame`, in the same form as `SpaceCenter.Vessel.Rotation`.
-- Pass the vessel's current rotation to evaluate the torque at its current
-- orientation.
--  angularVelocity: The angular velocity of the vessel, in reference
-- frame `SpaceCenter.ReferenceFrame`. This adds the solid-body rotation term to each
-- part's local airflow and the per-part rigid-body angular drag the game applies,
-- together giving the aerodynamic damping torque. Pass a zero vector to
-- evaluate the static torque.
-- A vector pointing along the axis of the torque, with its magnitude equal
-- to the strength of the torque in N.m, in reference frame
-- `SpaceCenter.ReferenceFrame`.
--
-- The position, velocity, rotation and angular velocity arguments, and the returned
-- torque, are all expressed in reference frame `SpaceCenter.ReferenceFrame`. When
-- Ferram Aerospace Research is installed the angular velocity argument is ignored.
-- Atmospheric temperature and density are evaluated at the current universal time.
--
-- This is the ideal rigid-body aerodynamic torque, summed from the per-part forces
-- about the center of mass. A vessel may not visibly rotate by the full amount when
-- a large aerodynamic force acts on a small part far from the center of mass, because
-- the game applies each part's force to that part and propagates it through the joints
-- rather than to the vessel as a rigid body.
---@param body CelestialBody
---@param position vec3
---@param velocity vec3
---@param rotation quaternion
---@param angularVelocity vec3
---@return vec3
function Flight:simulate_aerodynamic_torque_at(body, position, velocity, rotation, angularVelocity) end

-- A contract. Can be accessed using `SpaceCenter.ContractManager`.
---@class Contract
-- Type of the contract.
---@field type string
-- Title of the contract.
---@field title string
-- Description of the contract.
---@field description string
-- Notes for the contract.
---@field notes string
-- Synopsis for the contract.
---@field synopsis string
-- Keywords for the contract.
---@field keywords string[]
-- State of the contract.
---@field state ContractState
-- Whether the contract is active.
---@field active boolean
-- Whether the contract has been failed.
---@field failed boolean
-- Whether the contract has been seen.
---@field seen boolean
-- Whether the contract has been read.
---@field read boolean
-- Whether the contract can be canceled.
---@field can_be_canceled boolean
-- Whether the contract can be declined.
---@field can_be_declined boolean
-- Whether the contract can be failed.
---@field can_be_failed boolean
-- Funds received when accepting the contract.
---@field funds_advance number
-- Funds received on completion of the contract.
---@field funds_completion number
-- Funds lost if the contract is failed.
---@field funds_failure number
-- Reputation gained on completion of the contract.
---@field reputation_completion number
-- Reputation lost if the contract is failed.
---@field reputation_failure number
-- Science gained on completion of the contract.
---@field science_completion number
-- Parameters for the contract.
---@field parameters ContractParameter[]
-- Universal time at which the contract was accepted, in seconds.
-- Zero if the contract has not been accepted.
---@field date_accepted number
-- Universal time by which the contract must be completed, in seconds.
-- Zero if the contract has no deadline.
---@field date_deadline number
-- Universal time at which the contract offer expires, in seconds.
-- Zero if the contract has no expiry date.
---@field date_expire number
-- Universal time at which the contract was completed or failed, in seconds.
-- Zero if the contract has not finished or KSP did not record a finish time.
---@field date_finished number
local Contract = {}

-- Cancel an active contract.
function Contract:cancel() end

-- Accept an offered contract.
function Contract:accept() end

-- Decline an offered contract.
function Contract:decline() end

-- An event of a part module. Events are the clickable buttons visible in the right-click menu
-- of the part. Obtained by calling `SpaceCenter.Module.EventList`.
---@class PartEvent
-- The part module that contains this event.
---@field module Module
-- The identifier of the event. This is stable and does not change between game versions,
-- unlike `SpaceCenter.PartEvent.GuiName`.
---@field name string
-- The name of the event, as displayed in the right-click menu of the part.
---@field gui_name string
-- Whether the event is visible in the right-click menu of the part, in the current scene
-- (flight or editor).
---@field visible boolean
-- Whether the event is currently active.
---@field active boolean
local PartEvent = {}

-- Trigger the event. Equivalent to clicking the button in the right-click menu of the part.
function PartEvent:trigger() end

-- Contracts manager.
-- Obtained by calling `SpaceCenter.ContractManager`.
---@class ContractManager
-- A list of all contract types.
---@field types string[]
-- A list of all contracts.
---@field all_contracts Contract[]
-- A list of all active contracts.
---@field active_contracts Contract[]
-- A list of all offered, but unaccepted, contracts.
---@field offered_contracts Contract[]
-- A list of all completed contracts.
---@field completed_contracts Contract[]
-- A list of all failed contracts.
---@field failed_contracts Contract[]
local ContractManager = {}

-- A parachute. Obtained by calling `SpaceCenter.Part.Parachute`.
--
-- Includes the parachutes of RealChute.
---@class Parachute
-- The part object for this parachute.
---@field part Part
-- Whether the parachute has been deployed.
---@field deployed boolean
-- Whether the parachute has been armed or deployed.
---@field armed boolean
-- The current state of the parachute.
---@field state ParachuteState
-- The altitude at which the parachute will full deploy, in meters.
-- Only applicable to stock parachutes.
---@field deploy_altitude number
-- The minimum pressure at which the parachute will semi-deploy, in atmospheres.
-- Only applicable to stock parachutes.
---@field deploy_min_pressure number
-- Whether it is currently safe to deploy the parachute, given the vessel's
-- flight conditions. Computed by KSP from the current airspeed, pressure and
-- temperature. Only applicable to stock parachutes.
-- Note that KSP reports `SpaceCenter.ParachuteSafeState.Unsafe` for the first
-- second after the vessel unpacks, before its thermal data is valid.
---@field safe_state ParachuteSafeState
local Parachute = {}

-- Deploys the parachute. This has no effect if the parachute has already
-- been deployed.
function Parachute:deploy() end

-- Deploys the parachute. This has no effect if the parachute has already
-- been armed or deployed.
function Parachute:arm() end

-- Cuts the parachute.
function Parachute:cut() end

-- An action of a part module. These are the part actions that can be assigned to action groups
-- in the in-game editor. Obtained by calling `SpaceCenter.Module.ActionList`.
---@class PartAction
-- The part module that contains this action.
---@field module Module
-- The identifier of the action. This is stable and does not change between game versions,
-- unlike `SpaceCenter.PartAction.GuiName`.
---@field name string
-- The name of the action, as displayed in the in-game editor.
---@field gui_name string
local PartAction = {}

-- An antenna. Obtained by calling `SpaceCenter.Part.Antenna`.
---@class Antenna
-- The part object for this antenna.
---@field part Part
-- The current state of the antenna.
---@field state DeployableState
-- Whether the antenna is deployable.
---@field deployable boolean
-- Whether the antenna is deployed.
--
-- Fixed antennas are always deployed.
-- Throws `KRPC.InvalidOperationException` if set on a fixed antenna.
---@field deployed boolean
-- Whether data can be transmitted by this antenna.
---@field can_transmit boolean
-- Whether partial data transmission is permitted.
---@field allow_partial boolean
-- The power of the antenna.
--
-- Not used by RealAntennas, which replaces the stock range model.
---@field power number
-- Whether the antenna can be combined with other antennae on the vessel
-- to boost the power.
--
-- Not used by RealAntennas, which replaces the stock range model.
---@field combinable boolean
-- Exponent used to calculate the combined power of multiple antennae on a vessel.
--
-- Not used by RealAntennas, which replaces the stock range model.
---@field combinable_exponent number
-- Interval between sending packets in seconds.
---@field packet_interval number
-- Amount of data sent per packet in Mits.
---@field packet_size number
-- Units of electric charge consumed per packet sent.
---@field packet_resource_cost number
-- The gain of the antenna, in dBi.
--
-- Requires RealAntennas.
---@field gain number
-- Returns the transmit power of the antenna, in dBm, and sets it in the editor.
-- Throws an exception if set in flight, or outside zero to `SpaceCenter.Antenna.MaxTransmitPower`.
--
-- Requires RealAntennas.
---@field transmit_power number
-- The largest transmit power the antenna can be set to, in dBm.
--
-- Requires RealAntennas.
---@field max_transmit_power number
-- Returns the tech level of the antenna, and sets it in the editor. Throws an
-- exception if set in flight, or outside zero to `SpaceCenter.Antenna.MaxTechLevel`.
--
-- Requires RealAntennas.
---@field tech_level integer
-- The highest tech level the antenna can be set to.
--
-- Requires RealAntennas.
---@field max_tech_level integer
-- The name of the radio frequency band the antenna uses, e.g. "S".
--
-- Requires RealAntennas.
---@field band string
-- The frequency of the antenna's band, in Hz.
--
-- Requires RealAntennas.
---@field frequency number
-- The highest data rate the antenna supports, in bits per second.
--
-- Requires RealAntennas.
---@field data_rate number
-- The half-power beamwidth of the antenna, in degrees.
--
-- Requires RealAntennas.
---@field beamwidth number
-- The power the antenna draws while idle, in watts.
--
-- Requires RealAntennas.
---@field idle_power_draw number
-- The power the antenna draws while transmitting, in watts. This includes
-- `SpaceCenter.Antenna.IdlePowerDraw`.
--
-- Requires RealAntennas.
---@field active_power_draw number
-- Returns whether the antenna is enabled, and sets it in the editor. Throws an
-- exception if set in flight.
--
-- Requires RealAntennas. A disabled antenna does not communicate and draws no power.
---@field enabled boolean
-- Whether the antenna can be pointed at a target. Omnidirectional antennas
-- cannot.
--
-- Requires RealAntennas.
---@field can_target boolean
-- The kind of target the antenna points at.
--
-- Requires RealAntennas.
---@field target_mode AntennaTargetMode
-- Returns the vessel the antenna points at, and sets the vessel to point at.
--
-- Requires RealAntennas. null if the antenna does not point at a vessel. Throws an
-- exception if set to null, or if the antenna cannot be pointed
-- (see `SpaceCenter.Antenna.CanTarget`).
---@field target_vessel Vessel?
-- Returns the body the antenna points at, and sets the body to point at the center of.
--
-- Requires RealAntennas. Also the body of a position the antenna points at, or
-- null if it points at neither. Throws an exception if set to null, or if
-- the antenna cannot be pointed (see `SpaceCenter.Antenna.CanTarget`).
---@field target_body CelestialBody?
local Antenna = {}

-- Transmit data.
function Antenna:transmit() end

-- Cancel current transmission of data.
function Antenna:cancel() end

-- Disable the antenna for the rest of the flight. It then draws no power.
--
-- Requires RealAntennas.
function Antenna:disable_permanently() end

-- The direction the antenna points in, in the given reference frame. Throws an
-- exception if the antenna has no target (see `SpaceCenter.Antenna.TargetMode`).
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
--
-- Requires RealAntennas.
---@param referenceFrame ReferenceFrame
---@return vec3
function Antenna:target_direction(referenceFrame) end

-- Point the antenna at a position on or above a body.
--  body: The body.
--  latitude: The latitude, in degrees.
--  longitude: The longitude, in degrees.
--  altitude: The altitude above sea level, in meters.
--
-- Requires RealAntennas. Throws an exception if the antenna cannot be pointed
-- (see `SpaceCenter.Antenna.CanTarget`).
---@param body CelestialBody
---@param latitude number
---@param longitude number
---@param altitude number
function Antenna:set_target_position(body, latitude, longitude, altitude) end

-- Point the antenna in a direction relative to the vessel's position on the surface.
--  azimuth: The azimuth, in degrees clockwise from north, from 0 to 360.
--  elevation: The elevation above the horizon, in degrees, from -90 to 90.
--
-- Requires RealAntennas. Throws an exception if the antenna cannot be pointed
-- (see `SpaceCenter.Antenna.CanTarget`).
---@param azimuth number
---@param elevation number
function Antenna:set_target_azimuth_elevation(azimuth, elevation) end

-- Point the antenna in a direction relative to the vessel's orbital velocity.
--  deflection: The angle from the orbital velocity in the orbital plane,
-- in degrees, from -180 to 180.
--  elevation: The angle out of the orbital plane, in degrees, from -90 to 90.
--
-- Requires RealAntennas. Throws an exception if the antenna cannot be pointed
-- (see `SpaceCenter.Antenna.CanTarget`).
---@param deflection number
---@param elevation number
function Antenna:set_target_orbit_relative(deflection, elevation) end

-- Represents a communication link between two nodes in the network.
---@class CommLink
-- The type of link.
---@field type CommLinkType
-- Signal strength of the link.
---@field signal_strength number
-- Start point of the link.
---@field start CommNode
-- End point of the link.
---@field end CommNode
-- The data rate from `SpaceCenter.CommLink.Start` to `SpaceCenter.CommLink.End`, in bits per second.
--
-- Requires RealAntennas.
---@field forward_data_rate number
-- The data rate from `SpaceCenter.CommLink.End` to `SpaceCenter.CommLink.Start`, in bits per second.
--
-- Requires RealAntennas.
---@field reverse_data_rate number
-- The antenna at `SpaceCenter.CommLink.Start` that transmits over the link, or null if
-- `SpaceCenter.CommLink.Start` is a ground station or an unloaded vessel.
--
-- Requires RealAntennas.
---@field start_antenna Antenna?
-- The antenna at `SpaceCenter.CommLink.End` that receives over the link, or null if
-- `SpaceCenter.CommLink.End` is a ground station or an unloaded vessel.
--
-- Requires RealAntennas.
---@field end_antenna Antenna?
local CommLink = {}

-- Represents an individual part. Vessels are made up of multiple parts.
-- Instances of this class can be obtained by several methods in `SpaceCenter.Parts`.
---@class Part
-- Internal name of the part, as used in
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/CFG_File_Documentation: part cfg files.
-- For example "Mark1-2Pod".
---@field name string
-- Title of the part, as shown when the part is right clicked in-game. For example "Mk1-2 Command Pod".
---@field title string
-- The static configuration of the part, as found in its
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/CFG_File_Documentation: part cfg file.
-- This provides access to data that is not exposed elsewhere, such as the
-- configuration of the part's modules. Returns null if the part has no
-- associated configuration node.
---@field config ConfigNode
-- The name tag for the part. Can be set to a custom string using the
-- in-game user interface. Throws an exception if no name tag part module is installed.
--
-- Requires KSPCommunityPartModules 0.5 or later, or kOS, which share one name tag.
---@field tag string
-- The asset URL for the part's flag.
---@field flag_url string
-- Whether the part is highlighted.
--
-- The highlighting is removed when the client that enabled it disconnects.
---@field highlighted boolean
-- The color used to highlight the part.
---@field highlight_color ColorRGB
-- The cost of the part with its resources full, in units of funds.
---@field cost number
-- The vessel that contains this part.
---@field vessel Vessel
-- The parts parent. Returns null if the part does not have a parent.
-- This, in combination with `SpaceCenter.Part.Children`, can be used to traverse the vessels
-- parts tree.
---@field parent Part?
-- The parts children. Returns an empty list if the part has no children.
-- This, in combination with `SpaceCenter.Part.Parent`, can be used to traverse the vessels
-- parts tree.
---@field children Part[]
-- Whether the part is axially attached to its parent, i.e. on the top
-- or bottom of its parent. If the part has no parent, returns false.
---@field axially_attached boolean
-- Whether the part is radially attached to its parent, i.e. on the side of its parent.
-- If the part has no parent, returns false.
---@field radially_attached boolean
-- The stage in which this part will be activated. Returns -1 if the part is not
-- activated by staging.
---@field stage integer
-- The stage in which this part will be decoupled. Returns -1 if the part is never
-- decoupled from the vessel.
---@field decouple_stage integer
-- Whether the part is
-- <a href="https://wiki.kerbalspaceprogram.com/wiki/Massless_part: massless.
---@field massless boolean
-- The current mass of the part, including resources it contains, in kilograms.
-- Returns zero if the part is massless.
---@field mass number
-- The mass of the part, not including any resources it contains, in kilograms.
-- Returns zero if the part is massless.
---@field dry_mass number
-- Whether the part is shielded from the exterior of the vessel, for example by a fairing.
---@field shielded boolean
-- The dynamic pressure acting on the part, in Pascals.
---@field dynamic_pressure number
-- The static pressure acting on the part, in Pascals. Below the waterline this
-- includes the pressure of the water.
---@field static_pressure number
-- The volume of water the part displaces when fully submerged, in m^3.
--
-- See `SpaceCenter.Part.DisplacedVolume` for the volume it is displacing now.
---@field displacement number
-- The multiplier applied to the buoyant force on the part. One for most parts.
---@field buoyancy_multiplier number
-- Whether the part is in contact with water.
---@field splashed boolean
-- The fraction of the part below the waterline, between 0 and 1.
---@field submerged_portion number
-- The volume of water the part is displacing, in m^3.
---@field displaced_volume number
-- The depth of the part below the waterline, in meters, measured at
-- `SpaceCenter.Part.CenterOfDisplacement`. Negative above the waterline. Returns zero
-- if the body the vessel is at has no ocean.
---@field depth number
-- The depth of the shallowest point of the part below the waterline, in meters.
-- Returns zero if the body the vessel is at has no ocean.
---@field min_depth number
-- The depth of the deepest point of the part below the waterline, in meters.
-- Returns zero if the body the vessel is at has no ocean.
--
-- The game ramps the buoyant force in over the first fraction of a meter of this
-- depth.
---@field max_depth number
-- The dynamic pressure of the water acting on the part, in Pascals.
---@field submerged_dynamic_pressure number
-- The multiplier applied to the drag on the part while it is submerged.
--
-- The game sets this high on splashdown and eases it down as the part moves through
-- the water. It climbs back once the part slows to a crawl, so a hull under way
-- reads lower than one lying still.
---@field submerged_drag_multiplier number
-- The multiplier applied to the lift on the part while it is submerged.
---@field submerged_lift_multiplier number
-- The multiplier applied to the angular drag on the part while it is submerged.
--
-- Part of the part's configuration rather than a live readout, so it reads the same
-- in the editor and at a body with no ocean.
---@field water_angular_drag_multiplier number
-- The crash tolerance of the part, in m/s.
---@field impact_tolerance number
-- The breaking force of the part's attachments, in kN.
--
-- The joint to the parent part takes the lower breaking force of the two parts,
-- scaled by the size of the attachment node. See `SpaceCenter.Part.JointBreakForce`.
---@field breaking_force number
-- The breaking torque of the part's attachments, in kN.m.
--
-- The joint to the parent part takes the lower breaking torque of the two parts,
-- scaled by the size of the attachment node. See `SpaceCenter.Part.JointBreakTorque`.
---@field breaking_torque number
-- The force that breaks the joint to the parent part, in kN.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints. It is infinite for a short time after
-- the vessel loads, such as just after launch. The root part and a physicsless
-- part have no joint to their parent.
---@field joint_break_force number
-- The torque that breaks the joint to the parent part, in kN.m.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints. It is infinite for a short time after
-- the vessel loads. On a stack node of size 2 or more, the physics joints sit apart
-- around the node. A bending moment then breaks the joint when one physics joint's
-- force exceeds its share of `SpaceCenter.Part.JointBreakForce`, usually at a much
-- larger moment than this torque.
---@field joint_break_torque number
-- The spring constant of the joint to the parent part against translation, in
-- kN/m.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints. A rigid attachment locks the joint, and
-- this spring then has no effect.
---@field joint_spring number
-- The damping constant of the joint to the parent part against translation, in
-- kN.s/m.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints. The stock game sets it to zero, and
-- mods such as Kerbal Joint Reinforcement change it.
---@field joint_damper number
-- The spring constant of the joint to the parent part against bending, in
-- kN.m/rad.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints, about the two axes perpendicular to the
-- joint axis. The joint is far stiffer against twisting about its axis. On a stack
-- node of size 2 or more, the physics joints sit apart around the node, and the joint
-- bends much less than this spring gives. A rigid attachment makes it infinite.
---@field joint_angular_spring number
-- The damping constant of the joint to the parent part against bending, in
-- kN.m.s/rad.
-- Throws an exception if the part has no joint to its parent part.
--
-- The sum over the joint's physics joints. The stock game sets it to zero, and
-- mods such as Kerbal Joint Reinforcement change it.
---@field joint_angular_damper number
-- Temperature of the part, in Kelvin.
---@field temperature number
-- Temperature of the skin of the part, in Kelvin.
---@field skin_temperature number
-- Maximum temperature that the part can survive, in Kelvin.
---@field max_temperature number
-- Maximum temperature that the skin of the part can survive, in Kelvin.
---@field max_skin_temperature number
-- Maximum pressure that the part can survive, in Pascals.
--
-- With part pressure limits enabled in the difficulty settings, the part is destroyed
-- when `SpaceCenter.Part.StaticPressure` plus `SpaceCenter.Part.DynamicPressure` exceeds this.
---@field max_pressure number
-- A measure of how much energy it takes to increase the internal temperature of the part,
-- in Joules per Kelvin.
---@field thermal_mass number
-- A measure of how much energy it takes to increase the skin temperature of the part,
-- in Joules per Kelvin.
---@field thermal_skin_mass number
-- A measure of how much energy it takes to increase the temperature of the resources
-- contained in the part, in Joules per Kelvin.
---@field thermal_resource_mass number
-- The rate at which heat energy is begin generated by the part.
-- For example, some engines generate heat by combusting fuel.
-- Measured in energy per unit time, or power, in Watts.
-- A positive value means the part is gaining heat energy, and negative means it is losing
-- heat energy.
---@field thermal_internal_flux number
-- The rate at which heat energy is conducting into or out of the part via contact with
-- other parts. Measured in energy per unit time, or power, in Watts.
-- A positive value means the part is gaining heat energy, and negative means it is
-- losing heat energy.
---@field thermal_conduction_flux number
-- The rate at which heat energy is convecting into or out of the part from the
-- surrounding atmosphere. Measured in energy per unit time, or power, in Watts.
-- A positive value means the part is gaining heat energy, and negative means it is
-- losing heat energy.
---@field thermal_convection_flux number
-- The rate at which heat energy is radiating into or out of the part from the surrounding
-- environment. Measured in energy per unit time, or power, in Watts.
-- A positive value means the part is gaining heat energy, and negative means it is
-- losing heat energy.
---@field thermal_radiation_flux number
-- The rate at which heat energy is transferring between the part's skin and its internals.
-- Measured in energy per unit time, or power, in Watts.
-- A positive value means the part's internals are gaining heat energy,
-- and negative means its skin is gaining heat energy.
---@field thermal_skin_to_internal_flux number
-- A `SpaceCenter.Part.Resources` object for the part.
---@field resources Resources
-- The number of crew members that can occupy the part.
---@field crew_capacity integer
-- The crew members occupying the part.
---@field crew CrewMember[]
-- How many open seats the part has.
---@field available_seats integer
-- Whether this part is crossfeed capable.
---@field crossfeed boolean
-- Whether this part is a fuel line.
---@field is_fuel_line boolean
-- The parts that are connected to this part via fuel lines, where the direction of the
-- fuel line is into this part.
---@field fuel_lines_from Part[]
-- The parts that are connected to this part via fuel lines, where the direction of the
-- fuel line is out of this part.
---@field fuel_lines_to Part[]
-- The modules for this part.
---@field modules Module[]
-- An `SpaceCenter.Part.Antenna` if the part is an antenna, otherwise null.
--
-- For a part with several antennas, this is the first. `SpaceCenter.Parts.Antennas`
-- lists them all.
-- If RemoteTech is installed, this will always return null.
-- To interact with RemoteTech antennas, use the RemoteTech service APIs.
---@field antenna Antenna?
-- A `SpaceCenter.Part.CargoBay` if the part is a cargo bay, otherwise null.
---@field cargo_bay CargoBay?
-- A `SpaceCenter.Part.ControlSurface` if the part is an aerodynamic control surface,
-- otherwise null.
---@field control_surface ControlSurface?
-- A `SpaceCenter.Part.Decoupler` if the part is a decoupler, otherwise null.
---@field decoupler Decoupler?
-- A `SpaceCenter.Part.DockingPort` if the part is a docking port, otherwise null.
---@field docking_port DockingPort?
-- A `SpaceCenter.Part.ResourceDrain` if the part is a resource drain, otherwise null.
---@field resource_drain ResourceDrain?
-- An `SpaceCenter.Part.Engine` if the part is an engine, otherwise null.
---@field engine Engine?
-- An `SpaceCenter.Part.Experiment` if the part contains a
-- single science experiment, otherwise null.
--
-- Throws an exception if the part contains more than one experiment.
-- In that case, use `SpaceCenter.Part.Experiments` to get the list of experiments in the part.
---@field experiment Experiment?
-- A list of `SpaceCenter.Part.Experiment` objects that the part contains.
---@field experiments Experiment[]?
-- A `SpaceCenter.Part.Fairing` if the part is a fairing, otherwise null.
---@field fairing Fairing?
-- An `SpaceCenter.Part.Intake` if the part is an intake, otherwise null.
--
-- This includes any part that generates thrust. This covers many different types
-- of engine, including liquid fuel rockets, solid rocket boosters and jet engines.
-- For RCS thrusters see `SpaceCenter.Part.RCS`.
---@field intake Intake?
-- A `SpaceCenter.Part.Leg` if the part is a landing leg, otherwise null.
---@field leg Leg?
-- A `SpaceCenter.Part.LaunchClamp` if the part is a launch clamp, otherwise null.
---@field launch_clamp LaunchClamp?
-- A `SpaceCenter.Part.Light` if the part is a light, otherwise null.
---@field light Light?
-- A `SpaceCenter.Part.Parachute` if the part is a parachute, otherwise null.
---@field parachute Parachute?
-- A `SpaceCenter.Part.Radiator` if the part is a radiator, otherwise null.
---@field radiator Radiator?
-- A `SpaceCenter.Part.RCS` if the part is an RCS block/thruster, otherwise null.
---@field rcs RCS?
-- A `SpaceCenter.Part.ReactionWheel` if the part is a reaction wheel, otherwise null.
---@field reaction_wheel ReactionWheel?
-- A `SpaceCenter.Part.ResourceConverter` if the part is a resource converter,
-- otherwise null.
---@field resource_converter ResourceConverter?
-- A `SpaceCenter.Part.ResourceHarvester` if the part is a resource harvester,
-- otherwise null.
---@field resource_harvester ResourceHarvester?
-- A `SpaceCenter.Part.Sensor` if the part is a sensor, otherwise null.
---@field sensor Sensor?
-- A `SpaceCenter.Part.SolarPanel` if the part is a solar panel, otherwise null.
---@field solar_panel SolarPanel?
-- A `SpaceCenter.Part.Wheel` if the part is a wheel, otherwise null.
---@field wheel Wheel?
-- A `SpaceCenter.Part.RoboticController` if the part is a robotic controller,
-- otherwise null.
---@field robotic_controller RoboticController?
-- A `SpaceCenter.Part.RoboticHinge` if the part is a robotic hinge, otherwise null.
---@field robotic_hinge RoboticHinge?
-- A `SpaceCenter.Part.RoboticPiston` if the part is a robotic piston, otherwise null.
---@field robotic_piston RoboticPiston?
-- A `SpaceCenter.Part.RoboticRotation` if the part is a robotic rotation servo, otherwise null.
---@field robotic_rotation RoboticRotation?
-- A `SpaceCenter.Part.RoboticRotor` if the part is a robotic rotor, otherwise null.
---@field robotic_rotor RoboticRotor?
-- The moment of inertia of the part in kg.m^2 around its center of mass
-- in the parts center of mass reference frame (`SpaceCenter.Part.CenterOfMassReferenceFrame`).
---@field moment_of_inertia vec3
-- The inertia tensor of the part around its center of mass, in the parts center of
-- mass reference frame (`SpaceCenter.Part.CenterOfMassReferenceFrame`).
-- Returns the 3x3 matrix as a list of elements, in row-major order.
---@field inertia_tensor number[]
-- The reference frame that is fixed relative to this part, and centered on a fixed
-- position within the part, defined by the parts model.
-- <list type="bullet: The origin is at the position of the part, as returned by
-- `SpaceCenter.Part.Position`.The axes rotate with the part.The x, y and z axis directions depend on the design of the part.
--
--
-- For docking port parts, this reference frame is not necessarily equivalent to the
-- reference frame for the docking port, returned by
-- `SpaceCenter.DockingPort.ReferenceFrame`.
---@field reference_frame ReferenceFrame
-- The reference frame that is fixed relative to this part, and centered on its
-- center of mass.
-- <list type="bullet: The origin is at the center of mass of the part, as returned by
-- `SpaceCenter.Part.CenterOfMass`.The axes rotate with the part.The x, y and z axis directions depend on the design of the part.
--
--
-- For docking port parts, this reference frame is not necessarily equivalent to the
-- reference frame for the docking port, returned by
-- `SpaceCenter.DockingPort.ReferenceFrame`.
---@field center_of_mass_reference_frame ReferenceFrame
-- Auto-strut mode.
---@field auto_strut_mode AutoStrutMode
-- Whether the part is a fuel tank managed by RealFuels.
-- The remaining properties in this section are only available when it is.
---@field has_real_fuels_tank boolean
-- Whether the tank is highly pressurized, which is what a pressure-fed engine needs to
-- draw from (see `SpaceCenter.Engine.PressureFed`). Throws an exception if the part is
-- not a RealFuels fuel tank (see `SpaceCenter.Part.HasRealFuelsTank`).
--
-- Requires RealFuels.
---@field highly_pressurized boolean
-- The rate at which the tank's cryogenic contents are boiling off, in kilograms per
-- second of in-game time, measured over the last update RealFuels computed it in.
-- The contents keep boiling off under time warp, where that update covers a much
-- longer span of in-game time than a physics frame does. The rate is zero for a
-- tank holding nothing cryogenic, for one still being fed by a launch clamp, whose
-- temperature RealFuels holds down instead, and in the editor. Throws an exception
-- if the part is not a RealFuels fuel tank (see `SpaceCenter.Part.HasRealFuelsTank`).
--
-- Requires RealFuels.
---@field boiloff_rate number
local Part = {}

-- The buoyant force on the part when fully submerged in a fluid of the given
-- density, in Newtons.
--  density: The density of the fluid, in kg/m^3.
--  gravity: The acceleration due to gravity, in m/s^2.
--
-- Applies `SpaceCenter.BuoyancyScalar` and
-- `SpaceCenter.Part.BuoyancyMultiplier`, so the result is what the game would do to the
-- part rather than what
-- <a href="https://en.wikipedia.org/wiki/Archimedes%27_principle: Archimedes'
-- principle alone gives.
---@param density number
---@param gravity number
---@return number
function Part:buoyant_force_at(density, gravity) end

-- The position of the part in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
--
-- This is a fixed position in the part, defined by the parts model.
-- It s not necessarily the same as the parts center of mass.
-- Use `SpaceCenter.Part.CenterOfMass` to get the parts center of mass.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:position(referenceFrame) end

-- The position of the parts center of mass in the given reference frame.
-- If the part is physicsless in flight, this is equivalent to `SpaceCenter.Part.Position`.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:center_of_mass(referenceFrame) end

-- The axis-aligned bounding box of the part in the given reference frame.
-- The positions of the minimum and maximum vertices of the box.
--  referenceFrame: The reference frame that the returned
-- position vectors are in.
--
-- This is computed from the meshes that make up the parts model, and covers only
-- this part - the models of any child parts are excluded.
-- If the part has no visible model, the box has zero volume and is centered on
-- the `SpaceCenter.Part.CenterOfMass` of the part.
---@param referenceFrame ReferenceFrame
---@return BoundingBox
function Part:bounding_box(referenceFrame) end

-- The direction the part points in, in the given reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:direction(referenceFrame) end

-- The linear velocity of the part in the given reference frame.
-- The velocity as a vector. The vector points in the direction of travel,
-- and its magnitude is the speed of the body in m/s.
--  referenceFrame: The reference frame that the returned
-- velocity vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:velocity(referenceFrame) end

-- The rotation of the part, in the given reference frame.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function Part:rotation(referenceFrame) end

-- The aerodynamic <a href="https://en.wikipedia.org/wiki/Aerodynamic_force: lift
-- currently acting on the part.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  referenceFrame: The reference frame that the returned
-- vector is in.
--
-- Not available when Ferram Aerospace Research is installed.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:lift(referenceFrame) end

-- The aerodynamic <a href="https://en.wikipedia.org/wiki/Aerodynamic_force: drag
-- currently acting on the part.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  referenceFrame: The reference frame that the returned
-- vector is in.
--
-- Not available when Ferram Aerospace Research is installed.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:drag(referenceFrame) end

-- The point the buoyant force on the part acts at, in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
--
-- A submerged part reports the point the game applied the force at, which it shifts
-- towards the submerged part of the hull. Any other part reports its configured
-- center of buoyancy.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:center_of_buoyancy(referenceFrame) end

-- The point the depth of the part is measured at, in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:center_of_displacement(referenceFrame) end

-- The buoyant force currently acting on the part.
-- A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  referenceFrame: The reference frame that the returned
-- vector is in.
--
-- The buoyant force on its own. The water drag and lift the game applies alongside
-- it are reported by `SpaceCenter.Part.SubmergedDragMultiplier` and
-- `SpaceCenter.Part.SubmergedLiftMultiplier`.
---@param referenceFrame ReferenceFrame
---@return vec3
function Part:buoyant_force(referenceFrame) end

---@deprecated
-- Use Debug.AddForce instead.
--
-- Exert a constant force on the part, acting at the given position.
-- An object that can be used to remove or modify the force.
--  force: A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  position: The position at which the force acts, as a vector.
--  referenceFrame: The reference frame that the
-- force and position are in.
--
-- The force is removed when the client that added it disconnects.
---@param force vec3
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return Force
function Part:add_force(force, position, referenceFrame) end

---@deprecated
-- Use Debug.InstantaneousForce instead.
--
-- Exert an instantaneous force on the part, acting at the given position.
--  force: A vector pointing in the direction that the force acts,
-- with its magnitude equal to the strength of the force in Newtons.
--  position: The position at which the force acts, as a vector.
--  referenceFrame: The reference frame that the
-- force and position are in.
-- The force is applied instantaneously in a single physics update.
---@param force vec3
---@param position vec3
---@param referenceFrame ReferenceFrame
function Part:instantaneous_force(force, position, referenceFrame) end

-- A light. Obtained by calling `SpaceCenter.Part.Light`.
---@class Light
-- The part object for this light.
---@field part Part
-- Whether the light is switched on.
---@field active boolean
-- The color of the light.
---@field color ColorRGB
-- Whether blinking is enabled.
---@field blink boolean
-- The blink rate of the light.
---@field blink_rate number
-- The current power usage, in units of charge per second.
---@field power_usage number
local Light = {}

-- Represents a celestial body (such as a planet or moon).
-- See `SpaceCenter.Bodies`.
---@class CelestialBody
-- The name of the body.
---@field name string
-- A list of celestial bodies that are in orbit around this celestial body.
---@field satellites CelestialBody[]
-- The mass of the body, in kilograms.
---@field mass number
-- The <a href="https://en.wikipedia.org/wiki/Standard_gravitational_parameter: standard
-- gravitational parameter of the body in m^3.s^{-2}.
-- This is GM, where G is the gravitational constant and
-- M the mass of the body.
---@field gravitational_parameter number
-- The acceleration due to gravity at sea level (mean altitude) on the body,
-- in m/s^2.
---@field surface_gravity number
-- The sidereal rotational period of the body, in seconds.
---@field rotational_period number
-- The rotational speed of the body, in rad/s.
---@field rotational_speed number
-- The current rotation angle of the body, in radians.
-- A value between 0 and 2\pi.
---@field rotation_angle number
-- The initial rotation angle of the body (at UT 0), in radians.
-- A value between 0 and 2\pi.
---@field initial_rotation number
-- The equatorial radius of the body, in meters.
---@field equatorial_radius number
-- The radius of the sphere of influence of the body, in meters.
---@field sphere_of_influence number
-- The orbit of the body.
---@field orbit Orbit?
-- Whether or not the body is a star.
---@field is_star boolean
-- Whether or not the body has a solid surface.
---@field has_solid_surface boolean
-- true if the body has an atmosphere.
---@field has_atmosphere boolean
-- The depth of the atmosphere, in meters.
---@field atmosphere_depth number
-- true if the body has an ocean.
---@field has_ocean boolean
-- The density of the body's ocean, in kg/m^3.
-- Returns zero if the body has no ocean.
---@field ocean_density number
-- true if there is oxygen in the atmosphere, required for air-breathing engines.
---@field has_atmospheric_oxygen boolean
-- The biomes present on this body.
---@field biomes string[]
-- The altitude, in meters, above which a vessel is considered to be
-- flying "high" when doing science.
---@field flying_high_altitude_threshold number
-- The altitude, in meters, above which a vessel is considered to be
-- in "high" space when doing science.
---@field space_high_altitude_threshold number
-- The reference frame that is fixed relative to the celestial body.
-- <list type="bullet: The origin is at the center of the body.
-- The axes rotate with the body.The x-axis points from the center of the body
-- towards the intersection of the prime meridian and equator (the
-- position at 0° longitude, 0° latitude).The y-axis points from the center of the body
-- towards the north pole.The z-axis points from the center of the body
-- towards the equator at 90°E longitude.
---@field reference_frame ReferenceFrame
-- The reference frame that is fixed relative to this celestial body, and
-- orientated in a fixed direction (it does not rotate with the body).
-- <list type="bullet: The origin is at the center of the body.The axes do not rotate.The x-axis points in an arbitrary direction through the
-- equator.The y-axis points from the center of the body towards
-- the north pole.The z-axis points in an arbitrary direction through the
-- equator.
---@field non_rotating_reference_frame ReferenceFrame
-- The reference frame that is fixed relative to this celestial body, but
-- orientated with the body's orbital prograde/normal/radial directions.
-- <list type="bullet: The origin is at the center of the body.
-- The axes rotate with the orbital prograde/normal/radial
-- directions.The x-axis points in the orbital anti-radial direction.
-- The y-axis points in the orbital prograde direction.
-- The z-axis points in the orbital normal direction.
--
---@field orbital_reference_frame ReferenceFrame
local CelestialBody = {}

-- The height of the surface relative to mean sea level, in meters,
-- at the given position. When over water this is equal to 0.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
---@param latitude number
---@param longitude number
---@return number
function CelestialBody:surface_height(latitude, longitude) end

-- The height of the surface relative to mean sea level, in meters,
-- at the given position. When over water, this is the height
-- of the sea-bed and is therefore  negative value.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
---@param latitude number
---@param longitude number
---@return number
function CelestialBody:bedrock_height(latitude, longitude) end

-- The position at mean sea level at the given latitude and longitude,
-- in the given reference frame.
-- Position as a vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned position vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:msl_position(latitude, longitude, referenceFrame) end

-- The position of the surface at the given latitude and longitude, in the given
-- reference frame. When over water, this is the position of the surface of the water.
-- Position as a vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned position vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:surface_position(latitude, longitude, referenceFrame) end

-- The position of the surface at the given latitude and longitude, in the given
-- reference frame. When over water, this is the position at the bottom of the sea-bed.
-- Position as a vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned position vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:bedrock_position(latitude, longitude, referenceFrame) end

-- The position at the given latitude, longitude and altitude, in the given reference frame.
-- Position as a vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  altitude: Altitude in meters above sea level.
--  referenceFrame: Reference frame for the returned position vector.
---@param latitude number
---@param longitude number
---@param altitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:position_at_altitude(latitude, longitude, altitude, referenceFrame) end

-- Create a reference frame fixed to the surface at the given latitude and longitude.
-- <list type="bullet: The origin is the given altitude above the surface, at the
-- given latitude and longitude.The axes rotate with the body.The x-axis points out from the center of the body.
-- The y-axis points north.The z-axis points east.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  altitude: Altitude of the origin above the surface, in meters.
--
-- Each call returns a new frame, as for `SpaceCenter.ReferenceFrame.CreateRelative`.
---@param latitude number
---@param longitude number
---@param altitude number
---@return ReferenceFrame
function CelestialBody:surface_reference_frame(latitude, longitude, altitude) end

-- The normal to the sphere at mean sea level, at the given latitude and longitude,
-- in the given reference frame. This points straight up, away from the center of
-- the body, and takes no account of the shape of the terrain.
-- The normal as a unit vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned normal vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:msl_normal(latitude, longitude, referenceFrame) end

-- The normal to the surface at the given latitude and longitude, in the given reference
-- frame. This describes the slope of the terrain, and is the normal of the surface of
-- the water when over water.
-- The normal as a unit vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned normal vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:surface_normal(latitude, longitude, referenceFrame) end

-- The normal to the surface at the given latitude and longitude, in the given reference
-- frame. This describes the slope of the terrain, and is the normal of the sea-bed
-- when over water.
-- The normal as a unit vector.
--  latitude: Latitude in degrees.
--  longitude: Longitude in degrees.
--  referenceFrame: Reference frame for the returned normal vector.
---@param latitude number
---@param longitude number
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:bedrock_normal(latitude, longitude, referenceFrame) end

-- The latitude of the given position, in the given reference frame.
--  position: Position as a vector.
--  referenceFrame: Reference frame for the position vector.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return number
function CelestialBody:latitude_at_position(position, referenceFrame) end

-- The longitude of the given position, in the given reference frame.
--  position: Position as a vector.
--  referenceFrame: Reference frame for the position vector.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return number
function CelestialBody:longitude_at_position(position, referenceFrame) end

-- The altitude, in meters, of the given position in the given reference frame.
--  position: Position as a vector.
--  referenceFrame: Reference frame for the position vector.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return number
function CelestialBody:altitude_at_position(position, referenceFrame) end

-- The atmospheric density at the given position, in kg/m^3,
-- in the given reference frame.
--  position: The position vector at which to measure the density.
--  referenceFrame: Reference frame that the position vector is in.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return number
function CelestialBody:atmospheric_density_at_position(position, referenceFrame) end

-- The temperature on the body at the given position, in the given reference frame.
--  position: Position as a vector.
--  referenceFrame: The reference frame that the position is in.
-- The atmospheric ephemeris is evaluated at the current universal time.
---@param position vec3
---@param referenceFrame ReferenceFrame
---@return number
function CelestialBody:temperature_at(position, referenceFrame) end

-- Gets the air density, in kg/m^3, for the specified
-- altitude above sea level, in meters.
--
-- This is an approximation, because actual calculations, taking sun exposure into account
-- to compute air temperature, require us to know the exact point on the body where the
-- density is to be computed (knowing the altitude is not enough).
-- However, the difference is small for high altitudes, so it makes very little difference
-- for trajectory prediction.
---@param altitude number
---@return number
function CelestialBody:density_at(altitude) end

-- Gets the static pressure, in Pascals, for the specified
-- altitude above sea level, in meters.
--
-- Below sea level on a body with an ocean, this includes the pressure of the water.
---@param altitude number
---@return number
function CelestialBody:pressure_at(altitude) end

-- The biome at the given latitude and longitude, in degrees.
---@param latitude number
---@param longitude number
---@return string
function CelestialBody:biome_at(latitude, longitude) end

-- The position of the center of the body, in the specified reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:position(referenceFrame) end

-- The linear velocity of the body, in the specified reference frame.
-- The velocity as a vector. The vector points in the direction of travel,
-- and its magnitude is the speed of the body in m/s.
--  referenceFrame: The reference frame that the returned
-- velocity vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:velocity(referenceFrame) end

-- The rotation of the body, in the specified reference frame.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function CelestialBody:rotation(referenceFrame) end

-- The direction in which the north pole of the celestial body is pointing,
-- in the specified reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:direction(referenceFrame) end

-- The angular velocity of the body in the specified reference frame.
-- The angular velocity as a vector. The magnitude of the vector is the rotational
-- speed of the body, in rad/s. The direction of the vector indicates the axis
-- of rotation, using the right-hand rule.
--  referenceFrame: The reference frame the returned
-- angular velocity is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function CelestialBody:angular_velocity(referenceFrame) end

-- A close approach between an orbit and a target orbit. Obtained by calling
-- `SpaceCenter.Orbit.NextClosestApproach` or `SpaceCenter.Orbit.ClosestApproaches`.
--
-- The object names the approach rather than describing it once: each member
-- estimates the time of closest approach from where the two orbits are now, and
-- describes the state at that time. The estimate moves as the game runs, so
-- members read at different moments can differ a little; members read in one
-- physics tick all describe the same estimate. Relative quantities are the target
-- relative to the orbiting object (target minus self).
--
-- The search runs forward over one orbital period from the current time. Once an
-- approach has passed and the two orbits are moving apart, the closest point in
-- that period is the current one, so the object reports the approach as now, at
-- the present separation, until the orbits bring another one within range.
---@class ClosestApproach
-- The universal time of the closest approach, in seconds.
---@field ut number
-- The time until the closest approach, in seconds.
---@field time_to number
-- The distance between the objects at the closest approach, in meters.
---@field distance number
-- The relative speed of the objects at the closest approach, in m/s.
-- This is the magnitude of `SpaceCenter.ClosestApproach.RelativeVelocity`, and does
-- not depend on the choice of reference frame.
---@field relative_speed number
-- The vessel doing the approaching, or null if it is not a vessel.
---@field vessel Vessel?
-- The celestial body doing the approaching, or null if it is not a
-- celestial body.
---@field body CelestialBody?
-- The vessel being approached, or null if the target is not a vessel.
---@field target_vessel Vessel?
-- The celestial body being approached, or null if the target is not a
-- celestial body.
---@field target_body CelestialBody?
local ClosestApproach = {}

-- The position of the orbiting object at the closest approach.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned position
-- vector is in. Defaults to the orbital reference frame of the object the orbit
-- belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:position(referenceFrame) end

-- The position of the target object at the closest approach.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned position
-- vector is in. Defaults to the orbital reference frame of the object the orbit
-- belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:target_position(referenceFrame) end

-- The velocity of the orbiting object at the closest approach.
-- The velocity as a vector.
--  referenceFrame: The reference frame that the returned velocity
-- vector is in. Defaults to the orbital reference frame of the object the orbit
-- belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:velocity(referenceFrame) end

-- The velocity of the target object at the closest approach.
-- The velocity as a vector.
--  referenceFrame: The reference frame that the returned velocity
-- vector is in. Defaults to the orbital reference frame of the object the orbit
-- belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:target_velocity(referenceFrame) end

-- The position of the target relative to the orbiting object at the closest
-- approach.
-- The relative position as a vector.
--  referenceFrame: The reference frame whose axes the returned
-- vector is expressed in. Defaults to the orbital reference frame of the object
-- the orbit belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:relative_position(referenceFrame) end

-- The velocity of the target relative to the orbiting object at the closest
-- approach.
-- The relative velocity as a vector.
--  referenceFrame: The reference frame whose axes the returned
-- vector is expressed in. Defaults to the orbital reference frame of the object
-- the orbit belongs to.
---@param referenceFrame ReferenceFrame?
---@return vec3
function ClosestApproach:relative_velocity(referenceFrame) end

-- A sensor, such as a thermometer. Obtained by calling `SpaceCenter.Part.Sensor`.
---@class Sensor
-- The part object for this sensor.
---@field part Part
-- Whether the sensor is active.
---@field active boolean
-- The current value of the sensor.
--
-- This is the same readout string shown in the part's right-click menu
-- in-game, and is intended for display rather than for parsing. Both its
-- units and the way it formats numbers follow the language the game is
-- running in, so it is not stable across locales. For programmatic access
-- to the underlying quantities, use
-- `SpaceCenter.Part.Temperature` (temperature sensors),
-- `SpaceCenter.Flight.GForce` (accelerometers) or
-- `SpaceCenter.Flight.StaticPressure` (barometers).
---@field value string
local Sensor = {}

-- Represents the collection of resources stored in a vessel, stage or part.
-- Created by calling `SpaceCenter.Vessel.Resources`,
-- `SpaceCenter.Stage.Resources`, `SpaceCenter.EditorVessel.Resources`
-- or `SpaceCenter.Part.Resources`.
---@class Resources
-- All the individual resources that can be stored.
---@field all Resource[]
-- A list of resource names that can be stored.
---@field names string[]
-- Whether use of all the resources are enabled.
--
-- This is true if all of the resources are enabled.
-- If any of the resources are not enabled, this is false.
---@field enabled boolean
local Resources = {}

-- All the individual resources with the given name that can be stored.
---@param name string
---@return Resource[]
function Resources:with_resource(name) end

-- Check whether the named resource can be stored.
--  name: The name of the resource.
---@param name string
---@return boolean
function Resources:has_resource(name) end

-- Returns the amount of a resource that can be stored.
--  name: The name of the resource.
---@param name string
---@return number
function Resources:max(name) end

-- Returns the amount of a resource that is currently stored.
--  name: The name of the resource.
---@param name string
---@return number
function Resources:amount(name) end

-- Returns the density of a resource, in kg/l.
--  name: The name of the resource.
---@param name string
---@return number
function Resources.density(name) end

-- Returns the flow mode of a resource.
--  name: The name of the resource.
---@param name string
---@return ResourceFlowMode
function Resources.flow_mode(name) end

-- Represents a maneuver node. Can be created using `SpaceCenter.Control.AddNode`.
---@class Node
-- The magnitude of the maneuver nodes delta-v in the prograde direction,
-- in m/s.
---@field prograde number
-- The magnitude of the maneuver nodes delta-v in the normal direction,
-- in m/s.
---@field normal number
-- The magnitude of the maneuver nodes delta-v in the radial direction,
-- in m/s.
---@field radial number
-- The delta-v of the maneuver node, in m/s.
--
-- Does not change when executing the maneuver node. See `SpaceCenter.Node.RemainingDeltaV`.
---@field delta_v number
-- Gets the remaining delta-v of the maneuver node, in m/s. Changes as the
-- node is executed. This is equivalent to the delta-v reported in-game.
---@field remaining_delta_v number
-- The universal time at which the maneuver will occur, in seconds.
---@field ut number
-- The time until the maneuver node will be encountered, in seconds.
---@field time_to number
-- The orbit that results from executing the maneuver node.
---@field orbit Orbit
-- The reference frame that is fixed relative to the maneuver node's burn.
-- <list type="bullet: The origin is at the position of the maneuver node.The y-axis points in the direction of the burn.The x-axis and z-axis point in arbitrary but fixed directions.
---@field reference_frame ReferenceFrame
-- The reference frame that is fixed relative to the maneuver node, and
-- orientated with the orbital prograde/normal/radial directions of the
-- original orbit at the maneuver node's position.
-- <list type="bullet: The origin is at the position of the maneuver node.The x-axis points in the orbital anti-radial direction of the original
-- orbit, at the position of the maneuver node.The y-axis points in the orbital prograde direction of the original
-- orbit, at the position of the maneuver node.The z-axis points in the orbital normal direction of the original orbit,
-- at the position of the maneuver node.
---@field orbital_reference_frame ReferenceFrame
local Node = {}

-- Returns the burn vector for the maneuver node.
--  referenceFrame: The reference frame that the returned vector is in.
-- Defaults to `SpaceCenter.Vessel.OrbitalReferenceFrame`.
-- A vector whose direction is the direction of the maneuver node burn, and
-- magnitude is the delta-v of the burn in m/s.
--
--
-- Does not change when executing the maneuver node. See `SpaceCenter.Node.RemainingBurnVector`.
---@param referenceFrame ReferenceFrame?
---@return vec3
function Node:burn_vector(referenceFrame) end

-- Returns the remaining burn vector for the maneuver node.
--  referenceFrame: The reference frame that the returned vector is in.
-- Defaults to `SpaceCenter.Vessel.OrbitalReferenceFrame`.
-- A vector whose direction is the direction of the maneuver node burn, and
-- magnitude is the delta-v of the burn in m/s.
--
--
-- Changes as the maneuver node is executed. See `SpaceCenter.Node.BurnVector`.
---@param referenceFrame ReferenceFrame?
---@return vec3
function Node:remaining_burn_vector(referenceFrame) end

-- Removes the maneuver node.
function Node:remove() end

-- The position vector of the maneuver node in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Node:position(referenceFrame) end

-- The rotation of the maneuver nodes burn.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function Node:rotation(referenceFrame) end

-- The direction of the maneuver nodes burn.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Node:direction(referenceFrame) end

-- A docking port. Obtained by calling `SpaceCenter.Part.DockingPort`
---@class DockingPort
-- The part object for this docking port.
---@field part Part
-- The current state of the docking port.
---@field state DockingPortState
-- The part that this docking port is docked to. Returns null if this
-- docking port is not docked to anything.
---@field docked_part Part?
-- The distance a docking port must move away when it undocks before it
-- becomes ready to dock with another port, in meters.
---@field reengage_distance number
-- Whether the docking port has a shield.
---@field has_shield boolean
-- The state of the docking ports shield, if it has one.
--
-- Returns true if the docking port has a shield, and the shield is
-- closed. Otherwise returns false. When set to true, the shield is
-- closed, and when set to false the shield is opened. If the docking
-- port does not have a shield, setting this attribute has no effect.
---@field shielded boolean
-- Whether the docking port can be commanded to rotate while docked.
---@field can_rotate boolean
-- Maximum rotation angle in degrees.
---@field maximum_rotation number
-- Minimum rotation angle in degrees.
---@field minimum_rotation number
-- Rotation target angle in degrees.
---@field rotation_target number
-- Lock rotation. When locked, allows auto-strut to work across the joint.
---@field rotation_locked boolean
-- The reference frame that is fixed relative to this docking port, and
-- oriented with the port.
-- <list type="bullet: The origin is at the position of the docking port.
-- The axes rotate with the docking port.The x-axis points out to the right side of the docking port.
-- The y-axis points in the direction the docking port is facing.
-- The z-axis points out of the bottom off the docking port.
--
--
-- This reference frame is not necessarily equivalent to the reference frame
-- for the part, returned by `SpaceCenter.Part.ReferenceFrame`.
---@field reference_frame ReferenceFrame
local DockingPort = {}

-- Undocks the docking port and returns the new `SpaceCenter.Vessel` that is created.
-- This method can be called for either docking port in a docked pair.
-- Throws an exception if the docking port is not docked to anything.
--
-- When called, the active vessel may change. It is therefore possible that,
-- after calling this function, the object(s) returned by previous call(s) to
-- `SpaceCenter.ActiveVessel` no longer refer to the active vessel.
---@return Vessel
function DockingPort:undock() end

-- The position of the docking port, in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function DockingPort:position(referenceFrame) end

-- The direction that docking port points in, in the given reference frame.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function DockingPort:direction(referenceFrame) end

-- The rotation of the docking port, in the given reference frame.
-- The rotation as a quaternion of the form (x, y, z, w).
--  referenceFrame: The reference frame that the returned
-- rotation is in.
---@param referenceFrame ReferenceFrame
---@return quaternion
function DockingPort:rotation(referenceFrame) end

-- A launch clamp. Obtained by calling `SpaceCenter.Part.LaunchClamp`.
---@class LaunchClamp
-- The part object for this launch clamp.
---@field part Part
local LaunchClamp = {}

-- Releases the docking clamp. Has no effect if the clamp has already been released.
function LaunchClamp:release() end

-- Represents a waypoint. Can be created using `SpaceCenter.WaypointManager.AddWaypoint`.
---@class Waypoint
-- The celestial body the waypoint is attached to.
---@field body CelestialBody
-- The name of the waypoint as it appears on the map and the contract.
---@field name string
-- The seed of the icon color. See `SpaceCenter.WaypointManager.Colors` for example colors.
---@field color integer
-- The icon of the waypoint.
---@field icon string
-- The latitude of the waypoint.
---@field latitude number
-- The longitude of the waypoint.
---@field longitude number
-- The altitude of the waypoint above sea level, in meters.
---@field mean_altitude number
-- The altitude of the waypoint above the surface of the body or sea level,
-- whichever is closer, in meters.
---@field surface_altitude number
-- The altitude of the waypoint above the surface of the body, in meters.
-- When over water, this is the altitude above the sea floor.
---@field bedrock_altitude number
-- true if the waypoint is near to the surface of a body.
---@field near_surface boolean
-- true if the waypoint is attached to the ground.
---@field grounded boolean
-- The integer index of this waypoint within its cluster of sibling waypoints.
-- In other words, when you have a cluster of waypoints called "Somewhere Alpha",
-- "Somewhere Beta" and "Somewhere Gamma", the alpha site has index 0, the beta
-- site has index 1 and the gamma site has index 2.
-- When `SpaceCenter.Waypoint.Clustered` is false, this is zero.
---@field index integer
-- true if this waypoint is part of a set of clustered waypoints with greek letter
-- names appended (Alpha, Beta, Gamma, etc).
-- If true, there is a one-to-one correspondence with the greek letter name and
-- the `SpaceCenter.Waypoint.Index`.
---@field clustered boolean
-- Whether the waypoint belongs to a contract.
---@field has_contract boolean
-- The associated contract.
---@field contract Contract
local Waypoint = {}

-- Removes the waypoint.
--
-- Any further use of this object throws an exception.
function Waypoint:remove() end

-- Used to interact with CommNet for a given vessel.
-- Obtained by calling `SpaceCenter.Vessel.Comms`.
---@class Comms
-- Whether the vessel can communicate with KSC.
---@field can_communicate boolean
-- Whether the vessel can transmit science data to KSC.
---@field can_transmit_science boolean
-- Signal strength to KSC.
---@field signal_strength number
-- Signal delay to KSC in seconds.
---@field signal_delay number
-- The combined power of all active antennae on the vessel.
--
-- Not used by RealAntennas, which replaces the stock range model.
---@field power number
-- The communication path used to control the vessel.
---@field control_path CommLink[]
local Comms = {}

-- The component of an `SpaceCenter.Engine` or `SpaceCenter.RCS` part that generates thrust.
-- Can obtained by calling `SpaceCenter.Engine.Thrusters` or `SpaceCenter.RCS.Thrusters`.
--
-- Engines can consist of multiple thrusters.
-- For example, the S3 KS-25x4 "Mammoth" has four rocket nozzels, and so consists of
-- four thrusters.
---@class Thruster
-- The `SpaceCenter.Thruster.Part` that contains this thruster.
---@field part Part
-- The thrust being produced by the thruster, in Newtons.
---@field thrust number
-- A reference frame that is fixed relative to the thruster and orientated with
-- its thrust direction (`SpaceCenter.Thruster.ThrustDirection`).
-- For gimballed engines, this takes into account the current rotation of the gimbal.
-- <list type="bullet:
-- The origin is at the position of thrust for this thruster
-- (`SpaceCenter.Thruster.ThrustPosition`).
-- The axes rotate with the thrust direction.
-- This is the direction in which the thruster expels propellant, including any gimballing.
-- The y-axis points along the thrust direction.The x-axis and z-axis are perpendicular to the thrust direction.
--
---@field thrust_reference_frame ReferenceFrame
-- Whether the thruster is gimballed.
---@field gimballed boolean
-- The current gimbal angle in the pitch, roll and yaw axes, in degrees.
---@field gimbal_angle vec3
local Thruster = {}

-- The position at which the thruster generates thrust, in the given reference frame.
-- For gimballed engines, this takes into account the current rotation of the gimbal.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Thruster:thrust_position(referenceFrame) end

-- The direction of the force generated by the thruster, in the given reference frame.
-- This is opposite to the direction in which the thruster expels propellant.
-- For gimballed engines, this takes into account the current rotation of the gimbal.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Thruster:thrust_direction(referenceFrame) end

-- The position at which the thruster generates thrust, when the engine is in its
-- initial position (no gimballing), in the given reference frame.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
--
-- This position can move when the gimbal rotates. This is because the thrust position and
-- gimbal position are not necessarily the same.
---@param referenceFrame ReferenceFrame
---@return vec3
function Thruster:initial_thrust_position(referenceFrame) end

-- The direction of the force generated by the thruster, when the engine is in its
-- initial position (no gimballing), in the given reference frame.
-- This is opposite to the direction in which the thruster expels propellant.
-- The direction as a unit vector.
--  referenceFrame: The reference frame that the returned
-- direction is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Thruster:initial_thrust_direction(referenceFrame) end

-- Position around which the gimbal pivots.
-- The position as a vector.
--  referenceFrame: The reference frame that the returned
-- position vector is in.
---@param referenceFrame ReferenceFrame
---@return vec3
function Thruster:gimbal_position(referenceFrame) end

-- A single stage of a vessel. Obtain activation (burn) stages from
-- Vessel.Stages / Vessel.StageAt, and decouple stages from
-- Vessel.DecoupleStages / Vessel.DecoupleStageAt.
--
-- Delta-v, thrust, TWR, specific impulse, burn time and mass members are only
-- available on activation stages. On decouple stages those members throw
-- `KRPC.InvalidOperationException` because stock delta-v data does not
-- apply. Thrust is reported in newtons and masses in kilograms (stock values
-- are converted from kilonewtons and tonnes).
---@class Stage
-- The stage number (activation stage for burn stages, decouple stage otherwise).
---@field number integer
-- The parts that belong to this stage.
---@field parts Part[]
-- Delta-v for this stage in the current situation, in m/s.
---@field delta_v number
-- Vacuum delta-v for this stage, in m/s.
---@field vacuum_delta_v number
-- Sea-level delta-v for this stage, in m/s.
---@field sea_level_delta_v number
-- Thrust in the current situation, in newtons.
---@field thrust number
-- Vacuum thrust, in newtons.
---@field vacuum_thrust number
-- Sea-level thrust, in newtons.
---@field sea_level_thrust number
-- Thrust-to-weight ratio in the current situation.
---@field twr number
-- Vacuum thrust-to-weight ratio.
---@field vacuum_twr number
-- Sea-level thrust-to-weight ratio.
---@field sea_level_twr number
-- Specific impulse in the current situation, in seconds.
---@field specific_impulse number
-- Vacuum specific impulse, in seconds.
---@field vacuum_specific_impulse number
-- Sea-level specific impulse, in seconds.
---@field sea_level_specific_impulse number
-- Burn time for this stage, in seconds.
---@field burn_time number
-- The mass of the vessel after the stage activates, in kg.
---@field start_mass number
-- The mass of the vessel when the stage burns out, in kg.
---@field end_mass number
-- The dry mass of the vessel after the stage activates, in kg.
--
-- Includes the parts of all later stages.
---@field dry_mass number
-- The fuel mass of the vessel when the stage activates, in kg.
--
-- Includes the fuel of all later stages, and the fuel left in the parts the stage
-- decouples. The stage burns `SpaceCenter.Stage.StartMass` minus `SpaceCenter.Stage.EndMass`.
---@field fuel_mass number
local Stage = {}

-- Returns a `SpaceCenter.Stage.Resources` object for this stage.
--  cumulative:
-- When false, only resources assigned to this stage.
-- When true, resources for this stage and all later activation or decouple stage
-- numbers are included. On activation stages, unstaged resource containers (for example
-- fuel tanks) are grouped with the first higher activation stage before they are detached.
--
---@param cumulative boolean
---@return Resources
function Stage:resources(cumulative) end

-- An engine, including ones of various types.
-- For example liquid fuelled gimballed engines, solid rocket boosters and jet engines.
-- Obtained by calling `SpaceCenter.Part.Engine`.
--
-- For RCS thrusters `SpaceCenter.Part.RCS`.
---@class Engine
-- The part object for this engine.
---@field part Part
-- Whether the engine is active. Setting this attribute may have no effect,
-- depending on `SpaceCenter.Engine.CanShutdown` and `SpaceCenter.Engine.CanRestart`.
---@field active boolean
-- The current amount of thrust being produced by the engine, in Newtons.
---@field thrust number
-- The amount of thrust, in Newtons, that would be produced by the engine
-- when activated and with its throttle set to 100%.
-- Returns zero if the engine does not have any fuel.
-- Takes the engine's current `SpaceCenter.Engine.ThrustLimit` and atmospheric conditions
-- into account.
---@field available_thrust number
-- The amount of thrust, in Newtons, that would be produced by the engine
-- when activated and fueled, with its throttle and throttle limiter set to 100%.
---@field max_thrust number
-- The maximum amount of thrust that can be produced by the engine in a
-- vacuum, in Newtons. This is the amount of thrust produced by the engine
-- when activated, `SpaceCenter.Engine.ThrustLimit` is set to 100%, the main
-- vessel's throttle is set to 100% and the engine is in a vacuum.
---@field max_vacuum_thrust number
-- The thrust limiter of the engine. A value between 0 and 1. Setting this
-- attribute may have no effect, for example the thrust limit for a solid
-- rocket booster cannot be changed in flight.
---@field thrust_limit number
-- The components of the engine that generate thrust.
--
-- For example, this corresponds to the rocket nozzel on a solid rocket booster,
-- or the individual nozzels on a RAPIER engine.
-- The overall thrust produced by the engine, as reported by `SpaceCenter.Engine.AvailableThrust`,
-- `SpaceCenter.Engine.MaxThrust` and others, is the sum of the thrust generated by each thruster.
---@field thrusters Thruster[]
-- The current specific impulse of the engine, in seconds. Returns zero
-- if the engine is not active.
---@field specific_impulse number
-- The vacuum specific impulse of the engine, in seconds.
---@field vacuum_specific_impulse number
-- The specific impulse of the engine at sea level on Kerbin, in seconds.
---@field kerbin_sea_level_specific_impulse number
-- The names of the propellants that the engine consumes.
---@field propellant_names string[]
-- The propellants that the engine consumes.
---@field propellants Propellant[]
-- The ratio of resources that the engine consumes. A dictionary mapping resource names
-- to the ratio at which they are consumed by the engine.
--
-- For example, if the ratios are 0.6 for LiquidFuel and 0.4 for Oxidizer, then for every
-- 0.6 units of LiquidFuel that the engine burns, it will burn 0.4 units of Oxidizer.
---@field propellant_ratios any
-- Whether the engine has any fuel available.
---@field has_fuel boolean
-- Whether the engine has flamed out - it is active but has run out of
-- propellant, so it is producing no thrust. This is the signal a client
-- can use to decide when to activate the next stage. Note that on a
-- vessel with drop tanks or asparagus staging some engines can flame out
-- while others keep burning.
---@field flameout boolean
-- The current throttle setting for the engine. A value between 0 and 1.
-- This is not necessarily the same as the vessel's main throttle
-- setting, as some engines take time to adjust their throttle
-- (such as jet engines), or independent throttle may be enabled.
--
-- When the engine's independent throttle is enabled
-- (see `SpaceCenter.Engine.IndependentThrottle`), can be used to set the throttle percentage.
---@field throttle number
-- Whether the `SpaceCenter.Control.Throttle` affects the engine. For example,
-- this is true for liquid fueled rockets, and false for solid rocket
-- boosters.
---@field throttle_locked boolean
-- Whether the independent throttle is enabled for the engine.
---@field independent_throttle boolean
-- Whether the engine can be restarted once shutdown. If the engine cannot be shutdown,
-- returns false. For example, this is true for liquid fueled rockets
-- and false for solid rocket boosters.
---@field can_restart boolean
-- Whether the engine can be shutdown once activated. For example, this is
-- true for liquid fueled rockets and false for solid rocket boosters.
---@field can_shutdown boolean
-- Whether the engine has multiple modes of operation.
---@field has_modes boolean
-- The name of the current engine mode.
---@field mode string
-- The available modes for the engine.
-- A dictionary mapping mode names to `SpaceCenter.Engine` objects.
---@field modes any
-- Whether the engine will automatically switch modes.
---@field auto_mode_switch boolean
-- Whether the engine is gimballed.
---@field gimballed boolean
-- The range over which the gimbal can move, in degrees.
-- Returns 0 if the engine is not gimballed.
---@field gimbal_range number
-- Whether the engines gimbal is locked in place. Setting this attribute has
-- no effect if the engine is not gimballed.
---@field gimbal_locked boolean
-- The gimbal limiter of the engine. A value between 0 and 1.
-- Returns 0 if the gimbal is locked.
---@field gimbal_limit number
-- Whether the gimbal moves toward its commanded deflection at
-- `SpaceCenter.Engine.GimbalResponseSpeed`. When false, the gimbal reaches its
-- commanded deflection in one physics tick.
-- Throws an exception if the engine is not gimballed.
---@field gimbal_response_speed_enabled boolean
-- The response speed of the gimbal, in s^{-1}.
-- Throws an exception if the engine is not gimballed.
--
-- Each physics tick of length \Delta t, the gimbal moves a fraction
-- v \Delta t of the way from its deflection to the commanded deflection,
-- where v is the response speed. The fraction is at most 1, so at high
-- physics warp the gimbal can reach its commanded deflection in one tick. This lag
-- only applies when `SpaceCenter.Engine.GimbalResponseSpeedEnabled` is true.
---@field gimbal_response_speed number
-- Whether the gimbal responds to pitch control input.
-- Throws an exception if the engine is not gimballed.
---@field gimbal_pitch_enabled boolean
-- Whether the gimbal responds to yaw control input.
-- Throws an exception if the engine is not gimballed.
---@field gimbal_yaw_enabled boolean
-- Whether the gimbal responds to roll control input.
-- Throws an exception if the engine is not gimballed.
---@field gimbal_roll_enabled boolean
-- Whether the gimbal is being controlled directly, bypassing the vessel's normal
-- flight controls. When enabled, the gimbal deflection is set by
-- `SpaceCenter.Engine.GimbalActuation` instead of the normal control inputs.
-- The override is automatically released if the controlling client disconnects or the
-- vessel changes. Has no effect if the engine is not gimballed.
---@field gimbal_override boolean
-- The gimbal actuation command applied when `SpaceCenter.Engine.GimbalOverride` is enabled, in
-- the pitch, roll and yaw axes. Each component is a normalized control input between -1
-- and 1. The physical deflection is scaled by `SpaceCenter.Engine.GimbalRange`
-- and `SpaceCenter.Engine.GimbalLimit`. When the gimbal is not being overridden,
-- returns the current actuation.
--
-- The gimbal ignores the component for an axis it is disabled for, such as pitch when
-- `SpaceCenter.Engine.GimbalPitchEnabled` is false.
---@field gimbal_actuation vec3
-- The available torque, in N.m, that can be produced by this engine,
-- in the positive and negative pitch, roll and yaw axes of the vessel. These axes
-- correspond to the coordinate axes of the `SpaceCenter.Vessel.ReferenceFrame`.
-- Returns zero if the engine is inactive, or not gimballed.
--
-- The torque is zero about an axis the gimbal is disabled for, such as pitch when
-- `SpaceCenter.Engine.GimbalPitchEnabled` is false.
---@field available_torque AxisRange
-- Whether the engine has a recognized thrust reverser. This is true for
-- stock engines with a thrust reverser (such as the J-33 "Wheesley" and
-- J-90 "Goliath" turbofan engines) and for supported mod engines. It is
-- false for engines whose reverser is not recognized, as KSP provides no
-- standard way to detect one.
--
-- Recognizes the thrust reversers of Firespitter and KerbalActuators.
---@field can_reverse_thrust boolean
-- Whether the engine's thrust reverser is engaged, reversing the
-- direction of thrust. While the reverser is still moving, this reports
-- the state it is moving to, so a read immediately after a set returns
-- the value that was set and setting the same value again has no effect.
-- Throws an exception if the engine does not have a thrust reverser
-- (see `SpaceCenter.Engine.CanReverseThrust`).
---@field thrust_reversed boolean
-- Whether the engine is managed by RealFuels.
-- The remaining properties in this section are only available when it is.
---@field has_real_fuels boolean
-- The number of times the engine can still be ignited, or -1 if it can be ignited an
-- unlimited number of times. Throws an exception if the engine is not managed by
-- RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field ignitions integer
-- The resources the engine consumes each time it ignites, keyed by resource name, with
-- the amount of each that is required. The engine uses up an ignition and fails to
-- light if they are not available. Throws an exception if the engine is not managed by
-- RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field ignition_resources any
-- Whether the engine's propellant is subject to ullage, so that it must be settled
-- before the engine will run reliably. Throws an exception if the engine is not
-- managed by RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field has_ullage boolean
-- How settled the propellant feeding the engine is, from 0 (fully unsettled) to 1
-- (fully settled). Acceleration along the engine's thrust axis settles it, and
-- coasting and rotation unsettle it. Throws an exception if the engine is not managed
-- by RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field propellant_stability number
-- The probability that the propellant feeding the engine behaves normally, from 0 to 1.
-- This is `SpaceCenter.Engine.PropellantStability` scaled by the game's ullage difficulty
-- setting, and is the value RealFuels itself tests against when deciding whether the
-- engine runs. Throws an exception if the engine is not managed by RealFuels
-- (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field propellant_reliability number
-- Whether the engine is fed by tank pressure rather than by a pump, and so needs to
-- draw from a highly pressurized tank. Throws an exception if the engine is not
-- managed by RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field pressure_fed boolean
-- Whether the tanks feeding the engine supply the pressure it needs. Always
-- true for an engine that is not pressure fed. Throws an exception if the
-- engine is not managed by RealFuels (see `SpaceCenter.Engine.HasRealFuels`).
--
-- Requires RealFuels.
---@field has_feed_pressure boolean
local Engine = {}

-- The amount of thrust, in Newtons, that would be produced by the engine
-- when activated and with its throttle set to 100%.
-- Returns zero if the engine does not have any fuel.
-- Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Engine:available_thrust_at(pressure) end

-- The amount of thrust, in Newtons, that would be produced by the engine
-- when activated and fueled, with its throttle and throttle limiter set to 100%.
-- Takes the given pressure into account.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Engine:max_thrust_at(pressure) end

-- The specific impulse of the engine under the given pressure, in seconds. Returns zero
-- if the engine is not active.
--  pressure: Atmospheric pressure in atmospheres
---@param pressure number
---@return number
function Engine:specific_impulse_at(pressure) end

-- Toggle the current engine mode.
function Engine:toggle_mode() end

-- Toggle the engine's thrust reverser. Throws an exception if the engine
-- does not have a thrust reverser (see `SpaceCenter.Engine.CanReverseThrust`).
function Engine:toggle_thrust_reversal() end

-- Transfer resources between parts.
---@class ResourceTransfer
-- Whether the transfer has completed. Also becomes true if the transfer is
-- canceled by calling `SpaceCenter.ResourceTransfer.Cancel`.
---@field complete boolean
-- The amount of the resource that has been transferred.
---@field amount number
local ResourceTransfer = {}

-- Start transferring a resource transfer between a pair of parts. The transfer will move
-- at most `maxAmount` units of the resource, depending on how much of
-- the resource is available in the source part and how much storage is available in the
-- destination part.
-- Use `SpaceCenter.ResourceTransfer.Complete` to check if the transfer is complete.
-- Use `SpaceCenter.ResourceTransfer.Amount` to see how much of the resource has been transferred.
--  fromPart: The part to transfer to.
--  toPart: The part to transfer from.
--  resource: The name of the resource to transfer.
--  maxAmount: The maximum amount of resource to transfer.
--
-- Use `SpaceCenter.ResourceTransfer.Cancel` to stop the transfer before it finishes; a canceled
-- transfer is marked as complete. Use `SpaceCenter.ResourceTransfer.Remove` to release the memory
-- the server holds for a transfer that is done with. A transfer is stopped and
-- removed if the client that started it disconnects, or if the flight it runs in
-- is left.
---@param fromPart Part
---@param toPart Part
---@param resource string
---@param maxAmount number
---@return ResourceTransfer
function ResourceTransfer.start(fromPart, toPart, resource, maxAmount) end

-- Cancel the transfer. No more of the resource is moved and
-- `SpaceCenter.ResourceTransfer.Complete` becomes true.
function ResourceTransfer:cancel() end

-- Remove the transfer, releasing the memory the server holds for it. The
-- transfer is canceled if it has not finished.
--
-- Any further use of this object throws an exception. A transfer that is left is
-- held until the parts it runs between are gone, the flight it runs in is left,
-- or the client that started it disconnects, whichever comes first; the first of
-- those may be the rest of the flight away.
function ResourceTransfer:remove() end

-- ============================================================================
-- Service: UI
-- ============================================================================

-- Provides functionality for drawing and interacting with in-game user interface elements.
--
-- For drawing 3D objects in the flight scene, see the Drawing service.
-- User interface elements created by a client are removed when that client
-- disconnects, and when the game scene changes. A client that needs its
-- interface in more than one scene must create it again in each of them.
--
---@class UI
---@field ContentSizeFit ContentSizeFit
---@field FontStyle FontStyle
---@field GridConstraint GridConstraint
---@field InputContentType InputContentType
---@field MessagePosition MessagePosition
---@field PanelStyle PanelStyle
---@field TextAlignment TextAlignment
---@field TextAnchor TextAnchor
---@field Padding Padding
-- The stock UI canvas.
---@field stock_canvas Canvas
local UI = {}

-- Add a new canvas.
--
-- If you want to add UI elements to KSPs stock UI canvas, use `UI.StockCanvas`.
---@return Canvas
function UI.add_canvas() end

-- Display a message on the screen.
--
-- The message appears just like a stock message, for example quicksave or quickload messages.
--  content: Message content.
--  duration: Duration before the message disappears, in seconds.
--  position: Position to display the message.
--  size: Size of the message, differs per position.
--  color: The color of the message.
---@param content string
---@param duration number
---@param position MessagePosition
---@param color ColorRGBA
---@param size number
function UI.message(content, duration, position, color, size) end

-- Remove all user interface elements.
--  clientOnly: If true, only remove objects created by the calling client.
---@param clientOnly boolean
function UI.clear(clientOnly) end

-- How a size fitter sizes a panel along one direction.
---@enum ContentSizeFit
ContentSizeFit = {
	-- Leave the size alone.
	Unconstrained = 0,
	-- Use the smallest size the contents will fit in.
	MinSize = 1,
	-- Use the size the contents ask for.
	PreferredSize = 2,
}

-- Font style.
---@enum FontStyle
FontStyle = {
	-- Normal.
	Normal = 0,
	-- Bold.
	Bold = 1,
	-- Italic.
	Italic = 2,
	-- Bold and italic.
	BoldAndItalic = 3,
}

-- What fixes the shape of a grid layout.
---@enum GridConstraint
GridConstraint = {
	-- Fit as many columns and rows as the size of the panel allows.
	Flexible = 0,
	-- Use a fixed number of columns, and as many rows as are needed.
	FixedColumnCount = 1,
	-- Use a fixed number of rows, and as many columns as are needed.
	FixedRowCount = 2,
}

-- What an input field lets the user type into it.
---@enum InputContentType
InputContentType = {
	-- Any text.
	Standard = 0,
	-- A whole number: digits, with a leading minus sign.
	Integer = 1,
	-- A number: digits, with a decimal separator and a leading minus sign.
	Decimal = 2,
	-- Letters and digits.
	Alphanumeric = 3,
	-- Any text, drawn as asterisks so that it cannot be read off the screen.
	Password = 4,
}

-- Message position.
---@enum MessagePosition
MessagePosition = {
	-- Bottom center.
	BottomCenter = 0,
	-- Top center.
	TopCenter = 1,
	-- Top left.
	TopLeft = 2,
	-- Top right.
	TopRight = 3,
}

-- How the background of a panel is drawn.
---@enum PanelStyle
PanelStyle = {
	-- As a window, the heavier of the two frames the game uses.
	Window = 0,
	-- As a box, the lighter frame the game groups related controls in.
	Box = 1,
	-- Not drawn at all, leaving whatever is behind the panel showing through.
	None = 2,
}

-- Text alignment.
---@enum TextAlignment
TextAlignment = {
	-- Left aligned.
	Left = 0,
	-- Right aligned.
	Right = 1,
	-- Center aligned.
	Center = 2,
}

-- Text alignment.
---@enum TextAnchor
TextAnchor = {
	-- Lower center.
	LowerCenter = 0,
	-- Lower left.
	LowerLeft = 1,
	-- Lower right.
	LowerRight = 2,
	-- Middle center.
	MiddleCenter = 3,
	-- Middle left.
	MiddleLeft = 4,
	-- Middle right.
	MiddleRight = 5,
	-- Upper center.
	UpperCenter = 6,
	-- Upper left.
	UpperLeft = 7,
	-- Upper right.
	UpperRight = 8,
}

-- The gap left inside each edge of a layout, in whole pixels.
--
-- See `UI.Layout.Padding`.
---@class Padding
-- The gap inside the left edge.
---@field left integer
-- The gap inside the right edge.
---@field right integer
-- The gap inside the top edge.
---@field top integer
-- The gap inside the bottom edge.
---@field bottom integer
---@overload fun(left: integer, right: integer, top: integer, bottom: integer): Padding
local Padding = {}

-- A Unity engine Rect Transform for a UI object.
-- See the <a href="https://docs.unity3d.com/Manual/class-RectTransform.html: Unity manual for more details.
---@class RectTransform
-- Position of the rectangles pivot point relative to the anchors.
---@field position [number, number]
-- Position of the rectangles pivot point relative to the anchors.
---@field local_position vec3
-- Width and height of the rectangle.
---@field size [number, number]
-- Position of the rectangles upper right corner relative to the anchors.
---@field upper_right [number, number]
-- Position of the rectangles lower left corner relative to the anchors.
---@field lower_left [number, number]
-- The anchor point for the lower left corner of the rectangle defined as a fraction of the size of the parent rectangle.
---@field anchor_max [number, number]
-- The anchor point for the upper right corner of the rectangle defined as a fraction of the size of the parent rectangle.
---@field anchor_min [number, number]
-- Location of the pivot point around which the rectangle rotates, defined as a fraction of the size of the rectangle itself.
---@field pivot [number, number]
-- Rotation, as a quaternion, of the object around its pivot point.
---@field rotation quaternion
-- Scale factor applied to the object in the x, y and z dimensions.
---@field scale vec3
local RectTransform = {}

-- A button that the user can click.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class Button
-- The text for the button.
---@field text Text
-- Whether the button has been clicked.
--
-- This property is set to true when the user clicks the button.
-- A client script should reset the property to false in order to detect subsequent button presses.
---@field clicked boolean
-- Whether the user is holding the button down right now.
--
-- True from the button being pressed until the pointer is released, however far
-- it has moved by then. Polling this repeats an action for as long as the
-- button is held, for nudging a value; `UI.Button.Clicked` reports each
-- completed click instead.
---@field pressed boolean
-- Whether the control responds to the user.
--
-- A control that is not interactable is drawn grayed out and ignores the user,
-- but is still visible. Set its visibility to false to hide it instead.
---@field interactable boolean
-- The color the control is tinted with. White, the default, leaves the control drawn
-- as the skin has it.
--
-- The tint multiplies the sprite the control is drawn with, in every state, so
-- a control can show a state of its own, an engaged autopilot for instance, by
-- color. It is applied to the part of the control that responds to the user:
-- the body of a button, dropdown or input field, the box of a toggle, and the
-- handle of a slider. A control's label is tinted through the color of its
-- text.
---@field color ColorRGBA
-- A short piece of text shown beside the pointer while it rests on the
-- control. Empty, the default, shows nothing.
---@field tooltip string
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Button = {}

-- Remove the UI object.
function Button:remove() end

-- A container for user interface elements.
-- Added to a `UI.Canvas` or another panel.
---@class Panel
-- How the background of the panel is drawn. A box is the frame to group related
-- controls in, and is how a group box is made.
---@field style PanelStyle
-- The color the background of the panel is tinted with.
--
-- Has no effect while the style of the panel is `UI.PanelStyle.None`,
-- as the panel is then not drawn at all.
---@field color ColorRGBA
-- Whether the user can move the panel by dragging it.
--
-- Dragging anywhere on the panel moves it, including over the elements it
-- contains, unless one of them takes the pointer for itself. Give a panel a title
-- bar of its own if only part of it should move it.
-- A panel whose style is `UI.PanelStyle.None` is not drawn, so it takes
-- no pointer events of its own and can only be dragged by the elements it
-- contains.
---@field draggable boolean
-- The layout that arranges the elements of the panel, or null if they are
-- positioned by hand.
---@field layout Layout?
-- Sizes the panel to fit what it contains.
--
-- Both directions start out unconstrained, which leaves the size of the panel
-- alone.
---@field size_fitter SizeFitter
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Panel = {}

-- Arrange the elements of the panel in a row.
---@return Layout
function Panel:add_horizontal_layout() end

-- Arrange the elements of the panel in a column.
---@return Layout
function Panel:add_vertical_layout() end

-- Arrange the elements of the panel in a grid of equally sized cells.
--
-- The number of columns follows from the size of the panel and the size of a cell.
-- Use `UI.Layout.Constraint` to fix it instead.
---@return Layout
function Panel:add_grid_layout() end

-- Draw the panel in front of the other elements beside it. Elements are drawn
-- in the order they were added, so of two overlapping panels the newer hides
-- part of the older until the older is brought to the front.
--
-- A draggable panel also brings itself to the front when the user starts
-- dragging it, the way a window comes to the front when it is clicked.
function Panel:bring_to_front() end

-- Create a panel within this object.
--  visible: Whether the new panel is visible.
---@param visible boolean
---@return Panel
function Panel:add_panel(visible) end

-- Add text to this object.
--  content: The text.
--  visible: Whether the text is visible.
---@param content string
---@param visible boolean
---@return Text
function Panel:add_text(content, visible) end

-- Add an input field to this object.
--  visible: Whether the input field is visible.
---@param visible boolean
---@return InputField
function Panel:add_input_field(visible) end

-- Add a slider to this object.
--  vertical:
-- Whether the slider runs from bottom to top, rather than from left to right.
--
--  visible: Whether the slider is visible.
---@param vertical boolean
---@param visible boolean
---@return Slider
function Panel:add_slider(vertical, visible) end

-- Add a dropdown to this object.
--  visible: Whether the dropdown is visible.
---@param visible boolean
---@return Dropdown
function Panel:add_dropdown(visible) end

-- Add an image to this object.
--  visible: Whether the image is visible.
---@param visible boolean
---@return Image
function Panel:add_image(visible) end

-- Add a scroll view to this object.
--  visible: Whether the scroll view is visible.
---@param visible boolean
---@return ScrollView
function Panel:add_scroll_view(visible) end

-- Add a toggle to this object.
--  content: The label for the toggle.
--  visible: Whether the toggle is visible.
---@param content string
---@param visible boolean
---@return Toggle
function Panel:add_toggle(content, visible) end

-- Add a toggle group to this object, to make a set of toggles into radio buttons.
--
-- The group is not drawn and does not take up any space. The toggles that belong
-- to it can be added anywhere.
---@return ToggleGroup
function Panel:add_toggle_group() end

-- Add a button to this object.
--  content: The label for the button.
--  visible: Whether the button is visible.
---@param content string
---@param visible boolean
---@return Button
function Panel:add_button(content, visible) end

-- Remove the UI object.
function Panel:remove() end

-- A set of toggles of which only one can be checked at a time, which is what turns
-- a set of `UI.Toggle` controls into radio buttons.
-- Added to a `UI.Canvas` or a `UI.Panel`.
--
-- A group does not contain its toggles, it only refers to them, so toggles can be
-- grouped independently of how they are laid out. A column of radio buttons in a grid
-- of them is one group, even though each row is laid out separately.
---@class ToggleGroup
-- The toggle in the group that is checked, or null if none of them are.
---@field selected Toggle?
-- Whether all of the toggles in the group are allowed to be unchecked at once.
--
-- When this is false, the user cannot clear the checked toggle, they can only
-- check a different one. It does not stop a client setting
-- `UI.Toggle.Checked`, which is obeyed either way.
-- A group starts out with no toggle checked either way.
---@field allow_switch_off boolean
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local ToggleGroup = {}

-- Remove the UI object.
function ToggleGroup:remove() end

-- A view onto a panel that is larger than the space available for it, with scroll bars
-- to move around it.
-- Added to a `UI.Canvas` or a `UI.Panel`.
--
-- Add the elements to `UI.ScrollView.Content`, not to the scroll view itself. Giving
-- the content a layout and setting its size fitter to the preferred size is the
-- simplest way to have it grow to hold what is put in it.
---@class ScrollView
-- The panel that is scrolled, which the elements to show are added to.
---@field content Panel
-- Whether the view can be scrolled from side to side.
---@field horizontal boolean
-- Whether the view can be scrolled up and down.
---@field vertical boolean
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local ScrollView = {}

-- Remove the UI object.
function ScrollView:remove() end

-- A text label.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class Text
-- A list of all available fonts.
---@field available_fonts string[]
-- The text string
---@field content string
-- Name of the font
--
-- Empty if the game provided no font to draw the text with, in which case it is
-- not drawn. See `UI.Text.AvailableFonts` for the names that can be set.
---@field font string
-- Font size.
---@field size integer
-- Font style.
---@field style FontStyle
-- Alignment.
---@field alignment TextAnchor
-- Line spacing.
---@field line_spacing number
-- Whether the text wraps onto further lines when it is wider than the space it
-- has. Text that does not wrap carries on past the edge, and its preferred size
-- is that of a single line, so a changing value leaves a layout in place.
---@field word_wrap boolean
-- The color the text is drawn in.
---@field color ColorRGBA
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Text = {}

-- Remove the UI object.
function Text:remove() end

-- Sizes a panel to fit what it contains, rather than the other way round.
-- See `UI.Panel.SizeFitter`.
---@class SizeFitter
-- How the width of the panel is chosen.
---@field horizontal_fit ContentSizeFit
-- How the height of the panel is chosen.
---@field vertical_fit ContentSizeFit
local SizeFitter = {}

-- A control that is either checked or not.
-- Added to a `UI.Canvas` or a `UI.Panel`.
--
-- On its own a toggle is a check box. Put several of them in the same
-- `UI.ToggleGroup` and they become radio buttons, as only one toggle in a
-- group can be checked at a time.
---@class Toggle
-- The text for the toggle.
---@field text Text
-- Whether the toggle is checked.
--
-- Checking a toggle that belongs to a `UI.ToggleGroup` unchecks the rest
-- of that group, whether or not it is on the screen.
---@field checked boolean
-- The group that the toggle belongs to, or null if it does not belong to one.
--
-- Only one toggle in a group can be checked at a time, so a group turns a set of
-- toggles into radio buttons. A group does not have to contain the toggles, so
-- they can be grouped independently of how they are laid out.
---@field group ToggleGroup?
-- Whether the toggle has been changed.
--
-- This property is set to true when the user changes the toggle, and not when a
-- client checks or unchecks it.
-- A client script should reset the property to false in order to detect subsequent changes.
---@field changed boolean
-- Whether the control responds to the user.
--
-- A control that is not interactable is drawn grayed out and ignores the user,
-- but is still visible. Set its visibility to false to hide it instead.
---@field interactable boolean
-- The color the control is tinted with. White, the default, leaves the control drawn
-- as the skin has it.
--
-- The tint multiplies the sprite the control is drawn with, in every state, so
-- a control can show a state of its own, an engaged autopilot for instance, by
-- color. It is applied to the part of the control that responds to the user:
-- the body of a button, dropdown or input field, the box of a toggle, and the
-- handle of a slider. A control's label is tinted through the color of its
-- text.
---@field color ColorRGBA
-- A short piece of text shown beside the pointer while it rests on the
-- control. Empty, the default, shows nothing.
---@field tooltip string
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Toggle = {}

-- Remove the UI object.
function Toggle:remove() end

-- How much space a user interface element asks a `UI.Layout` for.
--
-- A layout gives every element its minimum size first. Any space left over is shared
-- out to bring elements up to their preferred size, and anything still left over is
-- shared between the elements with a flexible size, in proportion to it.
---@class LayoutElement
-- The smallest size the element can be given, in pixels. A negative value in either
-- direction leaves that direction unconstrained.
---@field min_size [number, number]
-- The size the element asks for, in pixels. A negative value in either direction
-- leaves that direction unconstrained.
---@field preferred_size [number, number]
-- The share the element takes of the space left over once every element has its
-- preferred size. A negative value in either direction takes no share.
---@field flexible_size [number, number]
-- Whether the layout leaves the element out and lets it be positioned by hand.
---@field ignore_layout boolean
local LayoutElement = {}

-- A control for choosing a number by dragging a handle along a track.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class Slider
-- The value of the slider, between `UI.Slider.Min` and `UI.Slider.Max`.
-- Setting a value outside the range is refused.
---@field value number
-- The value at the low end of the slider, which is its left hand end, or the
-- bottom of a vertical slider. Must not be greater than `UI.Slider.Max`.
---@field min number
-- The value at the high end of the slider, which is its right hand end, or the
-- top of a vertical slider. Must not be less than `UI.Slider.Min`.
---@field max number
-- Whether the slider has been changed.
--
-- This property is set to true when the user moves the slider, and not when a
-- client sets its value.
-- A client script should reset the property to false in order to detect subsequent changes.
---@field changed boolean
-- Whether the control responds to the user.
--
-- A control that is not interactable is drawn grayed out and ignores the user,
-- but is still visible. Set its visibility to false to hide it instead.
---@field interactable boolean
-- The color the control is tinted with. White, the default, leaves the control drawn
-- as the skin has it.
--
-- The tint multiplies the sprite the control is drawn with, in every state, so
-- a control can show a state of its own, an engaged autopilot for instance, by
-- color. It is applied to the part of the control that responds to the user:
-- the body of a button, dropdown or input field, the box of a toggle, and the
-- handle of a slider. A control's label is tinted through the color of its
-- text.
---@field color ColorRGBA
-- A short piece of text shown beside the pointer while it rests on the
-- control. Empty, the default, shows nothing.
---@field tooltip string
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Slider = {}

-- Remove the UI object.
function Slider:remove() end

-- A picture, or a plain colored rectangle.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class Image
-- The picture to show, as the contents of a PNG or JPEG file. Set it to an empty
-- array to show a plain rectangle instead.
--
-- Reading this returns what was last set, not what is on the screen, and returns
-- an empty array if no picture has been set. A picture drawn with
-- `UI.Image.SetPixels` is not returned here either.
---@field content any
-- The color the image is tinted with, or the color of the rectangle when no
-- picture is set.
---@field color ColorRGBA
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Image = {}

-- Draw the picture from raw pixels rather than a file, so that a client can
-- draw whatever it likes, a graph for instance, and redraw it as often as it
-- likes.
--  data:
-- The pixels, 4 bytes per pixel: red, green, blue and alpha, each 0 to 255.
-- Pixels run left to right and rows run top to bottom, the way image files
-- store them, so the array must hold width times height times 4 bytes.
--
--  width: How many pixels wide the picture is.
--  height: How many pixels tall the picture is.
--
-- Redrawing at an unchanged size draws into the picture already there, so a
-- picture redrawn every update does not build a new one each time.
---@param data any
---@param width integer
---@param height integer
function Image:set_pixels(data, width, height) end

-- Redraw part of a picture drawn with `UI.Image.SetPixels`: a block of the
-- given size, with its top left corner x pixels in from the left edge and y
-- pixels down from the top. The rest of the picture is left as it is, so a
-- change to a small part of a large picture, one new column of a scrolling
-- graph for instance, only sends the part that changed.
--  data:
-- The pixels of the block, laid out as for `UI.Image.SetPixels`: 4 bytes
-- per pixel, rows top to bottom, width times height times 4 bytes in all.
--
--  x: How many pixels the block sits in from the left edge.
--  y: How many pixels the block sits down from the top.
--  width: How many pixels wide the block is.
--  height: How many pixels tall the block is.
--
-- The image must already be showing a picture drawn from raw pixels, which is
-- what sets the size, and the block must fit inside it. A picture loaded from
-- a file cannot be redrawn this way: the file contents a client reads back
-- would no longer be what is on the screen.
---@param data any
---@param x integer
---@param y integer
---@param width integer
---@param height integer
function Image:update_pixels(data, x, y, width, height) end

-- Remove the UI object.
function Image:remove() end

-- An input field.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class InputField
-- The value of the input field.
---@field value string
-- The text component of the input field.
--
-- Use `UI.InputField.Value` to get and set the value in the field.
-- This object can be used to alter the style of the input field's text.
---@field text Text
-- The placeholder text component of the input field.
--
-- Set its `UI.Text.Content` to the hint to show while the field is empty.
-- The hint is hidden as soon as the field has a value.
---@field placeholder Text
-- The content the field accepts from the user. Keystrokes that do not fit are
-- ignored as they are typed, so a numeric field only ever shows a number.
--
-- The filter applies to typing alone. A value set by a client is shown as it is
-- given.
---@field content_type InputContentType
-- The most characters the user can type into the field, or 0 for no limit.
---@field character_limit integer
-- Whether the user is stopped from editing the field. The value can still be
-- selected and copied, and a client can still set it.
--
-- A read-only field is drawn as normal. Make the field not interactable instead
-- to gray it out and stop the user selecting it.
---@field read_only boolean
-- Whether the input field has been changed.
--
-- This property is set to true when the user modifies the value of the input field,
-- and not when a client sets it.
-- A client script should reset the property to false in order to detect subsequent changes.
---@field changed boolean
-- Whether the control responds to the user.
--
-- A control that is not interactable is drawn grayed out and ignores the user,
-- but is still visible. Set its visibility to false to hide it instead.
---@field interactable boolean
-- The color the control is tinted with. White, the default, leaves the control drawn
-- as the skin has it.
--
-- The tint multiplies the sprite the control is drawn with, in every state, so
-- a control can show a state of its own, an engaged autopilot for instance, by
-- color. It is applied to the part of the control that responds to the user:
-- the body of a button, dropdown or input field, the box of a toggle, and the
-- handle of a slider. A control's label is tinted through the color of its
-- text.
---@field color ColorRGBA
-- A short piece of text shown beside the pointer while it rests on the
-- control. Empty, the default, shows nothing.
---@field tooltip string
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local InputField = {}

-- Remove the UI object.
function InputField:remove() end

-- A canvas for user interface elements. See `UI.StockCanvas` and `UI.AddCanvas`.
---@class Canvas
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Canvas = {}

-- Create a panel within this object.
--  visible: Whether the new panel is visible.
---@param visible boolean
---@return Panel
function Canvas:add_panel(visible) end

-- Add text to this object.
--  content: The text.
--  visible: Whether the text is visible.
---@param content string
---@param visible boolean
---@return Text
function Canvas:add_text(content, visible) end

-- Add an input field to this object.
--  visible: Whether the input field is visible.
---@param visible boolean
---@return InputField
function Canvas:add_input_field(visible) end

-- Add a slider to this object.
--  vertical:
-- Whether the slider runs from bottom to top, rather than from left to right.
--
--  visible: Whether the slider is visible.
---@param vertical boolean
---@param visible boolean
---@return Slider
function Canvas:add_slider(vertical, visible) end

-- Add a dropdown to this object.
--  visible: Whether the dropdown is visible.
---@param visible boolean
---@return Dropdown
function Canvas:add_dropdown(visible) end

-- Add an image to this object.
--  visible: Whether the image is visible.
---@param visible boolean
---@return Image
function Canvas:add_image(visible) end

-- Add a scroll view to this object.
--  visible: Whether the scroll view is visible.
---@param visible boolean
---@return ScrollView
function Canvas:add_scroll_view(visible) end

-- Add a toggle to this object.
--  content: The label for the toggle.
--  visible: Whether the toggle is visible.
---@param content string
---@param visible boolean
---@return Toggle
function Canvas:add_toggle(content, visible) end

-- Add a toggle group to this object, to make a set of toggles into radio buttons.
--
-- The group is not drawn and does not take up any space. The toggles that belong
-- to it can be added anywhere.
---@return ToggleGroup
function Canvas:add_toggle_group() end

-- Add a button to this object.
--  content: The label for the button.
--  visible: Whether the button is visible.
---@param content string
---@param visible boolean
---@return Button
function Canvas:add_button(content, visible) end

-- Remove the UI object.
function Canvas:remove() end

-- A control for choosing one of a list of options, which are shown when it is clicked.
-- Added to a `UI.Canvas` or a `UI.Panel`.
---@class Dropdown
-- The options that the dropdown offers.
--
-- Setting the options resets the selection to the first of them, or to nothing
-- when the list is empty.
---@field options string[]
-- The position in `UI.Dropdown.Options` of the option that is chosen.
--
-- Zero while the dropdown has no options, as there is nothing to choose.
---@field selected_index integer
-- Whether the chosen option has been changed.
--
-- This property is set to true when the user chooses an option, and not when a
-- client chooses one.
-- A client script should reset the property to false in order to detect subsequent changes.
---@field changed boolean
-- Whether the control responds to the user.
--
-- A control that is not interactable is drawn grayed out and ignores the user,
-- but is still visible. Set its visibility to false to hide it instead.
---@field interactable boolean
-- The color the control is tinted with. White, the default, leaves the control drawn
-- as the skin has it.
--
-- The tint multiplies the sprite the control is drawn with, in every state, so
-- a control can show a state of its own, an engaged autopilot for instance, by
-- color. It is applied to the part of the control that responds to the user:
-- the body of a button, dropdown or input field, the box of a toggle, and the
-- handle of a slider. A control's label is tinted through the color of its
-- text.
---@field color ColorRGBA
-- A short piece of text shown beside the pointer while it rests on the
-- control. Empty, the default, shows nothing.
---@field tooltip string
-- The rect transform for the UI object.
---@field rect_transform RectTransform
-- How much space the UI object asks a layout for.
--
-- Only has an effect when the object is in a panel that has a layout. A canvas is
-- not inside a layout and does not have one.
---@field layout_element LayoutElement
-- Whether the UI object is visible.
--
-- This is the object's own setting, which is what it was last set to. An object is
-- only drawn when everything it is inside is visible as well, so an interface can
-- be built with its parts visible, inside a panel that is not, and shown all at
-- once by making that panel visible.
---@field visible boolean
local Dropdown = {}

-- Remove the UI object.
function Dropdown:remove() end

-- Arranges the elements of a panel automatically, so that they do not have to be
-- positioned one by one. See `UI.Panel.AddHorizontalLayout`,
-- `UI.Panel.AddVerticalLayout` and `UI.Panel.AddGridLayout`.
---@class Layout
-- The gap left between the elements, in pixels. A grid layout uses it in both
-- directions.
---@field spacing number
-- The gap left inside the edges of the panel.
---@field padding Padding
-- Where the elements are placed within the space the layout has to fill.
---@field child_alignment TextAnchor
-- The size of each cell of a grid layout, in pixels.
--
-- Only applies to a grid layout. Throws an exception for the other layouts, whose
-- elements are sized individually using their layout elements.
---@field cell_size [number, number]
-- What fixes the shape of a grid layout.
--
-- Only applies to a grid layout. Throws an exception for the other layouts.
---@field constraint GridConstraint
-- The number of columns or rows that `UI.Layout.Constraint` fixes, ignored when
-- the constraint is `UI.GridConstraint.Flexible`.
--
-- Only applies to a grid layout. Throws an exception for the other layouts.
---@field constraint_count integer
local Layout = {}

return krpc

