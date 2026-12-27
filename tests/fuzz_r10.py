"""Captured-table shape generator. Round 2 starts at seed 1000000.

Use --dump SEED or BUILD START COUNT [normal forced roblox].
"""
import random

from fuzz_r3a2 import run

KEYS = ["name", "value", "flag", "kind", "size", "id", "data", "count", "type", "key", "label", "info", "x", "y",
        "z", "w", "h", "title", "index", "owner", "parent", "state", "score", "level"]
SHOW = [
    "local function show(tag, v)",
    "\tlocal o = {}",
    "\tfor k in pairs(v) do o[#o + 1] = tostring(k) end",
    "\tprint(tag, table.concat(o, \",\"), #v, rawlen(v))",
    "end",
]

# Key sets whose pairs order changes under a wrong table-size reservation.
DISC = [
    ('count', 'data', 'type'), ('count', 'flag', 'name', 'value'), ('count', 'h', 'name', 'flag'),
    ('count', 'index', 'label'), ('count', 'size', 'key', 'index', 'data'), ('count', 'title', 'name', 'y'),
    ('count', 'w', 'type', 'name'), ('count', 'w', 'x', 'name'), ('data', 'count', 'label'),
    ('data', 'count', 'level', 'parent'), ('data', 'count', 'x'), ('data', 'flag', 'info', 'h', 'id'),
    ('data', 'info', 'id', 'name'), ('data', 'info', 'title', 'z', 'label'), ('data', 'key', 'flag', 'w'),
    ('data', 'key', 'h'), ('data', 'key', 'parent'), ('data', 'level', 'flag', 'owner', 'label'),
    ('data', 'name', 'type'), ('data', 'score', 'level'), ('data', 'w', 'key', 'count'),
    ('flag', 'data', 'value', 'w', 'title'), ('flag', 'id', 'label', 'data'), ('flag', 'level', 'id'),
    ('flag', 'level', 'w', 'type'), ('flag', 'type', 'count', 'level'), ('flag', 'type', 'owner', 'data', 'kind'),
    ('h', 'data', 'x', 'id', 'count'), ('h', 'name', 'data'), ('h', 'title', 'w'), ('h', 'w', 'info'),
    ('id', 'flag', 'data', 'h'), ('id', 'parent', 'h', 'level'), ('id', 'value', 'flag'), ('id', 'y', 'parent'),
    ('index', 'data', 'name', 'level'), ('index', 'data', 'x', 'type'), ('index', 'info', 'y', 'name', 'parent'),
    ('index', 'info', 'z', 'id', 'size'), ('index', 'value', 'x', 'name'), ('index', 'w', 'score'),
    ('info', 'count', 'title'), ('info', 'flag', 'count'), ('info', 'level', 'w', 'name', 'parent'),
    ('info', 'name', 'type'), ('key', 'id', 'h', 'flag', 'kind'), ('key', 'parent', 'count', 'flag'),
    ('key', 'score', 'size', 'owner', 'count'), ('key', 'type', 'index', 'info', 'level'),
    ('key', 'w', 'title', 'state'), ('kind', 'count', 'w'), ('kind', 'flag', 'type'), ('kind', 'h', 'level'),
    ('kind', 'parent', 'owner', 'score', 'info'), ('kind', 'value', 'data', 'owner', 'index'),
    ('label', 'flag', 'x', 'type', 'count'), ('label', 'z', 'info', 'owner', 'flag'), ('level', 'count', 'data'),
    ('level', 'kind', 'title'), ('level', 'kind', 'x'), ('level', 'name', 'type'),
    ('level', 'owner', 'parent', 'size'), ('level', 'type', 'y'), ('name', 'count', 'kind', 'w', 'score'),
    ('name', 'data', 'w', 'state'), ('name', 'key', 'z', 'flag'), ('name', 'level', 'owner', 'parent', 'flag'),
    ('owner', 'name', 'w'), ('owner', 'parent', 'data', 'flag'), ('parent', 'id', 'x', 'score', 'type'),
    ('parent', 'info', 'flag'), ('parent', 'level', 'score', 'key'), ('parent', 'name', 'title', 'state'),
    ('parent', 'y', 'flag', 'type'), ('parent', 'y', 'state'), ('score', 'data', 'w'),
    ('score', 'key', 'value', 'z'), ('score', 'owner', 'info'), ('score', 'title', 'name'),
    ('state', 'count', 'level', 'title', 'kind'), ('state', 'id', 'type'), ('state', 'index', 'score', 'parent'),
    ('state', 'key', 'owner', 'count'), ('state', 'kind', 'x'), ('state', 'type', 'x'), ('state', 'x', 'h'),
    ('title', 'data', 'count', 'flag'), ('title', 'data', 'level', 'flag'), ('title', 'data', 'x', 'info', 'key'),
    ('title', 'flag', 'state', 'h'), ('type', 'flag', 'owner'), ('type', 'flag', 'size', 'x'),
    ('type', 'h', 'parent', 'data'), ('type', 'level', 'score', 'label', 'key'), ('type', 'owner', 'size'),
    ('type', 'value', 'id'), ('value', 'id', 'x', 'z'), ('value', 'kind', 'h'),
    ('value', 'kind', 'name', 'w', 'count'), ('value', 'label', 'state'), ('value', 'level', 'y', 'z'),
    ('value', 'score', 'h', 'parent'), ('value', 'state', 'key', 'parent'), ('w', 'index', 'name', 'flag'),
    ('w', 'key', 'score', 'h'), ('w', 'state', 'key', 'value'), ('w', 'title', 'count', 'z'),
    ('w', 'title', 'x'), ('w', 'type', 'data'), ('x', 'h', 'id', 'info', 'kind'),
    ('x', 'kind', 'id', 'parent'), ('x', 'label', 'h'), ('x', 'value', 'z', 'flag', 'type'),
    ('x', 'w', 'data', 'key', 'size'), ('x', 'z', 'level'), ('y', 'count', 'parent', 'x', 'value'),
    ('y', 'flag', 'parent', 'value', 'w'), ('y', 'flag', 'type'), ('y', 'flag', 'value', 'score', 'w'),
    ('y', 'h', 'x'), ('y', 'key', 'state', 'value', 'level'), ('y', 'kind', 'x'), ('y', 'level', 'score', 'h'),
    ('y', 'type', 'value', 'kind'), ('y', 'x', 'level', 'h'), ('y', 'x', 'state', 'info', 'z'),
    ('z', 'flag', 'level', 'h'), ('z', 'id', 'kind', 'name', 'flag'), ('z', 'info', 'value', 'key', 'count'),
    ('z', 'x', 'type', 'y', 'w'),
]


