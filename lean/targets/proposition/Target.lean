import Mathlib

def wishpool_target_prop : Prop :=
  let rising : ℚ → ℕ → ℚ := fun a n =>
    Finset.prod (Finset.range n) (fun k => a + (k : ℚ))
  let hypergeomCoeff : List ℚ → List ℚ → ℕ → ℚ := fun upper lower n =>
    (upper.map (fun a => rising a n)).prod /
      ((Nat.factorial n : ℚ) * (lower.map (fun b => rising b n)).prod)
  let scale : ℚ := 2 ^ 4 * 3 ^ 12
  let A : PowerSeries ℚ := PowerSeries.mk fun n =>
    let m := n / 2
    if n % 2 = 0 then
      hypergeomCoeff [1 / 18, 5 / 18, 7 / 18, 11 / 18, 13 / 18, 17 / 18]
        [1 / 4, 1 / 3, 1 / 2, 2 / 3, 3 / 4] m * scale ^ m
    else
      512 * hypergeomCoeff [5 / 9, 7 / 9, 8 / 9, 10 / 9, 11 / 9, 13 / 9]
        [3 / 4, 5 / 6, 7 / 6, 5 / 4, 3 / 2] m * scale ^ m
  ∃ P : Polynomial (Polynomial ℚ), P ≠ 0 ∧
    Polynomial.eval₂
      (Polynomial.eval₂RingHom (algebraMap ℚ (PowerSeries ℚ))
        (PowerSeries.X : PowerSeries ℚ))
      A P = 0
