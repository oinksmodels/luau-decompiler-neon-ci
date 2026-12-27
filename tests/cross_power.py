"""Cross-optimization regressions: the whole trace must match one original endpoint."""
from collections import Counter
from pathlib import Path
import re
import sys

from harness_r3 import CONFIGS, Decompiler, code_offsets, load_cases, roblox_encode, run_program

# #192: restored calls a false BQ4.1 gap used to discard (case -> (call text, count at O2g1/g2, normal and roblox)).
BQ192_CALLS = {
    "BQ192_TRAILING_GETTER": ("mirror(", 2),
    "BQ192_SPLIT_INDEX_DISJOINT": ("mirror(", 2),
    "BQ192_ISSUE_MIRROR_METHOD": ("mirror(", 2), "BQ192_ISSUE_MIRROR_LOCAL": ("mirror(", 2),
    "BQ192_ISSUE_PREDICATE": ("mirror(", 1), "BQ192_ASSIGNED_FIELD_FUNCTION": ("scale(", 2),
    "BQ192_TABLE_OF_CLOSURES": ("triple(", 2), "BQ192_IIFE": ("bump(", 2),
    "BQ192_PLAIN_PREDICATE_TAIL": ("weight(", 2), "BQ192_COMPARISON_TAIL": ("weight(", 2),
    "BQ192_REVERSED_COMPARISON": ("weight(", 2),
    "BQ192_APPLY_WEIGHT": ("apply(", 1),
    "BQ192_APPLY_WEIGHT_FRAMES": ("apply(", 1),
    "BQ192_APPLY_WEIGHT_UNRELATED_PARAM": ("apply(", 1),
    "BQ192_NOOP_SAME_LINE_RETURN": ("weight(", 1),
    "BQ192_NOOP_CMP_SAME_LINE_RETURN": ("weight(", 1),
    "BQ192_EACH_HELPER": ("weight(", 2),
    "BQ192_SIBLING_TAIL_ACCESSORS": ("weight(", 2),
    "BQ192_NESTED_HELPER_CHAIN": ("weight(", 2),
    "BQ192_SIBLING_CALLERS": ("weight(", 2),
    "BQ192_USE_AND_MAIN_CALLERS": ("weight(", 2),
    "BQ192_UNRELATED_RECURSIVE": ("weight(", 1),
    "BQ192_UNRELATED_LOCAL_UPVAL": ("weight(", 1),
    "BQ192_UNRELATED_BOOL_ARG": ("weight(", 1),
    "BQ192_UNRELATED_ZERO_ARG_CB": ("weight(", 1),
    "BQ192_TW_DIRECT_CONTROL": ("weight(", 1),
}
# Conservative split-return refusal: BQ192_TRAILING_GETTER_FRAMES compiles to the exact same 862-byte O2g1
# bytecode as BQ192_NEG_TRAILING_GETTER_TWIN and indexes a metatable-bearing table M (observable __index), so
# Pass 3 refuses it with a real BQ4.1 inlineGap. (BQ192_TRAILING_GETTER indexes a provably plain non-escaping
# local table `{ n = 3 }` that cannot invoke __index or throw, so it stays in BQ192_CALLS as on main.)
# Pass-3 split-return negatives/refusals: case -> expected owner proto debugname.
# Every entry must fail in Pass 3 directly (non-budget match) with that exact split-return helper as owner.
BQ192_PASS3_GAPS = {
    "BQ192_NEG_T_UNMASK_OBSERVABLE_PREDICATE": "f",
    "BQ192_NEG_N_FORMATTED_INDEX": "f",
    "BQ192_NEG_H_PLAIN_METHOD_AFTER": "f",
    "BQ192_NEG_S_SETLIST_FIELD_AFTER_COPY": "f",
    "BQ192_NEG_TRAILING_GETTER_TWIN": "get",
    "BQ192_TRAILING_GETTER_FRAMES": "get",
    "BQ192_NEG_SPLIT_INDEX_LOCAL_STORE": "f",
    "BQ192_NEG_SPLIT_AND_SHIFT": "f",
    "BQ192_NEG_SPLIT_SUBRK_CONST_ERR": "f",
    "BQ192_NEG_SPLIT_DIV_TO_DIVRK": "f",
    "BQ192_NEG_SPLIT_AND_ADD_TO_ADDK": "f",
    "BQ192_NEG_SPLIT_AND_SUB_TO_SUBRK": "f",
    "BQ192_NEG_SPLIT_ESCAPED_PLAIN_TABLE": "get",
    "BQ192_NEG_SPLIT_CAPTURED_MT_TABLE": "get",
    "BQ192_NEG_SPLIT_OWN_SUBRK": "f",
    "BQ192_NEG_SPLIT_ADDK_SPILL": "f",
    "BQ192_NEG_SPLIT_AND_ADDK_SPILL": "f",
    "BQ192_NEG_SPLIT_0PARAM_ADDK_SPILL": "f",
}
BQ192_REFUSED = {
    "BQ192_TRAILING_GETTER_FRAMES": "mirror(",
}


