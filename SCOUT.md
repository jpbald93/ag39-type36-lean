# SCOUT — PaperAG39 prior-art log

Date: 2026-12-11. Tools: arXiv API (export.arxiv.org), zbMATH Open API, raw.githubusercontent.com
(first-party texts), general web search, ssh grep of Mathlib at the pin. Classification enum as in
the gate: `EXISTS-FULL` / `EXISTS-PARTIAL` / `NONE-FOUND`.

Timing disclosure: **before** the formalisation of this paper (no `.lean` file of ours existed when
this log was written; `formalization_started_at` is null in `GATE.md`). The paper under review
(Josh's draft v1) and its supplement predate the gate; the gate is on its claim sheet, not on a
draft of ours.

## §0 Dated log

| time (UTC) | step | result |
|---|---|---|
| 14:31 | read the draft `paper/main.tex` of the supplement and `lean/AffineTypeThreeSix.lean`; froze the claim sheet L1–L16/P1–P8 | claims listed in `GATE.md` |
| 14:32 | `curl export.arxiv.org/api/query?search_query=all:"Cameron-Liebler" AND all:affine` | 7 hits, 2020–2026; the affine CL papers are 2003.12429 (k-sets in AG(n,q)) and 2110.09330 (modular equality); none on (3,6)-sets |
| 14:32 | `... ti:"Cameron-Liebler line classes in AG"` | 1 hit: 2002.02700 (DMSS20) |
| 14:33 | fetched and read `arxiv.org/pdf/2002.02700v2` | DMSS20: affine CL definition, Thm 3.2/3.8 (affine = projective disjoint from π∞), Cor 4.3 modular condition, classification q ≤ 4, example x=(q²−1)/2 for q≡5,9 mod 12. No parameter-36 example, no exclusion, no (3,6)-set |
| 14:33 | `... ti:"(2,5)"` and `all:"two-intersection"` | no finite-geometry hit for the affine (3,6) question |
| 14:33 | `curl api.github.com/repos/LeeMarshall1113/pg39-type25` + tree | repo is the projective (2,5) result; files `LITERATURE-CHECK.md`, `PROOF-CHAIN.md`, certs |
| 14:34 | read `raw.githubusercontent.com/.../LITERATURE-CHECK.md` (33 KB) | Marshall's own literature check: Tallini Scafati via Calderbank–Kantor Thm 12.5; Gavrilyuk–Matkin 2018 "first open case PG(3,9) (2,5)"; Ihringer 2024 "open more than five decades"; PR95 not readable by him either; **affine case not mentioned** |
| 14:34 | read `.../PROOF-CHAIN.md` | projective normal form; §1.4 records PR95's 3 classes of 26-sets, orders 16/26/80 |
| 14:35 | `curl api.github.com/users/LeeMarshall1113/repos` | 24 repos; `pg37-two-weight` is the PG(3,7) (75,4) result; none on AG(3,9) |
| 14:35 | `curl arxiv.org/pdf/2411.16288` (Ihringer survey) and grep `affine` | §5.1.6 "Affine Family I": x=(q²−1)/2 CL class, *affine plane* AG(2,3^{2e}) two-intersection set (3^{2e}−3^e)/2, (3^{2e}+3^e)/2 → for q=9 this is (3,6) **in the plane**, consistent with PR95/Rodgers; §5.2: PG(3,9) (2,5) first open case; affine 3-space not raised |
| 14:35 | `curl arxiv.org/pdf/1409.5634` (De Beule–Demeyer–Metsch–Rodgers) | Cor 6.10: set of type (3^{2e}−3^e, 3^{2e}+3^e) size (3^{4e}−3^{2e})/2 **in AG(2,3^{2e})** — planar, not AG(3,·). This is the near-miss sentence in Ihringer §5.1.6 |
| 14:36 | `curl api.zbmath.org/v1/document/_search` `an:0476.51007` (Tallini Scafati 1981) | record only, no review text (Italian, EuDML abstract) |
| 14:36 | zbMATH `any:"AG(3,9)"` | 1 hit, a 1984 paper on affine planes, irrelevant |
| 14:36 | zbMATH `any:"set of type (m,n)" & any:affine` | 4 hits: the 1981 paper, cubic-order planes (1999), PG(r,q) planes (2009), (q²+q+1)-sets (2022). None on AG(3,9) |
| 14:36 | zbMATH `any:"Cameron-Liebler" & py:2024-2026` | 9 hits, none affine (3,6) |
| 14:36 | zbMATH `an:0841.05012` (PR95) | review read: exhaustive search **in the planes** of order nine |
| 14:37 | fetched and read `combinatorics.org/.../v21i4p13` (Durante 2014) | §2.2 states the affine type theorem (Tallini Scafati 1981), `|X|=(q^n±q^{n/2})/2`, sizes (q−√q)/2, (q+√q)/2; examples: AG(2,9) (PR95, two classes, Aut 2 and 3), AG(2,81) (Rodgers). No 3-dimensional case |
| 14:37 | `ssh jackagent@... 'grep -ril Liebler <mathlib>/Mathlib'` at pin `0df444a3` | no hits; no two-intersection/line-counting formalisation |
| 14:38 | froze the sheet, signed `GATE.md` | decision `GO` |

## §1 Verdicts

See `GATE.md` (same rows). Summary: headline P1 `NONE-FOUND`; P2 `NONE-FOUND`; P3
`EXISTS-PARTIAL` (own unpublished draft); P4 `EXISTS-PARTIAL` (own [CL8] Remark 11.4 for (b));
P5 `EXISTS-PARTIAL` (size formula cited); P6 `NONE-FOUND`; P8 `NONE-FOUND`; L1–L16
`EXISTS-PARTIAL` (elementary arithmetic, no formalisation). The two `EXISTS-FULL` objects — the
planar classifications of Penttila–Royle and the type restriction of Tallini Scafati — are cited
inputs, listed in `GATE.md` under “Cited inputs”, not claims.

## §2 Sources read in detail

1. **Penttila–Royle 1995** (DCC 6, 229–245). Not readable in full (paywalled). zbMATH review
   (Zbl 0841.05012): exhaustive computer search for points of type (m,n) **in the projective and
   affine planes** of order nine. Secondary quotations of its tables: Marshall `PROOF-CHAIN.md`
   §1.4 (PG(2,9): Table 6 = 3 classes of 26-sets, stabilisers 16, 26, 80; Table 7 = 7 classes of
   35-sets); Durante §2.2 (AG(2,9): two classes of (3,6) 36-sets, Aut 2 and 3, plus complements).
   Quantifier structure: q = 9 planes only, all four planes of order 9.
2. **Tallini Scafati 1981** (Rend. Mat. (7) 1, 63–80). Not readable (EuDML abstract only). Read
   in Durante §2.2: for r ≥ 3, if both intersection numbers are proper then q is an odd square,
   `|X| = (q^n ± q^{n/2})/2`, and the numbers are `(q−√q)/2, (q+√q)/2`. For q = 9, n = 3:
   |X| ∈ {351, 378}, type (3,6). (For the projective side the same theorem is Calderbank–Kantor
   Thm 12.5, whose statement Marshall read in the original and quotes in `LITERATURE-CHECK.md`
   §1.1.)
3. **DMSS20** (arXiv:2002.02700, FFA 67 (2020) 101706). Read in full. Affine CL classes in
   AG(3,q); affine class ⇔ projective class disjoint from π∞ (Thm 3.2, 3.8); every parameter
   satisfies `x(x−1)/2 ≡ 0 mod q+1` (Cor 4.3, = Gavrilyuk–Metsch); classification only for q ≤ 4;
   the infinite family has x = (q²−1)/2 = 40 at q = 9 (Cor 7.2). **No statement about (3,6)-sets
   and no parameter-36 example or exclusion.** For q = 9 the modular condition is 630 ≡ 0 mod 10,
   so it does not exclude 36.
4. **Ihringer, arXiv:2411.16288v2** (survey, Nov 2024). §5.2: PG(3,9) (2,5) is the first open
   case, "open for more than five decades"; the affine 3-dimensional (3,6) question is not
   mentioned. §5.1.6: the x=(q²−1)/2 family "belongs to an affine two-intersection set with
   parameters ((3^{2e}−3^e)/2, (3^{2e}+3^e)/2)" — read against its source (De Beule–Demeyer–
   Metsch–Rodgers, arXiv:1409.5634, Cor 6.10), this set lives in the **affine plane** AG(2,3^{2e}),
   not in AG(3,q). It is a near-miss wording, not a counterexample.
