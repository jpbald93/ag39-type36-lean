# There is no set of type (3,6) in AG(3,9): a computer-assisted proof with machine-checked certificates

*Final version, 2026-12-11. Full re-verification of the author's original computation: all 29 cubes re-solved
on two machines, every DRAT proof kept and checked by drat-trim, and the 29 LRAT proofs of one
machine checked by the formally verified checker cake_lpr, the CNFs rebuilt from the generator and hash-compared, the normal-form enumeration
recomputed by three programs, and the Lean 4 arithmetic core extended and run through the full
battery. The numbers come from the pinned commit `ba7f879`.*

## Abstract

A set of type (3,6) in the affine space AG(3,9) is a set of points meeting every line in 3 or 6
points. By Tallini Scafati's theorem this is the only type a proper two-intersection set with
respect to lines can have in AG(r,9), r ≥ 3, so the existence question is the first case of that
classification, type (3,6) with q = 9. We show that no such set exists. The existence question is reduced, by a
normal form built from three facts — the 6-secants of a direction project to a planar (3,6)-set of
AG(2,9), the 6-secant directions at a point outside the set form a planar (2,5)-set of PG(2,9), and
the affine maps fixing a direction and a point act on those directions with a group of order 648 — to 29 propositional
satisfiability problems. All 29 are unsatisfiable; the total solving time is 7.5 CPU-hours on the first machine. Every
one of the 29 proofs is kept and checked by a formally verified checker, and the two enumerations
of the reduction are recomputed by independent programs. The arithmetic of the counting steps is formalised in Lean 4
with Mathlib. It follows that AG(n,9), n ≥ 3, contains no set of type (3,6), and that AG(3,9) has
no affine Cameron–Liebler line class with parameter 36 whose affine points have exactly two
degrees.

## 1. Introduction

### 1.1 The theorem

Let K be a set of points of the affine space AG(r,q). We say that K is of type (m,n) with respect
to lines if every line meets K in exactly m or exactly n points, both values occurring. In a
projective plane such sets are plentiful; in affine planes of odd order they are rare; and in
dimension r ≥ 3 Tallini Scafati [11] proved that if both intersection numbers of a set of type
(m,n) of AG(r,q) are proper — different from 0 and from q — then q is an odd square and
{m,n} = {(q−√q)/2, (q+√q)/2}; see Durante [5, §2.2]. The smallest case is q = 9, type (3,6),
where the two admissible sizes are 351 and 378.

Planar examples exist. Penttila and Royle [9] classified the sets of type (3,6) of AG(2,9): there
are 777 600 of size 36 (and as many of size 45, their complements), in two AΓL(2,9)-classes
with automorphism groups of orders 2 and 3. For odd q
the only other known affine planar examples live in AG(2,81) and come from Cameron–Liebler line
classes [6, 14]. Whether AG(3,9) contains such a set was, as far as we could find, open; it is the
affine analogue of the question, answered negatively by Marshall [8] for sets of type (2,5) in
PG(3,9).

**Theorem 1.** There is no set of type (3,6) with respect to lines in AG(3,9).

The proof is computer-assisted. Section 3 reduces Theorem 1 to 29 instances of propositional
satisfiability; Section 4 reports that all 29 are unsatisfiable, that every proof has been checked
by a formally verified checker, and what else was recomputed.

**Corollary 2.** (a) For n ≥ 3, AG(n,9) has no set of type (3,6) with respect to lines: every
solid section of such a set would be one (both values occur on its lines, since a pure 3-set or
pure 6-set in a solid would have 243 or 486 points, and neither is a root of the quadratic of
Lemma 3). (b) AG(3,9) has no affine Cameron–Liebler line class
with parameter 36 whose affine points have exactly two degrees (Proposition 6). (c) The integer
solutions “empty solid plus an affine set of type (3,6) of AG(4,9)” found for Cameron–Liebler line
classes of PG(4,9) with solid parameters {36,37} in [2, Remark 11.4] are not realised by a set.

