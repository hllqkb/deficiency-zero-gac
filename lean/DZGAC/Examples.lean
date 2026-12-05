import DZGAC.Main
import GAC.ComplexBalanced.Sanity
import CRNT.Decision.Rank

/-!
# Example: the cycle `A → B → C → A` with arbitrary positive rates

Written for this project. The network is Shah–Guo's `GAC.Sanity.cycle` (imported, not copied).
Shah–Guo apply their theorem to it with all three rate constants equal to `1`, where `(1, 1, 1)` is
visibly complex balanced. For general rates `κ₁, κ₂, κ₃` the complex-balanced state is
`(1/κ₁, 1/κ₂, 1/κ₃)` up to scaling, and `DZGAC.deficiency_zero_global_stability` covers every
choice of positive rates at once: the cycle is weakly reversible and has deficiency
`n - ℓ - s = 3 - 1 - 2 = 0`.

The rank bound `s ≥ 2` is certified by crnt-lean's `CRNT.Network.deficiencyZero_of_minor` with the
`2 × 2` minor of reactions `A → B`, `B → C` and species `A`, `B`, whose determinant is `1`.
-/

open Filter Topology GAC.Persistence

noncomputable section

namespace DZGAC.Examples

/-- The cycle is weakly reversible: each reaction is closed up by the other two. -/
theorem cycle_weaklyReversible : WeaklyReversible GAC.Sanity.cycle := by
  have hAB : HasReaction GAC.Sanity.cycle GAC.Sanity.cA GAC.Sanity.cB :=
    show (GAC.Sanity.cA, GAC.Sanity.cB) ∈ GAC.Sanity.cycle.reactions by decide
  have hBC : HasReaction GAC.Sanity.cycle GAC.Sanity.cB GAC.Sanity.cC :=
    show (GAC.Sanity.cB, GAC.Sanity.cC) ∈ GAC.Sanity.cycle.reactions by decide
  have hCA : HasReaction GAC.Sanity.cycle GAC.Sanity.cC GAC.Sanity.cA :=
    show (GAC.Sanity.cC, GAC.Sanity.cA) ∈ GAC.Sanity.cycle.reactions by decide
  rintro ⟨e, he⟩
  have he' : e = (GAC.Sanity.cA, GAC.Sanity.cB) ∨ e = (GAC.Sanity.cB, GAC.Sanity.cC) ∨
      e = (GAC.Sanity.cC, GAC.Sanity.cA) := by
    first
      | simpa only [GAC.Sanity.cycle, Finset.mem_insert, Finset.mem_singleton] using he
      | simpa [GAC.Sanity.cycle] using he
  rcases he' with rfl | rfl | rfl
  · exact Relation.TransGen.head hBC (Relation.TransGen.single hCA)
  · exact Relation.TransGen.head hCA (Relation.TransGen.single hAB)
  · exact Relation.TransGen.head hAB (Relation.TransGen.single hBC)

/-- The reactions `A → B` and `B → C`, as reactions of `toCRNT GAC.Sanity.cycle`. -/
def cycleMinorReactions : Fin 2 → (toCRNT GAC.Sanity.cycle).R :=
  ![(⟨(GAC.Sanity.cA, GAC.Sanity.cB), by decide⟩ : Reaction GAC.Sanity.cycle),
    (⟨(GAC.Sanity.cB, GAC.Sanity.cC), by decide⟩ : Reaction GAC.Sanity.cycle)]

/-- The species `A` and `B`. -/
def cycleMinorSpecies : Fin 2 → Fin 3 := ![0, 1]

/-- The cycle has three complexes. -/
theorem cycle_numComplexes : (toCRNT GAC.Sanity.cycle).numComplexes = 3 := by
  first
    | decide
    | decide +kernel
    | rfl

