-- Works correctly with negative numbers
function mod(a, b)
	return ((a % b) + b) % b
end

function is_nan(a)
	return a ~= a
end

local tau = 2 * math.pi -- ~6.2832
local tau_inv = 1 / tau -- ~0.1592
local sqrt2 = math.sqrt(2) -- ~1.4142
local sqrt2_inv = 1 / sqrt2 -- ~0.7071

function orientation_to_angle(orientation)
	return (0.25 - orientation) * tau
end

function angle_to_orientation(angle)
	return 0.25 - angle * tau_inv
end

local atan2, cos, sin = math.atan2, math.cos, math.sin
-- For a desired 2D orientation, return the 3D orientation factor necessary to visually match it.
function project_2d_to_3d(o)
	local angle = orientation_to_angle(o)
	angle = atan2(sin(angle) * sqrt2, cos(angle))
	return mod(angle_to_orientation(angle), 1)
end

local tanh = math.tanh
function sigmoid(x, a, b, c)
	return a * sin(b * tanh(c * x))
end

---@param direction defines.direction
function dir_to_orient(direction)
	return direction / 16
end

---@alias vec2 {x: number, y: number}|{[1]: number, [2]: number}

vec2 = {}

-- Takes a position that might be either a two element array, or a table
-- with x and y keys, and returns a position with x and y keys.
---@param v vec2
---@return vec2
function vec2.ensure_xy(v)
	local new_v
	if v.x ~= nil then
		new_v = { x = v.x, y = v.y }
	else
		new_v = { x = v[1], y = v[2] }
	end
	return new_v
end

---@return vec2
function vec2.zero()
	return { x = 0, y = 0 }
end

---@param v1 vec2
---@param v2 vec2
---@return vec2
function vec2.add(v1, v2)
	v1, v2 = vec2.ensure_xy(v1), vec2.ensure_xy(v2)
	return { x = v1.x + v2.x, y = v1.y + v2.y }
end

---@param v1 vec2
---@param v2 vec2
---@return vec2
function vec2.sub(v1, v2)
	v1, v2 = vec2.ensure_xy(v1), vec2.ensure_xy(v2)
	return { x = v1.x - v2.x, y = v1.y - v2.y }
end

---@param v vec2
---@param s number
---@return vec2
function vec2.scale(v, s)
	v = vec2.ensure_xy(v)
	return { x = v.x * s, y = v.y * s }
end

---@param o RealOrientation
---@param len number?
---@return vec2
function vec2.from_orientation(o, len)
	local sinAngle = math.sin(o * math.pi * 2)
	local cosAngle = math.cos(o * math.pi * 2)

	return { x = sinAngle * (len or 1), y = -cosAngle * (len or 1) }
end

-- Rotates a vector by a given orientation
---@param v vec2
---@param o RealOrientation
---@return vec2
function vec2.orient(v, o)
	local sinAngle = math.sin(o * math.pi * 2)
	local cosAngle = math.cos(o * math.pi * 2)
	v = vec2.ensure_xy(v)
	local x = cosAngle * v.x - sinAngle * v.y
	local y = sinAngle * v.x + cosAngle * v.y

	return { x = x, y = y }
end

function vec2.length_squared(v)
	v = vec2.ensure_xy(v)
	return v.x * v.x + v.y * v.y
end

function vec2.length(v)
	v = vec2.ensure_xy(v)
	return math.sqrt(v.x * v.x + v.y * v.y)
end

---@param v1 vec2
---@param v2 vec2
---@return number
function vec2.distance_squared(v1, v2)
	v1, v2 = vec2.ensure_xy(v1), vec2.ensure_xy(v2)
	return (v1.x - v2.x) ^ 2 + (v1.y - v2.y) ^ 2
end

---@param v vec2
---@param position vec2
---@param direction defines.direction
function vec2.local_to_global(v, position, direction)
	return vec2.add(position, vec2.orient(v, dir_to_orient(direction)))
end

---@alias vec3 {x: number, y: number, z: number}|{[1]: number, [2]: number, [3]: number}
vec3 = {}

