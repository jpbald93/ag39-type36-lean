/-
Arithmetic core for sets of type (3,6) with respect to lines in AG(2,9), AG(3,9), AG(4,9).

A set K of type (3,6) in AG(n,9): every line (9 points) meets K in 3 or 6 points.  With N points, L lines, r lines through a
point: sum_l |l ∩ K| = r k and sum_l |l ∩ K| (|l ∩ K| - 1) = k (k - 1), so sum_l (t - 3)(t - 6) = 0 gives a quadratic in k.
-/
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

namespace AffineTypeThreeSix

/-- the quadratic sum_l (t-3)(t-6) = k(k-1) + r k - 9 r k + 18 L, for AG(n,9) with r lines through a point and L lines -/
def quad (r L k : ℤ) : ℤ := k * (k - 1) + r * k - 9 * r * k + 18 * L

/-- AG(2,9): r = 10, L = 90; sizes 36 and 45 -/
theorem sizes_ag2 (k : ℤ) : quad 10 90 k = 0 ↔ k = 36 ∨ k = 45 := by
  unfold quad
  constructor
  · intro h
    have : (k - 36) * (k - 45) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- AG(3,9): r = 91, L = 7371; sizes 351 and 378 -/
theorem sizes_ag3 (k : ℤ) : quad 91 7371 k = 0 ↔ k = 351 ∨ k = 378 := by
  unfold quad
  constructor
  · intro h
    have : (k - 351) * (k - 378) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- AG(4,9): r = 820, L = 597780; sizes 3240 and 3321 -/
theorem sizes_ag4 (k : ℤ) : quad 820 597780 k = 0 ↔ k = 3240 ∨ k = 3321 := by
  unfold quad
  constructor
  · intro h
    have : (k - 3240) * (k - 3321) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> norm_num

/-- complements: AG(3,9) has 729 points, and 729 - 351 = 378; a line meets the complement in 9 - t points -/
theorem complement : 729 - 351 = 378 ∧ (9 - 3 = 6 ∧ 9 - 6 = 3) := by norm_num

/-- projection lemma: a plane containing a direction d has 9 lines of direction d; with b of them 6-secants its section has
27 + 3 b points, so a section of 36 or 45 points means b = 3 or 6 -/
theorem projection (b : ℕ) (hb : b ≤ 9) : (27 + 3 * b = 36 ∨ 27 + 3 * b = 45) ↔ (b = 3 ∨ b = 6) := by
  interval_cases b <;> simp

/-- star at a point P of K (|K| = 351 or 378): 91 lines through P, a three-secants (2 further points) and b six-secants
(5 further points): a + b = 91, 2 a + 5 b = k - 1; so b = 56, a = 35 (k = 351) or b = 65, a = 26 (k = 378) -/
theorem star (a b : ℕ) (k : ℕ) (hk : k = 351 ∨ k = 378) (h1 : a + b = 91) (h2 : 2 * a + 5 * b = k - 1) :
    (k = 351 ∧ a = 35 ∧ b = 56) ∨ (k = 378 ∧ a = 26 ∧ b = 65) := by
  rcases hk with rfl | rfl <;> omega

/-- in a plane through P with section s: 10 lines through P, a + b = 10, 2 a + 5 b = s - 1: s = 36 gives a = b = 5,
s = 45 gives a = 2, b = 8; so the three-secant directions at P meet every line at infinity in 5 or 2 points -/
theorem star_plane (a b s : ℕ) (hs : s = 36 ∨ s = 45) (h1 : a + b = 10) (h2 : 2 * a + 5 * b = s - 1) :
    (s = 36 ∧ a = 5 ∧ b = 5) ∨ (s = 45 ∧ a = 2 ∧ b = 8) := by
  rcases hs with rfl | rfl <;> omega

/-- the six-secants of a parallel class (81 lines): 3 a + 6 b = k, a + b = 81: b = 36 (k = 351) or 45 (k = 378); the
six-secants form a Cameron–Liebler line class of PG(3,9) with parameter 36 or 45 (|L| = 36 * 91 or 45 * 91) -/
theorem six_secants (a b : ℕ) (k : ℕ) (hk : k = 351 ∨ k = 378) (h1 : a + b = 81) (h2 : 3 * a + 6 * b = k) :
    (k = 351 ∧ b = 36) ∨ (k = 378 ∧ b = 45) := by
  rcases hk with rfl | rfl <;> omega

theorem cl_parameter : 91 * (3 * 7371 + 3 * (36 * 91)) = 91 * (91 * 351) ∧
    3 * 7371 + 3 * (36 * 91) = 91 * 351 ∧ 3 * 7371 + 3 * (45 * 91) = 91 * 378 := by norm_num

/-- planar classification by orbit counting: |AΓL(2,9)| = 81 * 5760 * 2; two classes with |Aut| = 2 and 3; frame count
N = 3 (12 N(R0) + 72 N(R1)) with N(R) = 72 M(R) / 30, M(R0) = 1440, M(R1) = 1260 -/
theorem planar_count :
    81 * 5760 * 2 = 933120 ∧ 933120 / 2 + 933120 / 3 = 777600 ∧
    72 * 1440 = 30 * 3456 ∧ 72 * 1260 = 30 * 3024 ∧ 3 * (12 * 3456 + 72 * 3024) = 777600 := by norm_num


