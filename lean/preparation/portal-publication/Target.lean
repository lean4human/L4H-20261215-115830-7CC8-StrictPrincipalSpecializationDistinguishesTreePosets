import Mathlib

def principalSpecializationHasseGraph (P : Type) [PartialOrder P] : SimpleGraph P where
  Adj a b :=
    (a < b ∧ ¬ ∃ c : P, a < c ∧ c < b) ∨
    (b < a ∧ ¬ ∃ c : P, b < c ∧ c < a)
  symm := by
    constructor
    intro a b adjacent
    rcases adjacent with cover | cover
    · exact Or.inr cover
    · exact Or.inl cover
  loopless := by
    constructor
    intro a adjacent
    rcases adjacent with cover | cover
    · exact (lt_irrefl a) cover.1
    · exact (lt_irrefl a) cover.1

noncomputable def strictPrincipalSpecializationCoeff
    (P : Type) [PartialOrder P] [Fintype P] (n degree : ℕ) : ℕ :=
  Nat.card { f : P → Fin n //
    StrictMono f ∧ (Finset.sum (Finset.univ : Finset P) (fun p => (f p).val)) = degree }

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (P Q : Type) [PartialOrder P] [PartialOrder Q] [Fintype P] [Fintype Q],
    0 < n →
    Fintype.card P = n →
    Fintype.card Q = n →
    (principalSpecializationHasseGraph P).IsTree →
    (principalSpecializationHasseGraph Q).IsTree →
    (∀ degree : ℕ, strictPrincipalSpecializationCoeff P n degree =
      strictPrincipalSpecializationCoeff Q n degree) →
    Nonempty (P ≃o Q)