# Non-vararg frame-depth checks at O2g1/O2g2 (O2g0 has no line info for de-inlining, so g0 hits the unrelated
# printer-side indirect-call F0 loss). Verifies both 1-attempt restoration AND full O2/O1/O0 frame preservation.
BQ192_NONVARARG_APPLY_CHECKS = [
    ("BQ192_APPLY_WEIGHT_NONVARARG", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use
"""),
    ("BQ192_APPLY_WEIGHT_UNRELATED_ARITY2_NONVARARG", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated
"""),
    ("BQ192_APPLY_WEIGHT_UNRELATED_ARITY2_WITH_LOG_NONVARARG", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	table.insert(log, 0)
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated
"""),
    ("BQ192_APPLY_WEIGHT_UNRELATED_ARITY2_WITH_PING_NONVARARG", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local ping = print
local function use(x)
	ping("check")
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated
"""),
    ("BQ192_APPLY_WEIGHT_UNRELATED_ARITY2_WITH_FIXED_MULTI_PING_NONVARARG", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local function getPing()
	return true, print
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local ok, ready, ping = pcall(getPing)
local function use(x)
	ping("check")
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated, ok, ready
"""),
    ("BQ192_N2T_UPVALUE_ARG_TOPLEVEL", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, w2)
	return q
end
print(pcall(use, w2))
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_N2T_PARAM_ARG_CONTROL", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_N2_IPAIRS_LOOP_CLOSURE", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local w2 = setmetatable({}, { __mul = note })
for i, f in ipairs({ w2 }) do
	local function use(x)
		local q = apply(weight, x or f)
		return q
	end
	print(pcall(use, f))
end
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_T_SETLIST_TEMPS", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local m = { 1, 2, 3 }
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated
"""),
    ("BQ192_DEAD_ARG_TEMPS_SUFFIX", (
        """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
local keep = table.pack(""" + ",".join(["apply"] * 96) + """)
local flag = _G.isMissing
""" + "if flag then return end\n" * 40 + """print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated
"""
    )),
    ("BQ192_MANY_HELPERS_AND_BRANCHES", (
        """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
"""
        + "".join(f"local function h{i}(v)\n\tlocal t = v * 2\n\treturn t + {i}\nend\n" for i in range(1, 36))
        + "local flag = _G.isMissing\n"
        + "if flag then return end\n" * 80
        + "".join(f"local function c{i}(y)\n\tlocal a = h{i}(y)\n\treturn a + 1\nend\n" for i in range(1, 36))
        + """local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
local keep = table.pack(""" + ",".join(["apply"] * 96) + """)
"""
        + "if flag then return end\n" * 40
        + """local function tailUse(y)
	return y + keep.n
end
local function holdH()
	return """ + ", ".join(f"h{i}" for i in range(1, 36)) + """
end
print(pcall(use, setmetatable({}, { __mul = note })), pcall(tailUse, 1))
print(table.concat(log, ","))
return use, unrelated, holdH, """ + ", ".join(f"c{i}" for i in range(1, 36)) + "\n"
    )),
    ("BQ192_LATER_LOOP_BUDGET_ISOLATION", (
        """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
local flag = _G.isMissing
local a0 = apply
local """ + ", ".join(f"a{i}" for i in range(1, 97)) + "\nfor _, v in ipairs({}) do\n"
        + "if flag then return end\n" * 80
        + "".join(f"a{i} = a{i - 1}\n" for i in range(96, 0, -1))
        + """end
local function sink() return a96 end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated, sink
"""
    )),
    ("BQ192_SEQUENTIAL_LOOPS_LINEAR_SCHEDULER", (
        """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
local x, y = apply, nil
local xs = {}
""" + ("for _, v in ipairs(xs) do y = x end\nx = nil\nfor _, v in ipairs(xs) do x = y end\ny = nil\n") * 48
        + """local function sink() return x end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated, sink
"""
    )),
    ("BQ192_N3_VAL_ALIAS_APPLY", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local h = apply
local function use(x)
	if h == nil then print("nil") end
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_N3_REF_HOLDS_APPLY_MUTATED_AFTER", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local h = apply
local function use(x)
	if h == nil then print("nil") end
	local q = apply(weight, x)
	return q
end
h = nil
print(pcall(use, w2))
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_N3C_DIRECT_H_CALL", """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local h = apply
local function use(x)
	if h == nil then print("nil") end
	local q = h(weight, x)
	return q
end
print(pcall(use, w2))
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_P3_ADD_NEXT_LINE", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local function unrelated(a, b)
	return a + b
end
local n = 0
n += 1
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_P3_MODULE_COUNTER", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local M = {}
local function area(w, h)
	return w * h
end
M.area = area
M.count = 0
M.count = M.count * 2
print(table.concat(log, ","))
return M
"""),
    ("BQ192_P3_LEN_AFTER_LEN_FN", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local function size(t)
	return #t
end
local n = #log
print(n)
print(table.concat(log, ","))
return size
"""),
    ("BQ192_P3C_INDEX_HELPER_THEN_FIELD", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
local cfg = {a = 1}
local function get(t, k)
	return t[k]
end
print(cfg.a)
print(pcall(use, w2))
print(table.concat(log, ","))
return get
"""),
    ("BQ192_P3_ONE_LINE_ADD_CHAIN", (
        """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local n = #log
local k = #log
local function unrelated(a, b)
	return a + b
end
""" + ("n += k; " * 96) + """print(n)
print(table.concat(log, ","))
return unrelated
"""
    )),
    ("BQ192_P3_AND_COPY_INCREMENT", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local function unrelated(a, b, c)
	return (a and b) + c
end
local n = #log
local m = n; m += 1; print(n, m)
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_P3_AND_PRINT_EXPR_AFTER_LEN", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local function unrelated(a, b, c)
	return (a and b) + c
end
local n = #log
print((true and n) + 1)
print(table.concat(log, ","))
return unrelated
"""),
    ("BQ192_P3_SUB_LOADN_SUBRK", """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local function unrelated(a, b, c)
	return a - b
end
local m = 2; m = 1 - m; print(m)
print(table.concat(log, ","))
return unrelated
"""),
]


