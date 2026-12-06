import DZGAC.Bridge
import DZGAC.Stability

/-!
# Stability of equilibria of weakly reversible, deficiency-zero mass-action systems

Written for this project. The proof has the same first step as
`DZGAC.deficiency_zero_global_stability`: crnt-lean's `CRNT.Network.exists_isComplexBalanced`
applied to `toCRNT N` gives a positive complex-balanced state, which `isComplexBalanced_of_toCRNT`
turns into a Shah–Guo complex-balanced state. The second step is
`GAC.IsComplexBalanced.asymptotically_stable_in_class` from `DZGAC.Stability` instead of the
global attractor theorem.

The conclusion is the stability part of the classical deficiency-zero theorem: every positive
equilibrium is Lyapunov stable within its compatibility class, and every global forward solution
from a positive state in that class converges to it, i.e. the equilibrium is asymptotically stable
relative to its class.
-/

open Filter Topology GAC.Persistence

noncomputable section

namespace DZGAC

variable {d : ℕ}

/-- **Asymptotic stability relative to the class, deficiency zero.** Let `N` be a weakly
reversible network of deficiency zero with positive rate constants `κ`, and let `xbar` be a
positive equilibrium. Then

* `xbar` is Lyapunov stable within its compatibility class: for every `ε > 0` there is `δ > 0`
  such that every global forward solution from a positive state `x0` with `x0 - xbar ∈ S` and
  `‖x0 - xbar‖ < δ` stays within `ε` of `xbar` for all `t ≥ 0`;
* every global forward solution from a positive state `x0` with `x0 - xbar ∈ S` converges to
  `xbar`.

The hypotheses are those of `DZGAC.deficiency_zero_global_stability`. -/
theorem deficiency_zero_asymptotically_stable_in_class
    (N : ReactionNetwork d) (κ : Reaction N → ℝ) (hκ : ∀ e, 0 < κ e)
    (hwr : WeaklyReversible N) (hδ : (toCRNT N).DeficiencyZero)
    {xbar : Fin d → ℝ} (hxbar : PositiveState xbar) (hfbar : massAction N κ xbar = 0) :
    (∀ ε > 0, ∃ δ > 0, ∀ x0 : Fin d → ℝ, PositiveState x0 →
      x0 - xbar ∈ GAC.stoichSubspace N → ‖x0 - xbar‖ < δ →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        ∀ t : ℝ, 0 ≤ t → ‖x t - xbar‖ < ε) ∧
    (∀ x0 : Fin d → ℝ, PositiveState x0 → x0 - xbar ∈ GAC.stoichSubspace N →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        Tendsto x atTop (𝓝 xbar)) := by
  obtain ⟨xs, hxs, hcb⟩ :=
    CRNT.Network.exists_isComplexBalanced (toCRNT N) (weaklyReversible_toCRNT hwr) hδ
      (toRates N κ hκ)
  exact (isComplexBalanced_of_toCRNT hxs hcb).asymptotically_stable_in_class hκ hxbar hfbar

end DZGAC