-- Takes a position that might be either a three element array, or a table
-- with x, y and z keys, and returns a position with x, y and z keys.
---@param v vec3
---@return vec3
function vec3.ensure_xyz(v)
	local new_v
	if v.x ~= nil then
		new_v = { x = v.x, y = v.y, z = v.z }
	else
		new_v = { x = v[1], y = v[2], z = v[3] }
	end
	return new_v
end

---@return vec3
function vec3.zero()
	return { x = 0, y = 0, z = 0 }
end

---@param v1 vec3
---@param v2 vec3
---@return vec3
function vec3.add(v1, v2)
	v1, v2 = vec3.ensure_xyz(v1), vec3.ensure_xyz(v2)
	return { x = v1.x + v2.x, y = v1.y + v2.y, z = v1.z + v2.z }
end

---@param v1 vec3
---@param v2 vec3
---@return vec3
function vec3.sub(v1, v2)
	v1, v2 = vec3.ensure_xyz(v1), vec3.ensure_xyz(v2)
	return { x = v1.x - v2.x, y = v1.y - v2.y, z = v1.z - v2.z }
end

---@param v vec3
---@param s number
---@return vec3
function vec3.scale(v, s)
	v = vec3.ensure_xyz(v)
	return { x = v.x * s, y = v.y * s, z = v.z * s }
end

-- Projects 3d position into MapPosition
---@param v vec3
---@return vec2
function vec3.project(v)
	v = vec3.ensure_xyz(v)
	return { x = v.x, y = v.y - (v.z * sqrt2_inv) } -- Z is subtracted because +Z is up, but +Y is down
end

-- Projects 3d position into MapPosition where the shadow would lie
---@param v vec3
---@return vec2
function vec3.project_shadow(v)
	v = vec3.ensure_xyz(v)
	return { x = v.x + (v.z * sqrt2_inv), y = v.y }
end

---@param v1 vec3
---@param v2 vec3
---@param f number
---@return vec3
function vec3.lerp(v1, v2, f)
	v1, v2 = vec3.ensure_xyz(v1), vec3.ensure_xyz(v2)
	return {
		x = v1.x * (1 - f) + v2.x * f,
		y = v1.y * (1 - f) + v2.y * f,
		z = v1.z * (1 - f) + v2.z * f,
	}
end

---@param v vec2
---@param z number?
---@return vec3
function vec3.from_vec2(v, z)
	v = vec2.ensure_xy(v)
	return { x = v.x, y = v.y, z = z or 0 }
end

-- Rotates a vector by a given orientation
---@param v vec3
---@param o RealOrientation
---@return vec3
function vec3.orient(v, o)
	local sinAngle = math.sin(o * math.pi * 2)
	local cosAngle = math.cos(o * math.pi * 2)
	v = vec3.ensure_xyz(v)
	local x = cosAngle * v.x - sinAngle * v.y
	local y = sinAngle * v.x + cosAngle * v.y

	return { x = x, y = y, z = v.z }
end

---@alias bb BoundingBox
bb = {}

---@param bb BoundingBox
---@return vec2
function bb.center(bb)
	local a = bb.left_top or bb[1]
	local b = bb.right_bottom or bb[2]
	return vec2.scale(vec2.add(a, b), 0.5)
end

---@param box bb
---@return bb
function bb.normalize_format(box)
	local a = box.left_top or box[1]
	local b = box.right_bottom or box[2]
	return { left_top = a, right_bottom = b }
end

---@param box bb
---@param o RealOrientation
---@return bb
function bb.orient(box, o)
	box = bb.normalize_format(box)
	local a = vec2.orient(box.left_top, o)
	local b = vec2.orient(box.right_bottom, o)
	local left = math.min(a.x, b.x)
	local right = math.max(a.x, b.x)
	local top = math.min(a.y, b.y)
	local bottom = math.max(a.y, b.y)
	return { left_top = { left, top }, right_bottom = { right, bottom } }
end

---@param box bb
---@return bb
function bb.local_to_global(box, position, direction)
	box = bb.orient(box, dir_to_orient(direction))
	return { left_top = vec2.add(box.left_top, position), right_bottom = vec2.add(box.right_bottom, position) }
end

-- TODO: not math

---Returns a new table with keys and values swapped.
---@param tbl table
---@return table
table.invert = function(tbl)
	local result = {}
	for k, v in pairs(tbl) do
		result[v] = k
	end
	return result
end
