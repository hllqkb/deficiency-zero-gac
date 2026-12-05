import GAC.ComplexBalanced.Statement

/-!
# Stability of complex-balanced equilibria

Written for this project. It builds on Shah–Guo's complex-balanced development
(`GAC/ComplexBalanced/`, Apache-2.0), on the Horn–Jackson function `GAC.lyap` and its
derivative `GAC.dissip` from BitMiracle AI Lab's `GAC/DetailedBalance.lean` (Apache-2.0), and on
OpenAI's boundedness and persistence theorem
`GAC.Persistence.bounded_persistent_of_weaklyReversible` (Apache-2.0). Three short proofs follow
upstream proofs closely; each says which one in its docstring.

Throughout, the system has positive rates and is complex balanced at some positive state `xs`.

* `GAC.IsComplexBalanced.of_equilibrium`: the system is then complex balanced at every positive
  equilibrium `xbar` (Horn 1972).
* `GAC.IsComplexBalanced.lyapunov_stable`: every positive equilibrium `xbar` is Lyapunov stable
  with respect to all positive initial states (no restriction to a compatibility class).
* `GAC.IsComplexBalanced.lyapunov_stable_in_class`: the same, stated for initial states in the
  compatibility class of `xbar`.
* `GAC.IsComplexBalanced.asymptotically_stable_in_class`: Lyapunov stability together with
  convergence of every trajectory in the class, i.e. asymptotic stability relative to the class.

Proof of stability. By `of_equilibrium`, Lemma C of Shah–Guo (`IsComplexBalanced.dissip_nonpos`)
applies at `xbar`, so the Horn–Jackson function centred at `xbar`, `V = lyap xbar`, does not
increase along positive trajectories; persistence keeps every trajectory positive. On the positive
orthant `V ≥ 0` with equality only at `xbar`, so `V` has a positive minimum `m` on a small sphere
around `xbar`. A trajectory that starts so close to `xbar` that `V < m` can never reach the sphere
(intermediate value theorem), so it stays inside the ball.
-/

open Filter Topology GAC.Persistence

noncomputable section

namespace GAC

variable {d : ℕ} {N : ReactionNetwork d} {κ : Reaction N → ℝ} {xs : Fin d → ℝ}

/-! ### The Horn–Jackson function has a strict minimum at its centre -/

