# Pythagorean theorem in Lean 4

A machine-checked proof of the Pythagorean theorem for a right triangle in the
Euclidean plane, written in Lean 4 with Mathlib.

## Files

- `LeanProof/Basic.lean`: the theorem `pythagorean_triangle`.
- `lakefile.toml`, `lean-toolchain`: project configuration.

## Versions and check command

- Lean: `leanprover/lean4:v4.36.0` (see `lean-toolchain`).
- Mathlib: `v4.36.0` (see `lakefile.toml`).
- Exact check command: `lake build`.

## The statement

For points `A`, `B`, `C` in the Euclidean plane, if the angle at `B` is right,
then the square of the hypotenuse `AC` equals the sum of the squares of the legs
`AB` and `BC`:

```lean
theorem pythagorean_triangle (A B C : EuclideanSpace ℝ (Fin 2))
    (h : inner ℝ (A - B) (C - B) = 0) :
    dist A C ^ 2 = dist A B ^ 2 + dist B C ^ 2
```

## Step by step walkthrough

The proof is in `LeanProof/Basic.lean`. Read it with this map:

1. `rw [dist_eq_norm, dist_eq_norm, dist_eq_norm]` turns every distance into the
   norm of a difference: `dist x y` becomes `‖x - y‖`. The goal is now
   `‖A - C‖ ^ 2 = ‖A - B‖ ^ 2 + ‖B - C‖ ^ 2`.
2. `have hsum : A - C = (A - B) + (B - C) := by abel` is vector bookkeeping:
   subtracting and re-adding `B` does not change anything. `abel` proves it for
   additive groups. Rewriting with `hsum` splits the hypotenuse vector into the
   sum of the two leg vectors.
3. `have hinner : inner ℝ (A - B) (B - C) = 0` shows the two leg vectors are
   orthogonal. Since `B - C = -(C - B)` (`abel`), and `inner_neg_right` pulls the
   minus sign out, the hypothesis `h` makes the inner product zero.
4. `rw [norm_add_sq_real, hinner]` expands `‖x + y‖ ^ 2` as
   `‖x‖ ^ 2 + 2 * inner ℝ x y + ‖y‖ ^ 2` and then removes the middle term
   because the inner product is zero.
5. `ring` closes the remaining arithmetic.

## Beginner explanation of Lean

Lean is a proof assistant: a programming language with a small kernel that
checks every proof step. The key idea is proofs as programs. A proposition is a
type, and a proof of it is a term of that type. For example, `0 = 0` is a type,
and `rfl` is its proof. Tactics such as `rw`, `have` and `ring` are commands that
build the proof term for you, and the kernel checks the result. Mathlib is the
large community library of definitions and theorems (groups, topology, analysis,
geometry) that this proof imports.

## Where Lean is used beyond this example

- Formalizing research mathematics.
- Verifying software and hardware.
- Checking cryptographic proofs.
- AI theorem proving and benchmark research.
- Teaching logic and proofs.