The result removes one route to Cameron–Liebler parameters 36 and 37 in PG(3,9): by [1,
Theorem B], a set of type (3,6) in AG(3,9) would give line classes of PG(3,9) with parameters 36,
37, 45 and 46, and Theorem F of [2] assumes Marshall's theorem for PG(3,9) and that the set A₉ of Cameron–Liebler
parameters of PG(3,9) does not contain both 36 and 37.
That hypothesis itself is not decided here; what is decided is that it cannot be attacked through
an affine (3,6)-set (Section 3.6).

### 1.2 What is formalised

The arithmetic of the counting lemmas, of the normal-form bookkeeping and of the two-degree case
analysis is formalised in Lean 4 with Mathlib, in one module of 144 lines plus a 30-line bridge
module. The formalised statements are, with their declarations:

- the line-count quadratic and its three factorisations, and the sizes it forces in AG(2,9),
  AG(3,9) and AG(4,9) (`quad`, `sizes_ag2`, `sizes_ag3`, `sizes_ag4`, `quad_ag2_eq`,
  `quad_ag3_eq`, `quad_ag4_eq`);
- the complement arithmetic, the plane-section count, the star counts at a point of K and at a
  point outside it, the parallel-class count and the six-secant count (`complement`, `projection`,
  `star`, `star_plane`, `six_secants`, `six_secant_set_size`, `star_out`, `star_out_plane`);
- the 45-plane counts of a parallel class and of the planes through a line (`plane_45_count`,
  `line_45_planes`), and the Cameron–Liebler parameter identity (`cl_parameter`);
- the normal-form pattern arithmetic, the vertical-plane match and the orbit bookkeeping
  (`pattern`, `pattern_match`, `orbit_sums`), and the planar orbit count (`planar_count`);
- the two-degree case analysis of Proposition 6 (`cl_two_degrees`).

Every statement is an integer or natural-number identity with explicit hypotheses; each is proved
by `omega`, `norm_num` or `nlinarith`. The module uses only the three standard axioms (Section 4.4).

### 1.3 What is not formalised

Nothing about the geometry is formalised: there is no incidence structure, no finite field and no
group action in the Lean module, so the identification of the polynomial `quad` with an incidence
sum is a hand count, and the normal form, the completeness of the 29 orbits, the CNF encoding and
the solver answers are not formalised. Section 4 states exactly what was checked by other means.
The paper also does not decide whether PG(3,9) has a Cameron–Liebler line class with parameter 36
or 37; Theorem F of [2] therefore stays conditional.

This text is a candidate prepared for the author's approval; the hand check and the decision to
publish are his.

## 2. Setup and statements

Throughout, AG(3,9) is the affine space of dimension 3 over GF(9) = GF(3)[i]/(i²+1); it has 729
points, 7371 lines (91 through a point) and 819 planes (9 in a parallel class, 10 through a line).
π∞ is the plane at infinity, whose 91 points are the directions. A line meeting K in t points is a
t-secant. The set K is of type (3,6) if every line meets it in 3 or 6 points and both values occur.

**Lemma 3.** (a) |K| ∈ {351, 378}, and the complement of K is of type (3,6); so we may assume
|K| = 351. (b) Every affine plane meets K in a planar set of type (3,6), of size 36 or 45 (a
36-plane or a 45-plane); in a 36-plane (45-plane) each of the 10 directions has exactly 3 (6)
6-secants. (c) Each parallel class of planes contains exactly three 45-planes. (d) A line ℓ lies
in exactly |ℓ∩K|−1 (so 2 or 5) 45-planes. (e) For a direction d, the 6-secants with direction d,
viewed as points of the quotient plane AG(3,9)/d ≅ AG(2,9), form a set B_d of type (3,6) of size
36. (f) For P ∉ K the directions of the 6-secants through P form a set S_P ⊆ π∞ of 26 points
meeting every line of π∞ in 2 or 5 points.

