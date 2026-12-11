# AG(3,9) has no set of type (3,6)

*There is no set of type (3,6) in AG(3,9): a computer-assisted proof with machine-checked
certificates* — Josh Bald, 11 December 2026.

A set of type (3,6) in AG(3,9) is a set of points meeting every line in 3 or 6 points. By Tallini
Scafati's theorem this is the only proper two-intersection type with respect to lines in AG(r,9),
r ≥ 3, so it is the first case of that classification. **There is none.** The existence question is
reduced to 29 propositional satisfiability problems, all unsatisfiable, every proof kept and checked;
the arithmetic of the counting steps is formalised in Lean 4 with Mathlib. It follows that AG(n,9),
n ≥ 3, has no such set, and that AG(3,9) has no affine Cameron–Liebler line class of parameter 36
whose affine points have exactly two degrees.

The paper: [`paper/paper.pdf`](paper/paper.pdf) (9 pp), source
[`paper/PAPER.md`](paper/PAPER.md). This deposit is self-verifying: every file is listed in
`SHA256SUMS` except `SHA256SUMS` itself, and `sha256sum -c SHA256SUMS` from a fresh clone reports
every hash OK.

## What is here

| path | contents |
|---|---|
| `paper/` | the paper in the series' house format, its markdown source and the built PDF |
| `PIN.md` | the Lean pin: commit `ba7f879`, Lean 4.25.0, Mathlib `1ccd71f8`, build and gate commands |
| `GATE.md`, `SCOUT.md` | the prior-art gate and the search log behind it |
| `REVIEW_A.md`, `REVIEW_B.md`, `REVIEW_TRIAGE.md` | two independent reviews and the disposition of every finding |
| `verification/` | the CNF rebuild and hashes, the normal-form enumeration, the per-cube records from both machines (CNF hash, solve time, DRAT and LRAT sizes and hashes, checker verdicts), the Lean battery, the independent encoder, the Layer 10–11 and Layer 13 records, and `NUMBERS.md` |
| `verification/proofs.sha256` | hashes and names of the 58 proof files (29 DRAT, 28.2 GB; 29 LRAT, 26.0 GB) kept on the build machine |
| `lean/` | the Lean 4 tree at the pin, with `gate.sh`, the tamper battery and the generated axiom reports |
| `blind/` | the blind restatement and the Lean comparison of Layer 13 |
| `DEPOSIT_ZIP.sha256` | the hash of `PaperAG39-deposit.zip`, the pack as handed over, attached to the `v1.0.1` release |

## The computation

All 29 cubes were solved on two machines with kissat 4.0.4 (commit `8af8e56f`): 26 956 s on 32 cores
and 15 799 s on 18 cores, every cube unsatisfiable. Every DRAT proof was kept and checked by
drat-trim; the 29 LRAT proofs of one machine were checked by the formally verified checker
`cake_lpr`; the DRAT files are byte-identical on the two machines. The CNFs were rebuilt from the
generator and hash-compared with the shipped ones, and the normal-form enumeration was recomputed by
three independent programs. The Lean core formalises the arithmetic only: the solver answers and the
lemmas of the hand proof are not formalised.

## Reproduce

```
python3 verification/verify_pack.py        # SHA256SUMS, record counts, figures of §4.1
cd lean && lake build && bash gate.sh      # needs Lean 4.25.0 + Mathlib; prints PASS (24 declarations …)
```

The 54 GB of solver proofs are not in this repository — only their hashes; they regenerate from the
shipped CNFs with kissat at the pinned commit in about 8 CPU-hours.

## Publication

Published as `v1.0.0` and `v1.0.1` of this repository on the author's word; `v1.0.1` removes the two sentences in the text that spoke of the author's approval. The Zenodo record and DOI are the
author's. The paper is licensed CC BY 4.0 (`LICENSE-paper.md`); the code is Apache 2.0
(`LICENSE-code.md`).
