import Mathlib

/-- Classical pattern containment by an increasing choice of values. -/
def CioniFerrariSmithPopStack.Occurs (σ p : List ℕ) : Prop :=
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < σ.length → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ σ.length → x i ∈ p) ∧
    (σ.map x).Sublist p

/-- Forbidden patterns for two parallel pop stacks with bypass. -/
def CioniFerrariSmithPopStack.basis : List (List ℕ) :=
  [[2, 3, 4, 1], [2, 5, 3, 1, 4], [4, 2, 5, 1, 3], [4, 2, 5, 3, 1], [4, 5, 2, 1, 3],
    [4, 5, 2, 3, 1], [5, 2, 3, 1, 4], [6, 4, 2, 1, 3, 5], [6, 4, 2, 1, 5, 3]]

def CioniFerrariSmithPopStack.InC (p : List ℕ) : Prop :=
  ∀ σ ∈ CioniFerrariSmithPopStack.basis, ¬ CioniFerrariSmithPopStack.Occurs σ p

/-- Simplicity excludes proper intervals of two or more entries. -/
def CioniFerrariSmithPopStack.IsSimple (p : List ℕ) : Prop :=
  ∀ i len m, 2 ≤ len → len < p.length → i + len ≤ p.length →
    ¬ ((p.drop i).take len).Perm (List.range' m len)

def CioniFerrariSmithPopStack.simples (n : ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧ CioniFerrariSmithPopStack.InC p ∧
    CioniFerrariSmithPopStack.IsSimple p}

/-- Cioni–Ferrari–Smith, arXiv:2503.08285v1, §9.2. -/
def wishpool_target_prop : Prop :=
  (CioniFerrariSmithPopStack.simples 0).ncard = 1 ∧
  (CioniFerrariSmithPopStack.simples 1).ncard = 1 ∧
  (CioniFerrariSmithPopStack.simples 2).ncard = 2 ∧
    ∀ n : ℕ, 3 ≤ n →
      (CioniFerrariSmithPopStack.simples n).ncard = Nat.fib (2 * n - 5) - n % 2
