import AG39.AffineTypeThreeSix
import AG39.Bridge
import Mathlib

/-! Layer 13 comparison: the blind statements (written from the paper's prose by a writer who saw
only the prose) against the real declarations.  Each pair records which implications are
statement-level repackagings and which fail because the real statement is stronger. -/

namespace BlindCompare
open AffineTypeThreeSix

/-- R→B for pair 1 (sizes_ag2 vs blind_1): the real statement is over ℤ, the blind over ℕ. -/
theorem cmp1_R_to_B (H : ∀ k : ℤ, quad 10 90 k = 0 ↔ k = 36 ∨ k = 45) :
    ∀ k : ℕ, (k : ℤ) ^ 2 - 81 * (k : ℤ) + 1620 = 0 → k = 36 ∨ k = 45 := by
  intro k h
  have hq : quad 10 90 k = 0 := by rw [quad_ag2_eq]; linarith
  have := (H (k : ℤ)).1 hq
  omega

/-- R→B for pair 2 (sizes_ag3 vs blind_2). -/
theorem cmp2_R_to_B (H : ∀ k : ℤ, quad 91 7371 k = 0 ↔ k = 351 ∨ k = 378) :
    ∀ k : ℕ, (k : ℤ) ^ 2 - 729 * (k : ℤ) + 132678 = 0 → k = 351 ∨ k = 378 := by
  intro k h
  have hq : quad 91 7371 k = 0 := by rw [quad_ag3_eq]; linarith
  have := (H (k : ℤ)).1 hq
  omega

/-- Pair 3 (complement vs blind_3): identical, both directions. -/
theorem cmp3_R_to_B (H : (729 - 351 : ℕ) = 378 ∧ (9 - 3 : ℕ) = 6 ∧ (9 - 6 : ℕ) = 3) :
    (729 - 351 : ℕ) = 378 ∧ (9 - 3 : ℕ) = 6 ∧ (9 - 6 : ℕ) = 3 := H
theorem cmp3_B_to_R (B : (729 - 351 : ℕ) = 378 ∧ (9 - 3 : ℕ) = 6 ∧ (9 - 6 : ℕ) = 3) :
    (729 - 351 : ℕ) = 378 ∧ (9 - 3 : ℕ) = 6 ∧ (9 - 6 : ℕ) = 3 := B

/-- R→B for pair 4 (projection vs blind_4): the real statement is an iff with b ≤ 9. -/
theorem cmp4_R_to_B (H : ∀ b : ℕ, b ≤ 9 → ((27 + 3 * b = 36 ∨ 27 + 3 * b = 45) ↔ (b = 3 ∨ b = 6))) :
    ∀ b : ℕ, b ≤ 9 → (27 + 3 * b = 36 ∨ 27 + 3 * b = 45) → b = 3 ∨ b = 6 := by
  intro b hb h; exact (H b hb).1 h

/-- R→B for pair 5 (plane_45_count vs blind_5). -/
theorem cmp5_R_to_B (H : ∀ z : ℕ, 36 * (9 - z) + 45 * z = 351 ↔ z = 3) :
    ∀ z : ℕ, z ≤ 9 → 36 * (9 - z) + 45 * z = 351 → z = 3 := by
  intro z _ h; exact (H z).1 h

/-- Pair 6 (line_45_planes vs blind_6): R→B is repackaging; B→R needs z ≤ 10 dropped. -/
theorem cmp6_R_to_B (H : ∀ z t : ℕ, 360 + 9 * z = 351 + 9 * t ↔ z + 1 = t) :
    ∀ z t : ℕ, z ≤ 10 → (360 : ℤ) + 9 * (z : ℤ) = 351 + 9 * (t : ℤ) → (z : ℤ) = (t : ℤ) - 1 := by
  intro z t _ h
  have hz : (360 + 9 * z : ℕ) = 351 + 9 * t := by exact_mod_cast h
  have h1 : z + 1 = t := (H z t).1 hz
  have h2 : (z : ℤ) + 1 = (t : ℤ) := by exact_mod_cast h1
  omega

/-- R→B for pair 7 (six_secant_set_size vs blind_7). -/
theorem cmp7_R_to_B (H : ∀ b : ℕ, 6 * b + 3 * (81 - b) = 351 ↔ b = 36) :
    ∀ b : ℕ, b ≤ 81 → 6 * b + 3 * (81 - b) = 351 → b = 36 := by
  intro b _ h; exact (H b).1 h

/-- R→B for pair 8 (star vs blind_8, the k = 351 case). -/
theorem cmp8_R_to_B
    (H : ∀ a b k : ℕ, (k = 351 ∨ k = 378) → a + b = 91 → 2 * a + 5 * b = k - 1 →
      (k = 351 ∧ a = 35 ∧ b = 56) ∨ (k = 378 ∧ a = 26 ∧ b = 65)) :
    ∀ a b : ℕ, a + b = 91 → 2 * a + 5 * b = 350 → a = 35 ∧ b = 56 := by
  intro a b h1 h2
  have h := H a b 351 (Or.inl rfl) h1 (by omega)
  rcases h with ⟨_, ha, hb⟩ | ⟨hk, _, _⟩
  · exact ⟨ha, hb⟩
  · omega

/-- Pair 9 (star_out vs blind_9): identical, both directions. -/
theorem cmp9_R_to_B (H : ∀ a b : ℕ, a + b = 91 → 3 * a + 6 * b = 351 → a = 65 ∧ b = 26) :
    ∀ a b : ℕ, a + b = 91 → 3 * a + 6 * b = 351 → a = 65 ∧ b = 26 := H
