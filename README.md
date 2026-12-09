# deficiency-zero-gac

[![Build and axiom check](https://github.com/hllqkb/deficiency-zero-gac/actions/workflows/build.yml/badge.svg?branch=main)](https://github.com/hllqkb/deficiency-zero-gac/actions/workflows/build.yml?query=branch%3Amain)
[![arXiv](https://img.shields.io/badge/arXiv-2612.13307-b31b1b.svg)](https://arxiv.org/abs/2612.13307)

A Lean 4 proof that every weakly reversible mass-action system of deficiency zero, for every
choice of positive rate constants, has exactly one positive equilibrium in each positive
stoichiometric compatibility class, and that every positive trajectory exists for all time and
converges to it.

**Status.** The main theorem `DZGAC.deficiency_zero_global_stability`, the stability corollary
`DZGAC.deficiency_zero_asymptotically_stable_in_class` and the example
`DZGAC.Examples.cycle_global_stability` are proved. CI builds them (dependencies restored from a cache), fails on
any `sorry`, and checks that every declaration in [`lean/Audit.lean`](lean/Audit.lean) depends
only on the axioms `propext`, `Classical.choice` and `Quot.sound`. The badge above shows the result
on `main`.

**Paper.** *Global Convergence of Weakly Reversible Deficiency Zero Mass Action Systems*
(J. Liu, P. Huang), [arXiv:2612.13307](https://arxiv.org/abs/2612.13307) [cs.LO], source in
[`paper/main.tex`](paper/main.tex). The arXiv version describes tag `v1.0`. The `Paper` workflow
builds the PDF and the arXiv source package as artifacts; Section 4 of the paper maps every
numbered result to the Lean declarations here and in the two dependencies.

```bibtex
@misc{LiuHuang2026,
  title         = {Global Convergence of Weakly Reversible Deficiency Zero Mass Action Systems},
  author        = {Liu, Jiangtao and Huang, Pengtao},
  year          = {2026},
  eprint        = {2612.13307},
  archivePrefix = {arXiv},
  primaryClass  = {cs.LO},
  url           = {https://arxiv.org/abs/2612.13307}
}
```

The mathematics is classical: it is the deficiency-zero theorem (Horn, Jackson, Feinberg)
combined with the global attractor theorem for complex-balanced systems. What this repository
adds is the end-to-end machine-checked statement, obtained by connecting two existing,
independent Lean developments:

| Dependency | What it provides | License | Pinned commit |
|---|---|---|---|
| [sanaykshah/gac-complex-balanced](https://github.com/sanaykshah/gac-complex-balanced) (Shah–Guo), building on [BitMiracle-AI/detailed-balance-gac](https://github.com/BitMiracle-AI/detailed-balance-gac) and [openai/math](https://github.com/openai/math) | complex balance ⇒ unique positive equilibrium per class and global convergence | Apache-2.0 | `b86bb99` |
| [marpaia/crnt-lean](https://github.com/marpaia/crnt-lean) | weak reversibility + deficiency zero ⇒ a positive complex-balanced equilibrium exists for every positive rates | MIT | `7386777` |

No upstream code is copied into this repository; both are Lake dependencies. Files that
are adapted from upstream are listed in [`docs/SOURCE_MAP.md`](docs/SOURCE_MAP.md).

## The theorem

```lean
theorem DZGAC.deficiency_zero_global_stability
    (N : ReactionNetwork d) (κ : Reaction N → ℝ) (hκ : ∀ e, 0 < κ e)
    (hwr : WeaklyReversible N) (hδ : (toCRNT N).DeficiencyZero)
    (x0 : Fin d → ℝ) (hx0 : PositiveState x0) :
    ∃ xbar : Fin d → ℝ,
      PositiveState xbar ∧ massAction N κ xbar = 0 ∧ xbar - x0 ∈ GAC.stoichSubspace N ∧
      (∀ z : Fin d → ℝ, PositiveState z → massAction N κ z = 0 →
        z - x0 ∈ GAC.stoichSubspace N → z = xbar) ∧
      (∃ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x) ∧
      ∀ x : ℝ → (Fin d → ℝ), IsGlobalForwardSolution N κ x0 x →
        Tendsto x atTop (𝓝 xbar)
```

The network, rates, vector field and solutions are those of OpenAI's model as used by Shah–Guo;
the conclusion is copied verbatim from Shah–Guo's
`GAC.global_attractor_conjecture_complex_balanced`. Only the hypothesis changes, from "complex
balanced at some positive state" to "weakly reversible and of deficiency zero".

Two definitions come from the two sides and are connected in
[`lean/DZGAC/Bridge.lean`](lean/DZGAC/Bridge.lean):

* **Weak reversibility** is OpenAI's `WeaklyReversible N`. It is equivalent to crnt-lean's
  definition for `toCRNT N` (`DZGAC.weaklyReversible_toCRNT_iff`).
* **Deficiency zero** is crnt-lean's `DeficiencyZero`, `n - ℓ - s = 0` computed in `ℤ`, for the
  crnt-lean network `toCRNT N` with the same reactions as `N`. Here `n` counts only the complexes
  that occur in some reaction, `ℓ` is the number of linkage classes on those complexes, and `s` is
  the dimension of Shah–Guo's stoichiometric subspace (`DZGAC.stoichSubspace_toCRNT`). Complexes
  of `N` that occur in no reaction are ignored; each would add one complex and one linkage class
  and leave the deficiency unchanged.

The bridge also shows that the two mass-action vector fields coincide
(`DZGAC.massActionVectorField_toCRNT`). For complex balance it goes one way only: a crnt-lean
complex-balanced state of `toCRNT N` is a Shah–Guo complex-balanced state of `N`
(`DZGAC.isComplexBalanced_of_toCRNT`), which is the direction the proof needs.

## Stability

[`lean/DZGAC/StabilityDZ.lean`](lean/DZGAC/StabilityDZ.lean) proves, under the same hypotheses,
that every positive equilibrium is Lyapunov stable within its compatibility class and attracts
every positive solution in that class, i.e. it is asymptotically stable relative to its class
(`DZGAC.deficiency_zero_asymptotically_stable_in_class`). The complex-balanced version of this
statement, and Lyapunov stability without the class restriction, are proved in
[`lean/DZGAC/Stability.lean`](lean/DZGAC/Stability.lean).

## Example

[`lean/DZGAC/Examples.lean`](lean/DZGAC/Examples.lean) applies the theorem to the cycle
`A → B → C → A` (Shah–Guo's `GAC.Sanity.cycle`) with **arbitrary** positive rates. Shah–Guo treat
this network with all rates equal to `1`, where `(1, 1, 1)` is visibly complex balanced. Here the
hypotheses are checked once for all rates: weak reversibility by explicit return paths, and
deficiency `3 - 1 - 2 = 0` by a nonsingular `2 × 2` stoichiometric minor
(crnt-lean's `deficiencyZero_of_minor`).

## Layout

| File | Contents |
|---|---|
| `lean/DZGAC/Bridge.lean` | translation `toCRNT` and the transfer lemmas |
| `lean/DZGAC/Main.lean` | `DZGAC.deficiency_zero_global_stability` |
| `lean/DZGAC/Examples.lean` | the cycle with arbitrary rates |
| `lean/DZGAC/Stability.lean` | Lyapunov stability and class-relative asymptotic stability of complex-balanced equilibria |
| `lean/DZGAC/StabilityDZ.lean` | `DZGAC.deficiency_zero_asymptotically_stable_in_class` |
| `lean/DZGAC/Imports.lean` | joint import check of the two dependencies |
| `lean/Audit.lean` | `#print axioms` lines checked by CI |

## Build

Requires [elan](https://github.com/leanprover/elan). Lean 4.34.1 and Mathlib
`d13f23b` are pinned.

```sh
cd lean
lake exe cache get
lake build
lake env lean Audit.lean
```

Continuous integration (`.github/workflows/build.yml`) builds from a clean checkout, fails on any
`sorry` in this package, and checks the axioms of every declaration listed in `lean/Audit.lean`.

## License

Apache License 2.0; see `LICENSE` and `NOTICE`.
