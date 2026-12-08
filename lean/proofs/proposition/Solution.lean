-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenEleven

open D5.S3.Combinatorics.Fishburn

private theorem occurs_iff (pattern word : List ℕ) :
    EggeFishburnTenEleven.occurs pattern word ↔
      D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word := by
  simp [EggeFishburnTenEleven.occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs,
    D5.S3.Combinatorics.Nonnesting.NonnestingDefs.letters,
    D5.S3.Combinatorics.ArrowWilfDefs.Contains]

private theorem fishburnAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenEleven.fishburnAvoiders n patterns = FishburnDefs.avoiders n patterns := by
  ext word
  change (_ ∧ EggeFishburnTenEleven.isFishburn word ∧ _) ↔
    (_ ∧ FishburnDefs.IsFishburn word ∧ _)
  simp only [EggeFishburnTenEleven.isFishburn, FishburnDefs.IsFishburn, occurs_iff]

private theorem classicalAvoiders_eq (n : ℕ) (patterns : List (List ℕ)) :
    EggeFishburnTenEleven.classicalAvoiders n patterns =
      FishburnClassicalDefs.classicalAvoiders n patterns := by
  ext word
  change (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns, ¬ EggeFishburnTenEleven.occurs pattern word) ↔
    (word.Perm (List.range' 1 n) ∧
      ∀ pattern ∈ patterns,
        ¬ D5.S3.Combinatorics.Nonnesting.NonnestingDefs.Occurs pattern word)
  simp only [occurs_iff]

private theorem claim_eq : wishpool_target_prop = FishburnClassicalDefs.claim1011 := by
  unfold wishpool_target_prop FishburnClassicalDefs.claim1011
  simp only [fishburnAvoiders_eq, classicalAvoiders_eq]

theorem wishpool_solution : wishpool_target_prop :=
  claim_eq.symm ▸ FishburnTenEleven.result
