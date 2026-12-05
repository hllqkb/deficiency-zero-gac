import GAC.ComplexBalanced.Statement
import CRNT.Theorems.DeficiencyZero.Existence

/-!
# From the OpenAI / Shah–Guo model to crnt-lean networks

Written for this project. No upstream code is copied; the declarations below only refer to
upstream definitions.

The two developments model a mass-action system differently.

* OpenAI's model (`GAC.Persistence`, used by Shah–Guo): a network `N : ReactionNetwork d` has a
  finite set of complexes `N.complexes ⊆ ℕ^d` and a finite set of reactions
  `N.reactions ⊆ ℕ^d × ℕ^d` with source different from target. Rate constants are a function
  `κ : Reaction N → ℝ` with a separate positivity hypothesis.
* crnt-lean (`CRNT`): a network over a species type `S` is a finite index type `R` with a map
  `reaction : R → Reaction S`. Its complexes are the sources and targets of reactions. Rate
  constants are a structure `RateConstants` that carries positivity.

`toCRNT N` is the crnt-lean network whose reaction index type is `Reaction N` itself, so the two
networks have literally the same reactions. The lemmas below show that the translation is faithful
where it matters for the deficiency-zero theorem:

* weak reversibility is the same property on both sides (`weaklyReversible_toCRNT_iff`);
* a crnt-lean complex-balanced state is a Shah–Guo complex-balanced state
  (`isComplexBalanced_of_toCRNT`);
* the two mass-action vector fields agree (`massActionVectorField_toCRNT`) and the two
  stoichiometric subspaces agree (`stoichSubspace_toCRNT`);
* every complex seen by crnt-lean is a complex of `N` (`complexes_toCRNT_subset`). A complex of
  `N` that occurs in no reaction is not a complex of `toCRNT N`; it would form its own linkage
  class and change neither the deficiency nor the dynamics.
-/

open GAC.Persistence

noncomputable section

namespace DZGAC

variable {d : ℕ}

/-- The crnt-lean network with the same reactions as `N`. Its reaction index type is
`Reaction N` (the reactions of `N` as a subtype of `ℕ^d × ℕ^d`), and the reaction with index `e`
goes from `e.val.1` to `e.val.2`. -/
def toCRNT (N : ReactionNetwork d) : CRNT.Network (Fin d) where
  R := Reaction N
  decEqR := inferInstance
  fintypeR := inferInstance
  reaction e := ⟨e.val.1, e.val.2⟩

/-- Positive rate constants `κ` of `N`, as crnt-lean rate constants of `toCRNT N`. -/
def toRates (N : ReactionNetwork d) (κ : Reaction N → ℝ) (hκ : ∀ e, 0 < κ e) :
    (toCRNT N).RateConstants :=
  ⟨κ, hκ⟩

/-! ### Reaction graph and weak reversibility -/

/-- One step in the reaction graph is the same relation on both sides. -/
theorem directlyReacts_toCRNT_iff {N : ReactionNetwork d} {y z : Fin d → ℕ} :
    (toCRNT N).DirectlyReacts y z ↔ HasReaction N y z := by
  constructor
  · rintro ⟨e, hs, ht⟩
    subst hs ht
    first
      | exact Subtype.property e
      | simpa [HasReaction, toCRNT] using Subtype.property e
  · intro h
    exact ⟨⟨(y, z), h⟩, rfl, rfl⟩

/-- OpenAI's weak reversibility (`Relation.TransGen` of `HasReaction`) gives crnt-lean's
(`Relation.ReflTransGen` of `DirectlyReacts`). -/
theorem weaklyReversible_toCRNT {N : ReactionNetwork d} (h : WeaklyReversible N) :
    (toCRNT N).WeaklyReversible := by
  rintro (e : Reaction N)
  have h1 : Relation.ReflTransGen (HasReaction N) e.val.2 e.val.1 := (h e).to_reflTransGen
  exact Relation.ReflTransGen.mono (fun _ _ hyz => directlyReacts_toCRNT_iff.mpr hyz) h1

/-- crnt-lean's weak reversibility gives OpenAI's. A return path of length zero would force a
reaction with equal source and target, which `ReactionNetwork` excludes. -/
theorem weaklyReversible_of_toCRNT {N : ReactionNetwork d} (h : (toCRNT N).WeaklyReversible) :
    WeaklyReversible N := by
  intro e
  have h0 : Relation.ReflTransGen ((toCRNT N).DirectlyReacts) e.val.2 e.val.1 := h e
  have h1 : Relation.ReflTransGen (HasReaction N) e.val.2 e.val.1 :=
    Relation.ReflTransGen.mono (fun _ _ hyz => directlyReacts_toCRNT_iff.mp hyz) h0
  rcases Relation.reflTransGen_iff_eq_or_transGen.mp h1 with heq | ht
  · exact absurd heq (N.source_ne_target e.val e.property)
  · exact ht

