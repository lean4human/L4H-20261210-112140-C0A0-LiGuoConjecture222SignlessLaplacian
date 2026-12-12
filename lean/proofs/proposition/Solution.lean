-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.Graph.SignlessLaplacian.LiGuoDegreeSequenceRefutation

open scoped BigOperators
open D5.S3.Combinatorics.Graph.SubgroupGenerating.CyclicExtensionRefutation
open D5.S3.Combinatorics.Graph.SignlessLaplacian.LiGuoDegreeSequenceRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  classical
  intro h
  apply D5.S3.Combinatorics.Graph.SignlessLaplacian.LiGuoDegreeSequenceRefutation.result
  intro n G hd
  have hmatrix : sourceMatrix G .signless = G.degMatrix ℝ + G.adjMatrix ℝ := by
    first
    | simp only [sourceMatrix, SimpleGraph.degMatrix, add_comm] <;> rfl
    | ext i j
      simp [sourceMatrix, SimpleGraph.degMatrix, SimpleGraph.adjMatrix,
        Matrix.add_apply, Matrix.diagonal, add_comm]
  have hroots : (G.degMatrix ℝ + G.adjMatrix ℝ).charpoly.roots =
      graphSpectrum G .signless := by
    rw [← hmatrix]
    exact (source_matrix_isHermitian G .signless).roots_charpoly_eq_eigenvalues
  change TQ G ≤ R G
  rw [TQ, ← hroots]
  exact h n G hd
