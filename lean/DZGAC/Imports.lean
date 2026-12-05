import GAC.ComplexBalanced.Statement
import CRNT.Theorems.DeficiencyZero.Existence

/-!
# Joint import check

This module only checks that the two upstream developments elaborate together on one
toolchain and one Mathlib: Shah–Guo's complex-balanced global attractor theorem
(`GAC.global_attractor_conjecture_complex_balanced`) and crnt-lean's deficiency-zero
theorem (`CRNT.Network.deficiencyZeroTheorem`). The bridge between them is added in
later modules.
-/

#check @GAC.global_attractor_conjecture_complex_balanced
#check @CRNT.Network.deficiencyZeroTheorem
