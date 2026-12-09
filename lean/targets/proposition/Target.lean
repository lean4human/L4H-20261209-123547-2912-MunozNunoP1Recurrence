import Mathlib.Algebra.Group.Fin.Basic
import Mathlib.Basic.Real.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Set.Basic
import Mathlib.Logic.Relation

open scoped BigOperators

/-- The ring has length `n + 1` and arithmetic on its sites is cyclic. -/
abbrev MunozNunoSite (n : ℕ) := Fin (n + 1)
abbrev MunozNunoConfig (n : ℕ) := MunozNunoSite n → Bool

def munozNunoPrev {n : ℕ} (i : MunozNunoSite n) : MunozNunoSite n := i - 1

def munozNunoNext {n : ℕ} (i : MunozNunoSite n) : MunozNunoSite n := i + 1

/-- The local probability of `output` on the edge `p = 1`. -/
noncomputable def munozNunoKernel (r : ℝ) (left old right output : Bool) : ℝ :=
  if left = right then (if output = left then r else 1 - r)
  else (if output = old then 1 else 0)

/-- The synchronous transition probability, conditional on the whole old configuration. -/
noncomputable def munozNunoTransition {n : ℕ} (r : ℝ)
    (x y : MunozNunoConfig n) : ℝ :=
  ∏ i : MunozNunoSite n,
    munozNunoKernel r (x (munozNunoPrev i)) (x i) (x (munozNunoNext i)) (y i)

abbrev MunozNunoPositiveReach {n : ℕ} (r : ℝ) :=
  Relation.ReflTransGen (fun x y : MunozNunoConfig n => 0 < munozNunoTransition r x y)

def munozNunoCommunicatingClass {n : ℕ} (r : ℝ) (x : MunozNunoConfig n) :
    Set (MunozNunoConfig n) :=
  {y | MunozNunoPositiveReach r x y ∧ MunozNunoPositiveReach r y x}

/-- A recurrent class is a communicating class closed under positive transitions. -/
def MunozNunoClosedClass {n : ℕ} (r : ℝ) (C : Set (MunozNunoConfig n)) : Prop :=
  (∃ x, C = munozNunoCommunicatingClass r x) ∧
    ∀ x ∈ C, ∀ y, 0 < munozNunoTransition r x y → y ∈ C

def MunozNunoAbsorbing {n : ℕ} (r : ℝ) (x : MunozNunoConfig n) : Prop :=
  ∀ y, 0 < munozNunoTransition r x y → y = x

/-- Phase `s` of the repeated word `0011`. -/
def munozNunoRotation (n : ℕ) (s : Fin 4) : MunozNunoConfig n :=
  fun i => decide (2 ≤ (i.val + s.val) % 4)

/-- Muñoz and Nuño, §9(ii), recurrence on the edge `p = 1`. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (r : ℝ), 3 ≤ n + 1 → 0 < r → r < 1 →
    (∀ x : MunozNunoConfig n, MunozNunoAbsorbing r x ↔
      4 ∣ n + 1 ∧ ∃! s : Fin 4, x = munozNunoRotation n s) ∧
    (4 ∣ n + 1 → ∀ C : Set (MunozNunoConfig n),
      MunozNunoClosedClass r C ↔ ∃! s : Fin 4, C = {munozNunoRotation n s}) ∧
    (¬ 4 ∣ n + 1 → (∀ x y : MunozNunoConfig n, MunozNunoPositiveReach r x y) ∧
      ∀ C : Set (MunozNunoConfig n), MunozNunoClosedClass r C ↔ C = Set.univ)
