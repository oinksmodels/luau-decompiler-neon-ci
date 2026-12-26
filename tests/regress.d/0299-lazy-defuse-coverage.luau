--== R299_lazy_defuse_long_linear
-- Lazy def-use coverage (refs upstream #257). computeDefUse (src/analysis.luau) builds eager def-use chains until the
-- use count passes 8 * instructions + 4096 in a function of at least 256 instructions, then, if duAllowsLazy holds,
-- switches to the lazy queries installed by duFinishLazy. Each of the 90 conditional definitions of `x` reaches all
-- 240 later reads, which is over 20,000 uses against a budget of roughly 11,000 at every optimization level. The
-- conditions read a table filled at run time, so none of them folds away.
-- The `x ^ 2` read after the conditions makes the lifter query useDefs for `x` (Lifter:constReg), so reachingDefs
-- walks back through all the conditional definitions. `x` stays a small integer, so the square is exact.
-- Uncaptured local: duFinishLazy with reachingDefs and defUsesOf.
local function run()
	local x, s, w = 0, 0, 0
	local t = {}
	for k = 1, 16 do
		t[k] = (k * 7) % 11
	end
	if t[1] == 7 then x = x + 1 end
	if t[2] < 2 then x = x * 2 % 1009 end
	if t[3] > 3 then x = 3 end
	if t[4] == 4 then x = x + 4 end
	if t[5] < 5 then x = x * 2 % 1009 end
	if t[6] > 6 then x = 6 end
	if t[7] == 5 then x = x + 7 end
	if t[8] < 8 then x = x * 2 % 1009 end
	if t[9] > 9 then x = 9 end
	if t[10] == 10 then x = x + 10 end
	if t[11] < 0 then x = x * 2 % 1009 end
	if t[12] > 1 then x = 12 end
	if t[13] == 3 then x = x + 13 end
	if t[14] < 3 then x = x * 2 % 1009 end
	if t[15] > 4 then x = 15 end
	if t[16] == 5 then x = x + 16 end
	if t[1] < 6 then x = x * 2 % 1009 end
	if t[2] > 7 then x = 18 end
	if t[3] == 10 then x = x + 19 end
	if t[4] < 9 then x = x * 2 % 1009 end
	if t[5] > 10 then x = 21 end
	if t[6] == 0 then x = x + 22 end
	if t[7] < 1 then x = x * 2 % 1009 end
	if t[8] > 2 then x = 24 end
	if t[9] == 8 then x = x + 25 end
	if t[10] < 4 then x = x * 2 % 1009 end
	if t[11] > 5 then x = 27 end
	if t[12] == 6 then x = x + 28 end
	if t[13] < 7 then x = x * 2 % 1009 end
	if t[14] > 8 then x = 30 end
	if t[15] == 6 then x = x + 31 end
	if t[16] < 10 then x = x * 2 % 1009 end
	if t[1] > 0 then x = 33 end
	if t[2] == 1 then x = x + 34 end
	if t[3] < 2 then x = x * 2 % 1009 end
	if t[4] > 3 then x = 36 end
	if t[5] == 2 then x = x + 37 end
	if t[6] < 5 then x = x * 2 % 1009 end
	if t[7] > 6 then x = 39 end
	if t[8] == 7 then x = x + 40 end
	if t[9] < 8 then x = x * 2 % 1009 end
	if t[10] > 9 then x = 42 end
	if t[11] == 0 then x = x + 43 end
	if t[12] < 0 then x = x * 2 % 1009 end
	if t[13] > 1 then x = 45 end
	if t[14] == 2 then x = x + 46 end
	if t[15] < 3 then x = x * 2 % 1009 end
	if t[16] > 4 then x = 48 end
	if t[1] == 7 then x = x + 49 end
	if t[2] < 6 then x = x * 2 % 1009 end
	if t[3] > 7 then x = 51 end
	if t[4] == 8 then x = x + 52 end
	if t[5] < 9 then x = x * 2 % 1009 end
	if t[6] > 10 then x = 54 end
	if t[7] == 5 then x = x + 55 end
	if t[8] < 1 then x = x * 2 % 1009 end
	if t[9] > 2 then x = 57 end
	if t[10] == 3 then x = x + 58 end
	if t[11] < 4 then x = x * 2 % 1009 end
	if t[12] > 5 then x = 60 end
	if t[13] == 3 then x = x + 61 end
	if t[14] < 7 then x = x * 2 % 1009 end
	if t[15] > 8 then x = 63 end
	if t[16] == 9 then x = x + 64 end
	if t[1] < 10 then x = x * 2 % 1009 end
	if t[2] > 0 then x = 66 end
	if t[3] == 10 then x = x + 67 end
	if t[4] < 2 then x = x * 2 % 1009 end
	if t[5] > 3 then x = 69 end
	if t[6] == 4 then x = x + 70 end
	if t[7] < 5 then x = x * 2 % 1009 end
	if t[8] > 6 then x = 72 end
	if t[9] == 8 then x = x + 73 end
	if t[10] < 8 then x = x * 2 % 1009 end
	if t[11] > 9 then x = 75 end
	if t[12] == 10 then x = x + 76 end
	if t[13] < 0 then x = x * 2 % 1009 end
	if t[14] > 1 then x = 78 end
	if t[15] == 6 then x = x + 79 end
	if t[16] < 3 then x = x * 2 % 1009 end
	if t[1] > 4 then x = 81 end
	if t[2] == 5 then x = x + 82 end
	if t[3] < 6 then x = x * 2 % 1009 end
	if t[4] > 7 then x = 84 end
	if t[5] == 2 then x = x + 85 end
	if t[6] < 9 then x = x * 2 % 1009 end
	if t[7] > 10 then x = 87 end
	if t[8] == 0 then x = x + 88 end
	if t[9] < 1 then x = x * 2 % 1009 end
	if t[10] > 2 then x = 90 end
	s = s + x ^ 2
	print(x, s, w)
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 2
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 6
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 10
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 14
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 18
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 22
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 26
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 30
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 34
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 38
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 42
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 46
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 50
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 54
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 58
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 62
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 66
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 70
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 74
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 78
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 82
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 86
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 90
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 94
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 98
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 102
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 106
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 110
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 114
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 118
	s = s - x % 3
	print(x, s, w)
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 122
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 126
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 130
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 134
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 138
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 142
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 146
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 150
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 154
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 158
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 162
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 166
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 170
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 174
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 178
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 182
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 186
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 190
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 194
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 198
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 202
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 206
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 210
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 214
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 218
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 222
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 226
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 230
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 234
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 238
	s = s - x % 3
	return x, s, w, table.concat(t, ",")
end
print(run())

--== R299_lazy_defuse_captured_and_param
-- `x` is a parameter (the -1 definition in reachingDefs) and, with `s` and `w`, captured by `peek`.
local function run(x)
	local s, w = 0, 0
	local t = {}
	for k = 1, 16 do
		t[k] = (k * 7) % 11
	end
	local function peek()
		return x, s, w
	end
	print(peek())
	if t[1] == 7 then x = x + 1 end
	if t[2] < 2 then x = x * 2 % 1009 end
	if t[3] > 3 then x = 3 end
	if t[4] == 4 then x = x + 4 end
	if t[5] < 5 then x = x * 2 % 1009 end
	if t[6] > 6 then x = 6 end
	if t[7] == 5 then x = x + 7 end
	if t[8] < 8 then x = x * 2 % 1009 end
	if t[9] > 9 then x = 9 end
	if t[10] == 10 then x = x + 10 end
	if t[11] < 0 then x = x * 2 % 1009 end
	if t[12] > 1 then x = 12 end
	if t[13] == 3 then x = x + 13 end
	if t[14] < 3 then x = x * 2 % 1009 end
	if t[15] > 4 then x = 15 end
	if t[16] == 5 then x = x + 16 end
	if t[1] < 6 then x = x * 2 % 1009 end
	if t[2] > 7 then x = 18 end
	if t[3] == 10 then x = x + 19 end
	if t[4] < 9 then x = x * 2 % 1009 end
	if t[5] > 10 then x = 21 end
	if t[6] == 0 then x = x + 22 end
	if t[7] < 1 then x = x * 2 % 1009 end
	if t[8] > 2 then x = 24 end
	if t[9] == 8 then x = x + 25 end
	if t[10] < 4 then x = x * 2 % 1009 end
	if t[11] > 5 then x = 27 end
	if t[12] == 6 then x = x + 28 end
	if t[13] < 7 then x = x * 2 % 1009 end
	if t[14] > 8 then x = 30 end
	if t[15] == 6 then x = x + 31 end
	if t[16] < 10 then x = x * 2 % 1009 end
	if t[1] > 0 then x = 33 end
	if t[2] == 1 then x = x + 34 end
	if t[3] < 2 then x = x * 2 % 1009 end
	if t[4] > 3 then x = 36 end
	if t[5] == 2 then x = x + 37 end
	if t[6] < 5 then x = x * 2 % 1009 end
	if t[7] > 6 then x = 39 end
	if t[8] == 7 then x = x + 40 end
	if t[9] < 8 then x = x * 2 % 1009 end
	if t[10] > 9 then x = 42 end
	if t[11] == 0 then x = x + 43 end
	if t[12] < 0 then x = x * 2 % 1009 end
	if t[13] > 1 then x = 45 end
	if t[14] == 2 then x = x + 46 end
	if t[15] < 3 then x = x * 2 % 1009 end
	if t[16] > 4 then x = 48 end
	if t[1] == 7 then x = x + 49 end
	if t[2] < 6 then x = x * 2 % 1009 end
	if t[3] > 7 then x = 51 end
	if t[4] == 8 then x = x + 52 end
	if t[5] < 9 then x = x * 2 % 1009 end
	if t[6] > 10 then x = 54 end
	if t[7] == 5 then x = x + 55 end
	if t[8] < 1 then x = x * 2 % 1009 end
	if t[9] > 2 then x = 57 end
	if t[10] == 3 then x = x + 58 end
	if t[11] < 4 then x = x * 2 % 1009 end
	if t[12] > 5 then x = 60 end
	if t[13] == 3 then x = x + 61 end
	if t[14] < 7 then x = x * 2 % 1009 end
	if t[15] > 8 then x = 63 end
	if t[16] == 9 then x = x + 64 end
	if t[1] < 10 then x = x * 2 % 1009 end
	if t[2] > 0 then x = 66 end
	if t[3] == 10 then x = x + 67 end
	if t[4] < 2 then x = x * 2 % 1009 end
	if t[5] > 3 then x = 69 end
	if t[6] == 4 then x = x + 70 end
	if t[7] < 5 then x = x * 2 % 1009 end
	if t[8] > 6 then x = 72 end
	if t[9] == 8 then x = x + 73 end
	if t[10] < 8 then x = x * 2 % 1009 end
	if t[11] > 9 then x = 75 end
	if t[12] == 10 then x = x + 76 end
	if t[13] < 0 then x = x * 2 % 1009 end
	if t[14] > 1 then x = 78 end
	if t[15] == 6 then x = x + 79 end
	if t[16] < 3 then x = x * 2 % 1009 end
	if t[1] > 4 then x = 81 end
	if t[2] == 5 then x = x + 82 end
	if t[3] < 6 then x = x * 2 % 1009 end
	if t[4] > 7 then x = 84 end
	if t[5] == 2 then x = x + 85 end
	if t[6] < 9 then x = x * 2 % 1009 end
	if t[7] > 10 then x = 87 end
	if t[8] == 0 then x = x + 88 end
	if t[9] < 1 then x = x * 2 % 1009 end
	if t[10] > 2 then x = 90 end
	s = s + x ^ 2
	print(peek())
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 2
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 6
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 10
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 14
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 18
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 22
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 26
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 30
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 34
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 38
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 42
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 46
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 50
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 54
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 58
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 62
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 66
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 70
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 74
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 78
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 82
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 86
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 90
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 94
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 98
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 102
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 106
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 110
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 114
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 118
	s = s - x % 3
	print(peek())
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 122
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 126
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 130
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 134
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 138
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 142
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 146
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 150
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 154
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 158
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 162
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 166
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 170
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 174
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 178
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 182
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 186
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 190
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 194
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 198
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 202
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 206
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 210
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 214
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 218
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 222
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[3] = x + 226
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[7] = x + 230
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[11] = x + 234
	s = s - x % 3
	s = s + x
	w = (w + x) % 1000
	t[15] = x + 238
	s = s - x % 3
	return x, s, w, peek, table.concat(t, ",")
end
local x, s, w, peek, cells = run(tonumber("1"))
print(x, s, w, cells)
print(peek())