5. **Marshall 2026** (`pg39-type25`, Zenodo 10.5281/zenodo.24903085 and certs 24259948).
   README, LITERATURE-CHECK, PROOF-CHAIN read. Projective (2,5)-sets in PG(3,9) only; the
   dimension lift in its §3 is for PG. No affine claim, no (3,6) claim.
6. **Durante 2014** (EJC 21(4) #P4.13), §2.2 read in full (the affine two-intersection section).
7. **De Beule–Demeyer–Metsch–Rodgers 2016** (arXiv:1409.5634), intro + §6 read: planar result.

## §3 Published mathematics

- Type restriction in AG(r,q), r ≥ 3: Tallini Scafati 1981 (via Durante 2014 §2.2). q = 9 gives
  only type (3,6), sizes 351/378.
- Planar sets: AG(2,9) (3,6) 36/45-sets, two classes (PR95); PG(2,9) (2,5) 26-sets, three classes
  (PR95); AG(2,81) (36,45)-sets (Rodgers; De Beule–Demeyer–Metsch–Rodgers).
- Affine CL classes in AG(3,q): definition and link to projective classes, modular condition,
  small-q classification, x=(q²−1)/2 family (DMSS20 + FMX).
- Projective (2,5)-sets in PG(3,9): none (Marshall 2026, computer-assisted, cake_lpr-checked).
- Nothing found on: existence of (3,6)-sets in AG(3,9) or AG(n,9); affine CL classes of
  parameter 36; any computation of either.

## §4 Gaps

As in `GATE.md`: PR95 and TS81 not read in the original; zbMATH full text not searchable; no
GitHub/Lean-tree-wide code search; Zenodo/GitHub search coverage weak; time cutoff 2026-12-11
14:38Z. Also: Josh's own unpublished affine draft (10 Dec 2026) overlaps P3 — it is the author's
own work, cited as such, and its Theorem A needs its own gate.

## §5 What the paper may and may not claim

May claim: the nonexistence theorem and its corollaries, conditional on the re-verified
computation; the normal form and its counts; the elementary counting lemmas; the `(26,56)` case
analysis; "as far as we could find, the question was open".

May not claim: the type restriction (Tallini Scafati), the planar classifications (Penttila–Royle),
the `X ↔ L_X` equivalence (own earlier draft, cited), Marshall's result, or any first-ness
stronger than "as far as we could find". No claim that the affine 3-space question was *asked* in
print by anyone (we found no printed statement of it).
