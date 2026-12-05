import DZGAC.Bridge

/-!
# Global stability of weakly reversible, deficiency-zero mass-action systems

Written for this project. The proof composes two upstream theorems through `DZGAC.Bridge`:

1. crnt-lean's `CRNT.Network.exists_isComplexBalanced` (marpaia/crnt-lean, MIT): a weakly
   reversible network of deficiency zero has, for every choice of positive rate constants, a
   positive complex-balanced state. This is the existence half of the Horn–Jackson–Feinberg
   deficiency-zero theorem.
2. Shah–Guo's `GAC.global_attractor_conjecture_complex_balanced` (sanaykshah/gac-complex-balanced,
   Apache-2.0, built on BitMiracle AI Lab's detailed-balanced formalization and OpenAI's
   boundedness and persistence theorem): a complex-balanced system has exactly one positive
   equilibrium in each positive compatibility class, and every positive trajectory exists for all
   time and converges to it.

The mathematics is classical; what is new here is the end-to-end machine-checked statement. The
conclusion below is copied verbatim from Shah–Guo's theorem; only the hypothesis changes, from
"complex balanced at some positive state" to "weakly reversible and of deficiency zero".
-/

open Filter Topology GAC.Persistence

noncomputable section

namespace DZGAC

variable {d : ℕ}

/-- **Global stability for weakly reversible networks of deficiency zero.**

Let `N` be a mass-action network in OpenAI's model with positive rate constants `κ`. Suppose `N`
is weakly reversible and has deficiency zero. Then for every positive initial state `x0`:
the positive compatibility class `(x0 + S) ∩ ℝ^d_{>0}` contains exactly one equilibrium `xbar`;
a solution from `x0` exists for all `t ≥ 0`; and every such solution converges to `xbar`.

*Deficiency.* The hypothesis `(toCRNT N).DeficiencyZero` is crnt-lean's definition
`n - ℓ - s = 0`, computed in `ℤ`, for the crnt-lean network with the same reactions as `N`. Here
`n` counts only the complexes that occur in some reaction, `ℓ` is the number of linkage classes
(connected components of the undirected reaction graph on those complexes) and `s` is the
dimension of the stoichiometric subspace, which is Shah–Guo's `GAC.stoichSubspace N`
(`DZGAC.stoichSubspace_toCRNT`). Complexes listed in `N.complexes` that occur in no reaction are
ignored; adding them back would add one complex and one linkage class each and leave the deficiency
unchanged.

*Weak reversibility.* `WeaklyReversible N` is OpenAI's definition; it is equivalent to
crnt-lean's (`DZGAC.weaklyReversible_toCRNT_iff`). -/
theorem deficiency_zero_global_stability
    (N : ReactionNetwork d) (κ : Reaction N → ℝ) (hκ : ∀ e, 0 < κ e)
    (hwr : WeaklyReversible N) (hδ : (toCRNT N).DeficiencyZero)
    (x0 : Fin d → ℝ) (hx0 : PositiveState x0) :
    ∃ xbar : Fin d → ℝ,
      PositiveState xbar ∧ massAction N κ xbar = 0 ∧ xbar - x0 ∈ GAC.stoichSubspace N ∧
      (∀ z : Fin d → ℝ, PositiveState z → massAction N κ z = 0 →
        z - x0 ∈ GAC.stoichSubspace N → z = xbar) ∧
      (∃ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x) ∧
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        Tendsto x atTop (𝓝 xbar) := by
  obtain ⟨xs, hxs, hcb⟩ :=
    CRNT.Network.exists_isComplexBalanced (toCRNT N) (weaklyReversible_toCRNT hwr) hδ
      (toRates N κ hκ)
  exact GAC.global_attractor_conjecture_complex_balanced N κ hκ
    (isComplexBalanced_of_toCRNT hxs hcb) x0 hx0

end DZGAC