*Proof.* (a) Counting incidences of points and pairs of points with lines gives
Σ_ℓ (|ℓ∩K|−3)(|ℓ∩K|−6) = k² − 729k + 132678 = (k−351)(k−378) = 0. A line meets the complement
in 9−t points. (b) The same computation in AG(2,9) gives (k−36)(k−45) = 0; in a plane of size s
the 9 lines of a direction carry 3·9 + 3b = s points, with b the number of 6-secants. (c)
36(9−z) + 45z = 351 gives z = 3. (d) The 10 planes through ℓ cover K, with ℓ counted ten times:
Σ_{σ⊃ℓ} |σ∩K| = 351 + 9t, and with z of them 45-planes, 360 + 9z = 351 + 9t. (e) A plane through
d meets K in 27 + 3b points, b the number of 6-secants of direction d in it; by (b) b ∈ {3,6}, so
every line of the quotient meets B_d in 3 or 6 points; and 6|B_d| + 3(81−|B_d|) = 351 gives
|B_d| = 36. (f) 3(91−b) + 6b = 351 gives b = 26; a plane through P of size s contains 10 lines
through P, and 3(10−c) + 6c = s gives c ∈ {2,5}.

Parts (c), (d) and (e) are the three additions made to the original Lean file, which checked (a),
(b) and (f) only; the paper attributes all of Lemma 3 to Lean, so the file was extended rather than
the attribution weakened. The arithmetic is checked by `sizes_ag3`, `plane_45_count`,
`line_45_planes`, `six_secant_set_size`, `projection`, `star_out` and `star_out_plane`
(`AG39/AffineTypeThreeSix.lean:28`, `:128`, `:133`, `:138`, `:54`, `:87`, `:91`).

**Proposition 4 (normal form).** Fix d∞ = (0,0,1). Up to AΓL(3,9), a set K of type (3,6) with
|K| = 351 satisfies: B_{d∞} = B is one of the two representatives; for the point p₀ = (0,0)
of B, P = (p₀,0) ∉ K; and S_P is one of 11 (class 0) or 18 (class 1) explicit sets. These 29 sets
are the orbits, under the group generated by H = {(a,b,c) ↦ (a,b,λc+αa+βb)} (order 648) and the
lifts of Stab_{Aut(B)}(p₀) — a semidirect product of H and Stab, of order 1296 in class 0 and
648 in class 1 — of the 11 340 sets S of type (2,5) and size 26 with d∞ ∈ S and |S∩m| = 5 exactly
for the five lines m through d∞ whose quotient line through p₀ meets B in 6 points.

*Proof sketch.* Map B_{d∞} to the representative (choose g with g(B_{d∞}) = B, so that p₀ = g⁻¹(0,0)), and choose P
on the vertical line over p₀, which is a 6-secant and has three points outside K; translate one of
them to height 0. The three choices give the same pattern. By Lemma 3(f),
S_P is a (2,5)-set of size 26 with d∞ ∈ S_P; the vertical plane over a quotient line ℓ through p₀ has
size 27 + 3|B∩ℓ|, which fixes |S_P ∩ m| for the line m of π∞ that is the direction of ℓ. The
group H fixes P and every vertical line and acts on π∞ as the group of central collineations with
centre d∞.

**Theorem 5 (the 29 problems).** For each of the 29 configurations of Proposition 4, the following
clause set is unsatisfiable. Variables x_P (P ∈ AG(3,9)), y_ℓ = [|ℓ∩K| = 6], z_σ = [|σ∩K| = 45].
Clauses: every line has 3 or 6 points, and 6 iff y_ℓ; for every plane σ and direction d ⊂ σ, the
9 lines of σ in direction d contain 3 or 6 6-secants, 6 iff z_σ; every parallel class has three z;
every line lies in 2 or 5 planes with z = 1, 5 iff y_ℓ; and the units fixing B, P, S_P, the planes
through P and the vertical planes.

