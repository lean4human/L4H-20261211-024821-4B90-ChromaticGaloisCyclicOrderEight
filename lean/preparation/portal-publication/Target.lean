import Mathlib

def wishpool_target_prop : Prop :=
  ∃ (n : ℕ) (G : SimpleGraph (Fin n)) (p : Polynomial ℤ),
    G.Connected ∧
      (∀ q : ℕ, 0 < q →
        Polynomial.eval (Int.ofNat q) p =
          Int.ofNat (Nat.card {coloring : Fin n → Fin q //
            ∀ u v : Fin n, G.Adj u v → coloring u ≠ coloring v})) ∧
      IsCyclic (Polynomial.Gal (p.map (algebraMap ℤ ℚ))) ∧
      Nat.card (Polynomial.Gal (p.map (algebraMap ℤ ℚ))) = 8
