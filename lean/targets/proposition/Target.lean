import Mathlib

open MulOpposite
open scoped Pointwise

def wishpool_target_prop : Prop :=
  ∀ (G : Type*) [Group G] (H : Subgroup G)
    (θ : Quotient (QuotientGroup.rightRel H) → G → G),
    Finite (Quotient (QuotientGroup.rightRel H)) →
    2 ≤ Nat.card (Quotient (QuotientGroup.rightRel H)) →
    (∀ x, Function.Bijective (θ x)) →
    (∀ a u v : G,
      θ (Quotient.mk (QuotientGroup.rightRel H) a) (u * v) =
        θ (Quotient.mk (QuotientGroup.rightRel H) a) u *
          θ (Quotient.mk (QuotientGroup.rightRel H) (a * u)) v) →
    (∀ x y, x ≠ y → ∀ u : G, θ x (θ y u) = θ y (θ x u)) →
    (∀ a u b : G, op b • (H : Set G) ≠ op a • (H : Set G) →
      b * (θ (Quotient.mk (QuotientGroup.rightRel H) a) u * u⁻¹) * b⁻¹ ∈ H) →
    (∀ x u, θ x u * u⁻¹ ∈ H.normalCore) ∧
      (∀ u : G, θ (Quotient.mk (QuotientGroup.rightRel H) 1) u ∈ op u • (H : Set G))