class Gen:
    def __init__(self, seed):
        self.r = random.Random(seed)
        if DISC and self.r.random() < 0.8:
            self.keys = list(self.r.choice(DISC))
        else:
            self.keys = self.r.sample(KEYS, self.r.randint(3, 5))

    def val(self):
        return self.r.choice(["1", "2", "3", '"s"', "true", "flag", "n", "1", "2"])

    def key(self):
        # walk the key set in order most of the time so all of it gets stored
        if self.r.random() < 0.7:
            self.ki = getattr(self, "ki", -1) + 1
            return self.keys[self.ki % len(self.keys)]
        return self.r.choice(self.keys)

    def store(self, tv, hashy=False):
        r, v = self.r, self.val()
        if hashy or r.random() < 0.6:
            k = self.key()
            return r.choice([
                f"{tv}.{k} = {v}",
                f"{tv}.{k} = {v}",
                f"{tv}.{k} = {v}",
                f'{tv}["{k}"] = {v}',
                f"if flag then {tv}.{k} = {v} end",
                f"{tv}.{k}, {tv}.{self.key()} = {v}, {self.val()}",
            ])
        return r.choice([
            f"{tv}[{r.randint(1, 12)}] = {v}",
            f"{tv}[{r.choice([1, 1, 2, 3, 10])}] = {v}",
            f"{tv}[({r.randint(1, 4)})] = {v}",
            f"for i = 1, n do {tv}[i] = i end",
            f"for i = 1, {r.randint(1, 6)} do if flag then {tv}[i] = i end end",
            f"for i = 1, {r.randint(1, 4)} do {tv}[(i)] = i end",
        ])

    def hash_run(self, ind):
        # store the whole key set in order (the shape that exposes a wrong size reservation)
        return [ind + " ".join(f"t.{k} = {self.val()}" for k in self.keys)]

    def nested(self, ind):
        r = self.r
        stores = " ".join(self.store("t") for _ in range(r.randint(1, 3)))
        form = r.random()
        if form < 0.35:
            out = [f"{ind}local function put() {stores} end"]
            call = r.random()
            if call < 0.35:
                out.append(f"{ind}put()")
            elif call < 0.8:
                out.append(f"{ind}out[#out + 1] = put")
            return out
        if form < 0.6:
            return [f"{ind}out[#out + 1] = function() {stores} end"]
        if form < 0.75:
            return [f"{ind}out[#out + 1] = function() return t end"]
        if self.mk:
            call = r.random()
            if call < 0.3:
                return [f"{ind}mk(t)()"]
            if call < 0.6:
                return [f"{ind}out[#out + 1] = mk(t)", f"{ind}out[#out + 1] = mk(t)"]
            return [f"{ind}out[#out + 1] = mk(t)"]
        return [f"{ind}out[#out + 1] = function() {stores} end"]

    def body(self, ind):
        r = self.r
        out = [f"{ind}local t = {{}}"]
        if r.random() < 0.7:
            out.append(f"{ind}out[#out + 1] = t")
        reassigned = False
        if r.random() < 0.6:
            out += self.hash_run(ind)
        for _ in range(r.randint(1, 5)):
            x = r.random()
            if x < 0.45:
                out.append(ind + self.store("t"))
            elif x < 0.8:
                out += self.nested(ind)
            elif not reassigned:
                reassigned = True
                out.append(f"{ind}t = {{}}")
                if r.random() < 0.6:
                    out.append(f"{ind}out[#out + 1] = t")
        if r.random() < 0.5:
            out.append(f"{ind}out[#out + 1] = t")
        return out

    def program(self):
        r = self.r
        lines = ["local out = {}", f"local flag = {r.choice(['true', 'false'])}", f"local n = {r.randint(1, 5)}"]
        self.mk = r.random() < 0.45
        if self.mk:
            k, v = self.key(), self.val()
            lines.append(r.choice([
                f"local function mk(x) return function() x.{k} = {v} end end",
                f"local function mk(x) return function() x[{r.randint(1, 12)}] = {v} end end",
                f"local function mk(x) return function() x[({r.randint(1, 4)})] = {v} end end",
                "local function mk(x) return function() for i = 1, n do x[i] = i end end end",
            ]))
        lines += SHOW
        wrap = r.choice(["none", "make", "make2", "for", "repeat", "do"])
        self.wrap = wrap
        if wrap == "none":
            lines += self.body("")
        elif wrap in ("make", "make2"):
            lines.append("local function make()")
            lines += self.body("\t")
            lines.append("\treturn t")
            lines.append("end")
            lines.append("out[#out + 1] = make()")
            if wrap == "make2":
                lines.append("out[#out + 1] = make()")
        elif wrap == "for":
            lines.append("for j = 1, 2 do")
            lines += self.body("\t")
            lines.append("end")
        elif wrap == "repeat":
            lines.append("local j = 0")
            lines.append("repeat")
            lines.append("\tj += 1")
            lines += self.body("\t")
            lines.append("until j >= 2")
        else:
            lines.append("do")
            lines += self.body("\t")
            lines.append("end")
        lines += [
            'for i, v in out do if type(v) == "table" then show(i, v) end end',
            'for _, v in out do if type(v) == "function" then v() end end',
            'for i, v in out do if type(v) == "table" then show(i, v) end end',
        ]
        return "\n".join(lines) + "\n"


