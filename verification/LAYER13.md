# Layer 13 — blind re-formalisation and comparison (2026-12-11)

Scope. The paper formalises arithmetic only, so the blind text covers the twelve arithmetic
statements of Lemma 3 and Propositions 4 and 6 (the geometric statements of Proposition 4 have no
Lean counterpart and cannot be compared). The blind text is `blind/BLIND_TEXT.md`: the paper's prose
for those twelve items, stripped of every Lean name, citation and cross-reference.

Writer. A general-purpose agent was given only `blind/BLIND_TEXT.md` and returned
`blind/Blind.lean` (twelve `sorry`-bodied statements, one per item, self-reporting that it read no
other file). It is a different instantiation from the paper's writer, but the same model family:
this is weaker independence than a different model and is disclosed.

Pairing (built by hand from the claim sheet, not by the comparer):

| pair | paper label | real declaration | blind |
|---|---|---|---|
| 1 | Lemma 3(b), planar sizes | `sizes_ag2` | `blind_1` |
| 2 | Lemma 3(a), solid sizes | `sizes_ag3` | `blind_2` |
| 3 | Lemma 3(a), complement | `complement` | `blind_3` |
| 4 | Lemma 3(b), plane section | `projection` | `blind_4` |
| 5 | Lemma 3(c), 45-planes per class | `plane_45_count` | `blind_5` |
| 6 | Lemma 3(d), planes through a line | `line_45_planes` | `blind_6` |
| 7 | Lemma 3(e), size of B_d | `six_secant_set_size` | `blind_7` |
| 8 | Lemma 3(f)/Prop. 4, star at P ∈ K | `star` (k = 351 case) | `blind_8` |
| 9 | Lemma 3(f), star at P ∉ K | `star_out` | `blind_9` |
| 10 | Prop. 4, pattern at p₀ | `pattern` (c half) | `blind_10` |
| 11 | Prop. 6, two degrees | `cl_two_degrees` | `blind_11` |
| 12 | Prop. 4, orbit bookkeeping | `orbit_sums` | `blind_12` |

Comparison (`lean/scratch/BlindCompare.lean`, typechecked at the pin, no `sorry`):

| pair | R→B | B→R | difference | class |
|---|---|---|---|---|
| 1 | proved | — | real is over ℤ, blind over ℕ | REAL (Lean stronger) |
| 2 | proved | — | real is over ℤ, blind over ℕ | REAL (Lean stronger) |
| 3 | proved | proved | none | — |
| 4 | proved | — | real is an iff and carries b ≤ 9 | REAL (Lean stronger) |
| 5 | proved | — | real is an iff, no `z ≤ 9` | REAL (Lean stronger) |
| 6 | proved | — | blind restricts to `z ≤ 10` and states the result over ℤ | REAL (Lean stronger) |
| 7 | proved | — | real is an iff, no `b ≤ 81` | REAL (Lean stronger) |
| 8 | proved | — | real covers k = 351 and k = 378 | REAL (Lean stronger) |
| 9 | proved | proved | none | — |
| 10 | proved | — | real also concludes `e = 5` | REAL (Lean stronger) |
| 11 | proved | proved | tuple vs conjunction notation only | — |
| 12 | proved | proved | none | — |

R→B is proved for all twelve; B→R is proved for the four pairs where the statements coincide
(3, 9, 11, 12). In the other eight the real statement is strictly stronger, so B→R cannot be a
repackaging — the skill's "Lean more general" row, which is safe and is reported here. No
AMBIGUITY-ARTEFACT and no REAL-weaker row: nothing the prose says is missing from the Lean
statements. Unattempted pairs: none.

Limits: the comparison is statement-level on arithmetic only. It does not address the geometric
content of Proposition 4 (the normal form), which has no formal counterpart; that gap is stated in
the paper's §4.5.
