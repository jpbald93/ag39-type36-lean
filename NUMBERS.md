# Numbers in the paper and the command that produced each

| number | where | command / record |
|---|---|---|
| 729 points, 7371 lines, 819 planes, 91 lines per point, 9 planes per class, 10 planes per line | §2 | `code/check_geom.py`; counts printed there |
| (k−351)(k−378) = 0, sizes 351/378 | Lemma 3(a) | `sizes_ag3` (Lean) |
| (k−36)(k−45) = 0, sizes 36/45 | Lemma 3(b) | `sizes_ag2` (Lean) |
| 36(9−z)+45z = 351 → z = 3 | Lemma 3(c) | `plane_45_count` (Lean) |
| 360+9z = 351+9t → z = t−1 | Lemma 3(d) | `line_45_planes` (Lean) |
| 6b+3(81−b) = 351 → b = 36 | Lemma 3(e) | `six_secant_set_size` (Lean) |
| b = 26 six-secant directions at P ∉ K; 2 or 5 per plane | Lemma 3(f) | `star_out`, `star_out_plane` (Lean) |
| 11 340 compatible sets; orbits 11 (324+3·648+7·1296) and 18 (324+17·648); 29 | Prop. 4 | `code/enumS.py`, `code/burnside.py`; `orbit_sums` (Lean) |
| |H| = 648, |group| 1296/648 | Prop. 4 | `orbit_sums` (Lean); `burnside.py` output |
| 644 918 variables, 3 116 113 + 343 = 3 116 456 clauses | Thm 5 | `code/build3.py` output; `p cnf` header |
| 29 cubes, all UNSAT, times | §4.1 | `verification/cubes_jack.jsonl`, `cubes_john.jsonl`; table in §4.1; `python3 verification/summarise.py` |
| 26 956 s (7.49 h) jack solving; 15 799 s (4.39 h) second host; 35 765 s drat-trim+LRAT; 723 s cake_lpr; 28.2 GB DRAT, 26.0 GB LRAT; medians 902 / 563 / 1175 / 24 s | §4.1 | `python3 verification/summarise.py` |
| drat-trim / cake_lpr verdicts | §4.1 | fields `drat_out`, `cake` in the records; proofs in `proofs/` |
| 777 600 planar (3,6)-sets, classes with |Aut| 2, 3 | §1.1, §3.2 | `planar_count` (Lean); Penttila–Royle [9] |
| 2 752 704, 84 913 920(1/80+1/26+1/16)(26/91) | §4.3 | `code/allimg.c` output (`results/allimg.out`); re-run recorded in `verification/NORMAL_FORM.md` |
| Lean: 144 lines, 20 theorems + 1 definition; 24 required declarations; 85 constants; 136/136 mutants; 6 tamper defects; 25 needed / 1 unused hypothesis; 14/23 satisfiable | §4.4 | `verification/LEAN_BATTERY.md`; `lake build`, `gate.sh`, `tests/tamper.sh` |
| independent encoder: 652 289 vars, 3 253 786 clauses; 29/29 UNSAT, 26 036 s, median 877 s | §4.2 | `verification/independent_cubes.jsonl`, `INDEPENDENT_ENCODER.md` |
