--== R272V_forin_rebinds_table_register
-- v17.1 D1 (Shape 5): the generic loop's variable v reuses the register of `info` from the `do` block. The
-- store walk stopped only at assignments, so `v.size` / `v.info` counted as stores of `info`: five keys over-predicted
-- its hash part, `title` was bracketed and the order changed (failed normal / roblox O1-O2 on 5f9573b).
local list = {{}, {}}
do
    local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
    local info = {}
    list[3] = info
    info.count = a + b
    info.index = c
    info.title = d
end
for _, v in list do
    v.size = function() return 1 end
    v.info = function() return 2 end
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_forin_rebinds_values
-- v17.1 D1 (Shape 5): the same with non-closure values (control; passed on 5f9573b).
local list = {{}, {}}
do
    local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
    local info = {}
    list[3] = info
    info.count = a + b
    info.index = c
    info.title = d
end
for _, v in list do
    v.size = true
    v.info = false
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_fornum_rebinds_control
-- v17.1 D1 (Shape 5): a numeric loop over the same layout (control).
local list = {{}, {}}
do
	local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
	local info = {}
	list[3] = info
	info.count = a + b
	info.index = c
	info.title = d
end
for i = 1, 2 do
	local v = list[i]
	v.size = function() return 1 end
	v.info = function() return 2 end
end
for _, v in list do
	local o = {} for k in pairs(v) do o[#o+1] = k end
	print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_forin_seed1717_0
-- v17.1 D1 (Shape 5): f6_search.py key set title/count/owner/size/h on the new seed 1717, in the audit's
-- register layout (failed normal / roblox O1-O2 on 5f9573b).
local list = {{}, {}}
do
	local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
	local info = {}
	list[3] = info
	info.title = a + b
	info.count = c
	info.owner = d
end
for _, v in list do
	v.size = function() return 1 end
	v.h = function() return 2 end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ' '), #v, rawlen(v)) end

--== R272V_forin_seed1717_1
-- v17.1 D1 (Shape 5): f6_search.py key set key/title/z/parent/info on the new seed 1717, in the audit's
-- register layout (failed normal / roblox O1-O2 on 5f9573b).
local list = {{}, {}}
do
	local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
	local info = {}
	list[3] = info
	info.key = a + b
	info.title = c
	info.z = d
end
for _, v in list do
	v.parent = function() return 1 end
	v.info = function() return 2 end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ' '), #v, rawlen(v)) end

--== R272V_forin_seed1717_2
-- v17.1 D1 (Shape 5): f6_search.py key set id/flag/state/level/type on the new seed 1717, in the audit's
-- register layout (failed normal / roblox O1-O2 on 5f9573b).
local list = {{}, {}}
do
	local a, b, c, d = #list, #list + 1, #list + 2, #list + 3
	local info = {}
	list[3] = info
	info.id = a + b
	info.flag = c
	info.state = d
end
for _, v in list do
	v.level = function() return 1 end
	v.type = function() return 2 end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ' '), #v, rawlen(v)) end