FAMILIES = ("none", "make", "make2", "for", "repeat", "do")
ROUND2_START = 1_000_000
ROUND2_FAMILIES = (*FAMILIES, "sibling")


class Gen2(Gen):
    def __init__(self, seed):
        super().__init__(seed)
        rest = [k for k in KEYS if k not in self.keys]
        self.extra = self.r.sample(rest, self.r.randint(1, 3))
        self.retvar = "t"

    def key(self):
        if self.r.random() < 0.25:
            return self.r.choice(self.extra)
        return super().key()

    def readonly(self, ind, var="t"):
        return [f"{ind}out[#out + 1] = function() return {var} end"]

    def closure_stores(self, ind, var):
        r = self.r
        stores = " ".join(self.store(var, hashy=r.random() < 0.7) for _ in range(r.randint(1, 3)))
        return [f"{ind}out[#out + 1] = function() {stores} end"]

    def sibling(self, ind):
        r = self.r
        self.retvar = "u"
        out = [f"{ind}do", f"{ind}\tlocal t = {{}}", f"{ind}\tout[#out + 1] = t"]
        out += self.hash_run(ind + "\t")
        for _ in range(r.randint(0, 2)):
            out.append(ind + "\t" + self.store("t"))
        out.append(f"{ind}end")
        out.append(f"{ind}local u = {{}}")
        if r.random() < 0.4:
            out.append(f"{ind}out[#out + 1] = u")
        for _ in range(r.randint(1, 3)):
            out += self.closure_stores(ind, "u")
        if r.random() < 0.3:
            out.append(ind + self.store("u"))
        return out

    def body(self, ind):
        r = self.r
        if r.random() < 0.3:
            return self.sibling(ind)
        out = [f"{ind}local t = {{}}"]
        if r.random() < 0.7:
            out.append(f"{ind}out[#out + 1] = t")
        if r.random() < 0.7:
            out += self.hash_run(ind)
        writes = 0
        for _ in range(r.randint(2, 8)):
            x = r.random()
            if x < 0.3:
                out.append(ind + self.store("t"))
            elif x < 0.6:
                out += self.nested(ind)
            elif x < 0.7:
                out += self.closure_stores(ind, "t")
            elif writes < 3:
                writes += 1
                out.append(f"{ind}t = {{}}")
                y = r.random()
                if y < 0.4:
                    out += self.readonly(ind)
                elif y < 0.7:
                    out.append(f"{ind}out[#out + 1] = t")
        if r.random() < 0.5:
            out.append(f"{ind}out[#out + 1] = t")
        return out

    def program(self):
        src = super().program()
        if self.retvar != "t":
            src = src.replace("\treturn t\nend\n", f"\treturn {self.retvar}\nend\n")
        return src


def _make_gen(seed):
    if seed >= ROUND2_START:
        return Gen2(seed - ROUND2_START)
    return Gen(seed)


def family_for(seed):
    """Return the wrapper or sibling shape that gen(seed) picks."""
    g = _make_gen(seed)
    g.program()
    return "sibling" if getattr(g, "retvar", "t") == "u" else g.wrap


def gen(seed):
    return _make_gen(seed).program()


if __name__ == "__main__":
    run(gen, "fuzz_r10", family_for, 0)
