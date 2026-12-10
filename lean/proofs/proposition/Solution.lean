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
  have hle := h n G hd
  have hs : (sourceMatrix G .signless).charpoly.roots = graphSpectrum G .signless :=
    (source_matrix_isHermitian G .signless).roots_charpoly_eq_eigenvalues
  have hs' : (G.degMatrix ℝ + G.adjMatrix ℝ).charpoly.roots = graphSpectrum G .signless := by
    simpa only [sourceMatrix] using hs
  simpa only [liGuoSignlessTail, hs', D5.S3.Combinatorics.Graph.SignlessLaplacian.LiGuoDegreeSequenceRefutation.TQ,
    D5.S3.Combinatorics.Graph.SignlessLaplacian.LiGuoDegreeSequenceRefutation.R] using hle
