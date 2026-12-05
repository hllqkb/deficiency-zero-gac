# deficiency-zero-gac

**Status: work in progress. Nothing in this repository is verified yet.**

Goal: a Lean 4 proof that every weakly reversible mass-action system of deficiency zero,
for every choice of positive rate constants, has exactly one positive equilibrium in each
positive stoichiometric compatibility class, and that every positive trajectory converges
to it.

This is a classical consequence of the deficiency-zero theorem (Horn, Jackson, Feinberg)
together with the global attractor theorem for complex-balanced systems. The aim here is
an end-to-end machine-checked proof obtained by connecting two existing, independent Lean
developments:

| Dependency | What it provides | License | Pinned commit |
|---|---|---|---|
| [sanaykshah/gac-complex-balanced](https://github.com/sanaykshah/gac-complex-balanced) (Shah–Guo), building on [BitMiracle-AI/detailed-balance-gac](https://github.com/BitMiracle-AI/detailed-balance-gac) and [openai/math](https://github.com/openai/math) | complex balance ⇒ unique positive equilibrium per class and global convergence | Apache-2.0 | `b86bb99` |
| [marpaia/crnt-lean](https://github.com/marpaia/crnt-lean) | weak reversibility + deficiency zero ⇒ a positive complex-balanced equilibrium exists for every positive rates | MIT | `7386777` |

No upstream code is copied into this repository; both are Lake dependencies. Files that
are adapted from upstream are listed in [`docs/SOURCE_MAP.md`](docs/SOURCE_MAP.md).

## Build

Requires [elan](https://github.com/leanprover/elan). Lean 4.34.1 and Mathlib
`d13f23b` are pinned.

```sh
cd lean
lake exe cache get
lake build
```

Continuous integration (`.github/workflows/build.yml`) builds from a clean checkout and
checks the axioms of the main declarations.

## License

Apache License 2.0; see `LICENSE` and `NOTICE`.
