# Paper to Lean mapping

For each numbered result of the paper (`paper/main.tex`), the Lean declarations that state or prove
it, with the file and the line of the `theorem` / `lemma` / `def` keyword (for Corollaries 3.13
and 3.18, which have no declaration of their own, the line or lines inside a proof). Upstream line numbers are
at the commits pinned in `lean/lakefile.lean`:

- crnt-lean `7386777488a41efd92e6abc2bccf889fb611660e` (paths relative to that repository's root);
- gac-complex-balanced `b86bb99f347f8acd51f13a607a3beeee2dc3a667` (paths relative to its `lean/`
  directory; `GAC/ComplexBalanced/` is Shah and Guo's, `GAC/DetailedBalance.lean`,
  `GAC/CompactClass.lean` and `GAC/Persistence/` come from BitMiracle AI Lab's
  detailed-balance-gac, the last adapted from openai/math);
- this repository: files under `lean/`.

The departures between the written proofs and the formal proofs are listed in Section 4.3 of the
paper. Numbering is that of the paper as of 2026-12-06.

## Main results (this repository)

| Paper | Declaration | Location |
|---|---|---|
| Theorems 1.1, 2.5 | `DZGAC.deficiency_zero_global_stability` | `lean/DZGAC/Main.lean:49` |
| Corollary 3.27 | `DZGAC.deficiency_zero_asymptotically_stable_in_class` | `lean/DZGAC/StabilityDZ.lean:39` |
| Example 5.1 | `DZGAC.Examples.cycle_global_stability`, `cycle_weaklyReversible`, `cycle_deficiencyZero` | `lean/DZGAC/Examples.lean:74`, `:26`, `:55` |

## Step 1: deficiency zero gives a complex-balanced state (crnt-lean)

| Paper | Declaration | Location |
|---|---|---|
| Theorem 3.1 | `CRNT.Network.exists_isComplexBalanced` | `CRNT/Theorems/DeficiencyZero/Existence.lean:151` |
| Lemma 3.2 | `CRNT.Network.kineticMap_complexMonomial_apply`, `CRNT.Network.isComplexBalanced_iff_kineticMap` | `CRNT/Dynamics/MassActionAlgebra.lean:166`, `:176` |
| Lemma 3.3 | `CRNT.Network.kineticMap_sum_eq_zero`; `CRNT.PositiveKernel.kmat_colsum`, `kmat_offdiag_nonneg`, `kmat_blockdiag`, `kmat_diag_lb` | `CRNT/Dynamics/MassActionAlgebra.lean:130`; `CRNT/Theorems/DeficiencyZero/PositiveKernel.lean:66`, `:79`, `:87`, `:107` |
| Lemma 3.4 | `CRNT.exists_nonneg_mulVec_fixed_invariant`, `CRNT.pos_of_supportReaches_pos` | `CRNT/LinearAlgebra/PerronFrobenius.lean:109`, `:44` |
| Lemma 3.5 | `CRNT.Network.WeaklyReversible.reaches_of_linked` | `CRNT/Graph/LinkageClass.lean:63` |
| Lemma 3.6 | `CRNT.PositiveKernel.weaklyReversible_exists_positive_kernelVector` | `CRNT/Theorems/DeficiencyZero/PositiveKernel.lean:199` |
| Lemma 3.7 | `CRNT.Network.incidenceTranspose_apply`, `ker_incidenceTranspose`, `incidenceRank_eq` | `CRNT/Deficiency/KernelDimension.lean:192`, `:308`, `:352` |
| Lemma 3.8 | `CRNT.Network.complexTranspose_apply`, `stoichTranspose_apply`, `finrank_range_stoichTranspose`, `finrank_range_incidenceTranspose`, `range_stoichTranspose_le`, `range_stoichTranspose_eq` | `CRNT/Theorems/DeficiencyZero/Existence.lean:58`, `:65`, `:74`, `:86`, `:95`, `:107` |
| Remark 3.9 | `CRNT.Network.incidenceRank_eq_stoichRank_add`, `deficiencyInt_eq_finrank_deficiencySubspace`, `deficiencyZero_iff_deficiencySubspace_eq_bot` | `CRNT/Deficiency/KernelDimension.lean:133`, `:358`, `:371` |
| Lemma 3.10 | `CRNT.Network.kineticMap_scale_eq_zero` | `CRNT/Theorems/DeficiencyZero/Existence.lean:120` |

## Step 2: the bridge (this repository)

| Paper | Declaration | Location |
|---|---|---|
| Definition 3.11 | `DZGAC.toCRNT`, `DZGAC.toRates` | `lean/DZGAC/Bridge.lean:45`, `:52` |
| Lemma 3.12(a) | `DZGAC.weaklyReversible_toCRNT_iff` | `lean/DZGAC/Bridge.lean:98` |
| Lemma 3.12(b), in part | `DZGAC.stoichSubspace_toCRNT`, `DZGAC.complexes_toCRNT_subset` | `lean/DZGAC/Bridge.lean:123`, `:105` |
| Lemma 3.12(c) | `DZGAC.massActionVectorField_toCRNT` | `lean/DZGAC/Bridge.lean:115` |
| Lemma 3.12(d) | `DZGAC.isComplexBalanced_of_toCRNT` (one direction only) | `lean/DZGAC/Bridge.lean:133` |
| Corollary 3.13 | no separate declaration: first step of the proofs in `lean/DZGAC/Main.lean` and `lean/DZGAC/StabilityDZ.lean` | `lean/DZGAC/Main.lean:60`, `lean/DZGAC/StabilityDZ.lean:50` |

## Step 3: boundedness, persistence and a compact container (gac-complex-balanced)

| Paper | Declaration | Location |
|---|---|---|
| Lemma 3.14 | `GAC.IsComplexBalanced.sum_flux_mul_sub_eq_zero` | `GAC/ComplexBalanced/Regroup.lean:38` |
| Lemma 3.15 | `GAC.IsComplexBalanced.weaklyReversible` | `GAC/ComplexBalanced/WeakReversibility.lean:24` |
| Theorem 3.16 | `GAC.Persistence.bounded_persistent_of_weaklyReversible` | `GAC/Persistence/BoundedPersistence.lean:75` |
| Lemma 3.17 | `GAC.sol_mem_class` | `GAC/DetailedBalance.lean:138` |
| Corollary 3.18 | built inside `GAC.IsComplexBalanced.global_convergence`; detailed-balanced form `GAC.exists_compact_class_container` | `GAC/ComplexBalanced/Convergence.lean:139-153`; `GAC/CompactClass.lean:25` |

## Step 4: the Horn-Jackson argument (gac-complex-balanced)

| Paper | Declaration | Location |
|---|---|---|
| Lemma 3.19 | `GAC.lyap_nonneg`, `GAC.hasDerivAt_lyap`, `GAC.continuousAt_dissip` | `GAC/DetailedBalance.lean:183`, `:187`, `:202` |
| Lemma 3.20 | `GAC.dissip_eq_sum`; `GAC.dissip_eq_sum_flux`, `GAC.exp_mul_sub_le_exp_sub_exp`, `GAC.exp_mul_sub_lt_exp_sub_exp`, `GAC.IsComplexBalanced.dissip_nonpos`, `GAC.IsComplexBalanced.gap_zero_of_dissip_eq_zero` | `GAC/DetailedBalance.lean:215`; `GAC/ComplexBalanced/Dissipation.lean:35`, `:26`, `:55`, `:46`, `:65` |
| Lemma 3.21 | `GAC.dissip_eq_zero_of_massAction_eq_zero`; `GAC.IsComplexBalanced.gap_zero_of_dissip_eq_zero`, `GAC.IsComplexBalanced.massAction_eq_zero_of_gap` | `GAC/DetailedBalance.lean:309`; `GAC/ComplexBalanced/Dissipation.lean:65`, `:94` |
| Lemma 3.22 | `GAC.IsComplexBalanced.eq_of_equilibria` | `GAC/ComplexBalanced/Convergence.lean:109` |
| Lemma 3.23 | `GAC.IsComplexBalanced.dissip_eq_zero_of_mapClusterPt` | `GAC/ComplexBalanced/Convergence.lean:96` |
| Theorem 3.24 | `GAC.global_attractor_conjecture_complex_balanced`, `GAC.IsComplexBalanced.global_convergence` | `GAC/ComplexBalanced/Statement.lean:28`, `GAC/ComplexBalanced/Convergence.lean:119` |

## Stability (this repository)

| Paper | Declaration | Location |
|---|---|---|
| Proposition 3.26(a) | `GAC.IsComplexBalanced.of_equilibrium` | `lean/DZGAC/Stability.lean:85` |
| Proposition 3.26(b) | `GAC.IsComplexBalanced.lyapunov_stable` | `lean/DZGAC/Stability.lean:134` |
| Proposition 3.26(c) | `GAC.IsComplexBalanced.asymptotically_stable_in_class`, second conjunct | `lean/DZGAC/Stability.lean:226` |
| Corollary 3.27 | `DZGAC.deficiency_zero_asymptotically_stable_in_class` | `lean/DZGAC/StabilityDZ.lean:39` |

## Not formalized

Remark 2.4 (reduction of parallel and trivial reactions); the description of the equilibria and the
explicit formula for the equilibrium in Example 5.1; Examples 5.2-5.4; the discussions in
Sections 5.2-5.4. The barrier construction summarized after Theorem 3.16 is formalized upstream
(`GAC/Persistence/`) and only summarized in the paper.