/-- Strict version of `GAC.lyap_term_nonneg` (same proof, with the strict inequality
`log t < t - 1` for `t ≠ 1`). -/
lemma lyap_term_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) :
    0 < a * (Real.log a - Real.log b) - a + b := by
  have h1 : Real.log b - Real.log a < b / a - 1 := by
    rw [← Real.log_div hb.ne' ha.ne']
    refine Real.log_lt_sub_one_of_pos (div_pos hb ha) fun h => hab ?_
    exact ((div_eq_one_iff_eq ha.ne').mp h).symm
  have h2 : a * (b / a - 1) = b - a := by field_simp
  nlinarith [mul_lt_mul_of_pos_left h1 ha]

lemma lyap_self (xs : Fin d → ℝ) : lyap xs xs = 0 := by
  simp [lyap]

/-- On the positive orthant, `lyap xs` vanishes only at `xs`. -/
lemma lyap_pos {xs x : Fin d → ℝ} (hxs : PositiveState xs) (hx : PositiveState x)
    (hne : x ≠ xs) : 0 < lyap xs x := by
  obtain ⟨i, hi⟩ : ∃ i, x i ≠ xs i := by
    by_contra h
    push_neg at h
    exact hne (funext h)
  unfold lyap
  exact Finset.sum_pos' (fun j _ => lyap_term_nonneg (hx j) (hxs j))
    ⟨i, Finset.mem_univ i, lyap_term_pos (hx i) (hxs i) hi⟩

/-- `lyap xs` is continuous at every positive state. (Same proof as `GAC.continuousAt_dissip`.) -/
lemma continuousAt_lyap (xs : Fin d → ℝ) {z : Fin d → ℝ} (hz : PositiveState z) :
    ContinuousAt (lyap xs) z := by
  unfold lyap
  have hcomp : ∀ i, ContinuousAt
      (fun x : Fin d → ℝ => x i * (Real.log (x i) - Real.log (xs i)) - x i + xs i) z := by
    intro i
    have h0 : ContinuousAt (fun x : Fin d → ℝ => x i) z := (continuous_apply i).continuousAt
    have h1 : ContinuousAt (fun x : Fin d → ℝ => Real.log (x i)) z := h0.log (hz i).ne'
    exact ((h0.mul (h1.sub continuousAt_const)).sub h0).add continuousAt_const
  exact tendsto_finsetSum _ fun i _ => hcomp i

/-! ### Complex balance at every positive equilibrium -/

/-- **Horn's lemma.** If a mass-action system with positive rates is complex balanced at some
positive state `xs`, then it is complex balanced at every positive equilibrium `xbar`.

At `xbar` all log-gaps vanish (Lemmas C and D of Shah–Guo), so the flux of each reaction at `xbar`
is its flux at `xs` times `exp (logRatio xs xbar η)`, where `η` is either end of the reaction.
Hence both sides of the balance equation at a complex `η` are the corresponding sides at `xs`
multiplied by the same factor. -/
theorem IsComplexBalanced.of_equilibrium (hκ : ∀ e, 0 < κ e) (hcb : IsComplexBalanced N κ xs)
    {xbar : Fin d → ℝ} (hxbar : PositiveState xbar) (hf : massAction N κ xbar = 0) :
    IsComplexBalanced N κ xbar := by
  have hg := hcb.gap_zero_of_dissip_eq_zero hκ hxbar (dissip_eq_zero_of_massAction_eq_zero hf)
  refine ⟨hxbar, fun η => ?_⟩
  have hsrc : ∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.1 = η),
        κ e * monomial xbar e.val.1 =
      (∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.1 = η),
        κ e * monomial xs e.val.1) * Real.exp (logRatio xs xbar η) := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun e he => ?_
    have h1 : e.val.1 = η := (Finset.mem_filter.mp he).2
    rw [monomial_ratio hcb.pos hxbar, h1]
    ring
  have htgt : ∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.2 = η),
        κ e * monomial xbar e.val.1 =
      (∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.2 = η),
        κ e * monomial xs e.val.1) * Real.exp (logRatio xs xbar η) := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun e he => ?_
    have h2 : e.val.2 = η := (Finset.mem_filter.mp he).2
    rw [monomial_ratio hcb.pos hxbar, hg e, h2]
    ring
  rw [hsrc, htgt, hcb.balance η]

/-! ### The Horn–Jackson function along trajectories -/