The assembled CNF has 644 918 variables and 3 116 456 clauses (3 116 113 plus 343 unit clauses).

**Proposition 6 (parameter 36).** Let L be an affine Cameron–Liebler line class of AG(3,9) with
parameter 36 whose affine points have exactly two degrees a < b (the number of lines of L through
the point). Then (a,b) = (26,56), the points of degree 56 form a set K of type (3,6) with
|K| = 351 (from 91|K| = 3·7371 + 3|L| and 9|L| = 56|K| + 26(729−|K|)), and L is the set of
6-secants of K.

*Proof.* In PG(3,9), L is a Cameron–Liebler line class with parameter x = 36 and no line in π∞,
every point of π∞ lies on x lines of L, and every line ℓ satisfies
Σ_{P∈ℓ} deg P = (q+1)x + (q²+q)χ_L(ℓ) [10, 4]. The point at infinity of ℓ has degree x = 36, so for an
affine line with t affine points of degree b this reads 9a + t(b−a) = 10·36 − 36 + 90χ_L(ℓ) =
9·36 + 90χ_L(ℓ). Both values of χ_L occur on affine lines, so b−a divides
90; all degrees are ≡ x ≡ 6 (mod 10) [4, Lemma 4.4], so 10 | b−a, and b ≤ 91. If b−a = 90 then
b ≥ 96, impossible. If b−a = 10 then 9a + 10t₀ = 324 forces t₀ ∈ {0,9}; t₀ = 9 would give t₁ = 18 > 9, so t₀ = 0
and the degree-b points meet every affine line in 0 or 9 points, so they form ∅ or AG(3,9),
contradicting two degrees. If
b−a = 30 then 3a + 10t₀ = 108 gives (a,t₀) ∈ {(36,0), (26,3), (16,6), (6,9)}, and the last is
excluded by t₁ = t₀ + 3 ≤ 9. A set of points of AG(3,9)
meeting every affine line in 0 or 3 points is empty: in every affine plane it meets all lines of
the projective closure in 0 or 3 points, so it is empty or a maximal arc of degree 3 of PG(2,9),
which does not exist [3]. For (a,t₀) = (36,0) the degree-b points form such a set, and for
(16,6) (lines meet the degree-b points in 6 or 9 points) the degree-a points do; either way there
is only one degree, a contradiction. Hence (a,t₀) = (26,3), b = 56, and every affine line has 3 or
6 points of degree 56, with 6 exactly for the lines of L.

The arithmetic of the case split is `cl_two_degrees` (`AG39/AffineTypeThreeSix.lean:117`); the
geometric exclusions of the first, second and fourth cases are cited, not formalised.

## 3. How the proof goes

### 3.1 Counting

Lemma 3 is the counting layer. The only non-elementary input is the planar classification of
AG(2,9), used in 3.2.

### 3.2 The planar classifications

The 36-point sets of type (3,6) in AG(2,9) form two AΓL(2,9)-classes, with automorphism groups of
orders 2 and 3; the 26-point sets of type (2,5) in PG(2,9) form three PΓL(3,9)-classes, with
stabilisers of orders 80, 26 and 16. Both classifications are Penttila–Royle [9]; we recomputed the counts from the cited
representatives (Section 4.3) and the paper claims no priority for them. The two 36-sets are the possible
B_{d∞}; the three 26-sets are the possible S_P up to the group of the normal form.

### 3.3 The normal form and the 29 orbits

Proposition 4 reduces a hypothetical K to a triple (B, p₀, S_P) with B one of two sets, p₀ a chosen
point of B, and S_P one of the 11 340 (2,5)-sets compatible with the pattern. The group
generated by H and Stab_{Aut(B)}(p₀) has order 1296 in class 0 and 648 in class 1; the 11 340 sets fall into 11
orbits in class 0 (sizes 324, 3×648, 7×1296) and 18 in class 1 (324, 17×648), so 29 configurations
cover all sets K. The orbit count is `orbit_sums` (`AG39/AffineTypeThreeSix.lean:109`); the
enumeration itself is Section 4.3.