theorem cmp9_B_to_R (B : ∀ a b : ℕ, a + b = 91 → 3 * a + 6 * b = 351 → a = 65 ∧ b = 26) :
    ∀ a b : ℕ, a + b = 91 → 3 * a + 6 * b = 351 → a = 65 ∧ b = 26 := B

/-- R→B for pair 10 (pattern vs blind_10, the c half). -/
theorem cmp10_R_to_B
    (H : ∀ c e : ℕ, 3 * (10 - c) + 6 * c = 35 + 10 → 1 * (10 - e) + 4 * e = 25 → c = 5 ∧ e = 5) :
    ∀ c : ℕ, c ≤ 10 → 3 * (10 - c) + 6 * c = 45 → c = 5 := by
  intro c _ h
  have h' : 3 * (10 - c) + 6 * c = 35 + 10 := by omega
  exact (H c 5 h' (by norm_num)).1

/-- Pair 11 (cl_two_degrees vs blind_11): the same four cases in tuple notation, both directions. -/
theorem cmp11_R_to_B
    (H : ∀ a d t0 t1 : ℕ, 0 < d → a + d ≤ 91 → a % 10 = 6 → (a + d) % 10 = 6 →
      t0 ≤ 9 → t1 ≤ 9 → 9 * a + t0 * d = 324 → 9 * a + t1 * d = 414 →
      (a = 36 ∧ d = 10 ∧ t0 = 0 ∧ t1 = 9) ∨ (a = 36 ∧ d = 30 ∧ t0 = 0 ∧ t1 = 3) ∨
      (a = 26 ∧ d = 30 ∧ t0 = 3 ∧ t1 = 6) ∨ (a = 16 ∧ d = 30 ∧ t0 = 6 ∧ t1 = 9)) :
    ∀ a d t0 t1 : ℕ, 0 < d → a + d ≤ 91 → a % 10 = 6 → (a + d) % 10 = 6 →
      t0 ≤ 9 → t1 ≤ 9 → 9 * a + t0 * d = 324 → 9 * a + t1 * d = 414 →
      (a, d, t0, t1) = (36, 10, 0, 9) ∨ (a, d, t0, t1) = (36, 30, 0, 3) ∨
      (a, d, t0, t1) = (26, 30, 3, 6) ∨ (a, d, t0, t1) = (16, 30, 6, 9) := by
  intro a d t0 t1 hd hle ha had ht0 ht1 e0 e1
  have h := H a d t0 t1 hd hle ha had ht0 ht1 e0 e1
  rcases h with ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))

/-- Pair 12 (orbit_sums vs blind_12): identical, both directions. -/
theorem cmp12_R_to_B
    (H : 9 * 9 * 8 = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧ 324 + 17 * 648 = 11340 ∧ 11 + 18 = 29) :
    9 * 9 * 8 = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧ 324 + 17 * 648 = 11340 ∧ 11 + 18 = 29 := H
theorem cmp12_B_to_R
    (B : 9 * 9 * 8 = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧ 324 + 17 * 648 = 11340 ∧ 11 + 18 = 29) :
    9 * 9 * 8 = 648 ∧ 324 + 3 * 648 + 7 * 1296 = 11340 ∧ 324 + 17 * 648 = 11340 ∧ 11 + 18 = 29 := B

/-- Pair 11, the other direction: the tuple form implies the conjunction form. -/
theorem cmp11_B_to_R
    (B : ∀ a d t0 t1 : ℕ, 0 < d → a + d ≤ 91 → a % 10 = 6 → (a + d) % 10 = 6 →
      t0 ≤ 9 → t1 ≤ 9 → 9 * a + t0 * d = 324 → 9 * a + t1 * d = 414 →
      (a, d, t0, t1) = (36, 10, 0, 9) ∨ (a, d, t0, t1) = (36, 30, 0, 3) ∨
      (a, d, t0, t1) = (26, 30, 3, 6) ∨ (a, d, t0, t1) = (16, 30, 6, 9)) :
    ∀ a d t0 t1 : ℕ, 0 < d → a + d ≤ 91 → a % 10 = 6 → (a + d) % 10 = 6 →
      t0 ≤ 9 → t1 ≤ 9 → 9 * a + t0 * d = 324 → 9 * a + t1 * d = 414 →
      (a = 36 ∧ d = 10 ∧ t0 = 0 ∧ t1 = 9) ∨ (a = 36 ∧ d = 30 ∧ t0 = 0 ∧ t1 = 3) ∨
      (a = 26 ∧ d = 30 ∧ t0 = 3 ∧ t1 = 6) ∨ (a = 16 ∧ d = 30 ∧ t0 = 6 ∧ t1 = 9) := by
  intro a d t0 t1 hd hle ha had ht0 ht1 e0 e1
  have h := B a d t0 t1 hd hle ha had ht0 ht1 e0 e1
  rcases h with h | h | h | h
  · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl, rfl, rfl⟩ := h; exact Or.inl ⟨rfl, rfl, rfl, rfl⟩
  · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    exact Or.inr (Or.inl ⟨rfl, rfl, rfl, rfl⟩)
  · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    exact Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl, rfl⟩))
  · simp only [Prod.mk.injEq] at h; obtain ⟨rfl, rfl, rfl, rfl⟩ := h
    exact Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl, rfl⟩))

end BlindCompare
