import AG39.AffineTypeThreeSix
import Mathlib.Tactic.Ring

/-!
# Bridge: the local definition `quad` and the printed factorisations

`quad r L k` is the paper's local polynomial `k(k−1) + r k − 9 r k + 18 L`, the value of
`Σ_ℓ (t_ℓ − 3)(t_ℓ − 6)` for a set meeting the `L` lines in `t_ℓ` points, with `r` lines
through each point.  The identification of this polynomial with the incidence sum is the
hand count of Lemma 2.1(a); it is not formalised (there is no incidence structure in this
module).  What is formalised here is that at the three parameter sets used in the paper the
polynomial is the printed product, so that `sizes_ag2`, `sizes_ag3`, `sizes_ag4` are
statements about exactly the printed quadratics.
-/

namespace AffineTypeThreeSix

/-- At the AG(2,9) counts (`r = 10`, `L = 90`) the polynomial is `(k − 36)(k − 45)`. -/
theorem quad_ag2_eq (k : ℤ) : quad 10 90 k = (k - 36) * (k - 45) := by
  unfold quad; ring

/-- At the AG(3,9) counts (`r = 91`, `L = 7371`) the polynomial is `(k − 351)(k − 378)`. -/
theorem quad_ag3_eq (k : ℤ) : quad 91 7371 k = (k - 351) * (k - 378) := by
  unfold quad; ring

/-- At the AG(4,9) counts (`r = 820`, `L = 597780`) the polynomial is `(k − 3240)(k − 3321)`. -/
theorem quad_ag4_eq (k : ℤ) : quad 820 597780 k = (k - 3240) * (k - 3321) := by
  unfold quad; ring

end AffineTypeThreeSix
