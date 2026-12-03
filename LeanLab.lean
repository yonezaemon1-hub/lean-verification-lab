import Lean

namespace LeanLab

/-- T5: numerical consequence of the nonleaf bound. -/
theorem no93_T5_sweep_bound (a t : Nat) (ha : 1 ≤ a) (ht : t ≤ a - 1) :
    4 * t + 2 ≤ 4 * a - 2 := by
  omega

/-- T5: the two endpoint sweep lengths obey the same bound. -/
theorem no93_T5_endpoint_bound (a t : Nat) (s e : Bool)
    (ha : 1 ≤ a) (ht : t ≤ a - 1) :
    4 * t + (if s then 1 else 0) + (if e then 1 else 0) ≤ 4 * a - 2 := by
  cases s <;> cases e <;> simp <;> omega

/-- T6: profile count bound, conditional on stabilization. -/
theorem no93_T6_profile_bound (a t : Nat) (ha : 1 ≤ a) (ht : t ≤ a - 1) :
    4 * t + 4 ≤ 4 * a := by
  omega

/-- T7: after reserving at most two endpoint events, the budget covers
    both sweeps; compatible parity permits padding by pairs. -/
theorem no93_T7_padding (k t reserved used : Nat)
    (hk : 4 * t + 2 ≤ k) (hr : reserved ≤ 2) (hu : used ≤ 4 * t)
    (hp : k % 2 = (reserved + used) % 2) :
    ∃ q : Nat, k = reserved + used + 2 * q := by
  refine ⟨(k - reserved - used) / 2, ?_⟩
  omega

/-- T8: removing an attained common minimum removes the first-letter
    scalar from a finite coordinate of the tail profile. -/
theorem no93_T8_normalization (k firstPenalty d lastPenalty : Nat) :
    (k + d + firstPenalty + lastPenalty) - (k + firstPenalty) =
      d + lastPenalty := by
  omega

/-- T8/T10: short binary words plus the indicated number of tail tests.
    The short-word count is a hypothesis, not a combinatorial proof here. -/
theorem no93_T8_profile_count (K short tail : Nat)
    (hshort : short ≤ 2 ^ K - 1) (htail : tail ≤ 3) :
    short + tail ≤ 2 ^ K + 2 := by
  have hp : 0 < 2 ^ K := Nat.pow_pos (by decide)
  omega

theorem no93_T10_test_count (K short tail : Nat)
    (hshort : short ≤ 2 ^ K - 1) (htail : tail ≤ 8) :
    short + tail ≤ 2 ^ K + 7 := by
  have hp : 0 < 2 ^ K := Nat.pow_pos (by decide)
  omega

/-- T10: adding the same finite cost is injective on Nat plus infinity.
    none represents infinity. -/
theorem no93_cost_shift_injective (k : Nat) (a b : Option Nat)
    (h : a.map (fun x => k + x) = b.map (fun x => k + x)) : a = b := by
  cases a <;> cases b <;> simp_all

/-- T10: choose a length K or K+1 of matching parity. -/
theorem no93_T10_representative_length (K k : Nat) (hk : K ≤ k) :
    ∃ r : Nat, (r = K ∨ r = K + 1) ∧ r ≤ k ∧ r % 2 = k % 2 := by
  by_cases h : K % 2 = k % 2
  · exact ⟨K, Or.inl rfl, hk, h⟩
  · refine ⟨K + 1, Or.inr rfl, ?_, ?_⟩ <;> omega

/-- T10: abstract long-word equivalence from the T7 tail formula.
    Costs depend on length, first and last letter in the long regime only.
    Short concrete words are not represented by this signature. -/
theorem no93_T10_tail_equivalence
    (K : Nat)
    (c1 c2 : Nat → Bool → Bool → Option Nat)
    (p1 p2 : Nat → Bool → Bool → Option Nat)
    (h1 : ∀ k f l, K ≤ k →
      c1 k f l = (p1 (k % 2) f l).map (fun x => k + x))
    (h2 : ∀ k f l, K ≤ k →
      c2 k f l = (p2 (k % 2) f l).map (fun x => k + x))
    (htest : ∀ r f l, (r = K ∨ r = K + 1) → c1 r f l = c2 r f l) :
    ∀ k f l, K ≤ k → c1 k f l = c2 k f l := by
  intro k f l hk
  obtain ⟨r, hr, _, hp⟩ := no93_T10_representative_length K k hk
  have hKr : K ≤ r := by rcases hr with h | h <;> omega
  have h := htest r f l hr
  rw [h1 r f l hKr, h2 r f l hKr] at h
  have he := no93_cost_shift_injective r _ _ h
  rw [hp] at he
  rw [h1 k f l hk, h2 k f l hk, he]

/-- T11: sum of unit-or-larger event weights is at least their count. -/
theorem no93_T11_sum_weight (ws : List Nat)
    (h : ∀ w ∈ ws, 1 ≤ w) : ws.length ≤ ws.sum := by
  induction ws with
  | nil => simp
  | cons w ws ih =>
    have hw := h w (by simp)
    have ht : ∀ v ∈ ws, 1 ≤ v := by
      intro v hv
      exact h v (by simp [hv])
    have hi := ih ht
    simp only [List.length_cons, List.sum_cons]
    omega

/-- T11: a nonempty synchronization subtracts r-1 without
    violating the minimum unit event weight. -/
theorem no93_T11_sync_weight (ws : List Nat)
    (hne : ws ≠ []) (h : ∀ w ∈ ws, 1 ≤ w) :
    1 ≤ ws.sum - (ws.length - 1) := by
  have hs := no93_T11_sum_weight ws h
  have hl : 1 ≤ ws.length := by
    cases ws with
    | nil => exact False.elim (hne rfl)
    | cons w ws => simp
  omega

#print axioms no93_T5_sweep_bound
#print axioms no93_T5_endpoint_bound
#print axioms no93_T6_profile_bound
#print axioms no93_T7_padding
#print axioms no93_T8_normalization
#print axioms no93_T8_profile_count
#print axioms no93_T10_test_count
#print axioms no93_cost_shift_injective
#print axioms no93_T10_representative_length
#print axioms no93_T10_tail_equivalence
#print axioms no93_T11_sum_weight
#print axioms no93_T11_sync_weight

end LeanLab
