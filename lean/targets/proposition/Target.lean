import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Prime.Basic

def cubeSums (A : Finset ℕ) : Finset ℕ :=
  A.powerset.image (fun T => ∑ x ∈ T, x)

def cubeAxes (n : ℕ) (A : Finset ℕ) : Prop :=
  A.card = n ∧ 0 ∉ A ∧ (cubeSums A).card = 2 ^ n

def cubeAdmissible (n : ℕ) (A : Finset ℕ) : Prop :=
  cubeAxes n A ∧ ∀ p : ℕ, p.Prime → ∃ r < p, ∀ h ∈ cubeSums A, h % p ≠ r

def cubeWidth (A : Finset ℕ) : ℕ := ∑ x ∈ A, x

def cubeRows : List (Finset ℕ) :=
  [{2}, {2, 6}, {2, 12, 18}, {10, 12, 18, 42}, {20, 30, 42, 78, 132},
   {42, 110, 156, 240, 270, 420}, {190, 330, 462, 1020, 1092, 1890, 2808}]

def wishpool_target_prop : Prop :=
  ∀ i : Fin cubeRows.length,
    cubeAdmissible (i.val + 1) (cubeRows.get i) ∧
    ∀ A : Finset ℕ, cubeAdmissible (i.val + 1) A →
      A ≠ cubeRows.get i → cubeWidth (cubeRows.get i) < cubeWidth A
