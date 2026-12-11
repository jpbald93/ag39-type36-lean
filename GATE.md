---
paper: PaperAG39
gate_version: 1
claims_frozen_at: 2026-12-11T14:32:00Z
prior_art_started_at: 2026-12-11T14:32:30Z
prior_art_finished_at: 2026-12-11T14:38:00Z
formalization_started_at: 2026-12-11T14:59:00Z
decision: GO
---

# GATE — PaperAG39: prior-art gate before formalization

Paper: "There is no set of type (3,6) in AG(3,9)" (Josh Bald, draft v1, 10 December 2026).
Timing: `pre-formalization`. The gate was run on the claim sheet of Josh's draft before this
workspace created any `.lean` file, any CNF-rebuild script or any paper text of ours. The draft
itself and its supplement existed beforehand (they are the object under review, not our
formalisation): that timing is disclosed here and is not retro-fitted.

Evidence log: `AFM/PaperAG39/SCOUT.md` (§0 dated commands, §1 verdicts, §2 sources read, §3
published mathematics, §4 gaps, §5 what the paper may claim).

## Claim sheet (frozen at `claims_frozen_at`)

One row per statement we intend to state in Lean (L*) or to assert in the paper (P*), with its
hypotheses, the Lean name we intend to use, and what it rests on.

| id | claim (with hypotheses) | lean name | relies on |
|---|---|---|---|
| L1 | For `k : ℤ`, `0 ≤ k ≤ 81`, `Σ_l (t_l−3)(t_l−6) = 0` in AG(2,9) (r=10 lines/point, L=90 lines) iff `k = 36 ∨ k = 45` | `sizes_ag2` | `quad` |
| L2 | For `k : ℤ`, the same identity in AG(3,9) (r=91, L=7371) iff `k = 351 ∨ k = 378` | `sizes_ag3` | `quad` |
| L3 | For `k : ℤ`, the same identity in AG(4,9) (r=820, L=597780) iff `k = 3240 ∨ k = 3321` | `sizes_ag4` | `quad` |
| L4 | `729 − 351 = 378` and `9 − 3 = 6`, `9 − 6 = 3` (complement of a (3,6)-set is of type (3,6)) | `complement` | — |
| L5 | For `b ≤ 9`, a plane through a direction with `b` six-secants has `27+3b` points, so a section of 36 or 45 points iff `b = 3 ∨ b = 6` | `projection` | — |
| L6 | At `P ∈ K`, with `a+b = 91` and `2a+5b = k−1`, `k ∈ {351,378}` forces `(a,b) = (35,56)` or `(26,65)` | `star` | arithmetic only |
| L7 | In a plane section of 36 or 45 through `P ∈ K`, `a+b = 10`, `2a+5b = s−1` forces `(a,b) = (5,5)` or `(2,8)` | `star_plane` | — |
| L8 | In a parallel class of 81 lines, `3a+6b = k`, `a+b = 81`, `k ∈ {351,378}` forces `b = 36` or `45` | `six_secants` | — |
| L9 | The incidence identity `91(3·7371 + 3·36·91) = 91·91·351` and the 45-complement form (CL parameter of the six-secants) | `cl_parameter` | `six_secants` |
| L10 | Orbit count of the planar (3,6)-sets of AG(2,9): `|AΓL(2,9)| = 933 120`, `933120/2 + 933120/3 = 777 600`, frame counts `72·1440 = 30·3456`, `72·1260 = 30·3024`, `3(12·3456 + 72·3024) = 777 600` | `planar_count` | — |
| L11 | At `P ∉ K` with `|K| = 351`, `a+b = 91`, `3a+6b = 351` forces `(a,b) = (65,26)` | `star_out` | — |
| L12 | In a plane section of 36 or 45 through `P ∉ K`, `a+b = 10`, `3a+6b = s` forces `b = 2` or `b = 5` | `star_out_plane` | — |
| L13 | Normal-form pattern: `p0 ∈ B`, `|B| = 36`, `3(10−c)+6c = 45` gives `c = 5`; and `d∞ ∈ S`, `|S| = 26`, `(10−e)+4e = 25` gives `e = 5` | `pattern` | — |
| L14 | A vertical plane over a quotient line with `|B∩line| = t ∈ {3,6}` has section `27+3t ∈ {36,45}`, matching `t` | `pattern_match` | — |
| L15 | Orbit bookkeeping: `|H| = 9·9·8 = 648`; class 0 orbit sizes `324 + 3·648 + 7·1296 = 11 340`; class 1 `324 + 17·648 = 11 340`; `11 + 18 = 29` | `orbit_sums` | — |
| L16 | Two-degree case analysis: with `a,d,t0,t1 : ℕ`, `0 < d`, `a+d ≤ 91`, `a ≡ a+d ≡ 6 (mod 10)`, `t0,t1 ≤ 9`, `9a + t0 d = 324`, `9a + t1 d = 414`, the only solutions are `(36,10,0,9)`, `(36,30,0,3)`, `(26,30,3,6)`, `(16,30,6,9)` | `cl_two_degrees` | — |
| P1 | **Theorem.** There is no set of type (3,6) with respect to lines in AG(3,9) (computer-assisted: 29 UNSAT cubes) | — | L1–L16, P5, P6, PR95 (cited) |
| P2 | **Corollary.** For `n ≥ 3`, AG(n,9) has no set of type (3,6) (every solid section would be one) | — | P1 |
| P3 | **Proposition (parameter 36).** An affine CL line class of AG(3,9) with parameter 36 and exactly two affine point degrees `a<b` has `(a,b) = (26,56)`, and the degree-56 points form a set of type (3,6) of size 351 whose six-secants are the class | — | L16, Ball–Blokhuis–Mazzocca (cited) |
| P4 | **Corollary.** (a) no such affine CL class of parameter 36 with two degrees; (b) the CL8 Remark 11.4 integer solution "empty solid + affine (3,6) set of AG(4,9)" does not exist | — | P1, P3 |
| P5 | **Lemma (counting).** `k ∈ {351,378}`; every plane section is 36 or 45; exactly three 45-planes per parallel class; a line lies in `|ℓ∩K|−1` 45-planes; `B_d` is a 36-point (3,6)-set of the quotient plane; `S_P` is a 26-point (2,5)-set of `π∞` | — | L2–L12 |
| P6 | **Proposition (normal form).** Every K of size 351 is AΓL(3,9)-equivalent to one of 29 explicit configurations (11 class-0, 18 class-1), indexed by `B`, `p0`, `P` and `S_P` | — | L13–L15, P5, PR95 (cited) |
| P8 | **SAT.** All 29 CNFs `base.cnf ∧ units/<cube>.units` are unsatisfiable (kissat 4.0.4) | — | ours to re-verify |