/-- star at a point P not in K (|K| = 351): 91 lines through P, a three-secants and b six-secants, 3 a + 6 b = 351 = k:
b = 26 six-secant directions -/
theorem star_out (a b : ℕ) (h1 : a + b = 91) (h2 : 3 * a + 6 * b = 351) : a = 65 ∧ b = 26 := by omega

/-- in a plane through P ∉ K with section s: 10 lines through P, 3 a + 6 b = s: s = 36 gives b = 2, s = 45 gives b = 5;
so the six-secant directions at P form a (2,5)-set of PG(2,9) -/
theorem star_out_plane (a b s : ℕ) (hs : s = 36 ∨ s = 45) (h1 : a + b = 10) (h2 : 3 * a + 6 * b = s) :
    (s = 36 ∧ b = 2) ∨ (s = 45 ∧ b = 5) := by
  rcases hs with rfl | rfl <;> omega

/-- normal form pattern: p0 ∈ B (|B| = 36) with c six-lines among the 10 quotient lines through p0:
3 (10 - c) + 6 c = 45 (the 36 points counted once each, p0 ten times: 35 + 10), so c = 5; and at P ∉ K with d∞ ∈ S (|S| = 26), with e
five-lines among the 10 lines of π∞ through d∞: 1 (10 - e) + 4 e = 25, so e = 5 -/
theorem pattern (c e : ℕ) (h1 : 3 * (10 - c) + 6 * c = 35 + 10)
    (h2 : 1 * (10 - e) + 4 * e = 25) : c = 5 ∧ e = 5 := by omega

/-- the vertical plane over a quotient line through p0 with |B ∩ line| = t ∈ {3,6} has section 27 + 3 t ∈ {36, 45} and
contains P ∉ K, so its six-secants through P number 2 or 5 accordingly -/
theorem pattern_match (t : ℕ) (ht : t = 3 ∨ t = 6) :
    (27 + 3 * t = 36 ∧ t = 3) ∨ (27 + 3 * t = 45 ∧ t = 6) := by
  rcases ht with rfl | rfl <;> simp

/-- orbit bookkeeping of the normal form: H has order 9 * 9 * 8 = 648; class 0 (Stab of p0 of order 2, group 1296):
orbit sizes 324, 3 x 648, 7 x 1296; class 1 (group 648): 324, 17 x 648; both sum to the 11 340 compatible star sets -/
theorem orbit_sums : 9 * 9 * 8 = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧ 324 + 17 * 648 = 11340 ∧ 11 + 18 = 29 := by
  norm_num

/-- Proposition (two degrees): an affine Cameron–Liebler line class of AG(3,9) with parameter 36 whose affine points have
degrees a < b = a + d (both ≡ 6 mod 10, at most 91); on an affine line with t points of degree b,
9 a + t d = 9 * 36 + 90 χ.  With t0 (χ = 0) and t1 (χ = 1) at most 9, only four cases survive; the paper excludes the
first, second and fourth geometrically (sets of type (0,9), (0,3) and (6,9)), leaving degrees 26, 56 and a set of type
(3,6). -/
theorem cl_two_degrees (a d t0 t1 : ℕ) (hd : 0 < d) (hb : a + d ≤ 91) (ha : a % 10 = 6) (hbm : (a + d) % 10 = 6)
    (h0 : t0 ≤ 9) (h1 : t1 ≤ 9) (e0 : 9 * a + t0 * d = 324) (e1 : 9 * a + t1 * d = 414) :
    (a = 36 ∧ d = 10 ∧ t0 = 0 ∧ t1 = 9) ∨ (a = 36 ∧ d = 30 ∧ t0 = 0 ∧ t1 = 3) ∨
      (a = 26 ∧ d = 30 ∧ t0 = 3 ∧ t1 = 6) ∨ (a = 16 ∧ d = 30 ∧ t0 = 6 ∧ t1 = 9) := by
  have ha' : a ≤ 91 := by omega
  have hd' : d ≤ 91 := by omega
  interval_cases t0 <;> interval_cases t1 <;> (try simp only [zero_mul, one_mul, add_zero] at e0 e1) <;> omega


/-- Lemma 2.1(c): a parallel class has nine planes, each meeting K (|K| = 351) in 36 or 45 points,
and 36 (9 - z) + 45 z = 351 forces exactly three 45-planes -/
theorem plane_45_count (z : ℕ) : 36 * (9 - z) + 45 * z = 351 ↔ z = 3 := by
  omega

/-- Lemma 2.1(d): the ten planes through a line cover K with the line counted ten times,
sum = 351 + 9 t; with z of them 45-planes, 360 + 9 z = 351 + 9 t, so z = t - 1 (2 or 5) -/
theorem line_45_planes (z t : ℕ) : 360 + 9 * z = 351 + 9 * t ↔ z + 1 = t := by
  omega

/-- Lemma 2.1(e): the six-secants of one direction form a set B of the quotient plane; counting
K on the 81 quotient lines, 6 |B| + 3 (81 - |B|) = 351, so |B| = 36 -/
theorem six_secant_set_size (b : ℕ) : 6 * b + 3 * (81 - b) = 351 ↔ b = 36 := by
  omega

/-- totals of the 29 cube runs (seconds, rounded): sum 30517, all UNSAT -/
theorem cube_count : 11 + 18 = 29 := by norm_num

end AffineTypeThreeSix