/-- The cycle has deficiency zero (crnt-lean's definition). -/
theorem cycle_deficiencyZero : (toCRNT GAC.Sanity.cycle).DeficiencyZero := by
  refine CRNT.Network.deficiencyZero_of_minor _ cycleMinorReactions cycleMinorSpecies ?_ ?_
  · -- the minor is `[[-1, 0], [1, -1]]`, with determinant `1`; entry `(i, j)` is
    -- `target (σ i) - source (σ i)` of reaction `j`
    have t00 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 0)).target
        (cycleMinorSpecies 0) = 0 := by first | rfl | decide
    have s00 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 0)).source
        (cycleMinorSpecies 0) = 1 := by first | rfl | decide
    have t10 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 0)).target
        (cycleMinorSpecies 1) = 1 := by first | rfl | decide
    have s10 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 0)).source
        (cycleMinorSpecies 1) = 0 := by first | rfl | decide
    have t01 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 1)).target
        (cycleMinorSpecies 0) = 0 := by first | rfl | decide
    have s01 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 1)).source
        (cycleMinorSpecies 0) = 0 := by first | rfl | decide
    have t11 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 1)).target
        (cycleMinorSpecies 1) = 0 := by first | rfl | decide
    have s11 : ((toCRNT GAC.Sanity.cycle).reaction (cycleMinorReactions 1)).source
        (cycleMinorSpecies 1) = 1 := by first | rfl | decide
    rw [Matrix.det_fin_two]
    first
      | (simp only [Matrix.of_apply, t00, s00, t10, s10, t01, s01, t11, s11, Nat.cast_zero,
          Nat.cast_one]; norm_num; done)
      | (norm_num [t00, s00, t10, s10, t01, s01, t11, s11]; done)
      | (simp [cycleMinorReactions, cycleMinorSpecies, toCRNT, GAC.Sanity.cA, GAC.Sanity.cB,
          GAC.Sanity.cC]; done)
  · -- `n = 3 ≤ 2 + ℓ`, since there is at least one linkage class
    have hl : 0 < (toCRNT GAC.Sanity.cycle).numLinkageClasses := by
      unfold CRNT.Network.numLinkageClasses
      haveI : Nonempty (Quotient (toCRNT GAC.Sanity.cycle).linkedSetoid) :=
        ⟨Quotient.mk _
          ⟨_, (toCRNT GAC.Sanity.cycle).source_mem_complexes (cycleMinorReactions 0)⟩⟩
      exact Nat.card_pos
    rw [cycle_numComplexes]
    omega

/-- **The cycle `A → B → C → A`, for every choice of positive rate constants**: each positive
compatibility class contains exactly one positive equilibrium, and every positive trajectory
exists for all time and converges to it. -/
theorem cycle_global_stability (κ : Reaction GAC.Sanity.cycle → ℝ) (hκ : ∀ e, 0 < κ e)
    (x0 : Fin 3 → ℝ) (hx0 : PositiveState x0) :
    ∃ xbar : Fin 3 → ℝ,
      PositiveState xbar ∧ massAction GAC.Sanity.cycle κ xbar = 0 ∧
      xbar - x0 ∈ GAC.stoichSubspace GAC.Sanity.cycle ∧
      (∀ z : Fin 3 → ℝ, PositiveState z → massAction GAC.Sanity.cycle κ z = 0 →
        z - x0 ∈ GAC.stoichSubspace GAC.Sanity.cycle → z = xbar) ∧
      (∃ x : ℝ → (Fin 3 → ℝ), IsGlobalForwardSolution GAC.Sanity.cycle κ x0 x) ∧
      ∀ x : ℝ → (Fin 3 → ℝ), IsGlobalForwardSolution GAC.Sanity.cycle κ x0 x →
        Tendsto x atTop (𝓝 xbar) :=
  deficiency_zero_global_stability GAC.Sanity.cycle κ hκ cycle_weaklyReversible
    cycle_deficiencyZero x0 hx0

end DZGAC.Examples
