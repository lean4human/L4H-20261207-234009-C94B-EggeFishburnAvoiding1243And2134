import Mathlib

/-- Choose increasing values for the ranks, and find them as a subsequence
    in the order of the classical pattern. -/
def EggeFishburnTenEleven.occurs (pattern word : List ℕ) : Prop :=
  let ranks := pattern.foldr max 0
  ∃ value : ℕ → ℕ,
    (∀ r, 1 ≤ r → r < ranks → value r < value (r + 1)) ∧
    (∀ r, 1 ≤ r → r ≤ ranks → value r ∈ word) ∧
    (pattern.map value).Sublist word

/-- The forbidden Fishburn triple has adjacent first and second positions
    and consecutive first and last values. Positions are zero-based. -/
def EggeFishburnTenEleven.isFishburn (word : List ℕ) : Prop :=
  ∀ i j, i + 1 < j → j < word.length →
    ¬ (word.getD i 0 = word.getD j 0 + 1 ∧
      word.getD j 0 + 1 < word.getD (i + 1) 0)

/-- Permutations of 1 through n that avoid every listed classical pattern. -/
def EggeFishburnTenEleven.classicalAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Fishburn permutations of 1 through n that avoid every listed classical pattern. -/
def EggeFishburnTenEleven.fishburnAvoiders
    (n : ℕ) (patterns : List (List ℕ)) : Set (List ℕ) :=
  {word | word.Perm (List.range' 1 n) ∧ isFishburn word ∧
    ∀ pattern ∈ patterns, ¬ occurs pattern word}

/-- Egge, arXiv:2208.01484v1, Conjecture 10.11. Length zero is included. -/
def wishpool_target_prop : Prop :=
  open EggeFishburnTenEleven in
  ∀ n : ℕ,
    (fishburnAvoiders n [[1, 2, 4, 3], [2, 1, 3, 4]]).ncard =
      (classicalAvoiders n [[1, 2, 3], [3, 2, 4, 1]]).ncard
