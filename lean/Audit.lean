import DZGAC

/-! Axiom audit. CI runs `lake env lean Audit.lean` and fails unless every line below
reports exactly `[propext, Classical.choice, Quot.sound]`. Append one line per
declaration that the paper calls verified. -/

#print axioms GAC.global_attractor_conjecture_complex_balanced
#print axioms CRNT.Network.deficiencyZeroTheorem