### 3.4 The encoding

The clause set of Theorem 5 is the plane-channel encoding. The channel variable z_σ = [|σ∩K| = 45]
turns the plane-section count of Lemma 3(b) into a cardinality constraint on the 9 lines of each
direction in σ, and the line constraint of Lemma 3(d) into a cardinality constraint on the 10
planes through a line. Without the channel, cube 0.00 was still running after 46 minutes in the
earlier experiments; with it the median solve is about 15 minutes on the slower machine.

Cardinality constraints are encoded with Bailleux–Boufkhad totalizers [13], exhausted for the three
sizes used (9 inputs with outputs up to 7 and 4, 10 inputs up to 6) and for a fourth (10 inputs, 9
outputs) as an extra check: every input assignment is consistent and forces each output to the
corresponding threshold. The geometry used by the
channel — each plane-direction group is 9 disjoint lines covering the plane, each line lies in 10
planes, parallel classes partition the space, each plane has 10 directions — is checked directly.

### 3.5 Two degrees and parameter 36

Proposition 6 turns the theorem into a statement about Cameron–Liebler line classes: no affine
class of parameter 36 has exactly two affine degrees. The modular conditions of [4, 12] do not
exclude parameter 36 (36·35/2 = 630 ≡ 0 mod 10), so the exclusion is genuinely geometric.

### 3.6 What it changes for Theorem F

Theorem F of [2] assumes that PG(3,9) has no set of type (2,5) — Marshall's theorem [8] — and that
the set A₉ of Cameron–Liebler parameters of PG(3,9) does not contain both 36 and 37; it then
concludes that every Cameron–Liebler line class of PG(n,9), n ≥ 4, is trivial. The present result
does not decide the second hypothesis, but it removes one of the constructions that could have
refuted it: by [1, Theorem B], an affine (3,6)-set in AG(3,9) would give projective classes with
parameters 36, 37, 45 and 46. Theorem F therefore keeps its hypothesis and loses one potential
counterexample route. Corollary 2(c) is the corresponding statement for the integer solutions of
[2, Remark 11.4].

## 4. Verification

### 4.1 The computation

The author's first supplement records one DRAT proof deleted and one verdict not captured, so the whole
computation was re-done. All 29 cubes were solved on two machines with kissat 4.0.4 (commit
`8af8e56f`): one with 32 cores and one with 18 cores. Every DRAT proof was kept, hashed, checked by
drat-trim (commit `2e3b2dc0`) and converted to LRAT on the first machine; every LRAT proof was
checked by `cake_lpr`, the CakeML-verified LRAT checker. The per-cube records — CNF hash, solve
time, proof size and hash, LRAT size and hash, checker verdict and time, on both hosts — are in the
deposit (`verification/cubes_jack.jsonl`, `verification/cubes_john.jsonl`).

