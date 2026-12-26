-- Regression cases for #232 (a surviving value if-expression nil guard keeps its source polarity).
-- The polarity assertions are in style.luau (RD_survey_SV19 and RD232_*); these check behaviour.

--== RD232_guard_keeps_eq_call_order
-- The restored `~=` keeps the condition's evaluation position: the condition call runs first, then exactly one arm,
-- and a competing call after the if-expression stays after it. Distinct markers make any reordering visible
local log = {}
local function mark(tag, x)
	table.insert(log, tag)
	return x
end
local function tag(id)
	local r = if mark("cond", id) ~= nil then "v" .. tostring(mark("arm", id)) else mark("lit", "T")
	mark("side", 0)
	return r
end
local function flip(id)
	local r = if mark("cond", id) ~= nil then "v" .. tostring(mark("arm", id)) else "T"
	mark("side", 0)
	return r
end
print(tag(5), tag(nil), tag(false), table.concat(log, ","))
table.clear(log)
print(flip(5), flip(nil), flip(false), table.concat(log, ","))

--== RD232_nested_guard_inside_value_arm
-- An inner nil guard nested in a value if-expression keeps the normalized form; results are unchanged
local function tag(id, k)
	return if k then (if id ~= nil then tostring(id) else "n") else "k"
end
print(tag(1, true), tag(nil, true), tag(1, false))

--== RD232_guard_in_statement_condition
-- A nil guard used as a statement condition (truthiness context) is not rewritten. The nil-constant fallback keeps
-- the if-expression alive through simplifyCore (a `false` fallback would fold to `and` first)
local function tag(id)
	if (if id ~= nil then tostring(id) else nil) then
		return 1
	end
	return 2
end
local function pick(id)
	while if id ~= nil then id else nil do
		return "loop"
	end
	return "none"
end
print(tag(5), tag(nil), tag(false), pick(1), pick(nil))

--== RD232_guard_into_local_and_fold
-- A local value guard and an and / or fold of two guards keep their results
local function tag(id, w)
	local s = if id ~= nil then id .. "x" else 0
	local t = if id ~= nil then (if w ~= nil then w .. id else 1) else 1
	return s, t
end
print(tag("a", "b"))
print(tag("a", nil))
print(tag(nil, "b"))

--== RD232_mirror_guards
local function defaults(x)
	local a = if x == nil then 5 else x
	local b = if x ~= nil then x else 5
	local c = if nil == x then "a" else "b"
	local d = if nil ~= x then "b" else "a"
	print(a, b, c, d)
end
defaults(nil)
defaults(false)
defaults(0)

--== RD232_folded_less
local function f(x, y)
	return y or (if (if true then 1 else 0) < (if true then 2 else 0) then (if x == nil then 5 else x) else 9)
end
print(f(nil, false), f(false, false), f(42, false), f(nil, 7))

--== RD232_folded_neq
local function f(x, y)
	return if y then (if (not false and 1) ~= (not false and 2) then (if x == nil then 5 else x) else 9) else 0
end
print(f(nil, true), f(false, true), f(42, true), f(nil, false))

--== RD232_folded_local
local function f(x)
	local t = if x == nil then 5 else x
	local c1, c2 = 1, 2
	return if c1 ~= c2 then t else 9
end
print(f(nil), f(false), f(42))

--== RD232_folded_logical
local function f(x, y)
	return y or (if (if true then true else false) and (x == nil) then 5 else x)
end
local function g(x, y)
	return y or (if (if false then true else false) or (x == nil) then 5 else x)
end
print(f(nil, false), f(false, false), f(42, false))
print(g(nil, false), g(false, false), g(42, false))

--== RD232_nested_resolution
local function g(v)
	return v
end
local function f(x, y)
	local a = y or g(if x == nil then 5 else x)
	local b = y or g(if x ~= nil then x else 5)
	local c = y or g(if x == nil then 5 else 6)
	local d = y or g(if x ~= nil then 6 else 5)
	return a, b, c, d
end
print(f(nil, false))
print(f(false, false))
print(f(42, false))
print(f(nil, 7))

--== RD232_shared_guard_folds
local function f(a, b, c, x, y)
	local r = if a and b then 1 elseif x ~= nil then x else 5
	local s = if a or b then (if x ~= nil then x else 5) else 1
	local t = if a and b and c then 1 elseif x ~= nil then x else 5
	local u = a and x or (if y ~= nil then y else 5)
	local v = (true and (if x ~= nil then x else 5)) or y
	print(r, s, t, u, v)
end
f(false, false, true, nil, false)
f(true, false, true, false, nil)
f(false, true, false, 3, 4)
f(true, true, false, nil, 7)
f(true, true, true, 3, nil)

--== RD232_shared_guard_eq_folds
local function f(a, b, c, x, y)
	local r = if a and b then 1 elseif x == nil then 5 else x
	local s = if a or b then (if x == nil then 5 else x) else 1
	local t = if a and b and c then 1 elseif x == nil then 5 else x
	local u = a and x or (if y == nil then 5 else y)
	local v = (true and (if x == nil then 5 else x)) or y
	print(r, s, t, u, v)
end
f(false, false, true, nil, false)
f(true, false, true, false, nil)
f(false, true, false, 3, 4)
f(true, true, false, nil, 7)
f(true, true, true, 3, nil)

--== RD232_statement_guards
local function missing(x, y)
	local r = y
	if not r then r = if x == nil then 5 else x end
	print(r)
	local s = y
	if not s then s = if x ~= nil then x else 5 end
	print(s)
end
local function present(x, y)
	local t = y
	if t then t = if x == nil then 5 else x end
	print(t)
	local u = y
	if u then u = if x ~= nil then x else 5 end
	print(u)
end
local function folded(x, y)
	local v = y
	if not v then v = if 1 ~= 2 then (if x == nil then 5 else x) else 9 end
	print(v)
	local w = y
	if not w then w = if 1 ~= 2 then (if x ~= nil then x else 5) else 9 end
	print(w)
end
local function f(x, y)
	missing(x, y)
	present(x, y)
	folded(x, y)
end
f(nil, false)
f(nil, true)
f(false, true)
f(42, false)

--== RD232_folded_string_guards
local function a(x, p)
	return if p then (if true and x == nil then "a" else "b") else "c"
end
local function b(x, p)
	return if p then (if nil == nil then (if x == nil then "a" else "b") else "c") else "d"
end
print(a(nil, true), a(false, true), a(nil, false))
print(b(nil, true), b(false, true), b(nil, false))

--== RD232_folded_ne_mirrors
local function less(x, y)
	return y or (if (if true then 1 else 0) < (if true then 2 else 0) then (if x ~= nil then x else 5) else 9)
end
local function neq(x, y)
	return if y then (if (not false and 1) ~= (not false and 2) then (if x ~= nil then x else 5) else 9) else 0
end
local function pick(x)
	local t = if x ~= nil then x else 5
	local c1, c2 = 1, 2
	return if c1 ~= c2 then t else 9
end
local function both(x, y)
	return y or (if (if true then true else false) and (x ~= nil) then x else 5)
end
local function either(x, y)
	return y or (if (if false then true else false) or (x ~= nil) then x else 5)
end
local function check(x)
	print(less(x, false), neq(x, true), pick(x), both(x, false), either(x, false))
end
check(nil)
check(false)
check(42)

--== RD232_mirror_local_order
local function mark(x)
	print("mark", x)
	return x
end
local function f(x)
	local y = if mark(x) == nil then "def" else mark(x) .. "!"
	local z = if mark(x) ~= nil then mark(x) .. "!" else "def"
	print(y, z)
end
f("a")
f(nil)
