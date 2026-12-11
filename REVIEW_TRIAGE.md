# Review triage — PaperAG39 draft v1.1

Two independent review families ran with the same full remit (statement apparatus, statement-to-code,
mathematics, numbers, claims and scope). Both were dispatched on 2026-12-11 against the text at
`AFM/PaperAG39/paper/PAPER.md` draft v1.1 and the supplement. Neither reviewer wrote the text.

| family | model class | text reviewed | report |
|---|---|---|---|
| A | general-purpose agent | PAPER.md v1.1 (placeholders present), supplement, GATE/SCOUT | `REVIEW_A.md` |
| B | general-purpose agent | PAPER.md v1.1 (placeholders present), supplement, GATE/SCOUT | `REVIEW_B.md` |

Both reports were received and are reproduced in full in the deposit. Findings are numbered per
family. "Open at review" means the finding described a placeholder or a file that the review ran
before the deposit was assembled; the disposition records what closed it and where.

## Findings and dispositions (family B)

| # | severity | finding | disposition |
|---|---|---|---|
| B1 | — | Lemma 3(e) checked, no finding | none |
| B2 | — | pattern condition checked, no finding | none |
| B3 | — | group order/stabiliser checked, no finding | none |
| B4 | — | CNF thresholds checked, no finding | none |
| B5 | — | reduction covers all K (p₀ = (0,0) legitimate), no missing cube | none |
| B6 | high | §4.1/§4.4 records not present at review time | **closed**: `verification/cubes_jack.jsonl` and `cubes_john.jsonl` (29 records each, 29/29 UNSAT, 29/29 drat-trim `s VERIFIED`, 29/29 `cake_lpr` `s VERIFIED UNSAT`), `verification/LEAN_BATTERY.md`, and the per-cube table now in §4.1. The v1 supplement's own `zdrat_cloud.txt` is the reason the re-run was required; the paper says so. |
| B7 | high | the paper described a Lean module that was not the shipped one | **closed**: the shipped module is the extended one (144 lines, 20 theorems + `quad`, plus `AG39/Bridge.lean` 30 lines, 3 theorems), built at pin `46cf221`; §4.4 and §1.2 now describe exactly it; gate `PASS (24 declarations, standard axioms only)`. |
| B8 | high | "independent encoder" absent | **closed**: `work/PaperAG39/independent_encoder.py` (deposit: `verification/independent_encoder.py`) with its own GF(9)/AG(3,9) build, sequential counters, exhaustive gate test and planar SAT control; results in `verification/INDEPENDENT_ENCODER.md`. |
| B9 | high/med | main.tex (draft v1) and PAPER.md (v1.1) cannot both be the paper of record | **closed**: main.tex is the author's draft v1, kept in the supplement for provenance only; the paper of record is PAPER.md v1.1, whose §4.1 reports the re-run. The v1 text's "byte for byte" sentence is corrected in §4.2 and recorded here. |
| B10 | med | placeholders in the paper | **closed**: table, totals, independent-encoder sentence and battery figures filled from the records by `verification/fill_paper.py`. |
| B11 | med | "we recomputed the planar classifications" over-claims | **fixed in text**: §3.2 now says "we recomputed the counts from the cited representatives"; completeness is cited to [9]. |
| B12 | med | Corollary 2(b) pointed at Proposition 5 | **fixed**: Proposition 6. |
| B13 | med | totalizer citation pointed at [7] | **fixed**: [13]. |
| B14 | med | Cor. 6.10 cited to [6] | **fixed**: De Beule–Demeyer–Metsch–Rodgers added as [14] and cited. |
| B15 | med | 777 600 is only the size-36 sets | **fixed**: "777 600 of size 36 (and as many of size 45, their complements)". |
| B16 | med | first-ness wording exceeds the gate | **fixed**: "As far as we could find …; we claim no priority over the mathematics". |
| B17 | med | abstract "smallest open case" unhedged | **fixed**: "the first case of that classification". |
| B18 | low/med | abstract's group sentence imprecise | **fixed**: "act on those directions with a group of order 648". |
| B19 | low/med | "fixed point p₀=(0,0) of B" is false in class 1 | **fixed**: "the point p₀=(0,0) of B". |
| B20 | low | Proposition 6 omits the lattice solution (6,9) | **fixed**: added, with its exclusion by t₁ ≤ 9. |
| B21 | low | Lean docstring off by one (`−9 = 35`) | **fixed** in the module (now `= 45 (… 35 + 10)`); pin `46cf221`. |
| B22 | low | "four sizes used" lists three | **fixed**: three used, a fourth as an extra check. |
| B23 | low | "byte-identical" phrasing | **fixed**: clause body only, without the two header lines. |
| B24 | low | Corollary 2(a) needs the "both values occur" step | **fixed**: sentence added (243 and 486 are not roots of the quadratic). |
| B25 | low | gate bookkeeping (`formalization_started_at` null; P7 row) | **fixed**: gate records `formalization_started_at: 2026-12-11T14:59:00Z`; SCOUT §1 no longer refers to a P7 row (the cited inputs are in GATE's “Cited inputs”). |
| B26 | — | numbers checked, no finding (full list in the report) | none |

## Findings and dispositions (family A)

| # | severity | finding | disposition |
|---|---|---|---|
| A1 | major | "Proposition 5" cross-reference (two places) | **fixed**: Proposition 6 |
| A2 | major | totalizer citation [7] | **fixed**: [13] |
| A3 | editorial | bibliography unnumbered while text cites [n] | **fixed**: numbered list 1–14 matching the citations |
| A4 | minor/major | Cor. 6.10 attributed to [6] | **fixed**: DDMR added as [14] and cited |
| A5 | major | Theorem F hypothesis stated two ways | **fixed**: §1 now names Marshall's theorem and "A₉ does not contain both 36 and 37", consistent with §3.6 |
| A6 | major | first-ness wording | **fixed** (same as B16) |
| A7 | — | normal-form coverage checked, no finding | none; recorded |
| A8 | minor | "fixed point p0=(0,0)" in class 1 | **fixed** (same as B19) |
| A9 | minor | H × Stab notation; 648 is the kernel | **fixed**: "semidirect product of H and Stab", "the kernel H of order 648" |
| A10 | — | 29-orbit count checked, no finding | none |
| A11 | — | encoding faithfulness checked, no finding | none |
| A12 | minor | "four sizes used" | **fixed** (same as B22) |
| A13 | — | two-degree case split checked, (26,56) only survivor | none |
| A14 | minor | the 9·36 step omits the point at infinity | **fixed**: "10·36 − 36 + 90χ = 9·36 + 90χ" with the sentence explaining it |
| A15 | minor | t0=9 branch | **fixed**: excluded by t1 = 18 > 9 |
| A16 | minor | |K|=351 asserted | **fixed**: derived from the two incidence equations |
| A17 | — | numbers recompute; 777 600 label | **fixed** (same as B15) |
| A18 | minor | 8.5 h / 17 mm are v1 figures | **closed**: table and totals from the v1.1 records; abstract now 7.5 CPU-hours, median 15 min |
| A19 | major | Lean module not the shipped one | **closed** (same as B7): pin `ba7f879`, 144+30 lines, 20+3 theorems, gate 24 declarations |
| A20 | major | verification records absent | **closed** (same as B6): 29+29 records, 29/29 cake_lpr, LRAT/DRAT hashes |
| A21 | major | independent encoder absent/misdescribed | **closed** (same as B8): `independent_encoder.py` in the deposit, 29/29 UNSAT plus 2 with the sequential variant |
| A22 | minor/major | "machine-checked computation" over-claims | **fixed**: title now "…: a computer-assisted proof with machine-checked certificates"; abstract says the certificates are machine-checked and the two enumerations recomputed |
| A23 | minor | "we recomputed the classifications" | **fixed** (same as B11) |
| A24 | minor | Corollary 2(c) wording | **fixed**: "are not realised by a set" |
| A25 | minor | prior-art timing sentence | **fixed**: "before the v1.1 text was written (the v1 draft and its supplement predate the gate)" |
| A26 | editorial | placeholders | **closed**: filled from the records |

## Residual disagreement

None recorded: family A and family B agree on every number they both checked (29/29, 30 517 s,
median 1023 s, 11 340, 648, 2 752 704, 777 600, 630). Family A's report and its disposition table
follow the family-B table above; where a finding duplicated a B row it is marked "= Bn".
