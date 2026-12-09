-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.Quantum.Entanglement.TriangleSymmetricLocalRefutation

theorem wishpool_solution : wishpool_target_prop := by
  classical
  by_contra hNoWitness
  apply D5.S3.Quantum.Entanglement.TriangleSymmetricLocalRefutation.result
  intro p hLocal hSymmetric
  exact le_of_not_gt (fun hAbove => hNoWitness ⟨p, hLocal, hSymmetric, hAbove⟩)
