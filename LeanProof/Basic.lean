import Mathlib

/-!
# Pythagorean theorem in the Euclidean plane

For a triangle with a right angle at `B`, the square of the hypotenuse equals
the sum of the squares of the legs.
-/

/-- In the Euclidean plane, if the angle at `B` is right, then the square of the
length of the hypotenuse `AC` equals the sum of the squares of the legs `AB` and `BC`. -/
theorem pythagorean_triangle (A B C : EuclideanSpace ℝ (Fin 2))
    (h : inner ℝ (A - B) (C - B) = 0) :
    dist A C ^ 2 = dist A B ^ 2 + dist B C ^ 2 := by
  rw [dist_eq_norm, dist_eq_norm, dist_eq_norm]
  have hsum : A - C = (A - B) + (B - C) := by abel
  rw [hsum]
  have hinner : inner ℝ (A - B) (B - C) = 0 := by
    have hBC : B - C = -(C - B) := by abel
    rw [hBC, inner_neg_right, h, neg_zero]
  rw [norm_add_sq_real, hinner]
  ring
