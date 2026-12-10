import Mathlib

open scoped BigOperators

noncomputable def liGuoSignlessTail {n : ℕ} (G : SimpleGraph (Fin n)) : ℝ := by
  classical
  exact (((G.degMatrix ℝ + G.adjMatrix ℝ).charpoly.roots).map
    (fun q => (max (q - 2) 0) ^ 2)).sum

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    0 < G.maxDegree →
      liGuoSignlessTail G ≤ (1 - 1 / (G.maxDegree : ℝ)) *
        ∑ i : Fin n, (G.degree i : ℝ) * ((G.degree i : ℝ) - 1)
