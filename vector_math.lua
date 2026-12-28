---@param a vec3
---@param b vec3
---@return vec3
function Add(a, b)
	return {a[1] + b[1], a[2] + b[2], a[3] + b[3]}
end

---@param a vec3
---@param b number
---@return vec3
function Scale(a, b)
	return {a[1] * b, a[2] * b, a[3] * b}
end

---@param a vec3
---@return number
function Len_sqaured(a)
	return a[1] ^ 2 + a[2] ^ 2 + a[3] ^ 2
end

---@param a vec3
---@return number
function Len(a)
	return math.sqrt(a[1] ^ 2 + a[2] ^ 2 + a[3] ^ 2)
end

---@param a vec3
---@return vec3
function Normalize(a)
	local len = Len(a)
	if len == 0 then
		return {0, 1, 0}
	end
	return Scale(a, 1 / len)
end

---@param a vec3
---@param b vec3
---@return number
function Dot(a, b)
	return a[1] * b[1] + a[2] * b[2] + a[3] * b[3]
end

---@param a vec3
---@param b vec3
---@return vec3
function Cross(a, b)
	return {
        a[2] * b[3] - a[3] * b[2],
        a[3] * b[1] - a[1] * b[3],
        a[1] * b[2] - a[2] * b[1],
    }
end