| cube | solve (s) | DRAT (MB) | drat-trim (s) | LRAT (MB) | cake_lpr (s) | second host solve (s) |
|---|---|---|---|---|---|---|
| zc0_00 | 413 | 783 | 812 | 673 | 19.4 | 375 |
| zc0_01 | 826 | 880 | 1081 | 836 | 24.0 | 450 |
| zc0_02 | 793 | 832 | 863 | 653 | 19.3 | 430 |
| zc0_03 | 1186 | 1207 | 1306 | 1109 | 24.6 | 677 |
| zc0_04 | 1152 | 1152 | 1424 | 1110 | 27.4 | 640 |
| zc0_05 | 901 | 949 | 1091 | 801 | 19.3 | 490 |
| zc0_06 | 849 | 886 | 1225 | 865 | 19.4 | 453 |
| zc0_07 | 995 | 1043 | 1059 | 843 | 19.4 | 563 |
| zc0_08 | 1125 | 1108 | 1322 | 1061 | 25.3 | 649 |
| zc0_09 | 845 | 904 | 1171 | 808 | 19.1 | 501 |
| zc0_10 | 840 | 895 | 1056 | 740 | 18.5 | 486 |
| zc1_00 | 751 | 848 | 823 | 730 | 39.4 | 463 |
| zc1_01 | 977 | 1082 | 1609 | 1019 | 37.0 | 628 |
| zc1_02 | 738 | 914 | 1341 | 869 | 23.8 | 494 |
| zc1_03 | 840 | 989 | 1654 | 958 | 38.3 | 580 |
| zc1_04 | 865 | 980 | 1841 | 1002 | 34.1 | 584 |
| zc1_05 | 979 | 1130 | 1835 | 1151 | 38.2 | 677 |
| zc1_06 | 626 | 791 | 1094 | 664 | 27.5 | 445 |
| zc1_07 | 1221 | 1125 | 1564 | 1054 | 27.2 | 641 |
| zc1_08 | 1237 | 1121 | 1804 | 1210 | 31.8 | 649 |
| zc1_09 | 638 | 730 | 1151 | 555 | 21.4 | 375 |
| zc1_10 | 1530 | 1207 | 1491 | 1252 | 29.6 | 717 |
| zc1_11 | 1173 | 990 | 1088 | 976 | 25.0 | 580 |
| zc1_12 | 885 | 830 | 724 | 650 | 17.5 | 461 |
| zc1_13 | 927 | 966 | 1185 | 866 | 17.1 | 565 |
| zc1_14 | 747 | 829 | 785 | 655 | 18.3 | 470 |
| zc1_15 | 921 | 943 | 1175 | 941 | 17.4 | 555 |
| zc1_16 | 997 | 1078 | 1227 | 1076 | 23.6 | 608 |
| zc1_17 | 965 | 1042 | 950 | 830 | 20.1 | 580 |

All 29 cubes are unsatisfiable on both hosts, all 29 DRAT proofs are `s VERIFIED` and all 29
LRAT proofs are `s VERIFIED UNSAT` by `cake_lpr`. On the first host the solving time totals
**26 956 s (7.49 CPU-hours)**, median 902 s, maximum 1530 s; drat-trim and the LRAT conversion take
a further 35 765 s (9.93 CPU-hours), and `cake_lpr` checks the 29 LRAT proofs in 723 s in total
(median 24 s). The 29 DRAT proofs total 28.2 GB and the 29 LRAT proofs 26.0 GB; both are kept and
hash-listed in the deposit. The second host re-solves the same 29 CNFs in 15 799 s (4.39 CPU-hours)
with the same answers, and its 29 DRAT proofs are all `s VERIFIED` by drat-trim. The two machines
agree exactly: the 29 CNF hashes are equal and all 29 DRAT proof files are byte-identical across
the Linux and macOS builds of the solver.

### 4.2 The encoding

`base.cnf` was rebuilt from the supplied generator (`build3.py`). The shipped file carries no
DIMACS header, which the runner re-inserts; the clause body alone, without the two header lines,
is byte-identical to the rebuilt body and has SHA-256 `39db375b…`. All 29 cube hashes in `cubes.json`
match the shipped `base.cnf` plus units.

An independent encoder was written from the definitions — its own GF(9) arithmetic, its own point,
line and plane enumeration and its own clause assembly, with the cardinality gates re-implemented —
and its 29 CNFs have the same constraint content but a different auxiliary structure (652 289
variables, 3 253 786 clauses). All 29 are unsatisfiable (26 036 s in total, median 877 s); a second
version of the same constraints with sequential counters instead of totalizers is unsatisfiable on
the two cubes it was run on. Its cardinality gates were tested exhaustively on every input
assignment for the three sizes used, and its acceptance of a genuine configuration was checked on
the planar (3,6)-set of AG(2,9): the CNF is satisfiable for that set and unsatisfiable for a random
36-set, so the encoding is not vacuous.

### 4.3 The normal form

