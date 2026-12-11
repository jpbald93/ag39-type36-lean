# There is no set of type (3,6) in AG(3,9) — deposit

This pack accompanies the paper *There is no set of type (3,6) in AG(3,9): a machine-checked
computation* (final version, 11 December 2026). It contains the paper, the prior-art record, the
independent reviews and their triage, the verification records of the 29 satisfiability problems,
the Lean 4 arithmetic core at its pin, and a self-verifying hash list.

## Contents

- `paper/` — `PAPER.md` (source) and `paper.pdf` (built with the house build).
- `GATE.md`, `SCOUT.md` — the prior-art gate and its evidence log (frozen claim sheet).
- `REVIEW_A.md`, `REVIEW_B.md`, `REVIEW_TRIAGE.md` — the two independent reviews and the
  disposition of every finding.
- `verification/` — `CNF_REBUILD.md` (rebuild + hashes), `NORMAL_FORM.md` (the 11 340 enumeration
  and the two independent programs), `cubes_jack.jsonl` and `cubes_john.jsonl` (per-cube records:
  CNF hash, solve time, proof and LRAT sizes and hashes, checker verdicts), `LEAN_BATTERY.md`,
  `INDEPENDENT_ENCODER.md`, `LAYER13.md`, `LAYERS_10_11.md`, `NUMBERS.md`,
  `independent_cubes.jsonl`, `independent_encoder.py`, `proofs.sha256`, `allimg_rerun.log`.
- `lean/` — the tree at the pin: `AG39/AffineTypeThreeSix.lean`, `AG39/Bridge.lean`, `AG39.lean`,
  `lakefile.toml`, `lean-toolchain`, `gate.sh`, `tests/tamper.sh`, `checks/`.
- `PIN.md` — commit, toolchain, Mathlib revision, build and gate commands.
- `SHA256SUMS` — SHA-256 of every file in the pack.
- `verification/proofs.sha256` — hashes and names of the 58 proof files (29 DRAT, 28.2 GB, and
  29 LRAT, 26.0 GB) kept on the build machine; the proofs themselves are not in the pack.

## Reproduce

```
python3 verification/verify_pack.py        # checks SHA256SUMS and the record counts
cd lean && lake build && bash gate.sh       # needs Lean 4.25.0 + Mathlib; prints PASS (24 declarations …)
python3 verification/summarise.py           # re-derives every figure of §4.1 from the records
```

## What is not here

The 54 GB of solver proofs (hashes only), the Mathlib checkout, and the history bundle. The
paper's claims about the solver rest on the records and the hashes; the proofs themselves can be
regenerated from the shipped CNFs with kissat 4.0.4 at commit `8af8e56f` in about 8 CPU-hours.
