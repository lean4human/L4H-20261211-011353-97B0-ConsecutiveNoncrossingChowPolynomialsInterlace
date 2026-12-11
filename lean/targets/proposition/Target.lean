import Mathlib

def wishpool_target_prop : Prop :=
  let chow : ℕ → Polynomial ℝ := fun k =>
    let smirnovWords : Finset (Fin (k + 1) → Fin (k + 2)) :=
      Finset.univ.filter (fun w =>
        (Finset.univ.filter (fun i : Fin k => w i.castSucc = w i.succ)).card = 0)
    Polynomial.C (((k + 2 : ℕ) : ℝ)⁻¹) *
      smirnovWords.sum (fun w =>
        Polynomial.X ^ (Finset.univ.filter (fun i : Fin k => w i.succ < w i.castSucc)).card)
  ∀ k : ℕ, ∃ alpha : Fin k → ℝ, ∃ beta : Fin (k + 1) → ℝ,
    chow k = Finset.univ.prod (fun i : Fin k => Polynomial.X - Polynomial.C (alpha i)) ∧
    chow (k + 1) =
      Finset.univ.prod (fun i : Fin (k + 1) => Polynomial.X - Polynomial.C (beta i)) ∧
    ∀ i : Fin k, beta i.succ ≤ alpha i ∧ alpha i ≤ beta i.castSucc
