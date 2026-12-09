import Mathlib.Combinatorics.SimpleGraph.Maps
import Mathlib.InformationTheory.Hamming
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.SetTheory.Cardinal.Finite

open scoped BigOperators Classical

private def amcCyclicAdd {n : ℕ} (i : Fin n) (j : ℕ) : Fin n :=
  letI : NeZero n := ⟨Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)⟩
  Fin.ofNat n (i.val + j)

private def amcPredecessor {n : ℕ} (i : Fin n) : Fin n :=
  letI : NeZero n := ⟨Nat.ne_of_gt (Nat.zero_lt_of_lt i.isLt)⟩
  Fin.ofNat n (i.val + n - 1)

private def amcOneRunStart {n : ℕ} (w : Fin n → Bool) (i : Fin n) (r : ℕ) : Prop :=
  w (amcPredecessor i) = false ∧
    (∀ j < r, w (amcCyclicAdd i j) = true) ∧
    w (amcCyclicAdd i r) = false

/-- Each circular run of ones is immediately followed by a longer run of zeros. -/
def amcAdmissible {n : ℕ} (w : Fin n → Bool) : Prop :=
  (n = 0 ∨ ∃ i, w i = false) ∧
    ∀ i r, amcOneRunStart w i r → ∀ j ≤ r, w (amcCyclicAdd (amcCyclicAdd i r) j) = false

/-- The Boolean hypercube with Hamming-distance-one adjacency. -/
def amcHypercube (n : ℕ) : SimpleGraph (Fin n → Bool) where
  Adj u v := hammingDist u v = 1
  symm := ⟨fun u v h => (hammingDist_comm v u).trans h⟩
  loopless := ⟨fun u => by simp⟩

def amcGraph (n : ℕ) : SimpleGraph {w : Fin n → Bool // amcAdmissible w} :=
  (amcHypercube n).induce {w | amcAdmissible w}

/-- Count vertex subsets inducing a k-cube, each counted once. -/
noncomputable def amcCubeCount (n k : ℕ) : ℕ :=
  Nat.card {S : Finset {w : Fin n → Bool // amcAdmissible w} //
    Nonempty ((amcGraph n).induce (S : Set _) ≃g amcHypercube k)}

noncomputable def amcCubePolynomial (n : ℕ) : Polynomial ℕ :=
  ∑ k ∈ Finset.range (n + 1), Polynomial.monomial k (amcCubeCount n k)

private noncomputable def amcX : PowerSeries (Polynomial ℤ) := PowerSeries.C Polynomial.X
private noncomputable def amcZ : PowerSeries (Polynomial ℤ) := PowerSeries.X

noncomputable def amcDenominator : PowerSeries (Polynomial ℤ) :=
  1 - amcZ - amcZ ^ 2 - amcX * amcZ ^ 3 - amcX * (1 + amcX) * amcZ ^ 5

noncomputable def amcNumerator : PowerSeries (Polynomial ℤ) :=
  amcZ + 2 * amcZ ^ 2 + 3 * amcX * amcZ ^ 3 + 5 * amcX * (1 + amcX) * amcZ ^ 5

/-- The coefficient of z^n is the cube polynomial for positive lengths. -/
noncomputable def amcCubeSeries : PowerSeries (Polynomial ℤ) :=
  PowerSeries.mk fun n => if n = 0 then 0 else (amcCubePolynomial n).map (Nat.castRingHom ℤ)

/-- Wei and Yang, Associated Mersenne graphs, arXiv:2407.08237v1, Question 6.3. -/
def wishpool_target_prop : Prop :=
  amcCubeSeries * (1 - amcZ ^ 2) * amcDenominator =
    amcNumerator * (1 - amcZ ^ 2) - 2 * amcZ ^ 2 * amcDenominator
