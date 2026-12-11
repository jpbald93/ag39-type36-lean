# PIN — PaperAG39 Lean tree

| field | value |
|---|---|
| commit, full | `ba7f879c4c82879f1e6e13db03a9651bdfc4ff71` |
| commit, short | `ba7f879` |
| commit subject | `layer 13: blind statement comparison` |
| branch at pin | `master` = HEAD |
| `lean-toolchain` | `leanprover/lean4:v4.25.0` |
| Mathlib revision | `1ccd71f89cbbd82ae7d097723ce1722ca7b01c33` (v4.25.0, path dependency `/home/jackagent/snevily_final/.lake/packages/mathlib`, clean) |
| build command | `lake build AG39` → `Build completed successfully (843 jobs).` |
| gate line | `PASS (24 declarations, standard axioms only)` |
| tamper | `TAMPERING TESTS REJECTED (6/6)` |
| modules, lines | 2 modules in `AG39/`: `AffineTypeThreeSix.lean` 144 lines, `Bridge.lean` 30 lines; root `AG39.lean` 1 line |
| declarations | 20 theorems + 1 definition in the main module, 3 theorems in the bridge |
| sweep | 85 constants, 0 nonstandard axioms |

Portable `[[require]]` for a stranger:

```toml
[[require]]
name = "mathlib"
git = "https://github.com/leanprover-community/mathlib4"
rev = "v4.25.0"
```

then `lake update mathlib && lake exe cache get`. The `path` dependency in the pinned
`lakefile.toml` is a local convenience and is not part of the mathematical content.

## Commands

```
cd lean && lake build AG39 && bash gate.sh && bash tests/tamper.sh
lake env lean scratch/BlindCompare.lean       # layer 13 comparison, exit 0
```