--== R272V_sibling_ifs_in_loop
-- v17.1 D1 (Shape 4): a loop back edge spans both webs, so reassignKind gave up and padded the first table (`_ = nil`)
-- although the printer declares a fresh local or the first one's block has ended (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
    if i > 0 then
        local info = {}
        list[#list + 1] = info
        info.kind = "a"
        info.level = i
        info.label = true
    end
    if i > 1 then
        local info = {}
        list[#list + 1] = info
        info.name = "b"
        info.size = i
    end
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_do_blocks_in_loop
-- v17.1 D1 (Shape 4): a loop back edge spans both webs, so reassignKind gave up and padded the first table (`_ = nil`)
-- although the printer declares a fresh local or the first one's block has ended (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
    do
        local info = {}
        list[#list + 1] = info
        info.type = "a"
        info.kind = i
        info.level = true
    end
    local other = {}
    list[#list + 1] = other
    other.name = "b"
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_control_single_table_in_loop
-- v17.1 D1 (Shape 4): control: one table per iteration (passed on 5f9573b).
local list = {}
for i = 1, 3 do
    local info = {}
    list[#list + 1] = info
    info.kind = "a"
    info.level = i
    info.label = true
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_loopshapes_do_in_while
-- v17.1 D1 (Shape 4): pairs_model/loopshapes.luau (failed normal / roblox on 5f9573b).
local out = {}
local function show() for _, t in ipairs(out) do local r = {} for k in pairs(t) do r[#r + 1] = k end print(table.concat(r, " ")) end end
local i = 0
while i < 3 do
    i += 1
    do
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    end
    local u = {}
    out[#out + 1] = u
    u.name = "b"
end
show()

--== R272V_loopshapes_do_in_repeat
-- v17.1 D1 (Shape 4): pairs_model/loopshapes.luau (failed normal / roblox on 5f9573b).
local out = {}
local function show() for _, t in ipairs(out) do local r = {} for k in pairs(t) do r[#r + 1] = k end print(table.concat(r, " ")) end end
local i = 0
repeat
    i += 1
    do
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    end
    local u = {}
    out[#out + 1] = u
    u.name = "b"
until i >= 3
show()

--== R272V_loopshapes_sibling_ifs_in_for
-- v17.1 D1 (Shape 4): pairs_model/loopshapes.luau (failed normal / roblox on 5f9573b).
local out = {}
local function show() for _, t in ipairs(out) do local r = {} for k in pairs(t) do r[#r + 1] = k end print(table.concat(r, " ")) end end
for i = 1, 3 do
    if i > 0 then
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    end
    if i > 1 then
        local u = {}
        out[#out + 1] = u
        u.name = "b"
    end
end
show()

--== R272V_loopshapes_ctl_if_else_in_for
-- v17.1 D1 (Shape 4): pairs_model/loopshapes.luau (failed normal / roblox on 5f9573b).
local out = {}
local function show() for _, t in ipairs(out) do local r = {} for k in pairs(t) do r[#r + 1] = k end print(table.concat(r, " ")) end end
for i = 1, 3 do
    if i > 1 then
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    else
        local u = {}
        out[#out + 1] = u
        u.name = "b"
    end
end
show()

--== R272V_loop_then_store_through_other_local
-- v17.1 D1 (Shape 4): pairs_model/loopstore.luau (failed normal / roblox on 5f9573b).
local list = {{}, {}, {}}
local out = {}
for i = 1, 3 do
    do
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    end
    local obj = list[i]
    obj.seen = true
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "))
end

--== R272V_ifelse_branches_in_loop
-- v17.1 D1 (Shape 4): pairs_model/reuse_shapes.luau (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 4 do
    if i % 2 == 0 then
        local entry = {}
        list[#list + 1] = entry
        entry.kind = "a"
        entry.level = i
        entry.label = true
    else
        local entry = {}
        list[#list + 1] = entry
        entry.name = "b"
        entry.size = i
    end
end
for _, v in list do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_second_local_in_loop_becomes_reassignment
-- v17.1 D1 (Shape 4): without debug info `local u = {}` used to print as `tbl2 = {}` on the first table's local, so
-- TableShape credited its stores to the first literal (failed normal / roblox O1g0-O2g1 on 5f9573b). Now the loop-
-- confined second table gets its own `local` declaration (Printer.loopTableSplit) with dotted stores.
local out = {}
for i = 1, 3 do
    do
        local t = {}
        out[#out + 1] = t
        t.kind = "y"
    end
    local u = {}
    out[#out + 1] = u
    u.w = 1
    u.name = 2
    u.x = 3
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_pad3_sibling_ifs_0
-- v17.1 D1 (Shape 4): order_search.py `{_ = nil, _ = nil, _ = nil}` key set type/kind/label on the new
-- seeds 2929 / 6061 (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
	if i > 0 then
		local t = {}
		list[#list + 1] = t
		t.type = i
		t.kind = 2
		t.label = 3
	end
	if i > 1 then
		local u = {}
		list[#list + 1] = u
		u.name = 4
	end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_do_in_repeat_0
-- v17.1 D1 (Shape 4): the same key set, a `do` block in a repeat loop (failed normal / roblox on 5f9573b).
local list = {}
local n = 0
repeat
	n += 1
	do
		local t = {}
		list[#list + 1] = t
		t.type = n
		t.kind = 2
		t.label = 3
	end
	local u = {}
	list[#list + 1] = u
	u.name = 4
until n >= 3
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_sibling_ifs_1
-- v17.1 D1 (Shape 4): order_search.py `{_ = nil, _ = nil, _ = nil}` key set owner/label/size on the new
-- seeds 2929 / 6061 (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
	if i > 0 then
		local t = {}
		list[#list + 1] = t
		t.owner = i
		t.label = 2
		t.size = 3
	end
	if i > 1 then
		local u = {}
		list[#list + 1] = u
		u.name = 4
	end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_do_in_repeat_1
-- v17.1 D1 (Shape 4): the same key set, a `do` block in a repeat loop (failed normal / roblox on 5f9573b).
local list = {}
local n = 0
repeat
	n += 1
	do
		local t = {}
		list[#list + 1] = t
		t.owner = n
		t.label = 2
		t.size = 3
	end
	local u = {}
	list[#list + 1] = u
	u.name = 4
until n >= 3
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_sibling_ifs_2
-- v17.1 D1 (Shape 4): order_search.py `{_ = nil, _ = nil, _ = nil}` key set type/z/kind on the new
-- seeds 2929 / 6061 (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
	if i > 0 then
		local t = {}
		list[#list + 1] = t
		t.type = i
		t.z = 2
		t.kind = 3
	end
	if i > 1 then
		local u = {}
		list[#list + 1] = u
		u.name = 4
	end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_do_in_repeat_2
-- v17.1 D1 (Shape 4): the same key set, a `do` block in a repeat loop (failed normal / roblox on 5f9573b).
local list = {}
local n = 0
repeat
	n += 1
	do
		local t = {}
		list[#list + 1] = t
		t.type = n
		t.z = 2
		t.kind = 3
	end
	local u = {}
	list[#list + 1] = u
	u.name = 4
until n >= 3
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_sibling_ifs_3
-- v17.1 D1 (Shape 4): order_search.py `{_ = nil, _ = nil, _ = nil}` key set x/h/z on the new
-- seeds 2929 / 6061 (failed normal / roblox on 5f9573b).
local list = {}
for i = 1, 3 do
	if i > 0 then
		local t = {}
		list[#list + 1] = t
		t.x = i
		t.h = 2
		t.z = 3
	end
	if i > 1 then
		local u = {}
		list[#list + 1] = u
		u.name = 4
	end
end
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_pad3_do_in_repeat_3
-- v17.1 D1 (Shape 4): the same key set, a `do` block in a repeat loop (failed normal / roblox on 5f9573b).
local list = {}
local n = 0
repeat
	n += 1
	do
		local t = {}
		list[#list + 1] = t
		t.x = n
		t.h = 2
		t.z = 3
	end
	local u = {}
	list[#list + 1] = u
	u.name = 4
until n >= 3
for _, v in list do local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v)) end

--== R272V_same_local_reassigned_in_loop
-- v17.1 D1 (Shape 4): control: a real reassignment of the same local in the loop body.
local list = {}
for i = 1, 3 do
	local t = {}
	list[#list + 1] = t
	t.kind = i
	if i > 1 then
		t = {}
		list[#list + 1] = t
	end
	t.level = i
	t.label = true
end
for _, v in list do
	local o = {} for k in pairs(v) do o[#o+1] = k end
	print(table.concat(o, " "), #v, rawlen(v))
end

--== R272V_loop_store_kept
-- v17.1 D1 control: dynamic loop stores keep their table's literal unpadded.
local function make()
	local t = {}
	t.c = 1
	for _, k in {"a", "b"} do
		t[k] = true
	end
	t.e = 2
	local keys = {}
	for k in pairs(t) do keys[#keys + 1] = tostring(k) end
	print(#t, table.concat(keys, ","))
end
make()

--== R272_nested_bracketed_store
-- v17.1 D1 (Shape 2): restored from c9332cc^. The parent's store walk now counts a nested function's identifier
-- stores through the upvalue (as TableShape does) and brackets those over the input's hash size.
-- #272 review: the nested `t["q"] = 3` is bracketed in the input, so TableShape did not count it (B 2, aux 4); the
-- printed `t.q = 3` would be counted. The old printer did not credit stores through an upvalue to `t` at all; Luau
-- does credit them, except in the input's bracket spelling, so the printer keeps exactly that store bracketed.
-- `put` is never called, so only the allocation decides the order. The second function reaches `t` through a
-- copy (MOVE) and has an unrelated table in a sibling closure (failed O2 on main).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t["q"] = 3 end
	return t, put
end
local t, put = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
print(type(put))

local function make2(flag)
	local t = {}
	t.c = 1
	t.a = 2
	local function other()
		local u = {}
		u.z = 1
		return u
	end
	local function put(v)
		local w = t
		if v then w["q"] = 3 end
	end
	return t, put, other
end
local t2, put2 = make2(false)
local keys2 = {}
for k in pairs(t2) do keys2[#keys2 + 1] = tostring(k) end
print(#t2, table.concat(keys2, ","))
print(type(put2))

--== R272_seeded_local_nested_store
-- v17.1 D1 (Shape 2): restored from c9332cc^ (failed normal / roblox O1g1-O2g2 on 5f9573b).
-- #272 review: a seeded empty local (`function t.c() end`) whose nested function stores `t["q"]` must not be
-- credited on the first pass (failed O1g1/O1g2/O2g1/O2g2 on main and on an earlier head of this fix).
local function make()
	local t = {}
	function t.c() end
	t.a = 2
	local function put(v) if v then t["q"] = 3 end end
	return t, put
end
local t, put = make()
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
print(type(put))

--== R272V_shape2_nested_bracketed
-- v17.1 D1 (Shape 2): the audit's minimal case (failed normal / roblox O1-O2 on 5f9573b).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t["q"] = 3 end
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

--== R272V_C3_named_string_key
-- v17.1 D1 (Shape 2): pairs_model/c3const.luau: `t[KEY]` with a constant local folds to SETTABLEKS "q" (failed normal / roblox O1-O2 on 5f9573b).
local KEY = "q"
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t[KEY] = 3 end
	return t, put
end
local t, put = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

--== R272V_C3_named_string_key_called
-- v17.1 D1 (Shape 2): pairs_model/c3const.luau: `t[KEY]` with a constant local folds to SETTABLEKS "q" (control).
local KEY = "q"
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t[KEY] = 3 end
	put()
	return t
end
local keys = {}
for k in pairs(make(false)) do keys[#keys + 1] = tostring(k) end
print(table.concat(keys, ","))

--== R272V_C3_same_function_control
-- v17.1 D1 (Shape 2): pairs_model/c3const.luau: `t[KEY]` with a constant local folds to SETTABLEKS "q" (control).
local KEY = "q"
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	t[KEY] = 3
	return t
end
local keys = {}
for k in pairs(make(false)) do keys[#keys + 1] = tostring(k) end
print(table.concat(keys, ","))

--== R272V_nested_bracket_seed1717
-- v17.1 D1 (Shape 2): generated on the new seed 1717 (failed normal / roblox on 5f9573b).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.title = 1
	t.flag = 2
	local function put() t["count"] = 3 end
	return t, put
end
local v = make(false)
local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v))

--== R272V_nested_bracket_seed8821
-- v17.1 D1 (Shape 2): generated on the new seed 8821 (failed normal / roblox on 5f9573b).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.type = 1
	t.data = 2
	local function put() t["z"] = 3 end
	return t, put
end
local v = make(false)
local o = {} for kk in pairs(v) do o[#o+1] = kk end print(table.concat(o, ','), #v, rawlen(v))

--== R272V_deep_nested_bracket
-- v17.1 D1 (Shape 2): the bracketed store is two functions deep, reached by re-capturing the upvalue
-- (failed normal / roblox O1-O2 on 5f9573b).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function outer()
		local function inner() t["q"] = 3 end
		return inner
	end
	return t, outer
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

--== R272V_needed_nested_dot
-- v17.1 D1 (Shape 2): one nested key is needed for the input's hash size (B 2 = c, x): `t.x` stays dotted
-- and only the excess `t["q"]` is bracketed.
-- review S1: `put` runs, so the trace shows x and q in the order the allocation gives them, and the fill
-- beyond the predicted hash size (a wrong B changes both the order and when q forces a rehash).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	local function put() t.x = 1 t["q"] = 3 end
	return t, put
end
local t, put = make(false)
local function trace()
	local keys = {}
	for k in pairs(t) do keys[#keys + 1] = tostring(k) end
	return table.concat(keys, ",")
end
print(#t, trace())
put()
print(#t, trace())
t.z, t.y = 5, 6
print(#t, trace())
-- review S2: the spelling itself (dotted x, bracketed q) is asserted in tests/style.luau (S272V_needed_nested_dot)

--== R272V_all_nested_dot
-- v17.1 D1 (Shape 2): control: an input `t.q` that TableShape counted stays dotted (B 3).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t.q = 3 end
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

--== R272V_duplicate_nested
-- v17.1 D1 (Shape 2): control: a nested store of a key the outer stores already name.
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t.a = 9 end
	put()
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) .. "=" .. tostring(t[k]) end
print(#t, table.concat(keys, ","))

--== R272V_nested_function_name
-- v17.1 D1 (Shape 2): control: `function t.f()` in a nested function keeps its debug name (review B8: checked by
-- debug.info, the upvalue path prints in the named form).
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() function t.f() return 1 end end
	put()
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","), t.f(), debug.info(t.f, "n"))

--== R272V_read_only_capture
-- v17.1 D1 (Shape 2): control: a read-only capture (S016_RD7 shape).
local function make()
	local Npc = {}
	Npc.kind = "npc"
	Npc.level = 3
	local function get() return Npc.kind, Npc.level, Npc.label end
	return Npc, get
end
local t, get = make()
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","), get())

--== R272V_bang_dynamic_numeric
-- v17.1 D1 (Shape 2): control: nested `t["!"]`, `t[k]` and `t[10]` stores are never identifier keys.
-- review S1: the traces are unsorted (order-sensitive), and an index 1 / 2 boundary checks the array part.
local function make(flag, k)
	local t = {}
	t.type = 1
	t.kind = 2
	t.label = 3
	local function put() t["!"] = 1 t[k] = 2 t[10] = 3 end
	if flag then put() end
	return t
end
for _, f in {false, true} do
	local t = make(f, "zz")
	local keys = {}
	for k in pairs(t) do keys[#keys + 1] = tostring(k) end
	print(#t, rawlen(t), table.concat(keys, ","))
	t[2] = true
	print(#t, rawlen(t))
	t[1] = true
	print(#t, rawlen(t))
end

--== R272V_called_nested_bracket
-- v17.1 D1 (Shape 2): control: the nested function is called, so the bracketed keys are inserted.
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t["q"] = 3 t["s"] = 4 end
	put()
	return t
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

--== R272V_compound_nested
-- v17.1 D1 (Shape 2): control: a nested compound store is never counted.
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t.a += 1 t["q"] = 3 end
	-- review S1: a key no other store names, in a function never called: counting the compound store would
	-- raise the predicted hash size (B 2 -> 3) and change the order of c, a
	local function bump() t.n += 1 end
	return t, put, bump
end
local t, put = make(false)
local function trace()
	local keys = {}
	for k in pairs(t) do keys[#keys + 1] = tostring(k) .. "=" .. tostring(t[k]) end
	return table.concat(keys, ",")
end
-- review S2: the two-key state before put() (a counted `t.n` gives B 2 -> 3 and reorders c, a); the compound
-- spelling itself is asserted in tests/style.luau (S272V_compound_nested)
print(#t, trace())
put()
print(#t, trace())

-- v17.1 D1 round 2: the PR #47 review repros (Astra B1-B8, Neon F2-F6).
--== R272V_review_B1_nested_numeric
local function make()
 local t={}
 local function put() t.name=1 t[(1)]=true end
 t[2]=true
 return t,put
end
local t,put=make() print(#t,rawlen(t),type(put))
--== R272V_review_B1b_nested_numeric_unparen
local function make()
 local t={}
 local function put() t.name=1 t[1]=true t[2]=true end
 t.x = 1
 return t,put
end
local t,put=make()
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t,rawlen(t),type(put),table.concat(keys, ","))
put()
print(#t,rawlen(t))
--== R272V_review_B1c_nested_fornum
local function make()
 local t={}
 local function fill(f) for i = 1, 4 do if f then t[i]=i end end end
 t.c = 1
 t.a = 2
 return t,fill
end
local t,fill=make()
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t,rawlen(t),table.concat(keys, ","))
fill(true)
print(#t,rawlen(t))
--== R272V_review_B2_merged_type_kind_label
local out = {}
for i = 1, 3 do
    do
        local t = {}
        out[#out + 1] = t
        t.kind = "y"
    end
    local u = {}
    out[#out + 1] = u
    u.type = 1
    u.kind = 2
    u.label = 3
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
--== R272V_review_B2_merged_w_name_x_while
-- v17.1 D1 round 3 (review S2: was a copy of second_local_in_loop_becomes_reassignment): the merged second local in
-- a while body after a do-block table, with a dynamic third key.
local out = {}
local i = 0
while i < 3 do
    i += 1
    do
        local t = {}
        out[#out + 1] = t
        t.kind = "y"
    end
    local u = {}
    out[#out + 1] = u
    u.w = 1
    u.name = 2
    u["x" .. i] = 3
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
--== R272V_review_F4_CE4_merged_same_keys
local out = {}
for i = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        t.w = 1; t.name = 2; t.x = 3
    end
    local u = {}
    out[#out + 1] = u
    u.w = 1; u.name = 2; u.x = 3
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
--== R272V_review_F4_C18_merged_captured
local out, fns = {}, {}
for i = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        t.kind = "y"
    end
    local u = {}
    out[#out + 1] = u
    u.w = 1; u.name = 2; u.x = 3
    fns[#fns + 1] = function() u["q"] = 3 end
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
-- review S2: the escaping closures run, so the captured tables' later contents are observed too
for _, f in fns do f() end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
--== R272V_review_B3a_repeat_shadows_old
local function make(test,flag)
 local save
 do
  local old={}
  for i=1,4 do if flag then old[i]=i end end
  old.count=1 old.index=2 old.title=3 save=old
 end
 repeat
  local t={}
 until test(function() function t.f() end function t.g() end end)
 return save
end
local t=make(type,false)
t.size=true t.info=true
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_review_B3b_repeat_body_local
local function make(test, flag)
 local save
 repeat
  local t = {}
  for i=1,4 do if flag then t[i]=i end end
  t.c=1 t.a=2
  save=t
 until test(function() t["q"]=3 end)
 return save
end
local t=make(type,false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_review_B4_shared_cap
local function cap(x) return function() x.q=3 end end
local function make(flag)
 local t={}
 for i=1,4 do if flag then t[i]=i end end
 t.c=1 t.a=2
 local p=cap(t)
 local u={}
 for i=1,4 do if flag then u[i]=i end end
 u.c=1 u.a=2 u.q=3
 local q=cap(u)
 return t,p,u,q
end
-- review S2: both escaping closures run; t and u are observed before and after (u.q is already present)
local t,p,u,q=make(false)
local function trace(x)
 local keys = {}
 for k in pairs(x) do keys[#keys + 1] = tostring(k) end
 return table.concat(keys, ",")
end
print(#t, trace(t), #u, trace(u))
p() q()
print(#t, trace(t), #u, trace(u))
--== R272V_review_B4b_shared_cap_one_site
local function cap(x) return function() x.q=3 end end
local function make(flag)
 local t={}
 for i=1,4 do if flag then t[i]=i end end
 t.c=1 t.a=2
 local p=cap(t)
 local u={}
 for i=1,4 do if flag then u[i]=i end end
 u.c=1 u.a=2 u.q=3
 local q=type(u)
 return t,p,u,q
end
local t=make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_review_B5_buffered_iife
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() local function helper(x) x.q=1 return 7 end local u={id=missing,tag=helper(t),[2]=9} return u end
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_review_B8_named_debug_info_deep
-- v17.1 D1 round 3 (review S2: was a copy of nested_function_name): the named form through two upvalue levels and a
-- method, checked by debug.info.
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put()
		local function inner() function t.f() return 1 end function t:g() return self == t end end
		inner()
	end
	put()
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","), t.f(), debug.info(t.f, "n"), t:g(), debug.info(t.g, "n"))
--== R272V_review_F3_B7_do_then_if_fresh
local out = {}
for i = 1, 3 do
    do
        local t = {}
        out[#out + 1] = t
        t.type = "a"
        t.kind = i
        t.level = true
    end
    if i > 1 then
        local u = {}
        out[#out + 1] = u
        u.name = "b"
        u.size = i
    end
end
for _, v in out do
    local o = {} for k in pairs(v) do o[#o+1] = k end
    print(table.concat(o, " "), #v, rawlen(v))
end
--== R272V_review_F6_anon_closure_bracket
local function make()
	local t = {}
	function t.c() return 1 end
	function t.a() return 2 end
	local function put() t["q"] = function() return 3 end end
	return t, put
end
local t = make()
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_review_F6b_multi_target
local function make(flag)
	local t = {}
	for i = 1, 4 do if flag then t[i] = i end end
	t.c = 1
	t.a = 2
	local function put() t.c, t["q"] = function() end, 4 end
	return t, put
end
local t = make(false)
local keys = {}
for k in pairs(t) do keys[#keys + 1] = tostring(k) end
print(#t, table.concat(keys, ","))

-- v17.1 D1 round 3: the PR #47 v2 review repros (Astra B1-B4, Neon R2-F1 / R2b / R2-F2).
--== R272V_v3_A1_captured_loop_index
local function make()
 local t={}
 local put
 for i=1,2 do put=function() t.name=1 t[(i)]=true end end
 t[2]=true
 return t,put
end
local t,put=make() print(#t,rawlen(t),type(put))
--== R272V_v3_A2_t10_type_kind_label
-- Forced fails O1g1, O1g2, O2g1, O2g2 on v16j, 5f9573b and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local function make()
 local t={}
 local function put() t[10]=3 end
 t.type=1 t.kind=2 t.label=3
 return t,put
end
local t,put=make()
local keys={} for k in pairs(t) do keys[#keys+1]=k end
print(table.concat(keys,","), #t,rawlen(t),type(put))
--== R272V_v3_R2_nested_t10_out
-- Forced fails O1g0-O2g2 on v16j, 5f9573b and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = "a"; t.kind = 1; t.level = true
    local function put() t[10] = 3 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(#t, table.concat(ks, ","))
--== R272V_v3_R2b_nested_dyn_fornum
-- Forced fails O1g0-O2g2 on v16j, 5f9573b and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function make(n)
    local t = {}
    out[#out + 1] = t
    t.type = "a"; t.kind = 1; t.level = true
    local function put() for i = 1, n do t[i] = i end end
    return t, put
end
local t, put = make(5)
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(#t, table.concat(ks, ","))
put()
print(#t, rawlen(t))
--== R272V_v3_A3_closure_only_suffix
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.c=1 t.a=2
 t={}
 out[#out+1]=function() t["q"]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end
--== R272V_v3_P2c_closure_in_target_key
local function make(flag)
 local t = {}
 for i = 1, 4 do if flag then t[i] = i end end
 t.c = 1
 t.a = 2
 local sink = {}
 sink[function() t["q"] = 3 end] = 1
 return t
end
local t = make(false)
local keys = {} for k in pairs(t) do keys[#keys+1] = tostring(k) end
print(#t, table.concat(keys, ","))
--== R272V_v3_nested_t1_bounded_loop_upval
local function make()
 local t={}
 local fns={}
 for i=1,2 do fns[i]=function() t[i]=true end end
 t.name=1
 return t,fns
end
local t,fns=make() print(#t,rawlen(t),#fns)
fns[1]() fns[2]() print(#t, rawlen(t))
--== R272V_v3_nested_t1_store_seq
local function make()
 local t={}
 local function put() t[1]=true t[2]=true end
 t.name=1
 return t,put
end
local t,put=make() print(#t,rawlen(t)) put() print(#t,rawlen(t))

--== R272V_v3_B4_chain_independent
local function make(flag)
 local t0={}
 for i=1,4 do if flag then t0[i]=i end end
 t0.c=1 t0.a=2
 return t0,function(flag)
  t0["q"]=3
 local t1={}
 for i=1,4 do if flag then t1[i]=i end end
 t1.c=1 t1.a=2
 return t1,function(flag)
  t1["q"]=3
 local t2={}
 for i=1,4 do if flag then t2[i]=i end end
 t2.c=1 t2.a=2
 return t2,function(flag)
  t2["q"]=3
 local t3={}
 for i=1,4 do if flag then t3[i]=i end end
 t3.c=1 t3.a=2
 return t3,function(flag)
  t3["q"]=3
   return nil
 end
 end
 end
 end
end
local f = make
local flag = false
for d = 0, 3 do
 local t, nf = f(flag)
 local keys={} for k in pairs(t) do keys[#keys+1]=tostring(k) end
 print(d, #t, table.concat(keys,","))
 f = nf
end

-- v17.1 D1 round 4: the PR #47 v3 review repros (Astra B1-B3, S1; Neon R3-F1 H4, R3-F2 H6 / H1 / H2).
--== R272V_v4_A_B1_loop_then_nested_1
local function make(flag)
 local t={}
 for i=1,2 do if flag then t[(i)]=true end end
 local function put() t.name=1 t[(1)]=true end
 t[2]=true
 return t,put
end
local t,put=make(false) print(#t,rawlen(t),type(put))
put() print(#t,rawlen(t))
--== R272V_v4_A_B2_nested_paren1_type_kind_label
-- Forced fails O1g1, O1g2, O2g1, O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local function make()
 local t={}
 local function put() t[(1)]=3 end
 t.type=1 t.kind=2 t.label=3
 return t,put
end
local t,put=make()
local keys={} for k in pairs(t) do keys[#keys+1]=k end
print(table.concat(keys,","), #t,rawlen(t),type(put))
put() print(#t, rawlen(t))
--== R272V_v4_A_B3_readonly_after_reassign
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end
--== R272V_v4_N_H4_inlined_twice_t10
-- Forced fails O1g0-O2g2 on v16j and O2g0-O2g2 on bd67929 and this fix alike: register-reassigned table, no size
-- prediction (#14).
--@ modes: normal roblox
local out = {}
local function mk(x) return function() x[10] = 3 end end
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local f1 = mk(t)
    local f2 = mk(t)
    return t, f1, f2
end
local t, f1, f2 = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(table.concat(ks, ","))
--== R272V_v4_N_H6_nested_t1_aux1
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[1] = 1 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(#t, rawlen(t), table.concat(ks, ","))
put() print(#t, rawlen(t))
--== R272V_v4_N_H1_outer_paren_loop_nested_t3
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function make(flag)
    local t = {}
    out[#out + 1] = t
    for i = 1, 2 do if flag then t[(i)] = i end end
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[3] = 3 end
    return t, put
end
local t, put = make(false)
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(#t, rawlen(t), table.concat(ks, ","))
--== R272V_v4_N_H2_nested_paren_t1
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[(1)] = 1 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end
print(#t, rawlen(t), table.concat(ks, ","))
--== R272V_v4_S1_forward_then_direct
local function make(flag)
 local t={}
 local function fwd() local function g() t[2]=true end return g end
 local a = fwd
 t[1]=true
 local b = fwd
 t.name=1
 return t,a,b
end
local t=make() print(#t,rawlen(t))

-- Round 5 (PR #47 v4 review): a shared function reached again whose first store predicted nothing (Astra B1),
-- and stores after an unknown-lifetime reassignment that cannot change the prediction (Astra B2), with a live control.
--== R272V_v5_A_B1_forward_revisit_pinned
-- Forced fails O2g0-O2g2 on bd67929 and this fix alike (v16j: O1g0-O2g2): register-reassigned table, no size
-- prediction (#14).
--@ modes: normal roblox
local function mk(x) return function() return function() x[2]=3 end end end
local t={}
A=mk(t)
t[1]=true
B=mk(t)
t.type=1 t.kind=2 t.label=3
local keys={} for k in pairs(t) do keys[#keys+1]=tostring(k) end
print(#t,rawlen(t),table.concat(keys,","))

--== R272V_v5_A_B1_direct_revisit
-- Forced fails O2g0-O2g2 on bd67929 and this fix alike (v16j: O1g0-O2g2): register-reassigned table, no size
-- prediction (#14).
--@ modes: normal roblox
local function mk(x) return function() x[2]=3 end end
local t={}
A=mk(t)
t[1]=true
B=mk(t)
t.type=1 t.kind=2 t.label=3
local keys={} for k in pairs(t) do keys[#keys+1]=tostring(k) end
print(#t,rawlen(t),table.concat(keys,","))

--== R272V_v5_A_B2_inert_suffix_t10
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t[10]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v5_A_B2_inert_suffix_type4
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t.type=4 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v5_A_B2_live_suffix_q
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t["q"]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

-- Round 6 (auditor shape_hunt on PR #47 v4/v5): a register-reassigned local whose later (nested) array stores are
-- this local's in TableShape: modeled in visit order and parenthesized, never padded.
--== AUD_S4434m_reassign_nested_array_fill
-- auditor shape_hunt seed 4434 (minimal): value/x/y/level on the first table, then the local is reassigned to a fresh {}
-- that a nested function fills (x, a numeric loop and a numeric store) and calls. PR #47 v4/v5 reserve
-- `{_ = nil, _ = nil, _ = nil}` for the FIRST table at O1g0-O2g2; v16j passes everything, main fails only O2 (#272 class).
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 2
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.value = true t.x = 2 t.y = 2 t.level = flag
	t = {}
	local function put() t.x = n for i = 1, 1 do t[(i)] = i end t[(2)] = 1 end
	put()
end
for _, v in out do local o = {} for k in pairs(v) do o[#o + 1] = tostring(k) end print(table.concat(o, ","), #v, rawlen(v)) end

--== AUD_SH_1307
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 3
local function mk(x) return function() x[(4)] = 1 end end
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.value = 1 t.kind = 1 t.h = flag
	t.kind = true
	t[11] = 1
	t = {}
	out[#out + 1] = function() t.value = "s" end
	out[#out + 1] = t
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_2831
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = true
local n = 2
local function mk(x) return function() for i = 1, n do x[i] = i end end end
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.parent = flag t.y = 1 t.flag = 2 t.type = true
	if flag then t.y = 1 end
	out[#out + 1] = function() return t end
	t = {}
	out[#out + 1] = t
	local function put() t.parent, t.y = 2, true t.y = 1 end
	put()
	out[#out + 1] = t
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_4434
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 2
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.value = true t.x = 2 t.y = 2 t.level = flag
	t["value"] = n
	t = {}
	out[#out + 1] = t
	local function put() t.x = n for i = 1, 1 do t[(i)] = i end t[(2)] = 1 end
	put()
	out[#out + 1] = t
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_7162
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 4
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.state = "s" t.count = flag t.level = 1 t.title = 2 t.kind = "s"
	out[#out + 1] = function() if flag then t.state = true end t.state = flag end
	t = {}
	out[#out + 1] = t
	out[#out + 1] = function() t[(2)] = 2 end
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_5189
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 3
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.level = 2 t.kind = 1 t.x = 2
	t.level, t.kind = true, 2
	for i = 1, n do t[i] = i end
	t = {}
	out[#out + 1] = t
	local function put() t.x, t.level = n, "s" t["kind"] = flag t["kind"] = 1 end
	out[#out + 1] = put
	out[#out + 1] = function() t[1] = true t.kind, t.kind = 3, n t[(3)] = 1 end
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_7626
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 5
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.state = true t.x = flag t.h = 1
	t[6] = n
	for i = 1, 4 do t[(i)] = i end
	out[#out + 1] = function() for i = 1, 1 do t[(i)] = i end t[2] = n end
	t = {}
	out[#out + 1] = function() if flag then t.state = "s" end t["state"] = flag end
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

-- Round 7 (PR #47 v6 review): keys stored after a write of unknown lifetime stay counted when the prefix is
-- bracketed (Astra B1, Neon R6-B1: a new key and the same key, direct and nested), and a store-free second write
-- (Astra B2).
--== R272V_v7_A_B1_direct_suffix_new_key
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.c=1 t.a=2
 out[#out+1]=function() t["z"]=5 end
 t={}
 out[#out+1]=function() return t end
 t["q"]=3
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v7_A_B1_direct_suffix_same_key
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.c=1 t.a=2
 out[#out+1]=function() t["q"]=5 end
 t={}
 out[#out+1]=function() return t end
 t["q"]=3
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v7_A_B1_nested_suffix_new_key
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.c=1 t.a=2
 out[#out+1]=function() t["z"]=5 end
 t={}
 out[#out+1]=function() t["q"]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v7_A_B1_nested_suffix_same_key
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.c=1 t.a=2
 out[#out+1]=function() t["q"]=5 end
 t={}
 out[#out+1]=function() t["q"]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v7_A_B2_second_write_store_free
-- Forced fails O1g0-O2g2 on v16j, bd67929 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
 t={}
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

-- Round 8 (PR #47 v7 review): prefix bracketing leaves room for the suffix's new key (Astra: two prefix keys
-- bracketed, three plus the suffix key still encode as B = 3).
--== R272V_v8_A_B1_three_keys_two_prefix_brackets
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 out[#out+1]=function() t["z"]=5 end
 out[#out+1]=function() t["w"]=6 end
 t={}
 out[#out+1]=function() return t end
 t["q"]=3
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

-- Round 9 (PR #47 v8 review): identifier keys stored after a second write are pinned and counted, not unknown
-- (Astra B1); a same-block debug local is a new local whatever captures r, and a suffix-only key of an empty
-- zero-size replacement can be bracketed (Astra B2).
--== R272V_v9_A_B1_second_write_repeated_prefix_key
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=function() t.type=9 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v9_A_B2_do_block_then_captured_local
local out={}
for i=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v9_same_local_suffix_only_keys
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t["q"]=3 t["j"]=4 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v9_direct_suffix_only_keys
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=t
 t["q"]=3 t["j"]=4
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v9_two_closures_suffix_only_keys
local out={}
for i=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local u={}
 out[#out+1]=function() u["q"]=3 end
 out[#out+1]=function() u["j"]=4 u["q"]=5 end
 out[#out+1]=u
end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

--== R272V_v9_second_write_repeated_and_new_keys
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=function() t.type=9 t.q=1 t.j=2 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end
  print(table.concat(keys,","))
 end
end

-- Round 10 (auditor shape_hunt2 on v9: seeds 7107, 7231, 7400): array stores after a second write join the ordered
-- events (suppressible while every literal written since predicts no array part); a replacement literal with items
-- predicts no array part.
--== AUD9_7231_array_store_after_third_write
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 out[#out+1]=t
 t={}
 out[#out+1]=function() t[(2)]=true end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_7231m_no_middle_out
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 t={}
 out[#out+1]=function() t[(2)]=true end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_7400_repeated_keys_after_second_write
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
local flag=true
local n=3
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=1 t.y=flag t.flag=2 t.type=3
 t={}
 out[#out+1]=function() t.parent=true t.flag=3 for i=1,2 do t[(i)]=i end end
 t={}
 out[#out+1]=t
 local function put() for i=1,n do t[i]=i end t.parent=flag end
 put()
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_SH2_7107
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 3
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.type = 2 t.owner = "s" t.size = 1
	out[#out + 1] = function() for i = 1, n do t[i] = i end t.type = n for i = 1, n do t[i] = i end end
	local function put() if flag then t.owner = n end end
	put()
	t = {}
	out[#out + 1] = function() return t end
	t = {}
	out[#out + 1] = t
	local function put() for i = 1, n do t[i] = i end end
	t = {}
	out[#out + 1] = function() t.level = true t.level = 2 end
	out[#out + 1] = t
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R272V_v10_array_replacement_after_second_write
-- Forced fails O1g0-O2g2 on v16j, bd6f5f5 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 out[#out+1]=t
 t={j,j}
 out[#out+1]=function() t[3]=true end
 out[#out+1]=t
end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v)
 end
end

--== R272V_v10_suffix_supplies_array_slot
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true
 t={}
 out[#out+1]=t
 t={}
 out[#out+1]=function() t[1]=true t[2]=true end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v, rawlen(v))
 end
end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v, rawlen(v))
 end
end

--== R272V_v10_loop_after_second_write_direct
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.a=1 t.b=2 t.c=3
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=t
 t={}
 for i=1,3 do t[i]=i end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v, rawlen(v))
 end
end

--== R272V_v10_sized_replacement_hash
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 out[#out+1]=function() return t end
 t={}
 t.q=1 t.j=2
 out[#out+1]=t
 t={}
 out[#out+1]=function() t[1]=1 t.z=3 end
 out[#out+1]=t
end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end
  print(table.concat(keys,","), #v, rawlen(v))
 end
end

-- Round 11 (PR #47 v10 reviews): suffix array stores fixed after a write that may predict an array part (Astra B3),
-- a suppression exact for the prefix alone and for all events (Astra B1, Neon B1a/B1c/Adv2c), a later write proven to
-- start another local ends the suffix (Astra B2), the fresh-debug-local proof only for a single register target and a
-- name uniqueName cannot have numbered (Astra S1/S2, Neon multi-target / a2), suffix-only keys bracketed with no
-- prefix key (Neon SF2).
--== R272V_v11_A_B1_form1_lengths
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 t={} out[#out+1]=t
 end
 local u={}
 out[#out+1]=function() u[(2)]=true end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_B1_form2_lengths
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 for i=1,2 do if j==9 then t[(i)]=i end end
 for i=1,3 do if j==9 then t[i]=i end end
 rawset(t,1,true) rawset(t,3,true)
 t={} out[#out+1]=t
 end
 local u={}
 out[#out+1]=function() u[(3)]=true end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_B2_valcap_then_sibling_local
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} out[#out+1]=function() return t end
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_B2_variant_out
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} out[#out+1]=t
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_B3_numeric_write_inert_array
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} out[#out+1]=function() return t end
 t=1 out[#out+1]=t
 t={} out[#out+1]=function() t[(2)]=3 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_S2_uniquename_t2
local t=type(1)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2["q"]=3 t2["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
print(t)

--== R272V_v11_N_multitarget_fresh_debug_local
local function pair() return {}, 1 end
local out = {}
for i = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3; t["z"] = 4
 end
 local u, v = pair()
 out[#out + 1] = function() u.q = 3; return v end
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_uniquename_a2
local a = 0
local out = {}
for i = 1, 2 do
 do
  local a = {}
  out[#out + 1] = a
  a.type = 1; a.kind = 2; a.label = 3; a["z"] = 4
 end
 local a2 = {}
 out[#out + 1] = function() a2.q = 3; return a end
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_B1a_suffix_array_valcap_split
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = function() u[2] = 20 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_B1c_suffix_array_two_slots
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = function() u[2] = 20; u[3] = 30 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_Adv2c_suffix_array_two_writes
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = u; u = {}
 out[#out + 1] = function() u[2] = 20 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_SF2_no_prefix_keys
local out = {}
for j = 1, 2 do
 local t = {}
 out[#out + 1] = t
 for i = 1, 2 do t[i] = i end
 t = {}
 out[#out + 1] = function() t["q"] = 3 end
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#x,rawlen(x)) end end

-- Round 12 (PR #47 v11 reviews): array suffix events checked strictly at both endpoints (Astra B1, Neon B1/B2), a
-- write with no capture or close since the previous one keeps the local (Neon B2/B3), `tree` is no numbering of `t`
-- (Astra B1), a close or capture in the write's own if arm splits it there (Astra B2, Neon B2), an inert fixed constant
-- stays and a later start after a fixed event is tried (Astra B3, Neon B3).
--== R272V_v12_A_B1_tree_lengths
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local tree={}
 out[#out+1]=function() tree[1]=1 tree[3]=3 tree[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B1_tree_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local tree={}
 out[#out+1]=function() tree.q=3 tree.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B1_tree_124
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local tree={}
 out[#out+1]=function() tree[1]=1 tree[2]=2 tree[4]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B2_arm_close_lengths
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 t={} if j==9 then out[#out+1]=function() return t end continue end
 end
 local u={}
 out[#out+1]=function() u[1]=1 u[3]=3 u[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B2_arm_close_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} if j==9 then out[#out+1]=function() return t end continue end
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B3_fixed_inert_4
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 t={} out[#out+1]=function() return t end
 t=1 out[#out+1]=t
 t={} out[#out+1]=function() t[(4)]=3 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_N_B1_P3b_dual_lengths
local t = 0
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  if false then t[1] = 1; t[2] = 2 end
  rawset(t, 2, true)
  if j > 0 then out[#out + 1] = function() return t end end
 end
 local t2 = {}
 out[#out + 1] = function() t2[1] = 10; t2[2] = 20 end
 out[#out + 1] = t2
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end print(table.concat(ks,","),#x,rawlen(x)) end end
print(t)

--== R272V_v12_N_B2_P2_prefix_exact
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  if j == 9 then t[1] = 1; t[2] = 2 end
  rawset(t, 2, true)
  if j > 0 then out[#out + 1] = function() return t end end
 end
 local u = math.abs(j)
 out[#out + 1] = u
 u = {}
 out[#out + 1] = function()
  u[3] = 30
  for k = 1, 2 do u[k] = k end
 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end print(table.concat(ks,","),#x,rawlen(x)) end end

--== R272V_v12_N_B3_P1H3_seen_start_fixed
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
for j = 1, 2 do
 local t = {}
 out[#out + 1] = t
 t.type = 1; t.kind = 2; t.label = 3
 if j == 9 then t[(1)] = 10 end
 rawset(t, 1, true)
 t = 1
 out[#out + 1] = t
 t = {}
 out[#out + 1] = function() t[2] = 20; t[1] = 10 end
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end print(table.concat(ks,","),#x,rawlen(x)) end end

-- Round 13 (PR #47 v12 reviews): a key named `order` (Astra B1), closures in assignment targets end a variable too
-- (Astra B2), `t12` is no numbering of `t1` and a name is numbered only when it may be taken (Astra B3, Opus
-- shape_hunt3), suffix visit order and fixed events on the actual suffix path (Astra S1), a nested local's split in an
-- if arm ends the variable (Neon B2).
--== R272V_v13_A_B1_order_prefix
local t={}
local out={t}
t.a=1
local function put() t["order"]=2 end
put()
local ks={} for k in pairs(t) do ks[#ks+1]=tostring(k) end
print(table.concat(ks,","),type(put),#out)

--== R272V_v13_A_B1_order_suffix
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2["order"]=3 t2["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_A_B2_target_key_lengths
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 out[function() return t end]=1
 end
 local t={}
 out[#out+1]=function() t[(1)]=1 t[(3)]=3 t[(2)]=2 end
end
for _,v in out do if type(v)=="table" then print(#v,rawlen(v)) end end

--== R272V_v13_A_B2_target_key_P3b
local t = 0
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  if false then t[1] = 1; t[2] = 2 end
  rawset(t, 2, true)
  out[function() return t end] = 1
 end
 local t = {}
 out[#out + 1] = function() t[1] = 10; t[2] = 20 end
 out[#out + 1] = t
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end print(table.concat(ks,","),#x,rawlen(x)) end end
print(t)

--== R272V_v13_S1_suffix_order_qj
local t=0
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2["q"]=3 t2["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
print(t)

--== R272V_v13_S1_suffix_order_jq
local t=0
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2["j"]=4 t2["q"]=3 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
print(t)

--== R272V_v13_S1_suffix_fixed_events
local t=0
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local t2={}
 for i=1,2 do t2[i]=i end
 out[#out+1]=function() t2[(3)]=3 t2[(1)]=1 end
 out[#out+1]=t2
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
print(t)

--== R272V_v13_V12_numbered_sibling_t_t2_lengths
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local t2={}
 out[#out+1]=function() t2[1]=1 t2[3]=3 t2[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_numbered_sibling_t_t2_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2.q=3 t2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_numbered_sibling_x1_x1_2_lengths
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local x1={}
 out[#out+1]=x1
 x1.type=1 x1.kind=2 x1.label=3
 if j==9 then x1[(1)]=1 end
 for i=1,2 do if j==9 then x1[i]=i end end
 rawset(x1,2,true)
 end
 local x1_2={}
 out[#out+1]=function() x1_2[1]=1 x1_2[3]=3 x1_2[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_SH3_18_repeat_t10_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local flag = false
local n = 4
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	do
		local t = {}
		out[#out + 1] = t
		t.x = "s" t.z = 3 t.level = "s"
		t.z = 2
	end
	local t10 = {}
	out[#out + 1] = function() t10["x"] = 2 t10["count"] = 2 end
	out[#out + 1] = function() t10["level"] = 2 t10.x = 3 t10.level, t10.z = n, 3 end
	out[#out + 1] = function() t10.data = n end
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R272V_v13_A_B2_target_key_capture
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 out[function() return t end]=1
 end
 local t={}
 out[#out+1]=function() t[(1)]=1 t[(3)]=3 t[(2)]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_A_B3_t1_t12
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t1={}
 out[#out+1]=t1
 t1.type=1 t1.kind=2 t1.label=3
 end
 local t12={}
 out[#out+1]=function() t12.q=3 t12.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_A_B3_t1_t1_2
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t1={}
 out[#out+1]=t1
 t1.type=1 t1.kind=2 t1.label=3
 end
 local t1_2={}
 out[#out+1]=function() t1_2.q=3 t1_2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_N_B2_nested_fresh_local
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 if j==9 then local other=1 out[#out+1]=other end
 local t={}
 out[#out+1]=function() t.q=3 t.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

-- Forced-only sorted-key twins of the 52 normal/roblox-scoped #14 cases above: forced mode loses only pairs order
-- there, so sorting the keys must make every other observable match.

--== R272V_v3_A2_t10_type_kind_label_forced_sorted
--@ modes: forced
local function make()
 local t={}
 local function put() t[10]=3 end
 t.type=1 t.kind=2 t.label=3
 return t,put
end
local t,put=make()
local keys={} for k in pairs(t) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
print(table.concat(keys,","), #t,rawlen(t),type(put))

--== R272V_v3_R2_nested_t10_out_forced_sorted
--@ modes: forced
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = "a"; t.kind = 1; t.level = true
    local function put() t[10] = 3 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(#t, table.concat(ks, ","))

--== R272V_v3_R2b_nested_dyn_fornum_forced_sorted
--@ modes: forced
local out = {}
local function make(n)
    local t = {}
    out[#out + 1] = t
    t.type = "a"; t.kind = 1; t.level = true
    local function put() for i = 1, n do t[i] = i end end
    return t, put
end
local t, put = make(5)
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(#t, table.concat(ks, ","))
put()
print(#t, rawlen(t))

--== R272V_v4_A_B2_nested_paren1_type_kind_label_forced_sorted
--@ modes: forced
local function make()
 local t={}
 local function put() t[(1)]=3 end
 t.type=1 t.kind=2 t.label=3
 return t,put
end
local t,put=make()
local keys={} for k in pairs(t) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
print(table.concat(keys,","), #t,rawlen(t),type(put))
put() print(#t, rawlen(t))

--== R272V_v4_A_B3_readonly_after_reassign_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v4_N_H4_inlined_twice_t10_forced_sorted
--@ modes: forced
local out = {}
local function mk(x) return function() x[10] = 3 end end
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local f1 = mk(t)
    local f2 = mk(t)
    return t, f1, f2
end
local t, f1, f2 = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(table.concat(ks, ","))

--== R272V_v4_N_H6_nested_t1_aux1_forced_sorted
--@ modes: forced
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[1] = 1 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(#t, rawlen(t), table.concat(ks, ","))
put() print(#t, rawlen(t))

--== R272V_v4_N_H1_outer_paren_loop_nested_t3_forced_sorted
--@ modes: forced
local out = {}
local function make(flag)
    local t = {}
    out[#out + 1] = t
    for i = 1, 2 do if flag then t[(i)] = i end end
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[3] = 3 end
    return t, put
end
local t, put = make(false)
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(#t, rawlen(t), table.concat(ks, ","))

--== R272V_v4_N_H2_nested_paren_t1_forced_sorted
--@ modes: forced
local out = {}
local function make()
    local t = {}
    out[#out + 1] = t
    t.type = 1; t.kind = 2; t.level = 3
    local function put() t[(1)] = 1 end
    return t, put
end
local t, put = make()
local ks = {} for k in pairs(t) do ks[#ks+1] = k end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end)
print(#t, rawlen(t), table.concat(ks, ","))

--== R272V_v5_A_B1_forward_revisit_pinned_forced_sorted
--@ modes: forced
local function mk(x) return function() return function() x[2]=3 end end end
local t={}
A=mk(t)
t[1]=true
B=mk(t)
t.type=1 t.kind=2 t.label=3
local keys={} for k in pairs(t) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
print(#t,rawlen(t),table.concat(keys,","))

--== R272V_v5_A_B1_direct_revisit_forced_sorted
--@ modes: forced
local function mk(x) return function() x[2]=3 end end
local t={}
A=mk(t)
t[1]=true
B=mk(t)
t.type=1 t.kind=2 t.label=3
local keys={} for k in pairs(t) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
print(#t,rawlen(t),table.concat(keys,","))

--== R272V_v5_A_B2_inert_suffix_t10_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t[10]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v5_A_B2_inert_suffix_type4_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t.type=4 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v5_A_B2_live_suffix_q_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t["q"]=3 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== AUD_S4434m_reassign_nested_array_fill_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 2
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.value = true t.x = 2 t.y = 2 t.level = flag
	t = {}
	local function put() t.x = n for i = 1, 1 do t[(i)] = i end t[(2)] = 1 end
	put()
end
for _, v in out do local o = {} for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(o, ","), #v, rawlen(v)) end

--== AUD_SH_1307_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 3
local function mk(x) return function() x[(4)] = 1 end end
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.value = 1 t.kind = 1 t.h = flag
	t.kind = true
	t[11] = 1
	t = {}
	out[#out + 1] = function() t.value = "s" end
	out[#out + 1] = t
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_2831_forced_sorted
--@ modes: forced
local out = {}
local flag = true
local n = 2
local function mk(x) return function() for i = 1, n do x[i] = i end end end
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.parent = flag t.y = 1 t.flag = 2 t.type = true
	if flag then t.y = 1 end
	out[#out + 1] = function() return t end
	t = {}
	out[#out + 1] = t
	local function put() t.parent, t.y = 2, true t.y = 1 end
	put()
	out[#out + 1] = t
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_4434_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 2
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.value = true t.x = 2 t.y = 2 t.level = flag
	t["value"] = n
	t = {}
	out[#out + 1] = t
	local function put() t.x = n for i = 1, 1 do t[(i)] = i end t[(2)] = 1 end
	put()
	out[#out + 1] = t
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_7162_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 4
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.state = "s" t.count = flag t.level = 1 t.title = 2 t.kind = "s"
	out[#out + 1] = function() if flag then t.state = true end t.state = flag end
	t = {}
	out[#out + 1] = t
	out[#out + 1] = function() t[(2)] = 2 end
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_5189_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 3
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	local t = {}
	out[#out + 1] = t
	t.level = 2 t.kind = 1 t.x = 2
	t.level, t.kind = true, 2
	for i = 1, n do t[i] = i end
	t = {}
	out[#out + 1] = t
	local function put() t.x, t.level = n, "s" t["kind"] = flag t["kind"] = 1 end
	out[#out + 1] = put
	out[#out + 1] = function() t[1] = true t.kind, t.kind = 3, n t[(3)] = 1 end
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== AUD_SH_7626_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 5
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.state = true t.x = flag t.h = 1
	t[6] = n
	for i = 1, 4 do t[(i)] = i end
	out[#out + 1] = function() for i = 1, 1 do t[(i)] = i end t[2] = n end
	t = {}
	out[#out + 1] = function() if flag then t.state = "s" end t["state"] = flag end
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R272V_v7_A_B2_second_write_store_free_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
 t={}
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v8_A_B1_three_keys_two_prefix_brackets_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 out[#out+1]=function() t["z"]=5 end
 out[#out+1]=function() t["w"]=6 end
 t={}
 out[#out+1]=function() return t end
 t["q"]=3
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v9_A_B1_second_write_repeated_prefix_key_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=function() t.type=9 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v9_same_local_suffix_only_keys_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={}
 out[#out+1]=function() t["q"]=3 t["j"]=4 end
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== R272V_v9_direct_suffix_only_keys_forced_sorted
--@ modes: forced
local out={}
for i=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 out[#out+1]=function() return t end
 t={}
 out[#out+1]=t
 t["q"]=3 t["j"]=4
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=k end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","))
 end
end

--== AUD9_7231_array_store_after_third_write_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 out[#out+1]=t
 t={}
 out[#out+1]=function() t[(2)]=true end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_7231m_no_middle_out_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 t={}
 out[#out+1]=function() t[(2)]=true end
 out[#out+1]=t
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_7400_repeated_keys_after_second_write_forced_sorted
--@ modes: forced
local out={}
local flag=true
local n=3
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=1 t.y=flag t.flag=2 t.type=3
 t={}
 out[#out+1]=function() t.parent=true t.flag=3 for i=1,2 do t[(i)]=i end end
 t={}
 out[#out+1]=t
 local function put() for i=1,n do t[i]=i end t.parent=flag end
 put()
end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","), #v)
 end
end

--== AUD9_SH2_7107_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 3
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end table.sort(o, function(a, b) return tostring(a) < tostring(b) end)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
for j = 1, 2 do
	local t = {}
	out[#out + 1] = t
	t.type = 2 t.owner = "s" t.size = 1
	out[#out + 1] = function() for i = 1, n do t[i] = i end t.type = n for i = 1, n do t[i] = i end end
	local function put() if flag then t.owner = n end end
	put()
	t = {}
	out[#out + 1] = function() return t end
	t = {}
	out[#out + 1] = t
	local function put() for i = 1, n do t[i] = i end end
	t = {}
	out[#out + 1] = function() t.level = true t.level = 2 end
	out[#out + 1] = t
end
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R272V_v10_array_replacement_after_second_write_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.parent=2 t.y=true t.flag=3 t.type=true
 t={}
 out[#out+1]=t
 t={j,j}
 out[#out+1]=function() t[3]=true end
 out[#out+1]=t
end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do
 if type(v)=="table" then
  local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
  print(table.concat(keys,","), #v)
 end
end

--== R272V_v11_A_B2_valcap_then_sibling_local_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} out[#out+1]=function() return t end
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_A_B3_numeric_write_inert_array_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} out[#out+1]=function() return t end
 t=1 out[#out+1]=t
 t={} out[#out+1]=function() t[(2)]=3 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v11_N_B1a_suffix_array_valcap_split_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = function() u[2] = 20 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_B1c_suffix_array_two_slots_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = function() u[2] = 20; u[3] = 30 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v11_N_Adv2c_suffix_array_two_writes_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  t[(1)] = 10
  for k = 1, 2 do t[k] = k end
  out[#out + 1] = function() return t end
 end
 local u = {}
 out[#out + 1] = u; u = {}
 out[#out + 1] = function() u[2] = 20 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local keys={} for k in pairs(x) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#x,rawlen(x)) end end

--== R272V_v12_A_B1_tree_lengths_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local tree={}
 out[#out+1]=function() tree[1]=1 tree[3]=3 tree[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B1_tree_hash_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local tree={}
 out[#out+1]=function() tree.q=3 tree.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B1_tree_124_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local tree={}
 out[#out+1]=function() tree[1]=1 tree[2]=2 tree[4]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B2_arm_close_lengths_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 t={} if j==9 then out[#out+1]=function() return t end continue end
 end
 local u={}
 out[#out+1]=function() u[1]=1 u[3]=3 u[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B2_arm_close_hash_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 t={} if j==9 then out[#out+1]=function() return t end continue end
 end
 local u={}
 out[#out+1]=function() u["q"]=3 u["j"]=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_A_B3_fixed_inert_4_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 t={} out[#out+1]=function() return t end
 t=1 out[#out+1]=t
 t={} out[#out+1]=function() t[(4)]=3 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v12_N_B2_P2_prefix_exact_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  t.type = 1; t.kind = 2; t.label = 3
  if j == 9 then t[1] = 1; t[2] = 2 end
  rawset(t, 2, true)
  if j > 0 then out[#out + 1] = function() return t end end
 end
 local u = math.abs(j)
 out[#out + 1] = u
 u = {}
 out[#out + 1] = function()
  u[3] = 30
  for k = 1, 2 do u[k] = k end
 end
 out[#out + 1] = u
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(ks,","),#x,rawlen(x)) end end

--== R272V_v12_N_B3_P1H3_seen_start_fixed_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
 local t = {}
 out[#out + 1] = t
 t.type = 1; t.kind = 2; t.label = 3
 if j == 9 then t[(1)] = 10 end
 rawset(t, 1, true)
 t = 1
 out[#out + 1] = t
 t = {}
 out[#out + 1] = function() t[2] = 20; t[1] = 10 end
end
for _,x in out do if type(x)=="table" then local ks={} for k in pairs(x) do ks[#ks+1]=tostring(k) end table.sort(ks, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(ks,","),#x,rawlen(x)) end end

--== R272V_v13_V12_numbered_sibling_t_t2_lengths_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 local t2={}
 out[#out+1]=function() t2[1]=1 t2[3]=3 t2[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_numbered_sibling_t_t2_hash_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2.q=3 t2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_numbered_sibling_x1_x1_2_lengths_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local x1={}
 out[#out+1]=x1
 x1.type=1 x1.kind=2 x1.label=3
 if j==9 then x1[(1)]=1 end
 for i=1,2 do if j==9 then x1[i]=i end end
 rawset(x1,2,true)
 end
 local x1_2={}
 out[#out+1]=function() x1_2[1]=1 x1_2[3]=3 x1_2[2]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_V12_SH3_18_repeat_t10_hash_forced_sorted
--@ modes: forced
local out = {}
local flag = false
local n = 4
local function show(tag, v)
	local o = {}
	for k in pairs(v) do o[#o + 1] = tostring(k) end
	table.sort(o)
	print(tag, table.concat(o, ","), #v, rawlen(v))
end
local j = 0
repeat
	j += 1
	do
		local t = {}
		out[#out + 1] = t
		t.x = "s" t.z = 3 t.level = "s"
		t.z = 2
	end
	local t10 = {}
	out[#out + 1] = function() t10["x"] = 2 t10["count"] = 2 end
	out[#out + 1] = function() t10["level"] = 2 t10.x = 3 t10.level, t10.z = n, 3 end
	out[#out + 1] = function() t10.data = n end
until j >= 2
for i, v in out do if type(v) == "table" then show(i, v) end end
for _, v in out do if type(v) == "function" then v() end end
for i, v in out do if type(v) == "table" then show(i, v) end end

--== R272V_v13_A_B2_target_key_capture_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 out[function() return t end]=1
 end
 local t={}
 out[#out+1]=function() t[(1)]=1 t[(3)]=3 t[(2)]=2 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_A_B3_t1_t12_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t1={}
 out[#out+1]=t1
 t1.type=1 t1.kind=2 t1.label=3
 end
 local t12={}
 out[#out+1]=function() t12.q=3 t12.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_A_B3_t1_t1_2_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t1={}
 out[#out+1]=t1
 t1.type=1 t1.kind=2 t1.label=3
 end
 local t1_2={}
 out[#out+1]=function() t1_2.q=3 t1_2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v13_N_B2_nested_fresh_local_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 if j==9 then local other=1 out[#out+1]=other end
 local t={}
 out[#out+1]=function() t.q=3 t.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys, function(a, b) return tostring(a) < tostring(b) end) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v14_N_B1_W2_real_arr
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local out = {}
local function run(x)
	for j = 1, 2 do
		do
			local a = x + j
			local t = {}
			out[#out + 1] = t
			if j == 9 then t[1] = 1 t[2] = 2 end
			rawset(t, 3, true)
			out[#out + 1] = a
		end
		if j == 9 then
			do
				local u = x + j
				out[#out + 1] = function() u += 1 return u end
			end
			local d = x + 1
			local other = x + 2
			out[#out + 1] = d + other
			return
		end
		local pad = x + 3
		local t = {}
		out[#out + 1] = function() t[3] = 3 return pad end
	end
end
run(1)
for _, v in out do if type(v) == "table" then local ks = {} for k in pairs(v) do ks[#ks+1] = tostring(k) end print(table.concat(ks, ","), #v, rawlen(v)) end end

--== R272V_v14_A_B1_loop_j
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local i={} print(i)
local out={}
for _=1,2 do
 do local j={}
 out[#out+1]=j
 j.type=1 j.kind=2 j.label=3
 rawset(j,2,true)
 end
 local j2={}
 out[#out+1]=function() return j2 end
 j2[(1)]=1 j2[(2)]=2
end
for _,v in out do if type(v)=="table" then print(#v,rawlen(v)) end end

--== R272V_v14_A_B1_t2_2
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local t={} print(t) local t={} print(t)
local out={}
for j=1,2 do
 do local t2={}
 out[#out+1]=t2
 if j==9 then t2[1]=1 t2[2]=2 end
 rawset(t2,4,true)
 end
 local t2_2={}
 out[#out+1]=function() return t2_2 end
 t2_2[(3)]=3 t2_2[(4)]=4
end
for _,v in out do if type(v)=="table" then print(#v,rawlen(v)) end end

--== R272V_v14_A_B1_t2_2_hash
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local t={} print(t) local t={} print(t)
local out={}
for j=1,2 do
 do local t2={}
 out[#out+1]=t2
 t2.type=1 t2.kind=2 t2.label=3
 rawset(t2,2,true)
 end
 local t2_2={}
 out[#out+1]=function() return t2_2 end
 t2_2[(1)]=1 t2_2[(2)]=2
end
for _,v in out do if type(v)=="table" then print(#v,rawlen(v)) end end

--== R272V_v14_A_B1_continue2
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local continue={} print(continue)
local out={}
for j=1,2 do
 do local continue2={}
 out[#out+1]=continue2
 continue2.type=1 continue2.kind=2 continue2.label=3
 rawset(continue2,2,true)
 end
 local continue2_2={}
 out[#out+1]=function() return continue2_2 end
 continue2_2[(1)]=1 continue2_2[(2)]=2
end
for _,v in out do if type(v)=="table" then print(#v,rawlen(v)) end end

--== R272V_v14_A_B2_iife_target_capture
-- v14 review witness: exact printed bindings (Printer.shapeDry).
local out = {}
for j = 1, 2 do
 do
  local t = {}
  out[#out + 1] = t
  if false then t[1] = 1; t[2] = 2 end
  rawset(t, 2, true)
  local function put(x) out[function() return x end] = 1 return 7 end
  local u={id=missing,tag=put(t),[2]=9} out[#out+1]=u
 end
 local t = {}
 out[#out + 1] = function() t[1] = 10; t[2] = 20 end
 out[#out + 1] = t
end
print(#out[1],rawlen(out[1]))

--== R272V_v14_NB1_c_tmp_capture_closure_stores
-- v14 (Opus v13_verify): a nested local capture in an if arm, exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 if j==9 then local tmp=j+1 out[#out+1]=function() return tmp end end
 local x={a=1}
 out[#out+1]=function() x.q=3 x.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v14_NB1_d_tmp_capture_lengths
-- v14 (Opus v13_verify): a nested local capture in an if arm, exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
 for i=1,2 do if j==9 then t[i]=i end end
 rawset(t,2,true)
 end
 if j==9 then local tmp=j+1 out[#out+1]=function() return tmp end end
 local x={a=1}
 x[1]=1 x[2]=2
 out[#out+1]=x
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end
for _,v in out do if type(v)=="function" then v() end end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v15_A_B1_reassign_keeps_decl_direct
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 t[3]=3 t[4]=4 end
 rawset(t,4,true)
 end
 local t2={}
 out[#out+1]=function() return t2 end
 t2[1]=1 t2[2]=2 t2[(3)]=3 t2[(4)]=4
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B1_reassign_keeps_decl_nested
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 t[3]=3 t[4]=4 end
 rawset(t,4,true)
 end
 local t2={}
 out[#out+1]=function() t2[1]=1 t2[2]=2 t2[(3)]=3 t2[(4)]=4 end
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B1_reassign_keeps_decl_transitive
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 t[3]=3 t[4]=4 end
 rawset(t,4,true)
 end
 local t2={}
 out[#out+1]=function() return function() t2[1]=1 t2[2]=2 t2[(3)]=3 t2[(4)]=4 end end
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B1_reassign_keeps_decl_loop_arm
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if j==9 then t[(1)]=1 end
 for i=1,4 do if j==9 then t[i]=i end end
 rawset(t,4,true)
 end
 local t2={}
 out[#out+1]=function() return t2 end
 t2[1]=1 t2[2]=2 t2[(3)]=3 t2[(4)]=4
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B2_recursive_local_function
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local saved
do local t={}
 saved=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
end
local function x() x[1]=1 x[2]=2 end
print(#saved,rawlen(saved),type(x))

--== R272V_v15_A_B2_recursive_local_function_straight
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local out={}
local t={}
out[1]=t
if false then t[1]=1 t[2]=2 end
rawset(t,2,true)
local function x() x[1]=1 x[2]=2 end
out[2]=x
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B2_recursive_local_function_transitive
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local saved
do local t={}
 saved=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
end
local function x() return function() x[1]=1 x[2]=2 end end
print(#saved,rawlen(saved),type(x))

--== R272V_v15_A_B2_recursive_local_function_loop
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local function x() x[1]=1 x[2]=2 end
 out[#out+1]=x
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B3_self_alias_loop
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local self={}
 out[#out+1]=self
 if false then self[1]=1 self[2]=2 end
 rawset(self,2,true)
 end
 local self={}
 local outer=self
 local o={}
 function o:put() outer[1]=1 outer[2]=2 end
 out[#out+1]=o
end
print(#out[1],rawlen(out[1]))

--== R272V_v15_A_B3_self_alias_straight
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local o={}
function o:put() outer[1]=1 outer[2]=2 end
print(#self,rawlen(self),type(o.put))

--== R272V_v15_A_B3_self_alias_transitive
-- v15 (v14 review): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local o={}
function o:put() return function() outer[1]=1 outer[2]=2 end end
print(#self,rawlen(self),type(o.put))

--== R272V_v15_N_B2_self_capturing_g
-- v15 (Neon v14 review): control, exact printed bindings (Printer.shapeDry).
local out = {}
local function run(x)
	do
		local t = {}
		out[#out + 1] = t
		t.type = 1; t.kind = 2; t.label = 3
	end
	local function g()
		if x == 9 then
			function g.e() end
			function g.f() end
		end
		return g
	end
	out[#out + 1] = g
end
run(1)
local ks = {} for k in pairs(out[1]) do ks[#ks+1] = tostring(k) end print(table.concat(ks, ","), #out[1], rawlen(out[1]))

--== R272V_v15_N_B2_self_capturing_g_array
-- v15 (Neon v14 review): control, exact printed bindings (Printer.shapeDry).
local out = {}
local function run(x)
	do
		local t = {}
		out[#out + 1] = t
		if x == 9 then t[1] = 1 t[2] = 2 end
		rawset(t, 2, true)
	end
	local function g()
		if x == 9 then g[1] = 1 g[2] = 2 end
		return g
	end
	out[#out + 1] = g
end
run(1)
print(#out[1], rawlen(out[1]))

--== R272V_v15_N_B3_repeat_until_closure
-- v15 (Neon v14 review): control, exact printed bindings (Printer.shapeDry).
local out = {}
local function sink(v) return v end
local function keep(f) out[#out + 1] = f return true end
local function run(x)
	local t = {}
	out[#out + 1] = t
	if x == 9 then t[1] = 1; t[2] = 2 end
	rawset(t, 3, true)
	repeat
		if x == 9 then t = sink(x + 2) end
	until keep(function() t[3] = 3 end)
end
run(1)
print(#out[1], rawlen(out[1]))

--== R272V_v15_N_B3_elseif_closure
-- v15 (Neon v14 review): control, exact printed bindings (Printer.shapeDry).
local out = {}
local function sink(v) return v end
local function keep(f) out[#out + 1] = f return false end
local function run(x)
	local t = {}
	out[#out + 1] = t
	if x == 9 then t[1] = 1; t[2] = 2 end
	rawset(t, 3, true)
	if x == 9 then
		t = sink(x + 2)
	elseif keep(function() t[3] = 3 end) then
		out[#out + 1] = 1
	end
end
run(1)
print(#out[1], rawlen(out[1]))

--== R272V_v16_A_B2_self_alias_mid_method
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local function mid()
    local o={}
    function o:put() outer[1]=1 outer[2]=2 end
    return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v16_A_B2_self_alias_mid_method_if
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
if missing then print(1) end
local function mid()
    local o={}
    function o:put() outer[1]=1 outer[2]=2 end
    return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v16_A_B2_self_alias_mid_transitive
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local function mid()
    return function()
        local o={}
        function o:put() outer[1]=1 outer[2]=2 end
        return o
    end
end
print(#self,rawlen(self),type(mid))

--== R272V_v16_N_ADV5_3level_self_alias
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local function mid()
    local function inner()
        local o={}
        function o:put() outer[1]=1 outer[2]=2 end
        return o
    end
    return inner
end
print(#self,rawlen(self),type(mid))

--== R272V_v16_N_ADV6_self_alias_in_call
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local function wrap(f) return f end
local mid=wrap(function()
    local o={}
    function o:put() outer[1]=1 outer[2]=2 end
    return o
end)
print(#self,rawlen(self),type(mid))

--== R272V_v16_N_ADV8_self_alias_loop_multilevel
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local self={}
 out[#out+1]=self
 if false then self[1]=1 self[2]=2 end
 rawset(self,2,true)
 end
 local self={}
 local outer=self
 local function mid()
  local o={}
  function o:put() outer[1]=1 outer[2]=2 end
  return o
 end
 out[#out+1]=mid
end
print(#out[1],rawlen(out[1]))

--== R272V_v16_A_B2_control_alias_inside_mid
-- v16 (v15 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local function mid()
    local outer=self
    local o={}
    function o:put() outer[1]=1 outer[2]=2 end
    return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v17_A_B1_owner_brackets_claimed_count
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={} out[#out+1]=t t.a=1 end
 local t={} out[#out+1]=t t.type=1 t.kind=2 t.label=3
end
print(out[1].a)
for k in pairs(out[2]) do print(k) end

--== R272V_v17_N_W1_bare_arr_then_hash
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        t[1] = 1
        t[2] = 2
    end
    if j >= 1 then
        local t = {}
        out[#out + 1] = t
        t.type = 1
        t.kind = 2
        t.label = 3
    end
end
print(#out[1], rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v17_N_W2_hash2_then_hash3
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        t.a = 1
        t.b = 2
    end
    if j >= 1 then
        local t = {}
        out[#out + 1] = t
        t.type = 1
        t.kind = 2
        t.label = 3
    end
end
for k in pairs(out[1]) do print("1", k) end
for k in pairs(out[2]) do print("2", k) end

--== R272V_v17_A_B3_alias_veto_underscore
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self.a=1 end
rawset(self,2,true)
local outer=self local _=self
local function mid()
 local o={}
 function o:put() _.a=1 outer[1]=1 outer[2]=2 end
 return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v17_A_B3_alias_veto_reversed
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self.a=1 end
rawset(self,2,true)
local _=self local outer=self
local function mid()
 local o={}
 function o:put() outer[1]=1 outer[2]=2 _.a=1 end
 return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v17_A_B4_self_loop_key
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 t[2]=2 end
rawset(t,2,true)
local out={}
for self=1,2 do
 print(self)
 local idx=self
 local o={}
 function o:put() t[idx]=1 end
 out[#out+1]=o
end
print(#t,rawlen(t),#out)

--== R272V_v17_A_B4_self_loop_key_mid
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 t[2]=2 end
rawset(t,2,true)
local out={}
for self=1,2 do
 print(self)
 local idx=self
 local function mid()
  local o={}
  function o:put() t[idx]=1 end
  return o
 end
 out[#out+1]=mid
end
print(#t,rawlen(t),#out)

--== R272V_v17_A_B4_loop_key_control
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 t[2]=2 end
rawset(t,2,true)
local out={}
for i=1,2 do
 print(i)
 local idx=i
 local o={}
 function o:put() t[idx]=1 end
 out[#out+1]=o
end
print(#t,rawlen(t),#out)

--== R272V_v17_A_B5_repcond_loop_index
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
for i=1,2 do
 repeat print(i) until type(function() t.name=1 t[(i)]=true end)
end
print(#t,rawlen(t))

--== R272V_v17_A_B5_repcond_loop_index_nested
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
for i=1,2 do
 repeat print(i) until type(function() return function() t.name=1 t[(i)]=true end end)
end
print(#t,rawlen(t))

--== R272V_v17_A_B6_two_upvalues_order
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 end
rawset(t,2,true)
local a=t local b=t
local function f() a[2]=1 b[1]=2 a[2]=3 end
print(#t,rawlen(t),type(f))

--== R272V_v17_A_B6_two_upvalues_nested
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 end
rawset(t,2,true)
local a=t local b=t
local function f() return function() a[2]=1 b[1]=2 a[2]=3 end end
print(#t,rawlen(t),type(f))

--== R272V_v17_A_B6_three_slots
-- v17 (v16 reviews): exact printed bindings (Printer.shapeDry).
local t={}
if false then t[1]=1 t[2]=2 end
rawset(t,3,true)
local a=t local b=t
local function f() a[1]=1 b[2]=2 a[3]=3 end
print(#t,rawlen(t),type(f))

--== R272V_v17_S_mid_two_recaptures_veto
-- v17: recapture grouping, target order and printed loop-key names (control).
local self={}
if false then self.a=1 end
rawset(self,2,true)
local function mid()
 local a=self local _=self
 local o={}
 function o:put() _.a=1 a[1]=1 a[2]=2 end
 return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v17_S_mid_two_recaptures_aliased
-- v17: recapture grouping, target order and printed loop-key names (control).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local function mid()
 local a=self local b=self
 local o={}
 function o:put() a[1]=1 b[2]=2 end
 return o
end
print(#self,rawlen(self),type(mid))

--== R272V_v17_S_multitarget_upvalue_order
-- v17: recapture grouping, target order and printed loop-key names (control).
local t={}
if false then t[1]=1 end
rawset(t,2,true)
local a=t local b=t
local function f() a[2], b[1] = 1, 2 a[2]=3 end
print(#t,rawlen(t),type(f))

--== R272V_v17_S_loop_key_self2
-- v17: recapture grouping, target order and printed loop-key names (control).
local self={} print(self)
local t={}
if false then t[1]=1 t[2]=2 end
rawset(t,2,true)
local out={}
for self=1,2 do
 print(self)
 local idx=self
 local o={}
 function o:put() t[idx]=1 end
 out[#out+1]=o
end
print(#t,rawlen(t),#out)

--== R272V_v18_N17_W1_mid_local_self_for_self2
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
rawset(t, 2, true)
local out = {}
local function mid()
    local self = 99
    print(self)
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put()
            t.name = 1
            t[idx] = 1
        end
        out[#out + 1] = o
    end
    print(self)
end
mid()
print(#t, rawlen(t), #out)

--== R272V_v18_N17_W2_method_mid_for_self2
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
rawset(t, 2, true)
local M, out = {}, {}
function M:mid()
    print(self)
    t.name = 1
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put() t[idx] = 1 end
        out[#out + 1] = o
    end
end
M:mid()
print(#t, rawlen(t), #out)

--== R272V_v18_N17_W3_outer_self_mid_for_self2
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local self = 99
print(self)
local t = {}
rawset(t, 2, true)
local out = {}
local function mid()
    t.name = 1
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put() t[idx] = 1 end
        out[#out + 1] = o
    end
end
mid()
print(#t, rawlen(t), #out, self)

--== R272V_v18_N17_W4_global_self_mid_for_self2
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local function unrelated() return self end
local t = {}
rawset(t, 2, true)
local out = {}
local function mid()
    t.name = 1
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put() t[idx] = 1 end
        out[#out + 1] = o
    end
end
mid()
print(#t, rawlen(t), #out, type(unrelated))

--== R272V_v18_N17_W5_reused_reg_for_i
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
rawset(t, 2, true)
local out = {}
local function mid()
    do
        local a, b, self = 1, 2, 3
        print(a, b, self)
    end
    t.name = 1
    for i = 1, 2 do
        print(i)
        local idx = i
        local o = {}
        function o:put() t[idx] = 1 end
        out[#out + 1] = o
    end
end
mid()
print(#t, rawlen(t), #out)

--== R272V_v18_N17_W6_table_self_false_veto_self2
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local self = {}
if false then self[1] = 1 self[2] = 2 end
rawset(self, 2, true)
local outer = self
local out = {}
local function mid()
    for self = 1, 2 do
        print(self)
        local _ = self
        local o = {}
        function o:put()
            print(_)
            outer[1] = 1
            outer[2] = 2
        end
        out[#out + 1] = o
    end
end
mid()
print(#self, rawlen(self), #out)

--== R272V_v18_A17_B1_w1_idx_loop
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
local function mid()
 for self=1,2 do
  local idx=self
  local o={}
  function o:put() t.a=1 t[idx]=1 end
  print(o)
 end
end
print(#t,rawlen(t),type(mid))

--== R272V_v18_A17_B1_w2_self2_loop
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
local function mid(self)
 for self=1,2 do
  print(self)
  local idx=self
  local o={}
  function o:put() t.a=1 t[idx]=1 end
  print(o)
 end
end
print(#t,rawlen(t),type(mid))

--== R272V_v18_A17_B1_w3_veto
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local self={}
if false then self[1]=1 self[2]=2 end
rawset(self,2,true)
local outer=self
local function mid()
 for self=1,2 do
  print(self)
  local _=self
  local o={}
  function o:put() outer[1]=1 outer[2]=2 print(_) end
  print(o)
 end
end
print(#self,rawlen(self),type(mid))

--== R272V_v18_A17_B1_true_self_alias_control
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
local function mid()
 for self=1,2 do
  print(self)
  local idx=self
  local o={}
  function o:put() t.a=1 t[idx]=1 end
  print(o)
 end
end
print(#t,rawlen(t),type(mid))

--== R272V_v18_A17_B2_buffered_t10
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t={}
print(#t)
t.type=1 t.kind=2 t.label=3
if missing then
 local function helper(x) x[10]=1 return 7 end
 local u={id=missing,tag=helper(t),[2]=9} print(u.tag)
end
for k in pairs(t) do print(k) end

--== R272V_v18_A17_B2_buffered_missing
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t={}
print(#t)
t.type=1 t.kind=2 t.label=3
if missing then
 local function helper(x) x[missing]=1 return 7 end
 local u={id=missing,tag=helper(t),[2]=9} print(u.tag)
end
for k in pairs(t) do print(k) end

--== R272V_v18_A17_B2_claimed_buffered
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then
  local function helper(x) x[10]=1 return 7 end
  local u={id=missing,tag=helper(t),[2]=9} print(u.tag)
 end
end
print(#out[1],rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v18_N17_W7_table_self_false_veto_for_i
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local self = {}
if false then self[1] = 1 self[2] = 2 end
rawset(self, 2, true)
local outer = self
local out = {}
local function mid()
    do local self = 5 print(self) end
    for i = 1, 2 do
        print(i)
        local _ = i
        local o = {}
        function o:put()
            print(_)
            outer[1] = 1
            outer[2] = 2
        end
        out[#out + 1] = o
    end
end
mid()
print(#self, rawlen(self), #out)

--== R272V_v18_N17_W8_nested_for_self_false_veto
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
if false then t[1] = 1 t[2] = 2 end
rawset(t, 2, true)
local out = {}
local function mid()
    for self = 1, 2 do
        print(self)
        local a = self
        for self = 1, 3 do
            print(self)
            local _ = self
            local o = {}
            function o:put()
                print(_)
                t[a] = 1
            end
            out[#out + 1] = o
        end
    end
end
mid()
print(#t, rawlen(t), #out)

--== R272V_v18_A18_nested_true_self_loop_alias
-- v18 (v17 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
if false then t[1] = 1 t[2] = 2 end
rawset(t, 2, true)
local out = {}
local function mid()
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put()
            t.name = 1
            t[idx] = 1
        end
        out[#out + 1] = o
    end
end
mid()
print(#t, rawlen(t), #out)

--== R272V_v18_H_nested_self_loop_hash_only
-- v18: a nested loop that may print `self`, hash-only (no padding).
local t = {}
local out = {}
local function mid()
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put()
            t.name = idx
            t.kind = 1
        end
        out[#out + 1] = o
    end
end
mid()
t.type = 1
for k in pairs(t) do print(k) end
print(#out)

--== R272V_v18_S_BUG2_alias_self_a
-- v18: a dead `self` debug local in a nested function does not name its loop (Printer:childDry).
local t = {}
if false then t[1] = 1 t[2] = 2 end
rawset(t, 2, true)
local out = {}
local function mid(a)
    print(a)
    local self = a
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put() t[idx] = 1 end
        out[#out + 1] = o
    end
    print(self)
end
mid(99)
print(#t, rawlen(t), #out)

--== R272V_v19_N18_B2_W1_rnp_root_self_cb
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
local t = {}
rawset(t, 2, true)
local out = {}
local self = {}
self.cb = function()
    for self = 1, 2 do
        print(self)
        local idx = self
        local o = {}
        function o:put()
            t.a = 1
            t[idx] = 1
        end
        out[#out + 1] = o
    end
end
if missing then
    self.b = 1
    self.c = 2
end
self.cb()
print(#t, rawlen(t), #out, self.b, self.c)

--== R272V_v19_N18_B2_W2_rnp_childDry_mid_self_cb
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
local out = {}
local t = {}
rawset(t, 2, true)
local function mid()
    local self = {}
    self.cb = function()
        for self = 1, 2 do
            print(self)
            local idx = self
            local o = {}
            function o:put()
                t.a = 1
                t[idx] = 1
            end
            out[#out + 1] = o
        end
    end
    if missing then
        self.b = 1
        self.c = 2
    end
    self.cb()
end
mid()
print(#t, rawlen(t), #out)

--== R272V_v19_A18_B2_w1_inherited_loop_split
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,2 do
 local function mid(...)
  for j=1,2 do
   do local t={} print(#t) end
   local t={}
   rawset(t,2,true)
   t.a=1
   if missing then t[(i)]=1 end
   print(#t,rawlen(t))
   if missing then break end
  end
 end
 mid()
 if missing then break end
end

--== R272V_v19_A18_B2_w2_inherited_loop_buffered
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,2 do
 local function mid(...)
  local t={}
  rawset(t,2,true)
  local function put() t.a=1 end
  if missing then
   local function helper(x,k) x[k]=1 return 7 end
   local u={id=missing,tag=helper(t,i),[2]=9}
   print(u.tag)
  end
  print(#t,rawlen(t),type(put))
 end
 mid()
 if missing then break end
end

--== R272V_v19_A18_B2_w2_live
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,2 do
 local function mid(...)
  local t={}
  rawset(t,2,true)
  local function put() t.a=1 end
  do
   local function helper(x,k) x[k]=1 return 7 end
   local u={id=missing,tag=helper(t,i),[2]=9}
   print(u.tag)
  end
  print(#t,rawlen(t),type(put))
 end
 if i == 2 then mid() end
 if missing then break end
end

--== R272V_v19_A18_B3_inherited_loop_nested
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,2 do
 local function mid()
  local t={}
  rawset(t,2,true)
  local function put()
   t.a=1
   t[(i)]=1
  end
  print(#t,rawlen(t),type(put))
 end
 mid()
 if missing then break end
end

--== R272V_v19_A18_B3_inherited_loop_inner
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,2 do
 local function mid()
  local t={}
  rawset(t,2,true)
  local function put()
   t.a=1
   local function inner() t[(i)]=1 end
   return inner
  end
  print(#t,rawlen(t),type(put))
 end
 mid()
 if missing then break end
end

--== R272V_v19_A18_N1_claimed_nested_arm
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 if j >= 1 then
  local t={}
  out[#out+1]=t
  t.type=1 t.kind=2 t.label=3
  if j==9 then
   local function helper(x) x[10]=1 return 7 end
   local u={id=missing,tag=helper(t),[2]=9} print(u.tag)
  end
 end
end
print(#out[1],rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v19_A18_B3_outer_self_loop_alias_control
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
local out={}
for self=1,2 do
 print(self)
 local function mid()
  local t={}
  rawset(t,2,true)
  local idx=self
  local o={}
  function o:put() t.a=1 t[idx]=1 end
  out[#out+1]=o
  print(#t,rawlen(t))
 end
 mid()
 if missing then break end
end
print(#out)

--== R272V_v19_A18_B2_w2_16
-- v19 (v18 reviews): exact printed bindings (Printer.shapeDry).
for i=1,16 do
 local function mid(...)
  local t={}
  rawset(t,16,true)
  local function put() t.a=1 end
  do
   local function helper(x,k) x[k]=nil return 7 end
   local u={id=missing,tag=helper(t,i),[2]=9}
   print(u.tag)
  end
  print(#t,rawlen(t),type(put))
 end
 if i == 16 then mid() end
 if missing then break end
end

--== R272V_v20_A19_B2_mid_self_cb_array
-- v20 (v19 reviews): exact printed bindings (Printer.shapeDry).
local t={}
rawset(t,2,true)
local function mid(...)
 local self={}
 self.cb=function()
  for self=1,2 do
   print(self)
   local idx=self
   local o={}
   function o:put() t.a=1 t[idx]=1 end
   print(o)
   if missing then break end
  end
 end
 if missing then self.b=1 self.c=2 end
 self.cb()
end
mid()
print(#t,rawlen(t))

--== R272V_v20_A19_B3_grandparent_self
-- v20 (v19 reviews): exact printed bindings (Printer.shapeDry).
local self=tonumber("42")
local t={}
rawset(t,2,true)
local function mid(...)
 local function inner(...)
  for self=1,2 do
   print(self)
   local idx=self
   local o={}
   function o:put() t.a=1 t[idx]=1 end
   print(o)
   if missing then break end
  end
 end
 inner()
end
mid()
print(#t,rawlen(t),self)

--== R272V_v20_N19_B1_frozen_W_O2
-- v20 (v19 reviews): exact printed bindings (Printer.shapeDry).
local self = 99
print(self)
local t = {}
rawset(t, 2, true)
local out = {}
local function mid(...)
    local function inner(...)
        for self = 1, 2 do
            print(self)
            local idx = self
            local o = {}
            function o:put()
                t.a = 1
                t[idx] = 1
            end
            out[#out + 1] = o
        end
    end
    inner()
end
mid()
print(#t, rawlen(t), #out, self)

--== R272V_v20_N19_B1_frozen_W_METHOD
-- v20 (v19 reviews): exact printed bindings (Printer.shapeDry).
local M = {}
function M:run()
    local t = {}
    rawset(t, 2, true)
    local out = {}
    local function mid(...)
        local function inner(...)
            for self = 1, 2 do
                print(self)
                local idx = self
                local o = {}
                function o:put()
                    t.a = 1
                    t[idx] = 1
                end
                out[#out + 1] = o
            end
        end
        inner()
    end
    mid()
    print(#t, rawlen(t), #out, self)
end
M:run()

--== R272V_v21_A20_B1_shared_proto_two_bindings
-- v21 (review B1): at O2 `builder` is inlined twice; both sites share the returned function's proto, but the first
-- binds x to a bounded loop index (8 predicted array slots for `self[x]`) and the second to 3 (none). The child dry
-- run's item predictions were cached per proto, so the second occurrence's dry run skipped the prefix replay its real
-- print takes, and its loop was dry-named `self` (real: `self2`): a fictitious alias dropped `t[(self2)]` (O2g2 normal
-- / roblox failed on 4e17769: #t 2).
local function builder(t,x)
 return function()
  local self={}
  self.cb=function()
   for self=1,2 do
    print(self)
    local idx=self
    local o={}
    function o:put() t[idx]=1 end
    print(type(o))
   end
  end
  if missing then self.b=1 self.c=2 self[x]=3 end
 end
end
local t={}
rawset(t,2,true)
local function mark() t.a=1 end
for i=1,8 do print(type(builder(t,i))) end
builder(t,3)()
print(#t,rawlen(t))

--== R272V_v21_A20_B1_shared_proto_live_cb
-- v21 (review B1): the same, with the callback called.
local function builder(t,x)
 return function()
  local self={}
  self.cb=function()
   for self=1,2 do
    print(self)
    local idx=self
    local o={}
    function o:put() t[idx]=1 end
    print(type(o))
   end
  end
  if missing then self.b=1 self.c=2 self[x]=3 end
  self.cb()
 end
end
local t={}
rawset(t,2,true)
local function mark() t.a=1 end
for i=1,8 do print(type(builder(t,i))) end
builder(t,3)()
print(#t,rawlen(t))

--== R272V_v21_A20_B1_shared_proto_wrapped_cb
-- v21 (review B1): the same, with the callback inside a constructor.
local function builder(t,x)
 return function()
  local self={}
  self.cb={function()
   for self=1,2 do
    print(self)
    local idx=self
    local o={}
    function o:put() t[idx]=1 end
    print(type(o))
   end
  end}
  if missing then self.b=1 self.c=2 self[x]=3 end
 end
end
local t={}
rawset(t,2,true)
local function mark() t.a=1 end
for i=1,8 do print(type(builder(t,i))) end
builder(t,3)()
print(#t,rawlen(t))

--== R272V_v21_A20_B1_shared_proto_two_tables
-- v21 (review B1): the same, each occurrence capturing its own tracked table.
local function builder(t,x)
 return function()
  local self={}
  self.cb=function()
   for self=1,2 do
    print(self)
    local idx=self
    local o={}
    function o:put() t[idx]=1 end
    print(type(o))
   end
  end
  if missing then self.b=1 self.c=2 self[x]=3 end
 end
end
local t={}
rawset(t,2,true)
local function mark() t.a=1 end
local u={}
rawset(u,2,true)
local function mark2() u.a=1 end
for i=1,8 do print(type(builder(t,i))) end
builder(u,3)()
print(#t,rawlen(t),#u,rawlen(u))

--== R272V_v21_A20_B1_shared_proto_reversed
-- v21 (review B1): control, the occurrences reversed (passed on 4e17769).
local function builder(t,x)
 return function()
  local self={}
  self.cb=function()
   for self=1,2 do
    print(self)
    local idx=self
    local o={}
    function o:put() t[idx]=1 end
    print(type(o))
   end
  end
  if missing then self.b=1 self.c=2 self[x]=3 end
 end
end
local t={}
rawset(t,2,true)
local function mark() t.a=1 end
builder(t,3)()
for i=1,8 do print(type(builder(t,i))) end
print(#t,rawlen(t))

--== R272V_v21_A20_N1_mid_self_genuine_noreplay_arr
-- v21 (review N1): `self[(1)] = 3` predicts an array slot: no prefix replay, the callback loop stays `self`.
local t={}
print(#t)
rawset(t,2,true)
t.tag=1
local function mid(...)
 local self={}
 self.cb=function()
  for self=1,2 do
   print(self)
   local idx=self
   local o={}
   function o:put() t[idx]=1 end
   print(type(o))
   o:put()
  end
 end
 if missing then self.b=1 self.c=2 self[(1)]=3 end
 return self
end
print(type(mid))
print(#t,rawlen(t))
local obj=mid()
rawset(obj,2,true)
print(#obj,rawlen(obj))
obj.cb()
for k,v in pairs(t) do print(k,v) end
print(#t,rawlen(t))

--== R272V_v22_lifted_multitarget_upval
local a = {}
local b = {}
rawset(a, 2, true)
rawset(b, 2, true)
local function f(g)
    a[2], b[1] = g()
end
print(#a, rawlen(a), #b, rawlen(b))
f(function() return 1, 2 end)
print(a[2], b[1], #a, rawlen(a), #b, rawlen(b))

--== R272V_v22_sibling_wrapper_names
local self = {}
rawset(self, 2, true)
self.tag = 1
local outer = self
local function left()
    local function f1()
        local function f2()
            local o = {}
            function o:put() outer[1] = 1 end
            return o
        end
        return f2()
    end
    return f1()
end
local function right()
    local function f1()
        local function f2()
            local o = {}
            function o:put() outer[2] = 2 end
            return o
        end
        return f2()
    end
    return f1()
end
print(#self, rawlen(self))
left():put()
right():put()
print(#self, rawlen(self), self[1], self[2])

--== R272V_v22_direct_method_captures
local a = {}
local b = {}
local c = {}
print(#a, #b, #c)
rawset(a, 2, true)
rawset(b, 2, true)
rawset(c, 2, true)
a.kind = 1
b.kind = 2
c.kind = 3
local o = {}
function o:put()
    a[1] = 1
    b[1] = 1
    c[1] = 1
    a.level = 1
    b.level = 2
    c.level = 3
    a.h = 4
    b.h = 5
    c.h = 6
end
o:put()
for _, t in {a, b, c} do
    print(#t, rawlen(t))
    for k, v in pairs(t) do print(k, v) end
end

--== R272V_v22_nested_loop_captures
local x = {}
local y = {}
local z = {}
rawset(x, 2, true)
rawset(y, 2, true)
rawset(z, 2, true)
local out = {}
for a = 1, 2 do
    for b = 1, 2 do
        for c = 1, 2 do
            out[#out + 1] = function() x[a] = b y[b] = c z[c] = a end
        end
    end
end
print(#x, #y, #z)
for _, put in out do put() end
for _, t in {x, y, z} do
    print(#t, rawlen(t))
    for k, v in pairs(t) do print(k, v) end
end

--== R272V_v18_AV13_B3a_popped_if_scope
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
if tonumber("0") then local t={} print(t) end
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2.q=3 t2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v18_AV13_B3b_discard_underscore
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local _=math.abs(3)
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local v={}
 out[#out+1]=v
 v.type=1 v.kind=2 v.label=3
 end
 local v2={}
 out[#out+1]=function() v2.q=3 v2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v18_NV13_B1_W2_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out = {}
local function run(x)
	for j = 1, 2 do
		do
			local a = x + j
			local t = {}
			out[#out + 1] = t
			t.type = 1 t.kind = 2 t.label = 3
			out[#out + 1] = a
		end
		if j == 9 then
			do
				local u = x + j
				out[#out + 1] = function() u += 1 return u end
			end
			local d = x + 1
			local other = x + 2
			out[#out + 1] = d + other
			return
		end
		local pad = x + 3
		local t = {}
		out[#out + 1] = function() t.q = 3 t.j = 4 return pad end
	end
end
run(1)
for _, v in out do if type(v) == "table" then local ks = {} for k in pairs(v) do ks[#ks+1] = tostring(k) end print(table.concat(ks, ","), #v, rawlen(v)) end end

--== R272V_v15_A_B4_joined_call_results
-- Forced fails O1g2, O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
local out={} local a,b=1,2
local d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,d17,d18,d19,d20,d21,d22,d23,d24,d25,d26,d27,d28,d29,d30,d31,d32,d33,d34,d35,d36,d37,d38,d39,d40,d41,d42,d43,d44,d45,d46,d47,d48,d49,d50,d51,d52,d53,d54,d55,d56,d57,d58,d59,d60,d61,d62,d63,d64,d65,d66,d67,d68,d69,d70,d71,d72,d73,d74,d75,d76,d77,d78,d79,d80,d81,d82,d83,d84,d85,d86,d87,d88,d89,d90,d91,d92,d93,d94,d95,d96,d97,d98,d99,d100,d101,d102,d103,d104,d105,d106,d107,d108,d109,d110,d111,d112,d113,d114,d115,d116,d117,d118,d119,d120,d121,d122,d123,d124,d125,d126,d127,d128,d129,d130,d131,d132,d133,d134,d135,d136,d137,d138,d139,d140,d141,d142,d143,d144,d145,d146,d147,d148,d149,d150,d151,d152,d153,d154,d155,d156,d157,d158,d159,d160,d161,d162,d163,d164,d165,d166,d167,d168,d169,d170,d171,d172,d173,d174,d175,d176,d177,d178,d179,d180,d181,d182,d183,d184,d185,d186,d187,d188,d189,d190,d191,d192,d193,d194
do
 local t={}
 out[1]=t
 out[2]=function() return t end
 t.type=1 t.kind=2 t.label=3
end
a,b=string.byte("abc",1,2)
for k in pairs(out[1]) do print(k) end
print(a,b)
if missing then print(d0) print(d1) print(d2) print(d3) print(d4) print(d5) print(d6) print(d7) print(d8) print(d9) print(d10) print(d11) print(d12) print(d13) print(d14) print(d15) print(d16) print(d17) print(d18) print(d19) print(d20) print(d21) print(d22) print(d23) print(d24) print(d25) print(d26) print(d27) print(d28) print(d29) print(d30) print(d31) print(d32) print(d33) print(d34) print(d35) print(d36) print(d37) print(d38) print(d39) print(d40) print(d41) print(d42) print(d43) print(d44) print(d45) print(d46) print(d47) print(d48) print(d49) print(d50) print(d51) print(d52) print(d53) print(d54) print(d55) print(d56) print(d57) print(d58) print(d59) print(d60) print(d61) print(d62) print(d63) print(d64) print(d65) print(d66) print(d67) print(d68) print(d69) print(d70) print(d71) print(d72) print(d73) print(d74) print(d75) print(d76) print(d77) print(d78) print(d79) print(d80) print(d81) print(d82) print(d83) print(d84) print(d85) print(d86) print(d87) print(d88) print(d89) print(d90) print(d91) print(d92) print(d93) print(d94) print(d95) print(d96) print(d97) print(d98) print(d99) print(d100) print(d101) print(d102) print(d103) print(d104) print(d105) print(d106) print(d107) print(d108) print(d109) print(d110) print(d111) print(d112) print(d113) print(d114) print(d115) print(d116) print(d117) print(d118) print(d119) print(d120) print(d121) print(d122) print(d123) print(d124) print(d125) print(d126) print(d127) print(d128) print(d129) print(d130) print(d131) print(d132) print(d133) print(d134) print(d135) print(d136) print(d137) print(d138) print(d139) print(d140) print(d141) print(d142) print(d143) print(d144) print(d145) print(d146) print(d147) print(d148) print(d149) print(d150) print(d151) print(d152) print(d153) print(d154) print(d155) print(d156) print(d157) print(d158) print(d159) print(d160) print(d161) print(d162) print(d163) print(d164) print(d165) print(d166) print(d167) print(d168) print(d169) print(d170) print(d171) print(d172) print(d173) print(d174) print(d175) print(d176) print(d177) print(d178) print(d179) print(d180) print(d181) print(d182) print(d183) print(d184) print(d185) print(d186) print(d187) print(d188) print(d189) print(d190) print(d191) print(d192) print(d193) print(d194) end

--== R272V_v16_A_B1_claimed_hash_layout
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t["q"]=1 t["x"]=2 end
end
print(#out[1],rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v16_A_B1_claimed_hash_layout_closure
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=function() return t end
 t.type=1 t.kind=2 t.label=3
 if j==9 then t["q"]=1 t["x"]=2 end
end
print(#out[1],rawlen(out[1]))
for k in pairs(out[2]()) do print(k) end

--== R272V_v16_A_B1_claimed_hash_hash
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t.a=1 t.b=2 t.c=3 t.d=4 t.e=5 end
 rawset(t,"a",true)
 end
 local t2={}
 out[#out+1]=function() return t2 end
 t2.type=1 t2.kind=2 t2.label=3
 if j==9 then t2["q"]=1 t2["x"]=2 end
end
for k in pairs(out[2]()) do print(k) end

--== R272V_v16_A_B1_claimed_hash_hash_nested
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t.a=1 t.b=2 t.c=3 t.d=4 t.e=5 end
 rawset(t,"a",true)
 end
 local t2={}
 out[#out+1]=function() if j==9 then t2["q"]=1 t2["x"]=2 end return t2 end
 t2.type=1 t2.kind=2 t2.label=3
end
for k in pairs(out[2]()) do print(k) end

--== R272V_v17_A_B2_claimed_paren_array
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
end
print(#out[1],rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v17_N_W3_padded_then_hash_paren
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O1g0-O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        if false then t[1] = 1 t[2] = 2 end
        rawset(t, 2, true)
    end
    if j >= 1 then
        local t = {}
        out[#out + 1] = t
        t.type = 1
        t.kind = 2
        t.label = 3
        if j == 9 then t[(1)] = 1 end
    end
end
print(#out[1], rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v17_N_W4_padded_then_hash_fornum_paren
-- Forced fails O2g0, O2g1, O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
--@ modes: normal roblox
-- Forced fails O2g0, O2g1, O2g2 on cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        if j == 9 then for i = 1, 2 do t[i] = i end end
        rawset(t, 2, true)
    end
    local t = {}
    out[#out + 1] = t
    t.type = 1
    t.kind = 2
    t.label = 3
    for i = 1, 2 do if j == 9 then t[(i)] = i end end
end
print(#out[1], rawlen(out[1]))
for k in pairs(out[2]) do print(k) end

--== R272V_v18_AV13_B3a_popped_if_scope_forced_sorted
--@ modes: forced
if tonumber("0") then local t={} print(t) end
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 end
 local t2={}
 out[#out+1]=function() t2.q=3 t2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v18_AV13_B3b_discard_underscore_forced_sorted
--@ modes: forced
local _=math.abs(3)
-- Forced fails O1g0-O2g2 on v16j, cc178a9 and this fix alike: register-reassigned table, no size prediction (#14).
local out={}
for j=1,2 do
 do local v={}
 out[#out+1]=v
 v.type=1 v.kind=2 v.label=3
 end
 local v2={}
 out[#out+1]=function() v2.q=3 v2.j=4 end
end
for _,v in out do if type(v)=="table" then local keys={} for k in pairs(v) do keys[#keys+1]=tostring(k) end table.sort(keys) print(table.concat(keys,","),#v,rawlen(v)) end end

--== R272V_v18_NV13_B1_W2_hash_forced_sorted
--@ modes: forced
local out = {}
local function run(x)
	for j = 1, 2 do
		do
			local a = x + j
			local t = {}
			out[#out + 1] = t
			t.type = 1 t.kind = 2 t.label = 3
			out[#out + 1] = a
		end
		if j == 9 then
			do
				local u = x + j
				out[#out + 1] = function() u += 1 return u end
			end
			local d = x + 1
			local other = x + 2
			out[#out + 1] = d + other
			return
		end
		local pad = x + 3
		local t = {}
		out[#out + 1] = function() t.q = 3 t.j = 4 return pad end
	end
end
run(1)
for _, v in out do if type(v) == "table" then local ks = {} for k in pairs(v) do ks[#ks+1] = tostring(k) end table.sort(ks) print(table.concat(ks, ","), #v, rawlen(v)) end end

--== R272V_v15_A_B4_joined_call_results_forced_sorted
--@ modes: forced
local out={} local a,b=1,2
local d0,d1,d2,d3,d4,d5,d6,d7,d8,d9,d10,d11,d12,d13,d14,d15,d16,d17,d18,d19,d20,d21,d22,d23,d24,d25,d26,d27,d28,d29,d30,d31,d32,d33,d34,d35,d36,d37,d38,d39,d40,d41,d42,d43,d44,d45,d46,d47,d48,d49,d50,d51,d52,d53,d54,d55,d56,d57,d58,d59,d60,d61,d62,d63,d64,d65,d66,d67,d68,d69,d70,d71,d72,d73,d74,d75,d76,d77,d78,d79,d80,d81,d82,d83,d84,d85,d86,d87,d88,d89,d90,d91,d92,d93,d94,d95,d96,d97,d98,d99,d100,d101,d102,d103,d104,d105,d106,d107,d108,d109,d110,d111,d112,d113,d114,d115,d116,d117,d118,d119,d120,d121,d122,d123,d124,d125,d126,d127,d128,d129,d130,d131,d132,d133,d134,d135,d136,d137,d138,d139,d140,d141,d142,d143,d144,d145,d146,d147,d148,d149,d150,d151,d152,d153,d154,d155,d156,d157,d158,d159,d160,d161,d162,d163,d164,d165,d166,d167,d168,d169,d170,d171,d172,d173,d174,d175,d176,d177,d178,d179,d180,d181,d182,d183,d184,d185,d186,d187,d188,d189,d190,d191,d192,d193,d194
do
 local t={}
 out[1]=t
 out[2]=function() return t end
 t.type=1 t.kind=2 t.label=3
end
a,b=string.byte("abc",1,2)
print(table.concat((function() local ks = {} for k in pairs(out[1]) do ks[#ks + 1] = k end table.sort(ks) return ks end)(), ","))
print(a,b)
if missing then print(d0) print(d1) print(d2) print(d3) print(d4) print(d5) print(d6) print(d7) print(d8) print(d9) print(d10) print(d11) print(d12) print(d13) print(d14) print(d15) print(d16) print(d17) print(d18) print(d19) print(d20) print(d21) print(d22) print(d23) print(d24) print(d25) print(d26) print(d27) print(d28) print(d29) print(d30) print(d31) print(d32) print(d33) print(d34) print(d35) print(d36) print(d37) print(d38) print(d39) print(d40) print(d41) print(d42) print(d43) print(d44) print(d45) print(d46) print(d47) print(d48) print(d49) print(d50) print(d51) print(d52) print(d53) print(d54) print(d55) print(d56) print(d57) print(d58) print(d59) print(d60) print(d61) print(d62) print(d63) print(d64) print(d65) print(d66) print(d67) print(d68) print(d69) print(d70) print(d71) print(d72) print(d73) print(d74) print(d75) print(d76) print(d77) print(d78) print(d79) print(d80) print(d81) print(d82) print(d83) print(d84) print(d85) print(d86) print(d87) print(d88) print(d89) print(d90) print(d91) print(d92) print(d93) print(d94) print(d95) print(d96) print(d97) print(d98) print(d99) print(d100) print(d101) print(d102) print(d103) print(d104) print(d105) print(d106) print(d107) print(d108) print(d109) print(d110) print(d111) print(d112) print(d113) print(d114) print(d115) print(d116) print(d117) print(d118) print(d119) print(d120) print(d121) print(d122) print(d123) print(d124) print(d125) print(d126) print(d127) print(d128) print(d129) print(d130) print(d131) print(d132) print(d133) print(d134) print(d135) print(d136) print(d137) print(d138) print(d139) print(d140) print(d141) print(d142) print(d143) print(d144) print(d145) print(d146) print(d147) print(d148) print(d149) print(d150) print(d151) print(d152) print(d153) print(d154) print(d155) print(d156) print(d157) print(d158) print(d159) print(d160) print(d161) print(d162) print(d163) print(d164) print(d165) print(d166) print(d167) print(d168) print(d169) print(d170) print(d171) print(d172) print(d173) print(d174) print(d175) print(d176) print(d177) print(d178) print(d179) print(d180) print(d181) print(d182) print(d183) print(d184) print(d185) print(d186) print(d187) print(d188) print(d189) print(d190) print(d191) print(d192) print(d193) print(d194) end

--== R272V_v16_A_B1_claimed_hash_layout_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t["q"]=1 t["x"]=2 end
end
print(#out[1],rawlen(out[1]))
local ks={} for k in pairs(out[2]) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v16_A_B1_claimed_hash_layout_closure_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=function() return t end
 t.type=1 t.kind=2 t.label=3
 if j==9 then t["q"]=1 t["x"]=2 end
end
print(#out[1],rawlen(out[1]))
local ks={} for k in pairs(out[2]()) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v16_A_B1_claimed_hash_hash_forced_sorted
--@ modes: forced
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t.a=1 t.b=2 t.c=3 t.d=4 t.e=5 end
 rawset(t,"a",true)
 end
 local t2={}
 out[#out+1]=function() return t2 end
 t2.type=1 t2.kind=2 t2.label=3
 if j==9 then t2["q"]=1 t2["x"]=2 end
end
local ks={} for k in pairs(out[2]()) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v16_A_B1_claimed_hash_hash_nested_forced_sorted
--@ modes: forced
local t={} print(t)
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t.a=1 t.b=2 t.c=3 t.d=4 t.e=5 end
 rawset(t,"a",true)
 end
 local t2={}
 out[#out+1]=function() if j==9 then t2["q"]=1 t2["x"]=2 end return t2 end
 t2.type=1 t2.kind=2 t2.label=3
end
local ks={} for k in pairs(out[2]()) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v17_A_B2_claimed_paren_array_forced_sorted
--@ modes: forced
local out={}
for j=1,2 do
 do local t={}
 out[#out+1]=t
 if false then t[1]=1 t[2]=2 end
 rawset(t,2,true)
 end
 local t={}
 out[#out+1]=t
 t.type=1 t.kind=2 t.label=3
 if j==9 then t[(1)]=1 end
end
print(#out[1],rawlen(out[1]))
local ks={} for k in pairs(out[2]) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v17_N_W3_padded_then_hash_paren_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        if false then t[1] = 1 t[2] = 2 end
        rawset(t, 2, true)
    end
    if j >= 1 then
        local t = {}
        out[#out + 1] = t
        t.type = 1
        t.kind = 2
        t.label = 3
        if j == 9 then t[(1)] = 1 end
    end
end
print(#out[1], rawlen(out[1]))
local ks={} for k in pairs(out[2]) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end

--== R272V_v17_N_W4_padded_then_hash_fornum_paren_forced_sorted
--@ modes: forced
local out = {}
for j = 1, 2 do
    do
        local t = {}
        out[#out + 1] = t
        if j == 9 then for i = 1, 2 do t[i] = i end end
        rawset(t, 2, true)
    end
    local t = {}
    out[#out + 1] = t
    t.type = 1
    t.kind = 2
    t.label = 3
    for i = 1, 2 do if j == 9 then t[(i)] = i end end
end
print(#out[1], rawlen(out[1]))
local ks={} for k in pairs(out[2]) do ks[#ks+1]=k end table.sort(ks) for _,k in ks do print(k) end
