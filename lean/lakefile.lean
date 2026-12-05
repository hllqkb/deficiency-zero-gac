import Lake

open Lake DSL

package DZGAC where
  leanOptions := #[⟨`autoImplicit, false⟩]

-- Mathlib is pinned to the commit used by `GAC` (gac-complex-balanced / detailed-balance-gac).
-- It is `v4.34.0` (the tag pinned by crnt-lean) plus one commit that only bumps the toolchain
-- to Lean 4.34.1, so both dependencies see the same Mathlib sources.
require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "d13f23b723b8a846827a245b89c10fc7d3f11612"

-- Global convergence of complex-balanced mass-action systems (Shah–Guo, Apache-2.0),
-- built on BitMiracle AI Lab's detailed-balanced formalization and OpenAI's
-- boundedness/persistence theorem (both Apache-2.0).
require GAC from git
  "https://github.com/sanaykshah/gac-complex-balanced.git" @ "b86bb99f347f8acd51f13a607a3beeee2dc3a667" / "lean"

-- Chemical reaction network theory in Lean 4 (MIT): deficiency, weak reversibility,
-- and the existence/uniqueness half of the deficiency-zero theorem.
require «crnt-lean» from git
  "https://github.com/marpaia/crnt-lean.git" @ "7386777488a41efd92e6abc2bccf889fb611660e"

@[default_target]
lean_lib DZGAC where
  globs := #[.andSubmodules `DZGAC]