## Cited inputs (not claims)

| item | status | locator |
|---|---|---|
| Tallini Scafati's type restriction in AG(r,q), r ≥ 3 (q odd square, numbers (q±√q)/2, size (q^n±q^{n/2})/2) | cited | Durante, EJC 21(4) (2014) #P4.13, §2.2 (citing Tallini Scafati 1981); Calderbank–Kantor Thm 12.5 for the projective form |
| Penttila–Royle planar classifications (AG(2,9): two classes of (3,6) 36-sets, Aut 2 and 3; PG(2,9): three classes of 26-point (2,5)-sets, stabilisers 16, 26, 80) | cited, recomputed | PR95, DCC 6 (1995) 229–245; zbMATH review Zbl 0841.05012; tables quoted in Marshall `PROOF-CHAIN.md` §1.4 and Durante §2.2 |
| Marshall 2026 (no (2,5)-set in PG(3,9)) | cited | `LeeMarshall1113/pg39-type25`; Zenodo 10.5281/zenodo.24903085 |
| The author's own unpublished affine two-intersection draft (Theorem A: `X ↔ L_X`, parameter `(|X|−mq²)/(n−m)`) | cited as own unpublished work | DM 17473334, 10 Dec 2026 |

## Verdicts

Locator = a source actually read, or the exact query and where it was run.

