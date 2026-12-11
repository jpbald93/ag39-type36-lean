# Independent review B — PaperAG39 draft v1.1

Reviewer: general-purpose agent (different instantiation from the paper's writer). Date 2026-12-11.
Text reviewed: `PAPER.md` draft v1.1 at the state with placeholders, the supplement, `GATE.md`,
`SCOUT.md`. Full remit as for family A. Report follows (verbatim, numbered as received).

1. **Lemma 3(e) — checked, no finding.** The plane-quotient bijection and |B_d|=36 are correct.
2. **Pattern condition — checked, no finding.** |S_P∩m| = 5 iff the quotient line meets B in 6;
   direction and 2-vs-5 counts correct; pattern arrays sum to 25.
3. **Group order/stabiliser — checked, no finding.** |H| = 648; the kernel fixing P is H; the full
   stabiliser is H ⋊ Stab of order 1296/648. Wording caveats in findings 17–18.
4. **CNF content and thresholds — checked, no finding.** No off-by-one; the CNF is a relaxation of
   necessary conditions, not claimed equisatisfiable; the units are consistent.
5. **Reduction covers all K — checked, no missing cube.** p0=(0,0) is legitimate (it is in both
   B reps); no p0 case is lost.
6. **HIGH — "full re-verification / every proof kept and checked" is not supported by the deposit.**
   The records do not exist; the only evidence is the v1 run with one verified proof and a deleted
   one. (Open at review; see triage.)
7. **HIGH — the Lean module described is not the shipped one** (128 lines, 17 theorems, no bridge,
   no battery; anchors `:133`, `:138` impossible). (Open at review.)
8. **HIGH — the claimed independent encoder is absent and misdescribed** (`encode.py` is the
   projective PG(3,9) encoder). (Open at review.)
9. **HIGH/MEDIUM — main.tex (v1) and PAPER.md (v1.1) contradict each other** on what was checked.
10. **MEDIUM — literal placeholders remain** (`@@TABLE@@`, `@@TOTALS@@`, `@@INDEP@@`, `@@BATTERY@@`).
11. **MEDIUM — "we recomputed the planar classifications" over-claims.**
12. **MEDIUM — Corollary 2(b) points at Proposition 5**; it is Proposition 6.
13. **MEDIUM — totalizer citation [7] should be [13].**
14. **MEDIUM — [6, Corollary 6.10] should be De Beule–Demeyer–Metsch–Rodgers**, absent.
15. **MEDIUM — 777 600 is only the size-36 sets**; the total is 1 555 200 in four classes.
16. **MEDIUM — first-ness wording violates the gate.**
17. **MEDIUM — abstract "smallest open case" unhedged.**
18. **LOW/MEDIUM — abstract's group sentence imprecise** (648 is H; class-0 group 1296).
19. **LOW/MEDIUM — "the fixed point p0=(0,0) of B"** is false in class 1.
20. **LOW — Proposition 6 omits the lattice solution (6,9)** (excluded by t1 ≤ 9).
21. **LOW — Lean docstring off by one** ("−9 = 35"; should be = 45).
22. **LOW — "four sizes used" lists three.**
23. **LOW — "byte-identical" phrasing**: only the clause body, without the two header lines.
24. **LOW — Corollary 2(a)** needs the "both values occur" step (243 and 486 are not roots).
25. **LOW — gate bookkeeping** (`formalization_started_at` null; a P7 row referred to in SCOUT).
26. **Checked numbers — no finding.** 644 918 vars / 3 116 456 clauses; all 29 cube hashes; base
   body 39db375b; 30 517 s sum, median 1023, max 1376; 11 340 = 324+3·648+7·1296 = 324+17·648;
   2 752 704 = 84 913 920(1/80+1/26+1/16)(26/91); 777 600; 630; 351·378; the Proposition 6
   arithmetic. B36_class0/1 are genuine (3,6) sets; S_c0/S_c1 genuine (2,5) sets with the pattern.

Overall (as given): the mathematical core is sound; the blocking problems were the absent
verification records, the Lean module mismatch, the citation breakage, the Theorem F inconsistency
and the first-ness wording.
