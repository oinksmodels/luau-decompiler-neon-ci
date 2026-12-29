# Luau decompiler

> **An AI capability experiment.** This project is mainly a test of how far some
> of the strongest current AI models can take a problem that is known to be
> hard: a decompiler whose output must behave *exactly* like the original
> program while still reading like hand-written source. The code, the test
> tooling, the bug triage and the reviews are produced by AI agents. The
> project owner sets the direction and the rules (behaviour first, every fix
> independently reviewed by a different model, nothing promoted to stable
> without passing the full test gate) and checks the results.
>
> **Models used**
>
> | Phase | Model | Role |
> | --- | --- | --- |
> | Nov 2026 (builds up to v16k and the k-chain) | Claude Opus 5.5 | lead orchestrator; fixes; reviews of GPT-6 Astra's work |
> | Nov 2026 | GPT-6 Astra | fixes; reviews of Claude Opus 5.5's work |
> | Dec 2026 – Dec 25, 2026 | Claude Opus 5.5 | lead orchestrator; fallback solver for problems the others can't crack |
> | Dec 2026 – Dec 25, 2026 | GPT-6.3 Astra | first-line implementation |
> | Dec 2026 – Dec 25, 2026 | Gemini 4 Neon | independent review of every change |
> | Dec 20 – Dec 25, 2026 | Claude Opus 5.5 (maximum effort) | sub-orchestrators that each lead one area of the work and send finished changes to the lead orchestrator |
> | Dec 20 – Dec 25, 2026 | Gemini Helium (high effort) | first-line bug triage: reproduces and classifies new bugs, fixes the easy ones and hands the rest on |
> | From Dec 25, 2026 (trial) / Dec 26, 2026 (full takeover) | Gemini 4 Neon | lead orchestrator and area sub-orchestrators (Correctness, Performance, Fuzzing & Triage, Refactor); independent cross-family reviewer |
> | From Dec 25, 2026 | Claude Sonnet 5.6 | replaced Gemini Helium for bug triage and easy fixes; implementation and independent cross-family reviews |
> | From Dec 25, 2026 | GPT-6.3 Astra | primary implementer (alongside Claude Opus 5.5, Claude Sonnet 5.6 and Gemini 4 Neon) and independent cross-family reviewer |
> | From Dec 26, 2026 | Claude Opus 5.5 | independent auditor and advisor (full veto over rule bends, parallel mid-round audits and mandatory pre-promotion full audits); fallback solver |
>
> Work starts at medium reasoning effort and escalates to maximum effort, then
> to Claude Opus 5.5, only when a problem resists. Every change is reviewed
> independently by models outside the author's family (two reviewers for `src/`
> and workflow changes, one for tests, docs and tooling).
>
> **Tokens used on this project:**
>
> | Model | Input | Output | Total |
> | --- | --- | --- | --- |
> | `claude-opus-5.5` | 10,197,404,391 | 128,492,323 | 10,325,896,714 |
> | `gemini-4-neon` | 4,066,923,700 | 19,449,524 | 4,086,373,224 |
> | `claude-sonnet-5.6` | 3,632,006,344 | 85,624,222 | 3,717,630,566 |
> | `gpt-6.3-astra` | 2,367,644,413 | 4,613,162 | 2,372,257,575 |
> | `gemini-helium` | 274,726,810 | 734,047 | 275,460,857 |
> | `gpt-6-astra` | 110,592,347 | 1,221,226 | 111,813,573 |
> | `claude-opus-4.8` | 11,029,667 | 56,879 | 11,086,546 |
> | `copilot-search-a` | 8,282 | 529 | 8,811 |
> | **Total (recorded)** | **20,660,335,954** | **240,191,912** | **20,900,527,866** |
> | **Grand total (+ unindexed compaction)** | **20,720,458,976** | **249,211,794** | **20,969,670,770** |

A single Luau file that turns Luau bytecode back into readable source. The goal
is behaviourally identical code, not a byte-for-byte reconstruction of the
original text. Use the module with the Luau CLI, through Python's `pluau`, or
as a Roblox ModuleScript. It supports bytecode versions 3–6, types versions
1–3 and automatic detection of client-encoded opcodes (`op * 227 mod 256`).

Start with [v17 stable](builds/LuauDecompiler_v17_verified.luau). It passed
the December 25, 2026 full strict gate on the live 2,529-case suite.
[v17_wip](builds/LuauDecompiler_v17_wip.luau) is the development build,
generated from [src/](src/). [v16j](builds/LuauDecompiler_v16j_verified.luau) is the
previous stable build and speed/scaling reference, and
[v15d](builds/LuauDecompiler_v15d_verified.luau) is the earlier stable build and
historical speed reference. See [build hashes and scope of
verification](builds/BUILDS.md).

