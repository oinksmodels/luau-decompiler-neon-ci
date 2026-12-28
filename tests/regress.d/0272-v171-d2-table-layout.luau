--== R254_OPEN_dynamic_key_before_positionals
-- A split prefix has B 4, aux 5. Slot 4 must exist before key(4) runs,
-- but padding the first list after that store would erase its value.
local count = 0
local function key(k)
    count += 1
    return k
end
local function show(tag, t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    local n = 0
    for _ in ipairs(t) do
        n += 1
    end
    print(tag, #t, rawlen(t), n, tostring((next(t))), table.concat(keys, ","), count)
end
local function run(flag)
    local t = {{name = count, [key(4)] = flag, "a", "b", "c", draw = count, on = if flag then 8 else {id = 8}, false, off = nil, count}}
    show("first", t[1])
end
run(true)
run(false)

--== R272_split_zero_before_boundary
-- Zero occupies a hash node, not a list slot. Reserve all three slots
-- before the store at four triggers the boundary rehash.
local function run(flag)
    local t = {
        [0] = 1, "a", [4] = 4, kind = if flag then 1 else {id = 1},
        ["draw"] = function() return 1 end, nil, nil, h = 1, level = 2,
    }
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, rawlen(t), table.concat(keys, ","))
end
run(true)
run(false)

--== R272_split_negative_and_fractional_hash_keys
local function show(t)
    local keys = {}
    for k in pairs(t) do keys[#keys + 1] = tostring(k) end
    print(#t, rawlen(t), t[-1], t[1.5], table.concat(keys, ","))
end
local function run(flag)
    local a = {[-1] = 1, "a", [4] = 4, kind = if flag then 1 else {id = 1},
        ["draw"] = function() return 1 end, nil, nil, h = 1, level = 2}
    show(a)
    local b = {[1.5] = 1, "a", [4] = 4, kind = if flag then 1 else {id = 1},
        ["draw"] = function() return 1 end, nil, nil, h = 1, level = 2}
    show(b)
end
run(true)
run(false)

--== R254_nested_list_cut_by_side_effect
-- The final list is in the same block, but the inlined print can
-- materialize both constructors and the anonymous field stops rejoining.
local count = 0
local M = {}
function M.key(k) count += 1 return k end
local function side(v) print("s", v) return v end
local function run(flag, k)
    local outer = {
        first = M.key(0),
        {name = count, [M.key(k)] = flag, "a", "b", "c", q = side(1),
            ["draw"] = function() return 1 end, nil, "e", kind = 1, h = 2, level = 3},
    }
    local t = outer[1]
    local keys = {}
    for k2 in pairs(t) do keys[#keys + 1] = tostring(k2) end
    print(#t, rawlen(t), table.concat(keys, ","), count)
end
run(true, 4)
run(false, 4)

--== R254_partial_list_before_multi_use_temp
local count = 0
local M = {}
function M.key(k) count += 1 return k end
local function step() count += 1 return count end
local function dbl(f)
    local x = f()
    return x + x
end
local function run(flag, k)
    local t = {name = count, [M.key(k)] = flag, "a", "b", "c", q = dbl(step),
        ["draw"] = function() return 1 end, nil, "e", kind = 1, h = 2, level = 3}
    local keys = {}
    for key in pairs(t) do keys[#keys + 1] = tostring(key) end
    print(#t, rawlen(t), table.concat(keys, ","), count, t.q, t[4], t[5])
end
run(true, 4)
run(false, 4)

--== R272_split_boundary_and_dynamic_slot
-- Vary the key at runtime: a write into the gap, the boundary that can
-- rehash the array, and a slot overwritten by the first list.
local function tail(...) return ... end
local function run(flag, k)
    local t = {inner = {d = flag and 2 or nil, [true] = nil, [4] = false, [k] = "keep", k,
        z = if flag then 3 else {id = 3}, c = false, function() return 1 end, tail()}}
    local inner = t.inner
    local keys = {}
    for key in pairs(inner) do keys[#keys + 1] = tostring(key) end
    print(#inner, rawlen(inner), inner[1], type(inner[2]), inner[3], inner[4], inner.d, inner.c, type(inner.z), table.concat(keys, ","))
end
run(true, 3)
run(false, 4)
run(false, 1)

--== R254_r5_2313521_nested_key_before_list
local count, log, a = 0, {}, tonumber("3")
local function K(v) return v end
local function key(k) count += 1 return k end
local function show(t)
    local keys = {}
    for k, v in pairs(t) do
        local ty = type(v)
        keys[#keys + 1] = tostring(k) .. "=" .. (if ty == "table" or ty == "function" then ty else tostring(v))
    end
    print(#t, rawlen(t), tostring((next(t))), table.concat(keys, ","), count)
end
local function run(flag, ...)
    local t = {{[1] = select("#", ...), [2] = tostring(8), [3] = K(a), name = #log,
        [false] = if flag then nil else 8, if flag then nil else 7, off = if flag then nil else 5,
        K(a), pos = function() return 1 end, c = count, id = count, count, [9] = a},
        inner = {[key(5)] = flag and 4 or nil, [true] = false, a, count, off = function() return 1 end,
            draw = if flag then 1 else {id = 1}, nil}}
    show(t[1])
    show(t.inner)
end
run(true, 1, nil, 3)
run(false)

--== R254_r5_2312921_indexed_prefix_and_open_tail
local count, log, a = 0, {}, tonumber("3")
local cfg = {n = 1}
local function K(v) return v end
local function key(k) count += 1 return k end
local function tail(...) return ... end
local function show(t)
    local keys = {}
    for k, v in pairs(t) do
        keys[#keys + 1] = tostring(k) .. "=" .. (if type(v) == "table" then "table" else tostring(v))
    end
    print(#t, rawlen(t), tostring((next(t))), table.concat(keys, ","), count)
end
local function run(flag, ...)
    local t = {{[1] = {6}, [2] = if flag then nil else 5, [3] = "s5", [4] = a, [5] = K(a),
        if flag then nil else 5, e = {3}, [2] = flag and 2 or nil, x = if flag then nil else 6,
        cfg.n, [true] = #log, [5] = a},
        inner = {"s1", if flag then nil else 9, [true] = if flag then nil else 9, x = if flag then nil else 6,
            [key(4)] = missing, hp = count, [key('name')] = "s9", tail(...)}}
    show(t[1])
    show(t.inner)
end
run(true, 1, nil, 3)
run(false)

--== R254_r5_2301225_dynamic_and_boundary_before_list
local count, a = 0, tonumber("3")
local function key(k) count += 1 return k end
local function tail(...) return ... end
local function run(flag, ...)
    local t = {inner = {[key('kind')] = 9, [3] = a, false, id = "s8", [key(1)] = if flag then 9 else {id = 9},
        x = select("#", ...), tail(...)}}
    local keys = {}
    for k, v in pairs(t.inner) do
        keys[#keys + 1] = tostring(k) .. "=" .. (if type(v) == "table" then "table" else tostring(v))
    end
    print(#t.inner, rawlen(t.inner), tostring((next(t.inner))), table.concat(keys, ","), count)
end
run(true, 1, nil, 3)
run(false)

--== R272_r10_dead_loop_mixed_reservation
-- Seeds 151, 168 and 10643: the optimizer drops an array store counted
-- by TableShape. A dummy hash key then competes with the surviving names.
local flag = false
local out = {}
local t = {}
out[1] = t
t.kind = 1
t.h = 2
t.level = 3
for i = 1, 5 do if flag then t[i] = i end end
local keys = {}
for k in pairs(out[1]) do keys[#keys + 1] = tostring(k) end
print(#t, rawlen(t), table.concat(keys, ","))

--== R272_r10_reassigned_mixed_reservation
-- Seeds 182 and 1000830: only the second table gets the array stores.
local out = {}
do
    local t = {}
    out[1] = t
    t.kind = 1
    t.h = 2
    t.level = 3
    t = {}
    out[2] = t
    out[3] = function() for i = 1, 3 do t[i] = i end end
end
out[3]()
for i = 1, 2 do
    local keys = {}
    for k in pairs(out[i]) do keys[#keys + 1] = tostring(k) end
    print(#out[i], rawlen(out[i]), table.concat(keys, ","))
end

--== R10_1206330_captured_named_prefix_no_replay
local out = {}
local flag = false
local n = 3
local function mk(x) return function() for i = 1, n do x[i] = i end end end
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local function make()
	local t = {}
	t.data = n t.key = 1 t.flag = 2 t.w = flag
	local function put() t.data = 1 end
	t["z"] = 3
	out[#out + 1] = function() t.z = 3 end
	local function put() t.w = true for i = 1, n do t[i] = i end end
	out[#out + 1] = put
	local function put() for i = 1, 3 do t[(i)] = i end t.key = 1 for i = 1, 3 do t[(i)] = i end end
	put()
	return t
end
out[#out + 1] = make()
out[#out + 1] = make()
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R10_1214368_captured_named_prefix_unrolled_loop
local out = {}
local flag = true
local n = 3
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	t.title = 2 t.data = 1 t.count = 1 t.flag = true
	local function put() t.score = 1 t.flag = n end
	t.score = n
	t[(2)] = 2
	out[#out + 1] = function() for i = 1, n do t[i] = i end t["title"] = 2 for i = 1, 4 do t[(i)] = i end end
	out[#out + 1] = t
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end