/-- Weak reversibility means the same on both sides. -/
theorem weaklyReversible_toCRNT_iff {N : ReactionNetwork d} :
    (toCRNT N).WeaklyReversible ↔ WeaklyReversible N :=
  ⟨weaklyReversible_of_toCRNT, weaklyReversible_toCRNT⟩

/-! ### Complexes, vector field, stoichiometric subspace -/

/-- Every complex of `toCRNT N` is a complex of `N`. -/
theorem complexes_toCRNT_subset (N : ReactionNetwork d) :
    (toCRNT N).complexes ⊆ N.complexes := by
  intro c hc
  simp only [CRNT.Network.complexes, Finset.mem_union, Finset.mem_image, Finset.mem_univ,
    true_and] at hc
  rcases hc with ⟨e, rfl⟩ | ⟨e, rfl⟩
  · exact N.source_mem _ (Subtype.property e)
  · exact N.target_mem _ (Subtype.property e)

/-- The crnt-lean mass-action vector field of `toCRNT N` is OpenAI's `massAction N κ`. -/
theorem massActionVectorField_toCRNT (N : ReactionNetwork d) (κ : Reaction N → ℝ)
    (hκ : ∀ e, 0 < κ e) (x : Fin d → ℝ) :
    (toCRNT N).massActionVectorField (toRates N κ hκ) x = massAction N κ x := by
  funext i
  first
    | rfl
    | (simp only [CRNT.Network.massActionVectorField, CRNT.Network.massActionRate,
        CRNT.Network.reactionVector, CRNT.Reaction.vector, CRNT.Complex.massActionMonomial,
        massAction, monomial, toRates, toCRNT]; done)

/-- The stoichiometric subspaces agree, so the `s` in crnt-lean's deficiency `n - ℓ - s` is the
dimension of Shah–Guo's `GAC.stoichSubspace N`. -/
theorem stoichSubspace_toCRNT (N : ReactionNetwork d) :
    (toCRNT N).stoichSubspace = GAC.stoichSubspace N := by
  first
    | rfl
    | (simp only [CRNT.Network.stoichSubspace, CRNT.Network.reactionVectors,
        CRNT.Network.reactionVector, CRNT.Reaction.vector, GAC.stoichSubspace,
        GAC.reactionVector, toCRNT]; done)

/-! ### Complex balance -/

/-- A crnt-lean complex-balanced state of `toCRNT N` is a Shah–Guo complex-balanced state of `N`.

crnt-lean asks for inflow = outflow only at the complexes that occur in reactions; Shah–Guo ask
for it at every `η : ℕ^d`. At any other `η` both sums are empty. -/
theorem isComplexBalanced_of_toCRNT {N : ReactionNetwork d} {κ : Reaction N → ℝ}
    {hκ : ∀ e, 0 < κ e} {x : Fin d → ℝ} (hx : PositiveState x)
    (hcb : (toCRNT N).IsComplexBalanced (toRates N κ hκ) x) :
    GAC.IsComplexBalanced N κ x := by
  refine ⟨hx, fun η => ?_⟩
  have hout : ∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.1 = η),
      κ e * monomial x e.val.1 = (toCRNT N).outflow (toRates N κ hκ) x η := by
    rw [Finset.sum_filter]
    first
      | done
      | rfl
      | (simp only [CRNT.Network.outflow, CRNT.Network.massActionRate,
          CRNT.Complex.massActionMonomial, monomial, toRates, toCRNT]; done)
  have hin : ∑ e ∈ Finset.univ.filter (fun e : Reaction N => e.val.2 = η),
      κ e * monomial x e.val.1 = (toCRNT N).inflow (toRates N κ hκ) x η := by
    rw [Finset.sum_filter]
    first
      | done
      | rfl
      | (simp only [CRNT.Network.inflow, CRNT.Network.massActionRate,
          CRNT.Complex.massActionMonomial, monomial, toRates, toCRNT]; done)
  refine hout.trans (Eq.trans ?_ hin.symm)
  by_cases hη : η ∈ (toCRNT N).complexes
  · exact (hcb η hη).symm
  · have hs : ∀ r : (toCRNT N).R, ((toCRNT N).reaction r).source ≠ η := fun r h =>
      hη (h ▸ (toCRNT N).source_mem_complexes r)
    have ht : ∀ r : (toCRNT N).R, ((toCRNT N).reaction r).target ≠ η := fun r h =>
      hη (h ▸ (toCRNT N).target_mem_complexes r)
    simp [CRNT.Network.outflow, CRNT.Network.inflow, hs, ht]

end DZGAC