## The owner's involvement

The project owner doesn't write the decompiler, its tests or its reviews. The owner set the goal and
the ground rules: behaviour first, readability second and speed third; one pull request per fix;
every change reviewed by a different model; nothing promoted to stable without passing the full strict
correctness gate and meeting the promotion checklist.
The owner also chose the models and suggested changes to how the agents work, such as adding
sub-orchestrators, giving new bugs to a triage model first, testing scaling as well as speed, and
refactoring once v17 is stable.

The lead orchestrator (Claude Opus 5.5 through December 25, 2026; Gemini 4 Neon from the December 25
trial and full takeover on December 26, 2026, with Claude Opus 5.5 as independent auditor and advisor)
made the final decision on every suggestion, adopting, adapting or declining each one after checking it
against measurements and the project's rules.

## Use a build

In a Luau script next to `builds/`, supply the raw bytecode as a binary string:

```luau
local Decompiler = require("./builds/LuauDecompiler_v17_verified")
-- In Roblox, require the ModuleScript instance instead.
local source = Decompiler.decompile(bytecode, {
    opcodeKey = nil, -- auto; 227 for client opcodes, false for plain
    strict = false, -- true rejects trailing bytes and ambiguous auto-detection
    disassemble = false, -- true returns an instruction listing instead
    header = true, -- include the comment header
    vectorCtor = "Vector3.new", -- use "vector.create" for the CLI
})
local info = Decompiler.lastInfo
print(info.ms, info.trailingBytes, info.opcodeKey, info.detection)
local listing = Decompiler.disassemble(bytecode)
```

`lastInfo` also includes `warnings`; detection is `explicit`, `plain`,
`roblox` or `ambiguous`. Debug level 2 preserves local and upvalue names.
Without that information the decompiler infers names from context.

For the Python tools, use Python 3.12 and run from the repository root:

```sh
python -m pip install -r requirements.txt
build=builds/LuauDecompiler_v17_verified.luau
python tests/decompile_r1.py "$build" input.luac output.luau --opts 'header = false'
python tools/decompile_batch.py "$build" inputs/ -o out/ --ext .luac,.bin -j 2
```

The single-file tool reports detection, fallbacks and compilation status.
The batch tool mirrors input paths in `out/` and writes `.lua` files,
`.error.txt` diagnostics and `_summary.csv`. Pass only trusted Luau expressions
to `--opts`. A successful syntax check alone does not prove equivalence.

## Development

For the [modular development source](docs/MODULES.md), edit `src/`, run
`python build.py` from the repository root and commit the source changes with
`builds/LuauDecompiler_v17_wip.luau`. **Never hand-edit the generated build.**
To port an existing single-file patch, use `python bundle/port.py fix.diff
--base BASE.luau --out modules.diff` and [apply the module patch](docs/MODULES.md#port-a-single-file-patch).
PR and `main` CI use v17_wip with [exact known failures](tests/known/v17_wip.txt).
For a strict full gate, select the v17_wip build and leave `known` empty.

1. **Behaviour first.** Preserve evaluation order, side effects, multiple
   returns, closure lifetimes, metamethod order and table allocation effects.
2. **Readability second.** Aim for the likely original source, including
   unusual idioms. Prefer structured control flow over a `_pc` state machine.
3. **Speed third.** Measure on an otherwise idle machine after correctness.

The differential oracle runs the original bytecode and recompiles the recovered
source with the **same** optimization and debug settings in fresh VMs. It
compares traces across nine configurations (O0–2 × g0–2), in normal, forced
dispatch and Roblox encoding modes. The gate also runs generated programs,
historical seeds, malformed-input checks, style assertions, structural stress
tests and a state-machine fallback count.

Run all checks on GitHub Actions. Check [available CI capacity](docs/TESTING.md#ci-capacity) first.

Pull requests and pushes to `main` run a reduced gate. Use **Actions →
Correctness gate** for a full run and **Speed comparison** for isolated timing.
Speed results are **relative only**. A single process interleaves the base,
an independent A/A copy and candidates on one VM, recording the CPU model
and frozen corpus hash. Use 45 rounds against the v16j anchor for decisions.
After a successful PR gate, a 15-round informational screen compares changed
v17 builds against the PR base when it has a v17 build. Never compare absolute timings across jobs.
See the [testing guide](docs/TESTING.md) for options and regression examples.

Every bug gets a reduced permanent case in a new file under `tests/regress.d/`. Never edit
`*_verified.luau` files. Promote a new build only after the full gate passes.

[MIT license](LICENSE)