/-- Under complex balance at `xs`, `lyap xs` does not increase along a global forward solution
that stays positive. (The mean value argument of the step `hanti` in
`GAC.dissip_eq_zero_of_mapClusterPt`.) -/
lemma IsComplexBalanced.lyap_le_of_solution (hκ : ∀ e, 0 < κ e)
    (hcb : IsComplexBalanced N κ xs) {x0 : Fin d → ℝ} {x : ℝ → Fin d → ℝ}
    (hx : IsGlobalForwardSolution N κ x0 x) (hpos : ∀ t : ℝ, 0 ≤ t → PositiveState (x t))
    {t : ℝ} (ht : 0 ≤ t) : lyap xs (x t) ≤ lyap xs x0 := by
  rcases ht.eq_or_lt with h | hlt
  · rw [← h, hx.1]
  · have hdrop := sub_le_of_hasDerivAt_le (g := fun s => lyap xs (x s))
      (g' := fun s => dissip N κ xs (x s)) (C := 0) hlt
      (fun s hs => hasDerivAt_lyap (hx.2 s hs.1) (hpos s hs.1))
      (fun s hs => hcb.dissip_nonpos hκ (hpos s hs.1.le))
    simp only [hx.1, zero_mul] at hdrop
    linarith

/-! ### Lyapunov stability -/

/-- **Lyapunov stability of complex-balanced equilibria.** Let a mass-action system with positive
rates be complex balanced at some positive state `xs`, and let `xbar` be a positive equilibrium.
For every `ε > 0` there is `δ > 0` such that every global forward solution from a positive initial
state within `δ` of `xbar` stays within `ε` of `xbar` for all `t ≥ 0`. -/
theorem IsComplexBalanced.lyapunov_stable (hκ : ∀ e, 0 < κ e) (hcb : IsComplexBalanced N κ xs)
    {xbar : Fin d → ℝ} (hxbar : PositiveState xbar) (hfbar : massAction N κ xbar = 0)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x0 : Fin d → ℝ, PositiveState x0 → ‖x0 - xbar‖ < δ →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        ∀ t : ℝ, 0 ≤ t → ‖x t - xbar‖ < ε := by
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · -- With no species the state space is a single point.
    refine ⟨1, one_pos, fun x0 _ _ x _ t _ => ?_⟩
    rw [Subsingleton.elim (x t) xbar, sub_self, norm_zero]
    exact hε
  have hbar : IsComplexBalanced N κ xbar := hcb.of_equilibrium hκ hxbar hfbar
  -- A radius `r ≤ ε` whose closed ball around `xbar` lies in the positive orthant.
  have hopen : IsOpen {z : Fin d → ℝ | PositiveState z} := by
    have hset : {z : Fin d → ℝ | PositiveState z} = ⋂ i, {z : Fin d → ℝ | 0 < z i} := by
      ext z
      simp [PositiveState]
    rw [hset]
    exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (continuous_apply i)
  obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.mp hopen xbar hxbar
  obtain ⟨r, hr, hrε, hrρ⟩ : ∃ r : ℝ, 0 < r ∧ r ≤ ε ∧ r < ρ :=
    ⟨min ε (ρ / 2), lt_min hε (half_pos hρ), min_le_left _ _,
      (min_le_right _ _).trans_lt (half_lt_self hρ)⟩
  have hposr : ∀ z : Fin d → ℝ, dist z xbar ≤ r → PositiveState z := fun z hz =>
    hball (Metric.mem_ball.mpr (hz.trans_lt hrρ))
  -- `V = lyap xbar` has a positive lower bound `m` on the sphere of radius `r`.
  obtain ⟨m, hm, hmV⟩ : ∃ m : ℝ, 0 < m ∧ ∀ z ∈ Metric.sphere xbar r, m ≤ lyap xbar z := by
    rcases (Metric.sphere xbar r).eq_empty_or_nonempty with hemp | hne
    · exact ⟨1, one_pos, fun z hz => by simp [hemp] at hz⟩
    have hcont : ContinuousOn (lyap xbar) (Metric.sphere xbar r) := fun z hz =>
      (continuousAt_lyap xbar (hposr z (Metric.mem_sphere.mp hz).le)).continuousWithinAt
    obtain ⟨z0, hz0, hmin⟩ := (isCompact_sphere xbar r).exists_isMinOn hne hcont
    have hz0r : dist z0 xbar = r := Metric.mem_sphere.mp hz0
    have hz0ne : z0 ≠ xbar := by
      intro h
      rw [h, dist_self] at hz0r
      exact hr.ne hz0r
    exact ⟨lyap xbar z0, lyap_pos hxbar (hposr z0 hz0r.le) hz0ne,
      fun z hz => isMinOn_iff.mp hmin z hz⟩
  -- Close to `xbar`, `V < m`.
  have hV0 : lyap xbar xbar < m := by rw [lyap_self]; exact hm
  obtain ⟨δ', hδ', hδ'V⟩ := Metric.eventually_nhds_iff.mp
    ((continuousAt_lyap xbar hxbar).eventually (Iio_mem_nhds hV0))
  refine ⟨min δ' r, lt_min hδ' hr, fun x0 hx0 hx0δ x hx t ht => ?_⟩
  -- Persistence: the trajectory stays in the positive orthant.
  obtain ⟨ε', hε', -, -, hbd⟩ :=
    bounded_persistent_of_weaklyReversible d N κ hd (hcb.weaklyReversible hκ) hκ x0 hx0
  have hpos : ∀ s : ℝ, 0 ≤ s → PositiveState (x s) := fun s hs i =>
    hε'.trans_le (hbd x hx s hs i).1
  -- `V < m` along the whole trajectory.
  have hVx0 : lyap xbar x0 < m := by
    have h := hδ'V (show dist x0 xbar < δ' by
      rw [dist_eq_norm]; exact hx0δ.trans_le (min_le_left _ _))
    exact h
  have hVx : ∀ s : ℝ, 0 ≤ s → lyap xbar (x s) < m := fun s hs =>
    (hbar.lyap_le_of_solution hκ hx hpos hs).trans_lt hVx0
  -- If the trajectory got `ε` away from `xbar`, it would have crossed the sphere of radius `r`.
  by_contra hfar
  push_neg at hfar
  have hxc : ContinuousOn x (Set.Icc 0 t) := fun s hs =>
    (hx.2 s hs.1).continuousAt.continuousWithinAt
  have hcont : ContinuousOn (fun s => ‖x s - xbar‖) (Set.Icc 0 t) :=
    (hxc.sub continuousOn_const).norm
  have h0r : ‖x 0 - xbar‖ ≤ r := by
    rw [hx.1]
    exact (hx0δ.trans_le (min_le_right _ _)).le
  have hrmem : r ∈ Set.Icc ‖x 0 - xbar‖ ‖x t - xbar‖ := ⟨h0r, hrε.trans hfar⟩
  obtain ⟨s, hs, hsr⟩ := intermediate_value_Icc ht hcont hrmem
  have hsphere : x s ∈ Metric.sphere xbar r := by
    rw [Metric.mem_sphere, dist_eq_norm]
    exact hsr
  have h1 := hmV _ hsphere
  have h2 := hVx s hs.1
  linarith