The 11 340 compatible sets were recomputed twice: as images of the three (2,5)-representatives
under PΓL(3,9) restricted by the pattern, and by brute force over the 42 456 960 matrices of
PGL(3,9) with and without Frobenius and no pruning. Both give 11 340 sets for each class, and
2 752 704 (2,5)-sets containing d∞, the number 84 913 920(1/80 + 1/26 + 1/16)·26/91 predicted by
orbit–stabiliser. The brute-force program was re-run here and reproduced its line exactly. The orbit numbers 11 and 18 were confirmed by Burnside's lemma with a separate
implementation of the group action. The 29 representative files were regenerated and compared
set by set.

### 4.4 The Lean core

The module `AG39/AffineTypeThreeSix.lean` at commit `ba7f879` (144 lines, 20 theorems and one
definition), its bridge `AG39/Bridge.lean` (3 theorems) and the root module build with Lean 4.25.0
and Mathlib. The gate prints `PASS (24 declarations, standard axioms only)`: each of the 24
required declarations depends only on `propext`, `Classical.choice` and `Quot.sound`, the sweep of
all 85 constants finds no other axiom, and no declaration uses `sorry`. Six planted defects are all
rejected by the tamper suite: a wrong size (351 → 350), a wrong coefficient (3b → 2b in the
projection count), wrong conclusions of the 45-plane and line–plane lemmas, a wrong size in the
six-secant count and a wrong orbit sum.

The full battery (statement mutations, contradiction probe, hypothesis ablation, linter) is
recorded in `verification/LEAN_BATTERY.md`; 136 of 136 statement mutants rejected, no contradictory hypothesis set, 25 hypotheses needed and
1 unused (the definitional `0 < d` of Proposition 6), 14 of 23 statements certified satisfiable
with 9 recorded unresolved, and no linter warning.

### 4.5 What was not re-run

The reduction from a hypothetical K to the 29 configurations (Proposition 4) is a hand argument;
it was checked line by line and its two enumerations were recomputed, but it is not formalised.
The encoding is checked by rebuilding and by an independent re-implementation, not by a proof that
it is equisatisfiable with the definition; the totalizer gates are exhausted, but the clause
families themselves are justified by the hand lemmas of Section 3. The Lean module covers
arithmetic only. The author's hand check of this text is the remaining gate before publication.

## 5. Prior art

Searched on 2026-12-11, before this text was written (the author's draft and its supplement predate the
gate; the gate is on the claim sheet). arXiv API: `all:"type (3,6)"`,
`all:"two-intersection"`, `ti:"Cameron-Liebler line classes in AG"`, `all:"Cameron-Liebler"`
(all years to the search date): 26 hits on the last query, none on affine (3,6)-sets. zbMATH Open
API: `any:"AG(3,9)"` (1 hit, a 1984 paper on affine planes, irrelevant); `any:"set of type (m,n)" &
any:affine` (4 hits, none in three dimensions); `any:"Cameron-Liebler" & py:2024-2026` (9 hits,
none affine). Read in full: Durante [5] §2.2, which states Tallini Scafati's theorem and the
planar examples and does not raise the 3-dimensional question; DMSS20 [4], which defines affine
Cameron–Liebler classes, proves the projective link and the modular condition, classifies q ≤ 4 and
constructs parameter (q²−1)/2 = 40 for q = 9, and says nothing about (3,6)-sets or parameter 36;
Ihringer's survey [7] §5.2, which calls PG(3,9) (2,5) the first open case and does not discuss the
affine 3-space; Marshall's repository [8] README, literature check and proof chain, which treat
PG(3,9) only.

Two near-misses were checked and are not counterexamples. Ihringer [7] §5.1.6 says that for
q ≡ 9 mod 12 the x = (q²−1)/2 family “belongs to an affine two-intersection set with parameters
((3^{2e}−3^e)/2, (3^{2e}+3^e)/2)”; read against its source (De Beule–Demeyer–Metsch–Rodgers, [14, Corollary 6.10]) that set lives in
the affine **plane** AG(2,3^{2e}), and for q = 9 it is the planar (3,6)-set of Penttila–Royle, not a
set in AG(3,9). DMSS20's modular condition [4, Corollary 4.3] does not exclude parameter 36:
630 ≡ 0 mod 10.