def _make_p3_chain_src(n_adds):
    return (
        """
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local w2 = setmetatable({}, { __mul = note })
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	local q = apply(weight, x)
	return q
end
print(pcall(use, w2))
local n = #log
local k = #log
local function unrelated(a, b)
	return a + b
end
"""
        + ("n += k; " * n_adds)
        + """print(n)
print(table.concat(log, ","))
return unrelated
"""
    )


def _make_seq_loops_src(n_pairs):
    return (
        """
local function unrelated(fn, a, b)
	return fn(a, b)
end
local log = {}
local function note()
	local d = 0 while debug.info(d + 1, "f") do d += 1 end table.insert(log, d)
	return 4
end
local function weight(v)
	local w = v * 2
	return w - 6
end
local function apply(g, x)
	local r = g(x)
	return r
end
local function use(x)
	print("check")
	local q = apply(weight, x)
	return q
end
local x, y = apply, nil
local xs = {}
"""
        + ("for _, v in ipairs(xs) do y = x end\nx = nil\nfor _, v in ipairs(xs) do x = y end\ny = nil\n") * n_pairs
        + """local function sink() return x end
print(pcall(use, setmetatable({}, { __mul = note })))
print(table.concat(log, ","))
return use, unrelated, sink
"""
    )


def attempt_counter(build):
    """A decompiler that counts decompileOnce calls, gap metadata, and Pass-3 / protoFlowOf work & timings."""
    src = Path(build).read_text()
    anchor = "local function decompileOnce(bytecode, options, outerSkip, clock0, ctorSkip, forceRefusals)\n"
    probe = src.replace(anchor, anchor + "\tDecompiler.attempts = (Decompiler.attempts or 0) + 1\n", 1)
    assert probe != src, "decompileOnce anchor not found in build"
    consumer = "local function bqConsumes(F, j, held)\n"
    assert consumer in probe
    probe = probe.replace(consumer, consumer + """
    if j.op == OP.CALL then
        if held[j.a] and held[j.a + 1] and j.b == 2 then Decompiler.heldCall = true end
        if not held[j.a] and held[j.a + 1] and j.b == 2 and j.c == 0 then Decompiler.openCall = true end
    end
""", 1)
    gap_anchor = "outerSkip.noInline, outerSkip.inlineGap = true, chunk.inlineGap\n"
    assert gap_anchor in probe
    probe = probe.replace(
        gap_anchor,
        gap_anchor
        + "\t\tDecompiler.inlineGap = chunk.inlineGap ~= nil\n"
        + "\t\tDecompiler.inlineGapPass = chunk.inlineGap and chunk.inlineGap.pass or 0\n"
        + "\t\tDecompiler.inlineGapOwner = chunk.inlineGap and chunk.inlineGap.owner or -1\n"
        + "\t\tDecompiler.inlineGapBudget = chunk.inlineGap and chunk.inlineGap.budget == true or false\n"
        + "\t\tlocal _go = chunk.inlineGap and chunk.protos[chunk.inlineGap.owner]\n"
        + "\t\tDecompiler.inlineGapOwnerName = _go and (_go.debugname or '') or ''\n",
        1,
    )
    step_anchor = "\t\tlocal function stepBlock(bi)\n"
    assert probe.count(step_anchor) == 1, "stepBlock anchor not unique in build"
    probe = probe.replace(step_anchor, step_anchor + "\t\t\tDecompiler.flowSteps = (Decompiler.flowSteps or 0) + 1\n", 1)
    scc_anchor = "\t\tlocal budgetScale = math.max(32, nUsed * 8)\n\t\tfor ci = nScc, 1, -1 do\n\t\t\tlocal comp = sccs[ci]\n"
    assert probe.count(scc_anchor) == 1, "scc loop anchor not unique in build"
    probe = probe.replace(
        scc_anchor,
        "\t\tlocal _pf_t0 = os.clock()\n"
        + "\t\tDecompiler.flowBlocks = (Decompiler.flowBlocks or 0) + nBlocks\n"
        + "\t\tlocal budgetScale = math.max(32, nUsed * 8)\n"
        + "\t\tfor ci = nScc, 1, -1 do\n"
        + "\t\t\tDecompiler.schedInspections = (Decompiler.schedInspections or 0) + 1\n"
        + "\t\t\tlocal comp = sccs[ci]\n",
        1,
    )
    pf_end_anchor = "\t\tinProgress[X] = nil\n\t\tif not isSite then\n"
    assert probe.count(pf_end_anchor) == 1, "protoFlowOf end anchor not unique in build"
    probe = probe.replace(
        pf_end_anchor,
        "\t\tDecompiler.pfTime = (Decompiler.pfTime or 0) + (os.clock() - _pf_t0)\n" + pf_end_anchor,
        1,
    )
    seed_anchor = "\t\t\t\tfor k = #comp, 1, -1 do\n\t\t\t\t\tlocal bi = comp[k]\n"
    assert probe.count(seed_anchor) == 1, "queue seed anchor not unique in build"
    probe = probe.replace(
        seed_anchor,
        "\t\t\t\tfor k = #comp, 1, -1 do\n"
        + "\t\t\t\t\tDecompiler.schedInspections = (Decompiler.schedInspections or 0) + 1\n"
        + "\t\t\t\t\tlocal bi = comp[k]\n",
        1,
    )
    pop_anchor = "\t\t\t\twhile qHead <= curQTail do\n\t\t\t\t\tlocal bi = q[qHead]\n"
    assert probe.count(pop_anchor) == 1, "queue pop anchor not unique in build"
    probe = probe.replace(
        pop_anchor,
        "\t\t\t\twhile qHead <= curQTail do\n"
        + "\t\t\t\t\tDecompiler.schedInspections = (Decompiler.schedInspections or 0) + 1\n"
        + "\t\t\t\t\tlocal bi = q[qHead]\n",
        1,
    )
    tarjan_anchor = "\t\twhile dn > 0 do\n\t\t\tlocal u, step = dfsNode[dn], dfsStep[dn]\n"
    assert probe.count(tarjan_anchor) == 1, "tarjan loop anchor not unique in build"
    probe = probe.replace(
        tarjan_anchor,
        "\t\twhile dn > 0 do\n"
        + "\t\t\tDecompiler.tarjanSteps = (Decompiler.tarjanSteps or 0) + 1\n"
        + "\t\t\tlocal u, step = dfsNode[dn], dfsStep[dn]\n",
        1,
    )
    p3_start_anchor = "\t\t-- Pass 3: catch specialized inlined copies of split multi-line return expressions whose ops land past sourceEnd(F).\n"
    assert probe.count(p3_start_anchor) == 1, "Pass 3 start anchor not unique in build"
    probe = probe.replace(p3_start_anchor, "\t\tlocal _p3_t0 = os.clock()\n" + p3_start_anchor, 1)
    p3_end_anchor = "\t\treturn true\n\tend\nend\n\n-- upvalue u of a function"
    assert probe.count(p3_end_anchor) == 1, "Pass 3 end anchor not unique in build"
    probe = probe.replace(
        p3_end_anchor,
        "\t\tDecompiler.p3Time = (Decompiler.p3Time or 0) + (os.clock() - _p3_t0)\n" + p3_end_anchor,
        1,
    )
    p3_anchor = "\t\t\t\t\tfor pc = 0, p.sizecode - 1 do\n\t\t\t\t\t\tlocal i = p.origCode[pc]\n\t\t\t\t\t\tif not i then\n"
    assert probe.count(p3_anchor) == 1, "Pass 3 loop anchor not unique in build"
    probe = probe.replace(
        p3_anchor,
        "\t\t\t\t\tDecompiler.p3Code = (Decompiler.p3Code or 0) + p.sizecode\n"
        + "\t\t\t\t\tfor pc = 0, p.sizecode - 1 do\n"
        + "\t\t\t\t\t\tDecompiler.p3Steps = (Decompiler.p3Steps or 0) + 1\n"
        + "\t\t\t\t\t\tlocal i = p.origCode[pc]\n\t\t\t\t\t\tif not i then\n",
        1,
    )
    p3_cand_anchor = "\t\t\t\t\t\t\t\tfor _, iv in cands do\n\t\t\t\t\t\t\t\t\tsplitBudget -= 1\n"
    assert probe.count(p3_cand_anchor) == 1, "Pass 3 candidate anchor not unique in build"
    probe = probe.replace(
        p3_cand_anchor,
        "\t\t\t\t\t\t\t\tfor _, iv in cands do\n"
        + "\t\t\t\t\t\t\t\t\tDecompiler.p3CandSteps = (Decompiler.p3CandSteps or 0) + 1\n"
        + "\t\t\t\t\t\t\t\t\tsplitBudget -= 1\n",
        1,
    )
    probe_path = Path(".scratch") / "cross_power_attempts.luau"
    probe_path.parent.mkdir(exist_ok=True)
    probe_path.write_text(probe)
    dec = Decompiler(str(probe_path))
    reset = dec.L.load_chunk(
        "DEC.attempts, DEC.heldCall, DEC.openCall, DEC.inlineGap, DEC.inlineGapPass, DEC.inlineGapOwner, "
        "DEC.inlineGapBudget, DEC.inlineGapOwnerName, DEC.flowSteps, DEC.flowBlocks, DEC.schedInspections, "
        "DEC.tarjanSteps, DEC.p3Steps, DEC.p3CandSteps, DEC.p3Code, DEC.p3Time, DEC.pfTime = "
        "0, false, false, false, 0, -1, false, '', 0, 0, 0, 0, 0, 0, 0, 0, 0"
    )
    count = dec.L.load_chunk(
        "return DEC.attempts, DEC.heldCall, DEC.openCall, DEC.inlineGap, DEC.inlineGapPass, DEC.inlineGapOwner, "
        "DEC.inlineGapBudget, DEC.inlineGapOwnerName, DEC.flowSteps, DEC.flowBlocks, DEC.schedInspections, "
        "DEC.tarjanSteps, DEC.p3Steps, DEC.p3CandSteps, DEC.p3Code, DEC.p3Time, DEC.pfTime"
    )

    def decompile(bc):
        reset()
        ok, text, errors = dec.decompile(bc)
        (
            attempts, held, opened, has_gap, gap_pass, gap_owner, gap_budget, gap_owner_name,
            flow_steps, flow_blocks, sched_insp, tarjan_steps, p3_steps, p3_cand_steps, p3_code,
            p3_time, pf_time,
        ) = count()
        return (
            ok, text, errors, int(attempts), held, opened, has_gap, int(gap_pass), int(gap_owner),
            bool(gap_budget), str(gap_owner_name), int(flow_steps), int(flow_blocks), int(sched_insp),
            int(tarjan_steps), int(p3_steps), int(p3_cand_steps), int(p3_code),
            float(p3_time), float(pf_time),
        )
    return decompile