/-- **Lyapunov stability within the compatibility class.** The statement of
`IsComplexBalanced.lyapunov_stable` for initial states in the compatibility class of `xbar`. -/
theorem IsComplexBalanced.lyapunov_stable_in_class (hκ : ∀ e, 0 < κ e)
    (hcb : IsComplexBalanced N κ xs) {xbar : Fin d → ℝ} (hxbar : PositiveState xbar)
    (hfbar : massAction N κ xbar = 0) :
    ∀ ε > 0, ∃ δ > 0, ∀ x0 : Fin d → ℝ, PositiveState x0 →
      x0 - xbar ∈ stoichSubspace N → ‖x0 - xbar‖ < δ →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        ∀ t : ℝ, 0 ≤ t → ‖x t - xbar‖ < ε := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := hcb.lyapunov_stable hκ hxbar hfbar hε
  exact ⟨δ, hδ, fun x0 hx0 _ hx0δ x hx t ht => h x0 hx0 hx0δ x hx t ht⟩

/-- **Asymptotic stability relative to the compatibility class.** Let a mass-action system with
positive rates be complex balanced at some positive state, and let `xbar` be a positive
equilibrium. Then `xbar` is Lyapunov stable within its compatibility class, and every global
forward solution from a positive initial state in that class converges to `xbar`. -/
theorem IsComplexBalanced.asymptotically_stable_in_class (hκ : ∀ e, 0 < κ e)
    (hcb : IsComplexBalanced N κ xs) {xbar : Fin d → ℝ} (hxbar : PositiveState xbar)
    (hfbar : massAction N κ xbar = 0) :
    (∀ ε > 0, ∃ δ > 0, ∀ x0 : Fin d → ℝ, PositiveState x0 →
      x0 - xbar ∈ stoichSubspace N → ‖x0 - xbar‖ < δ →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        ∀ t : ℝ, 0 ≤ t → ‖x t - xbar‖ < ε) ∧
    (∀ x0 : Fin d → ℝ, PositiveState x0 → x0 - xbar ∈ stoichSubspace N →
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        Tendsto x atTop (𝓝 xbar)) := by
  refine ⟨hcb.lyapunov_stable_in_class hκ hxbar hfbar, fun x0 hx0 hS x hx => ?_⟩
  obtain ⟨xb, -, -, -, huniq, -, hconv⟩ :=
    IsComplexBalanced.global_convergence N κ hκ hcb x0 hx0
  have hS' : xbar - x0 ∈ stoichSubspace N := by
    rw [← neg_sub]
    exact neg_mem hS
  rw [huniq xbar hxbar hfbar hS']
  exact hconv x hx

end GAC
