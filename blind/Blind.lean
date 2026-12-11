import Mathlib

-- Written by a blind writer from BLIND_TEXT.md only (no Lean source of the paper seen).
-- Statements are `sorry`-bodied; the comparison is in lean/scratch/BlindCompare.lean.

-- Item 1: a point set in the affine plane of order 9 meeting every line in 3 or 6 points has size 36 or 45.
-- DOMAIN: k : ℕ is the cardinality of a point set of the plane (0 ≤ k ≤ 81).
theorem blind_1 (k : ℕ) (h : (k : ℤ)^2 - 81 * (k : ℤ) + 1620 = 0) : k = 36 ∨ k = 45 := by sorry

-- Item 2: a point set in AG(3, 9) meeting every line in 3 or 6 points has size 351 or 378.
-- DOMAIN: k : ℕ is the cardinality of a point set of AG(3, 9) (0 ≤ k ≤ 729).
theorem blind_2 (k : ℕ) (h : (k : ℤ)^2 - 729 * (k : ℤ) + 132678 = 0) : k = 351 ∨ k = 378 := by sorry

-- Item 3: AG(3, 9) has 729 points, and the complement arithmetic 729 − 351 = 378, 9 − 3 = 6, 9 − 6 = 3.
-- DOMAIN: natural-number subtraction, all operands in range.
theorem blind_3 : (729 - 351 : ℕ) = 378 ∧ (9 - 3 : ℕ) = 6 ∧ (9 - 6 : ℕ) = 3 := by sorry

-- Item 4: a plane with a fixed direction has 9 lines of that direction; a section of 36 or 45 forces b = 3 or 6 six-secants.
-- DOMAIN: b : ℕ is the number of the 9 parallel lines meeting the set in 6 points.
theorem blind_4 (b : ℕ) (hb : b ≤ 9) (h : 27 + 3 * b = 36 ∨ 27 + 3 * b = 45) : b = 3 ∨ b = 6 := by sorry

-- Item 5: a parallel class of nine planes, each section 36 or 45 with z of them 45, gives 36(9 − z) + 45z = 351, hence z = 3.
-- DOMAIN: z : ℕ is the number of planes meeting the set in 45 points, 0 ≤ z ≤ 9.
theorem blind_5 (z : ℕ) (hz : z ≤ 9) (h : 36 * (9 - z) + 45 * z = 351) : z = 3 := by sorry

-- Item 6: the ten planes through a line give Σ sections = 351 + 9t; with z planes of section 45, 360 + 9z = 351 + 9t, so z = t − 1.
-- DOMAIN: z,t : ℕ with z ≤ 10 and t the number of set points on the line; result stated in ℤ.
theorem blind_6 (z t : ℕ) (hz : z ≤ 10) (h : (360 : ℤ) + 9 * (z : ℤ) = 351 + 9 * (t : ℤ)) : (z : ℤ) = (t : ℤ) - 1 := by sorry

-- Item 7: the 81 lines of one direction partition the space; 6b + 3(81 − b) = 351 forces b = 36 six-secants.
-- DOMAIN: b : ℕ is the number of the 81 parallel lines meeting the set in 6 points.
theorem blind_7 (b : ℕ) (hb : b ≤ 81) (h : 6 * b + 3 * (81 - b) = 351) : b = 36 := by sorry

-- Item 8: at a point of a 351-point set, with a 3-secants and b 6-secants on 91 lines, a + b = 91 and 2a + 5b = 350, so a = 35, b = 56.
-- DOMAIN: a,b : ℕ are line counts through a point, a + b = 91.
theorem blind_8 (a b : ℕ) (h1 : a + b = 91) (h2 : 2 * a + 5 * b = 350) : a = 35 ∧ b = 56 := by sorry

-- Item 9: at a point outside a 351-point set, with a 3-secants and b 6-secants on 91 lines, a + b = 91 and 3a + 6b = 351, so a = 65, b = 26.
-- DOMAIN: a,b : ℕ are line counts through an external point, a + b = 91.
theorem blind_9 (a b : ℕ) (h1 : a + b = 91) (h2 : 3 * a + 6 * b = 351) : a = 65 ∧ b = 26 := by sorry

-- Item 10: the 10 lines through p₀ of a 36-point planar set meet it in 3 or 6 with total 45; if c are 6-secants then 3(10 − c) + 6c = 45, so c = 5.
-- DOMAIN: c : ℕ is the number of 6-secant lines among the 10, 0 ≤ c ≤ 10.
theorem blind_10 (c : ℕ) (hc : c ≤ 10) (h : 3 * (10 - c) + 6 * c = 45) : c = 5 := by sorry

-- Item 11: with d > 0, a + d ≤ 91, a and a + d ≡ 6 (mod 10), and t₀,t₁ ≤ 9 satisfying 9a + t₀d = 324, 9a + t₁d = 414,
-- exactly one of (36,10,0,9), (36,30,0,3), (26,30,3,6), (16,30,6,9) occurs.
-- DOMAIN: a,d,t₀,t₁ : ℕ with d > 0, a + d ≤ 91, t₀ ≤ 9, t₁ ≤ 9.
theorem blind_11 (a d t₀ t₁ : ℕ) (hd : 0 < d) (hle : a + d ≤ 91)
    (ha : a % 10 = 6) (had : (a + d) % 10 = 6) (ht₀ : t₀ ≤ 9) (ht₁ : t₁ ≤ 9)
    (h1 : 9 * a + t₀ * d = 324) (h2 : 9 * a + t₁ * d = 414) :
    (a, d, t₀, t₁) = (36, 10, 0, 9) ∨ (a, d, t₀, t₁) = (36, 30, 0, 3) ∨
    (a, d, t₀, t₁) = (26, 30, 3, 6) ∨ (a, d, t₀, t₁) = (16, 30, 6, 9) := by sorry

-- Item 12: orbit bookkeeping: 9·9·8 = 648, 324 + 3·648 + 7·1296 = 11340, 324 + 17·648 = 11340, 11 + 18 = 29.
-- DOMAIN: natural-number arithmetic.
theorem blind_12 :
    (9 * 9 * 8 : ℕ) = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧
    324 + 17 * 648 = 11340 ∧ 11 + 18 = 29 := by sorry
