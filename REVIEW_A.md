# Independent review A — PaperAG39 draft v1.1

Reviewer: general-purpose agent (different instantiation from the paper's writer). Date 2026-12-11.
Text reviewed: `PAPER.md` draft v1.1 at the state with placeholders, the supplement, `GATE.md`,
`SCOUT.md`. Full remit: statement apparatus, statement-to-code, mathematics, numbers, claims/scope.

The reviewer re-ran `build3.py`, `enumS.py`, `burnside.py`, `autB.py`, `check_geom.py` and the
SHA-256 rebuilds. Its report follows (verbatim, numbered as received).

1. **Major — dangling/duplicate result number.** `PAPER.md:52` says "(Proposition 5)" and
   `PAPER.md:78` says "the two-degree case analysis of Proposition 5 (`cl_two_degrees`)", but the
   parameter-36 proposition is **Proposition 6**. There is no Proposition 5.
2. **Major — wrong citation number.** "Bailleux–Boufkhad totalizers [7]" — [7] is Ihringer;
   Bailleux–Boufkhad is [13].
3. **Major/editorial — the bibliography is unnumbered.** The text cites [1]–[13] against a bullet
   list.
4. **Minor/major — wrong source for the near-miss.** "[6, Corollary 6.10]" — [6] is
   Feng–Momihara–Xiang; Cor 6.10 is De Beule–Demeyer–Metsch–Rodgers, not in the list.
5. **Major — Theorem F hypothesis stated two different ways.** §1 says "no class with parameter 36
   or 37"; §3.6 says "does not contain both 36 and 37".
6. **Major (gate compliance) — first-ness wording.** "To our knowledge this is the first proof…"
   violates the gate's "no first-ness wording".
7. **Coverage: checked, no finding.** The normal form has no gap: for any K choose g with
   g(B)=B_rep, set p0=g⁻¹(0,0); the vertical 6-secant over p0 has three outside points, and the
   three choices give the same pattern. The γ-translation is a normalization, not a group used to
   merge orbits.
8. **Minor — "fixed point p0=(0,0)"** is false in class 1 (Aut has order 3, no fixed points).
9. **Minor — group notation/order.** H × Stab should be a semidirect product; 648 is the kernel H,
   not the full stabiliser of d∞ and P.
10. **Checked, no finding** — 29-orbit count, Burnside, the 11 340, the group.
11. **Faithfulness: checked, no finding.** Every clause family is a consequence of the definitions;
    the CNF cannot be vacuously UNSAT for a K that exists. The units agree; 343 units = 81 + 1 + 91
    + 91 + 90 − 11.
12. **Minor — "four sizes used"** lists three (build3 uses (9,7), (9,4), (10,6); the test adds
    (10,9)).
13. **Case split: checked, no finding; (26,56) the only survivor.** d ∈ {10,30,90}; d=90 gives
    b ≥ 96; d=10 gives t0 ∈ {0,9}; d=30 gives (36,0),(26,3),(16,6) with (6,9) excluded by t1=12>9.
14. **Minor — the "9·36" step** omits that the point at infinity contributes degree x = 36.
15. **Minor — the t0=9 branch** is excluded by t1 ≤ 9, not by "0 or 9 points".
16. **Minor — |K|=351 is asserted**, not derived (it follows from the two incidence equations).
17. **Checked — all the numeric claims recompute**, except the label "777 600" which is the size-36
    sets only; the total is 1 555 200 in four classes.
18. **Minor — 8.5 h / 17 mm are the v1 figures**, not a visible v1.1 re-run (placeholders).
19. **Major — the Lean module described is not the supplied one.** Supplied file 128 lines,
    17 theorems; the paper describes 144/20 + bridge + battery; anchors `:133`, `:138` do not exist
    in the supplied file.
20. **Major/fatal for "machine-checked"** — the verification records (`cubes_jack.jsonl`,
    `cubes_john.jsonl`, LRAT/cake_lpr records, `LEAN_BATTERY.md`) are absent; only v1 solver
    records exist, with one verified proof.
21. **Major — the "independent encoder" referenced is for a different problem** (`encode.py` is
    Marshall's PG(3,9) encoder). The AG encoder exists in the workspace but not in the deposit.
22. **Minor/major — "machine-checked computation" / "reduction recomputed by independent
    programs"** over-claims: the reduction is hand, equisatisfiability not proved.
23. **Minor — "we recomputed them"** for the planar classifications over-claims; only counts and
    representatives were recomputed.
24. **Minor — Corollary 2(c) wording**: the integer tuple exists; the realisation fails.
25. **Minor — prior-art timing sentence**: the v1 draft predates the gate.
26. **Editorial — unfilled placeholders.**

Bottom line (as given): the mathematics checked sound — normal-form coverage, 29-orbit count,
encoding faithfulness, Proposition 6 — and the blocking problems were the missing verification
records, citation breakage, Theorem F inconsistency and the first-ness wording.
