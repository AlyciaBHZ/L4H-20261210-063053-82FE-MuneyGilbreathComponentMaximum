import Mathlib

/- These definitions mirror the pinned TrureTuring development GilbreathExtension. -/

def MuneyGilbreath.difference (s : List ℤ) : List ℤ :=
  List.zipWith (fun x y => |y - x|) s s.tail

def MuneyGilbreath.row (s : List ℤ) : ℕ → List ℤ
  | 0 => s
  | r + 1 => MuneyGilbreath.difference (MuneyGilbreath.row s r)

def MuneyGilbreath.isGilbreath (s : List ℤ) : Prop :=
  ∀ r : ℕ, 0 < r → r < s.length → (MuneyGilbreath.row s r).head? = some 1

def MuneyGilbreath.admissible (n : ℕ) (s : List ℤ) : Prop :=
  s.length = n ∧ s.Pairwise (fun x y => x < y) ∧
    (∃ tail : List ℤ, s = 2 :: 3 :: tail) ∧ MuneyGilbreath.isGilbreath s

def MuneyGilbreath.validExtensions (s : List ℤ) : Set ℤ :=
  {k | MuneyGilbreath.isGilbreath (s ++ [k])}

/-- Pairs of left and right endpoints of maximal runs with gap two. -/
def MuneyGilbreath.maximalStepTwoRuns (X : Set ℤ) : Set (ℤ × ℤ) :=
  {ab | ab.1 ≤ ab.2 ∧ (ab.2 - ab.1) % 2 = 0 ∧
    (∀ z : ℤ, ab.1 ≤ z → z ≤ ab.2 → (z - ab.1) % 2 = 0 → z ∈ X) ∧
    ab.1 - 2 ∉ X ∧ ab.2 + 2 ∉ X}

def MuneyGilbreath.oneParity (X : Set ℤ) : Prop :=
  ∃ p : ℤ, ∀ x ∈ X, x % 2 = p % 2

def MuneyGilbreath.extensionGeometry (s : List ℤ) : Prop :=
  (MuneyGilbreath.validExtensions s).Finite ∧ MuneyGilbreath.oneParity (MuneyGilbreath.validExtensions s) ∧
    (MuneyGilbreath.maximalStepTwoRuns (MuneyGilbreath.validExtensions s)).Finite

noncomputable def MuneyGilbreath.stepTwoRunCount (X : Set ℤ) : ℕ :=
  (MuneyGilbreath.maximalStepTwoRuns X).ncard

/-- The uniform upper bound and its attainment at each eligible length. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 5 ≤ n →
    (∀ s : List ℤ, MuneyGilbreath.admissible n s →
      MuneyGilbreath.extensionGeometry s ∧
        MuneyGilbreath.stepTwoRunCount (MuneyGilbreath.validExtensions s) ≤ 2 ^ (n - 4)) ∧
    (∃ s : List ℤ, MuneyGilbreath.admissible n s ∧ MuneyGilbreath.extensionGeometry s ∧
      MuneyGilbreath.stepTwoRunCount (MuneyGilbreath.validExtensions s) = 2 ^ (n - 4))
