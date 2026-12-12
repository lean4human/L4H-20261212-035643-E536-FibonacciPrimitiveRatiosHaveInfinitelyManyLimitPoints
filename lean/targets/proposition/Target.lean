import Mathlib

def wishpool_target_prop : Prop :=
  let fib (i : ℕ) : ℕ := Nat.fib (i + 1)
  let partitionCount (n : ℕ) : ℕ :=
    ((Finset.Icc 1 n).powerset.filter (fun indices => indices.sum fib = n)).card
  let coefficients (first : ℕ) (rest : List ℕ) : List ℕ :=
    ((first - 1) / 2 + 1) ::
      List.zipWith (fun (left right : ℕ) => (right - left) / 2 + 1)
        (first :: rest) rest
  let continuedFraction (digits : List ℕ) : ℝ :=
    digits.foldr (fun a tail => (1 : ℝ) / ((a : ℝ) - tail)) 0
  let primitiveRatios : Set ℝ := {r |
    ∃ (k n first : ℕ) (rest : List ℕ),
      1 < k ∧
      0 < n ∧
      partitionCount n = k ∧
      (∀ t : ℕ, 0 < t → t < n → partitionCount t ≠ k) ∧
      (first :: rest).Pairwise (fun i j => i + 2 ≤ j) ∧
      (∀ i ∈ (first :: rest), 0 < i ∧ i % 2 = first % 2) ∧
      ((first :: rest).map fib).sum = n ∧
      r = continuedFraction (coefficients first rest)}
  Set.Infinite {x : ℝ |
    ∀ ε : ℝ, 0 < ε → ∃ r ∈ primitiveRatios, r ≠ x ∧ |r - x| < ε}