| id | verdict | locator | consequence |
|---|---|---|---|
| L1 | `EXISTS-PARTIAL` | Size formula printed in Durante 2014 §2.2 (citing TS81): `(q^n ± q^{n/2})/2`, so 36/45 at n=2. No formalisation: Mathlib at `0df444a3` has no `Liebler`/two-intersection declaration (grep, SCOUT §0). | Mine to formalise; the *formula* is cited, the Lean statement is new only as a formalisation |
| L2 | `EXISTS-PARTIAL` | same, n=3: 351/378 | same |
| L3 | `EXISTS-PARTIAL` | same, n=4: 3240/3321 | same |
| L4 | `NONE-FOUND` | elementary complement arithmetic, printed nowhere in this form | mine |
| L5 | `NONE-FOUND` | elementary plane-section count; not in the sources read | mine (elementary) |
| L6 | `NONE-FOUND` | elementary star count; Marshall `PROOF-CHAIN.md` has the projective analogue, not this | mine (elementary) |
| L7 | `NONE-FOUND` | elementary; not printed | mine (elementary) |
| L8 | `EXISTS-PARTIAL` | the count 36 six-secants per parallel class is the CL parameter identity; DMSS20 has the affine CL framework but not this count | mine, framework cited |
| L9 | `EXISTS-PARTIAL` | incidence identity; DMSS20 Thm 3.2/3.8 framework | mine |
| L10 | `EXISTS-PARTIAL` | orbit count of the planar (3,6)-sets; PR95 gives the two classes and Aut orders 2, 3, Durante §2.2 quotes them; the count 777 600 = 933120/2 + 933120/3 is a recomputation | mine as recomputation, PR95 cited |
| L11 | `NONE-FOUND` | elementary star count at P ∉ K | mine (elementary) |
| L12 | `NONE-FOUND` | elementary plane count | mine (elementary) |
| L13 | `NONE-FOUND` | normal-form pattern arithmetic | mine (elementary) |
| L14 | `NONE-FOUND` | vertical-plane matching | mine (elementary) |
| L15 | `NONE-FOUND` | orbit bookkeeping; no earlier source | mine |
| L16 | `NONE-FOUND` | the two-degree case analysis is new (own draft has the equivalence, not the case analysis) | mine |
| P1 | `NONE-FOUND` | arXiv API (`all:"type (3,6)"`, `all:"two-intersection"`, `ti:"Cameron-Liebler line classes in AG"`, `all:"Cameron-Liebler"` to 2026-12-11); zbMATH (`any:"AG(3,9)"` → 1 irrelevant; `any:"set of type (m,n)" & any:affine` → 4, none; `any:"Cameron-Liebler" & py:2024-2026` → 9, none); web search; Durante §2.2 (states the type theorem and planar examples, does not raise the 3-dimensional question); Ihringer 2411.16288 §5.2; Marshall README/LITERATURE-CHECK/PROOF-CHAIN (projective only); DMSS20 (affine CL, no (3,6)); PR95 review (planes only) | mine, conditional on P8 |
| P2 | `NONE-FOUND` | solid-section lift; Marshall `LITERATURE-CHECK.md` §3 does the same for PG only | mine; write the three-line argument |
| P3 | `EXISTS-PARTIAL` | own unpublished draft Theorem A/B (DM 17473334); DMSS20 Thm 3.2/3.8; Gavrilyuk–Metsch modular condition 630 ≡ 0 mod 10 (36 not excluded) | cite the own draft; claim only the `(26,56)` case analysis |
| P4 | `EXISTS-PARTIAL` | (a) from P1+P3, none elsewhere; (b) the integer solution is [CL8] Remark 11.4 (own paper) | cite [CL8]; claim the nonexistence only |
| P5 | `EXISTS-PARTIAL` | sizes from TS81/Durante §2.2; plane sizes 36/45 from PR95 via Durante; (c)–(f) elementary, not printed | cite the sizes; (c)–(f) are mine |
| P6 | `NONE-FOUND` | no earlier normal form for affine (3,6)-sets; Marshall's projective normal form is a different object | mine; must be checked line by line |
| P8 | `NONE-FOUND` | no earlier computation of this problem; Marshall's is a different system | mine to re-verify; mandatory |

## Gaps of this search

- **Paywalled / not read in full**: Penttila–Royle 1995 (Springer, no open copy; read via zbMATH review and two independent secondary quotations); Tallini Scafati 1981 (EuDML abstract only; statement taken from Durante 2014 §2.2 and, for the projective case, Calderbank–Kantor Thm 12.5 as read by Marshall); Hirschfeld–Thas. No attempt to bypass any paywall.
- **zbMATH full text is not searchable** here; only title/keyword/review metadata. A 2025–2026 journal paper that discusses AG(3,9) without those words would be missed.
- **GitHub code search** is not available unauthenticated (grep.app blocked by a checkpoint); Lean prior art was checked against Mathlib at the pin only, not against every public Lean repo. ATLAS/LeanPool etc. were not enumerated for this sheet.
- Web search engines cover Zenodo/GitHub poorly (Marshall's own note says the same); a Zenodo preprint of the affine result cannot be excluded from search alone.
- The date is 2026-12-11; anything posted after 14:38Z is outside this gate.

## Decision

`GO`. Every claim row is `NONE-FOUND` or `EXISTS-PARTIAL` with a named gap. The two
`EXISTS-FULL` objects (the planar classifications of Penttila–Royle, the type restriction of
Tallini Scafati) are cited inputs, listed above and not claimed; no claim row rests on them as ours. No row takes the headline theorem or a
pointed/affine variant of it. The paper must (i) cite Tallini Scafati/Durante for the type
restriction and the size formula, (ii) cite Penttila–Royle for the planar classifications and say
"recomputed", (iii) cite the author's unpublished affine draft for the `X ↔ L_X` equivalence,
(iv) use no first-ness wording, and (v) rest on P8, which must be re-solved and proof-checked
before any hand-back.
