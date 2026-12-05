# Source map

Every file in this repository that is adapted from upstream code is listed here. Files
not listed are written for this project.

| File here | Upstream file | Upstream commit | License | Changes |
|---|---|---|---|---|
| `.github/workflows/build.yml` | sanaykshah/gac-complex-balanced `.github/workflows/build.yml` | `b86bb99` | Apache-2.0 | dependency cache; axiom checks for the declarations used here |
| `LICENSE` | Apache License 2.0 text, copied from sanaykshah/gac-complex-balanced `LICENSE` | `b86bb99` | Apache-2.0 | none |

Upstream declarations used without copying (imported through Lake):

| Declaration | Repository | File |
|---|---|---|
| `GAC.global_attractor_conjecture_complex_balanced` | sanaykshah/gac-complex-balanced | `lean/GAC/ComplexBalanced/Statement.lean` |
| `CRNT.Network.deficiencyZeroTheorem` | marpaia/crnt-lean | `CRNT/Theorems/DeficiencyZero/Existence.lean` |
