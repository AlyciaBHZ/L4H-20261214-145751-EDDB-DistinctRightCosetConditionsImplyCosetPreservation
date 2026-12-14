import Target

open MulOpposite
open scoped Pointwise

theorem wishpool_solution : wishpool_target_prop := by
  intro G _ H θ _ _ _ _ _ h
  have hcore : ∀ x u, θ x u * u⁻¹ ∈ H.normalCore := by
    intro x u
    refine Quotient.inductionOn x ?_
    intro a
    let d := θ (Quotient.mk (QuotientGroup.rightRel H) a) u * u⁻¹
    change ∀ b : G, b * d * b⁻¹ ∈ H
    intro b
    by_cases hb : op b • (H : Set G) = op a • (H : Set G)
    · by_cases hbd : op (b * d) • (H : Set G) = op a • (H : Set G)
      · exact (rightCoset_eq_iff H).mp (hb.trans hbd.symm)
      · have hd : (b * d) * d * (b * d)⁻¹ ∈ H := h a u (b * d) hbd
        rw [mul_inv_rev, ← mul_assoc, mul_inv_cancel_right] at hd
        exact hd
    · exact h a u b hb
  refine ⟨hcore, ?_⟩
  intro u
  apply (mem_rightCoset_iff u).mpr
  exact H.normalCore_le (hcore (Quotient.mk (QuotientGroup.rightRel H) 1) u)