Coverage limits: Penttila–Royle [9] and Tallini Scafati [11] could not be read in the original
(paywalled and not openly available); the planar classification is taken from [5, §2.2] and [9]'s
review, and from our own recomputation. zbMATH full text is not searchable; GitHub code search was
not available; Zenodo and GitHub are covered poorly by web search.

As far as we could find, neither the theorem nor any part of it was in the literature or in a
proof assistant before this work; we claim no priority over the mathematics of Tallini Scafati,
Penttila–Royle or Marshall.

## 6. Acknowledgements and use of AI

A large-language-model AI assistant was used to write the Lean proofs and the Python checking
scripts, to run the prior-art searches, the numerical checks and the verification battery, and to
draft this paper. The research idea, the choice of problem and the direction of the work were the
author's, and the assistant worked under the author's direction throughout. The author reviewed the
paper, checked each numbered statement against its informal counterpart by hand, and takes
responsibility for all content. Every formalised statement is checked by the Lean kernel; where a
numbered result has no Lean formalisation, the paper says so in its verification section.

## References

1. J. Bald, *Affine two-intersection sets and Cameron–Liebler line classes in AG(3,q)*, working
   draft, 10 December 2026.
2. J. Bald, *Cameron–Liebler line classes of PG(n,7) and PG(n,8), n ≥ 4: a certified reduction to
   integer programs*, ninth deposit release, 2026.
3. S. Ball, A. Blokhuis, F. Mazzocca, *Maximal arcs in Desarguesian planes of odd order do not
   exist*, Combinatorica 17 (1997) 31–41.
4. J. D'haeseleer, J. Mannaert, L. Storme, A. Švob, *Cameron–Liebler line classes in AG(3,q)*,
   Finite Fields Appl. 67 (2020) 101706.
5. N. Durante, *On sets with few intersection numbers in finite projective and affine spaces*,
   Electron. J. Combin. 21(4) (2014) #P4.13.
6. T. Feng, K. Momihara, Q. Xiang, *Cameron–Liebler line classes with parameter x = (q²−1)/2*,
   J. Combin. Theory Ser. A 133 (2015) 307–338.
7. F. Ihringer, *A survey of Cameron–Liebler sets and low degree Boolean functions in Grassmann
   graphs*, arXiv:2411.16288.
8. L. Marshall, *No set of type (2,5) with respect to lines in PG(3,9)*, computer-assisted proof,
   GitHub repository LeeMarshall1113/pg39-type25 and Zenodo archive, 2026; not peer reviewed.
9. T. Penttila, G. F. Royle, *Sets of type (m,n) in the affine and projective planes of order
   nine*, Des. Codes Cryptogr. 6 (1995) 229–245.
10. T. Penttila, *Cameron–Liebler line classes in PG(3,q)*, Geom. Dedicata 37 (1991) 245–252.
11. M. Tallini Scafati, *I k-insiemi di tipo (m,n) di uno spazio affine A_{r,q}*, Rend. Mat. (7) 1
    (1981) 63–80.
12. A. L. Gavrilyuk, K. Metsch, *A modular equality for Cameron–Liebler line classes*, J. Combin.
    Theory Ser. A 127 (2014) 224–242.
13. O. Bailleux, Y. Boufkhad, *Efficient CNF encoding of Boolean cardinality constraints*, in:
    Principles and Practice of Constraint Programming (CP 2003), LNCS 2833, Springer, 2003, 108–122.
14. J. De Beule, J. Demeyer, K. Metsch, M. Rodgers, *A new family of tight sets in Q⁺(5,q)*,
    Des. Codes Cryptogr. 78 (2016) 655–678.
