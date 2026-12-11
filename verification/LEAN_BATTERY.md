# Lean battery at the pin (ba7f879), 2026-12-11

Command: `bash ~/leancheck/runall.sh ag39lean` on jack (gmktec), report
`ag39lean_20261211_160030.md`, log `…160030.log`.

| layer | check | result |
|---|---|---|
| 1 | `gate.sh` | `PASS (24 declarations, standard axioms only)`; sweep of 85 constants, 0 nonstandard |
| 2 | `tests/tamper.sh` | `TAMPERING TESTS REJECTED (6/6)` — wrong solid size, wrong projection coefficient, wrong 45-plane conclusion, wrong line–plane offset, wrong six-secant size, wrong orbit sum |
| 4 | conclusion mutations | 136 generated, **136 rejected**, 0 survived, 0 unattributed |
| 5 | contradiction probe | 0 contradictory, 9 probed ok, 14 with no hypotheses |
| 6 | hypothesis ablation | 25 NEEDED, **1 unused**, 0 skipped, 0 bad controls |
| 7 | linter | library 0 warnings in 2 files |
| 8 | satisfiability | 14/23 certified; **9 unresolved**, recorded as unresolved (not success) |
| 9 | bridge inventory | 1 notion (`quad`), **1 has-bridge** (the three `quad_ag*_eq` lemmas) |

Unused hypothesis: `cl_two_degrees` `(hd : 0 < d)`. It is the definitional hypothesis of the
two-degree situation (a < b); without d > 0 the two equations `9a + t₀d = 324` and
`9a + t₁d = 414` are inconsistent, so the statement is vacuously true. It was kept because it names
the hypothesis of the proposition, and is recorded here as unused rather than removed.

Unresolved satisfiability: `projection`, `star`, `star_plane`, `six_secants`, `star_out`,
`star_out_plane`, `pattern`, `pattern_match`, `cl_two_degrees`. The harness could not certify their
hypotheses as simultaneously satisfiable. Hand witnesses exist for all nine (for example
`projection`: b = 3; `star`: a = 35, b = 56, k = 351; `star_out`: a = 65, b = 26;
`pattern`: c = 5, e = 5; `cl_two_degrees`: (36,10,0,9)); they are not machine-certified and are not
claimed as such.

Layers 1–8 show the proofs are accepted, use no non-standard axioms, use their hypotheses and use
the conclusions as stated. They do not show that the formal statements mean what the prose says:
that is layer 13 (`LAYER13.md`), which compares the twelve arithmetic statements and records eight
pairs where the Lean statement is stronger than the prose. The geometric content of the paper has
no Lean counterpart (paper §4.5).
