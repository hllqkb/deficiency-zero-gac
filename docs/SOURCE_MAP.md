# Source map

Every file in this repository that is adapted from upstream code is listed here. Files
not listed are written for this project.

| File here | Upstream file | Upstream commit | License | Changes |
|---|---|---|---|---|
| `.github/workflows/build.yml` | sanaykshah/gac-complex-balanced `.github/workflows/build.yml` | `b86bb99` | Apache-2.0 | dependency cache; sorry check; axiom checks for the declarations listed in `lean/Audit.lean` |
| `LICENSE` | Apache License 2.0 text, copied from sanaykshah/gac-complex-balanced `LICENSE` | `b86bb99` | Apache-2.0 | none |

Lean files written for this project (no upstream code copied; upstream declarations are only
referred to):

| File | Contents |
|---|---|
| `lean/DZGAC/Imports.lean` | joint import check of the two dependencies |
| `lean/DZGAC/Bridge.lean` | `toCRNT`, `toRates`; weak reversibility, complex balance, vector field and stoichiometric subspace under the translation |
| `lean/DZGAC/Main.lean` | `DZGAC.deficiency_zero_global_stability` |
| `lean/DZGAC/Examples.lean` | the cycle `A → B → C → A` with arbitrary positive rates |
| `lean/DZGAC/Stability.lean` | Lyapunov stability and class-relative asymptotic stability of complex-balanced equilibria; follows three upstream proofs closely, each named in its docstring |
| `lean/DZGAC/StabilityDZ.lean` | `DZGAC.deficiency_zero_asymptotically_stable_in_class`: class-relative asymptotic stability under weak reversibility and deficiency zero |
| `lean/Audit.lean` | axiom audit list read by CI |

Upstream declarations used without copying (imported through Lake):

| Declaration | Repository | File |
|---|---|---|
| `GAC.global_attractor_conjecture_complex_balanced` | sanaykshah/gac-complex-balanced | `lean/GAC/ComplexBalanced/Statement.lean` |
| `GAC.IsComplexBalanced` | sanaykshah/gac-complex-balanced | `lean/GAC/ComplexBalanced/Defs.lean` |
| `GAC.stoichSubspace`, `GAC.reactionVector` | sanaykshah/gac-complex-balanced (from BitMiracle-AI/detailed-balance-gac) | `lean/GAC/DetailedBalance.lean` |
| `GAC.Persistence.ReactionNetwork`, `Reaction`, `HasReaction`, `WeaklyReversible`, `monomial`, `massAction`, `PositiveState`, `IsGlobalForwardSolution` | sanaykshah/gac-complex-balanced (from openai/math) | `lean/GAC/Persistence/Model/Network.lean` |
| `GAC.Sanity.cycle`, `GAC.Sanity.cA`, `cB`, `cC` | sanaykshah/gac-complex-balanced | `lean/GAC/ComplexBalanced/Sanity.lean` |
| `CRNT.Network.exists_isComplexBalanced` | marpaia/crnt-lean | `CRNT/Theorems/DeficiencyZero/Existence.lean` |
| `CRNT.Network.deficiencyZeroTheorem` (joint import check only) | marpaia/crnt-lean | `CRNT/Theorems/DeficiencyZero/Existence.lean` |
| `CRNT.Network.deficiencyZero_of_minor` | marpaia/crnt-lean | `CRNT/Decision/Rank.lean` |
| `CRNT.Network`, `CRNT.Reaction`, `RateConstants`, `IsComplexBalanced` (with `inflow`, `outflow`), `WeaklyReversible`, `DirectlyReacts`, `DeficiencyZero`, `numLinkageClasses`, `stoichSubspace`, `massActionVectorField` | marpaia/crnt-lean | `CRNT/Basic/`, `CRNT/Kinetics/`, `CRNT/Equilibria/ComplexBalanced.lean`, `CRNT/Graph/`, `CRNT/Deficiency/Definition.lean`, `CRNT/Stoich/` |