def compare(build):
    cases = (load_cases("tests/regress.d/0021-power-saved-reads.luau")
             + load_cases("tests/regress.d/0152-cr-cross-level-power.luau"))
    assert cases
    cases.extend(load_cases("tests/regress.d/0008-cross-level-table-sizing.luau"))
    tables = load_cases("tests/regress.d/0034-dg-unsized-tables.luau")
    cases.extend(case for case in tables if case[0].startswith(("DG_CG1C_MV_", "DG_R19_")))
    cases.extend(load_cases("tests/regress.d/0068-cross-level-constructor.luau"))
    cases.extend(load_cases("tests/regress.d/0069-stripped-table-order.luau"))
    cases.extend(load_cases("tests/regress.d/0126-buffered-table-stores.luau"))
    cases.extend(load_cases("tests/regress.d/0194-saved-receivers.luau"))
    cases.extend(load_cases("tests/regress.d/0193-unsized-grouping.luau"))
    cases.extend(load_cases("tests/regress.d/0192-bq41-line-attribution.luau"))
    fastcalls = load_cases("tests/regress.d/0005-fastcall-captured-argument.luau")
    cases.extend(case for case in fastcalls if case[0] != "AO_S384_LOCAL_LIMIT")
    keep, offsets = code_offsets(Path(build).read_text())
    plain = Decompiler(build)
    forced = Decompiler(build, ", forceDispatch=true")
    counted = attempt_counter(build)
    failures = Counter()
    comparisons = 0
    for name, src in cases:
        before = failures.total()
        originals = {cfg: run_program(src, *cfg) for cfg in CONFIGS}
        assert all(ok for ok, _, _ in originals.values()), name
        if name.startswith("AO_S384_"):
            assert all("=> RET " in trace for _, trace, _ in originals.values()), name
            if name.endswith("_WRITER"):
                assert originals[0, 0][1] != originals[2, 0][1], name
        for source, (_, expected, bc) in originals.items():
            for mode, dec, data in (("normal", plain, bc), ("forced", forced, bc),
                                    ("roblox", plain, roblox_encode(bc, offsets(bc)))):
                ok, text, errors = dec.decompile(data)
                assert ok and not errors, (name, mode, source, text)
                if name.startswith("AO_S384_") and source[0] == 2 and mode != "forced":
                    inline = re.search(r"math\.max\(\w+, \(\w+\(4\)\)\)", text)
                    assert bool(inline) == (not name.endswith("_WRITER")), (name, mode, source, text)
                if name in BQ192_CALLS and source[0] == 2 and source[1] > 0 and mode != "forced":
                    call, count = BQ192_CALLS[name]
                    assert text.count(call) == count + 1, (name, mode, source, text)  # + the definition
                    if mode == "normal":
                        _, again, _, attempts = counted(data)[:4]
                        assert again == text and attempts == 1, (name, source, attempts)
                if name in BQ192_REFUSED and source[0] == 2 and source[1] > 0 and mode != "forced":
                    assert text.count(BQ192_REFUSED[name]) == 1, (name, mode, source, text)  # definition only (no restored calls)
                # A negative keeps at least one restorable call, so the coverage check runs and refuses: an exemption
                # or gate that wrongly lets the chunk through takes one attempt.
                if (name.startswith("BQ192_NEG_") or name in BQ192_REFUSED) and source[0] == 2 and source[1] > 0 and mode == "normal":
                    attempts, held, opened, has_gap, gap_pass, gap_owner, gap_budget, gap_owner_name = counted(data)[3:11]
                    assert attempts == 2 and has_gap, (name, source, attempts, has_gap)
                    if name in BQ192_PASS3_GAPS:
                        assert gap_pass == 3 and not gap_budget and gap_owner_name == BQ192_PASS3_GAPS[name], (
                            name, source, gap_pass, gap_budget, gap_owner, gap_owner_name, BQ192_PASS3_GAPS[name]
                        )
                    if name == "BQ192_NEG_CALL_FRAME":
                        assert held, (name, source, text)
                    if name in ("BQ192_NEG_OPEN_ARGUMENTS", "BQ192_NEG_OPEN_ARGS_OWN_LINE"):
                        assert opened, (name, source, text)
                if name == "DG_BUFFERED_OTHER_RECEIVER" and source[0] == 2 and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                # Either trace alone would also allow pinning the empty local to O0.
                if name == "R19_VARIABLE_KEY_OPEN_LIST" and source in ((0, 0), (0, 1)) and mode != "forced":
                    assert " = {}" in text, (name, mode, source, text)
                for target, (_, alternate, _) in originals.items():
                    # Forced O0 register stores do not follow target prediction (#14).
                    if (mode == "forced" and source[0] == 0 and target[0] != 0
                            and name in ("DG_R19_UNKNOWN_MIX", "R19_SINGLE_ARRAY_KEY")):
                        continue
                    comparisons += 1
                    ok, got, _ = run_program(text, *target)
                    if not ok or got not in (expected, alternate):
                        key = name, mode
                        if not failures[key]:
                            print(key, source, "->", target, "expected", repr(expected),
                                  "or", repr(alternate), "got", repr(got))
                        failures[key] += 1
        print(name, "mismatches:", failures.total() - before, flush=True)
    for name, src in BQ192_NONVARARG_APPLY_CHECKS:
        before = failures.total()
        originals = {(o, g): run_program(src, o, g) for o in (0, 1, 2) for g in (1, 2)}
        assert all(ok for ok, _, _ in originals.values()), name
        for g in (1, 2):
            source = (2, g)
            _, expected, bc = originals[source]
            for mode, dec, data in (("normal", plain, bc), ("roblox", plain, roblox_encode(bc, offsets(bc)))):
                ok, text, errors = dec.decompile(data)
                assert ok and not errors, (name, mode, source, text)
                assert text.count("apply(") == 2, (name, mode, source, text)
                if mode == "normal":
                    (
                        _, again, _, attempts, _, _, _, _, _, _, _,
                        flow_steps, flow_blocks, sched_insp, tarjan_steps,
                        p3_steps, p3_cand_steps, p3_code, _, _,
                    ) = counted(data)
                    assert again == text and attempts == 1, (name, source, attempts)
                    if name == "BQ192_SEQUENTIAL_LOOPS_LINEAR_SCHEDULER":
                        # Linear Tarjan-SCC work bound: 96 sequential ipairs loops (~289 blocks) must bound
                        # actual scheduler selection/dispatch inspections (SCC iterations + queue seeds + pops)
                        # as well as block transfers and Tarjan DFS steps linearly in flow_blocks.
                        assert flow_blocks > 0 and sched_insp < 4 * flow_blocks and flow_steps < 4 * flow_blocks, (
                            name, source, sched_insp, flow_steps, flow_blocks
                        )
                        assert tarjan_steps < 8 * flow_blocks, (name, source, tarjan_steps, flow_blocks)
                    if name == "BQ192_P3_ONE_LINE_ADD_CHAIN":
                        # Strictly linear Pass-3 forward operand-feed pass on 96 same-line `n += k;` ops:
                        # confirm all 96 candidates were reached and visited without quadratic blowup.
                        assert p3_code > 96 and p3_cand_steps >= 96 and p3_steps <= p3_code and p3_cand_steps <= p3_code, (
                            name, source, p3_steps, p3_cand_steps, p3_code
                        )
                for o in (0, 1, 2):
                    target = (o, g)
                    _, alternate, _ = originals[target]
                    comparisons += 1
                    ok, got, _ = run_program(text, *target)
                    if not ok or got != alternate:
                        key = name, mode
                        if not failures[key]:
                            print(key, source, "->", target, "expected", repr(alternate), "got", repr(got))
                        failures[key] += 1
        print(name, "mismatches:", failures.total() - before, flush=True)
    # Two-size empirical scaling guards (catches unhooked quadratic inner loops in Pass 3 or protoFlowOf):
    # 8x size jump on same-line `n += k;` chain (96 -> 768) and 8x jump on sequential ipairs loops (48 -> 384).
    # Quadratic work grows ~64x (8^2) while linear work grows ~8x; thresholds 18x / 20x sit cleanly in between.
    bc_p3_s = run_program(_make_p3_chain_src(96), 2, 1)[2]
    bc_p3_l = run_program(_make_p3_chain_src(768), 2, 1)[2]
    t_p3_s = min(counted(bc_p3_s)[18] for _ in range(3))
    r_p3_l = [counted(bc_p3_l) for _ in range(3)]
    t_p3_l = min(r[18] for r in r_p3_l)
    assert r_p3_l[0][3] == 1 and r_p3_l[0][16] >= 768, ("p3_scale", r_p3_l[0][3], r_p3_l[0][16])
    assert t_p3_l < max(0.005, 18.0 * t_p3_s), ("p3_scale_quadratic", t_p3_s, t_p3_l)
    bc_pf_s = run_program(_make_seq_loops_src(48), 2, 1)[2]
    bc_pf_l = run_program(_make_seq_loops_src(384), 2, 1)[2]
    t_pf_s = min(counted(bc_pf_s)[19] for _ in range(3))
    r_pf_l = [counted(bc_pf_l) for _ in range(3)]
    t_pf_l = min(r[19] for r in r_pf_l)
    assert r_pf_l[0][3] == 1 and r_pf_l[0][12] >= 2000, ("pf_scale", r_pf_l[0][3], r_pf_l[0][12])
    assert t_pf_l < max(0.015, 20.0 * t_pf_s), ("pf_scale_quadratic", t_pf_s, t_pf_l)
    print(f"scaling: p3(96->768)={t_p3_s*1e3:.3f}ms->{t_p3_l*1e3:.3f}ms pf(48->384)={t_pf_s*1e3:.3f}ms->{t_pf_l*1e3:.3f}ms", flush=True)
    print(build, comparisons, "comparisons; mismatches:", dict(failures))
    return failures


if __name__ == "__main__":
    sys.exit(bool(compare(sys.argv[1])))
