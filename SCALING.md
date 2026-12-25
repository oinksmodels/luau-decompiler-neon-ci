# Scaling results

## [Run 51861682761 · attempt 1](https://github.com/oinksmodels/luau-decompiler-neon-ci/actions/runs/51861682761/attempts/1)

- Base: `aba4a8bc18f8ffb87cd93fc0c67e9e439f5094a0:builds/LuauDecompiler_v17_wip.luau` @ `aba4a8bc18f8ffb87cd93fc0c67e9e439f5094a0` (sha256 `15de0df4534b`)
- Candidate: `builds/LuauDecompiler_v17_wip.luau` @ `dfc7128330163ff72047324ce0e51cb457ac0f70` (sha256 `92cb25a1db5a`)

| Family | Config | Max n | CPU p base | CPU p cand | CPU q | Bytes p base | Bytes p cand | Output | Verdict |
|---|---|---:|---:|---:|---:|---:|---:|---|---|
| elseif_locals | O1g2 | 512 | 1.038 | 1.020 | 1.013 | 1.006 | 1.006 | same | PASS  |
| elseif_locals | O2g0 | 512 | 1.025 | 1.025 | 0.990 | 1.005 | 1.005 | same | PASS  |
| returns | O1g2 | 1024 | 1.033 | 1.046 | 0.999 | 1.014 | 1.014 | same | PASS  |
| returns | O2g0 | 1024 | 1.081 | 1.066 | 0.985 | 1.013 | 1.013 | same | PASS  |

<details><summary>Per-doubling ratios</summary>

| Family | Config | n | CPU base | CPU cand | Bytes base | Bytes cand |
|---|---|---:|---:|---:|---:|---:|
| elseif_locals | O1g2 | 64 | 2.015 | 2.018 | 1.990 | 1.990 |
| elseif_locals | O1g2 | 128 | 1.892 | 1.966 | 2.003 | 2.003 |
| elseif_locals | O1g2 | 256 | 2.043 | 1.989 | 2.011 | 2.011 |
| elseif_locals | O1g2 | 512 | 2.064 | 2.069 | 2.006 | 2.006 |
| elseif_locals | O2g0 | 64 | 1.987 | 1.996 | 1.984 | 1.984 |
| elseif_locals | O2g0 | 128 | 1.934 | 1.918 | 1.999 | 1.999 |
| elseif_locals | O2g0 | 256 | 2.026 | 2.006 | 2.010 | 2.010 |
| elseif_locals | O2g0 | 512 | 2.044 | 2.065 | 2.005 | 2.005 |
| returns | O1g2 | 128 | 2.028 | 2.034 | 2.026 | 2.026 |
| returns | O1g2 | 256 | 1.976 | 1.938 | 2.049 | 2.049 |
| returns | O1g2 | 512 | 2.027 | 2.050 | 2.024 | 2.024 |
| returns | O1g2 | 1024 | 2.065 | 2.079 | 2.015 | 2.015 |
| returns | O2g0 | 128 | 1.965 | 1.995 | 2.025 | 2.025 |
| returns | O2g0 | 256 | 1.912 | 1.923 | 2.047 | 2.047 |
| returns | O2g0 | 512 | 2.126 | 2.075 | 2.023 | 2.023 |
| returns | O2g0 | 1024 | 2.107 | 2.111 | 2.014 | 2.014 |

</details>
