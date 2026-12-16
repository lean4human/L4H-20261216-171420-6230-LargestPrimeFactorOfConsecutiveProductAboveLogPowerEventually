import Mathlib

def wishpool_target_prop : Prop :=
  ∀ ε : ℝ, 0 < ε →
    Filter.Eventually (fun n : ℕ =>
      Real.rpow (Real.log (n : ℝ)) (2 - ε) < (Nat.maxPrimeFac (n * (n + 1)) : ℝ))
      Filter.atTop
