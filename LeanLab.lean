import Lean

namespace LeanLab

theorem addition_commutative (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

/-- No.92, Theorem 4: arithmetic step only, conditional on the slot bound.
    Bool occupancy flags encode the paper's 0/1 endpoint occupancies. -/
theorem no92_slot_bound_arithmetic (n M : Nat) (a b : Bool)
    (hn : 2 ≤ n) (hM : M ≤ n - 2) :
    max (2 - (if a = b then 0 else 1))
      (2 * M + (if a = b then 0 else 1) +
        (if a = false ∧ b = false then 2 else 0)) ≤ 2 * n - 2 := by
  cases a <;> cases b <;> simp <;> omega

#print axioms addition_commutative
#print axioms no92_slot_bound_arithmetic

/-- No.92, Theorem 4: local slot bound for a nonsingleton child. -/
theorem no92_child_slot_bound (nv e x y : Nat)
    (hn : 2 ≤ nv) (he : e ≤ 2 * nv - 2) :
    (e - x - y) / 2 ≤ nv - 1 := by
  omega

/-- Positive group sizes: subtracting one per child removes one per list entry. -/
theorem no92_group_sum_identity (ns : List Nat)
    (hpos : ∀ v ∈ ns, 1 ≤ v) :
    (ns.map (fun v => v - 1)).sum + ns.length = ns.sum := by
  induction ns with
  | nil => simp
  | cons v vs ih =>
    have hv : 1 ≤ v := hpos v (by simp)
    have hvs : ∀ w ∈ vs, 1 ≤ w := by
      intro w hw
      exact hpos w (by simp [hw])
    have hi := ih hvs
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

/-- No.92, Theorem 4: each nonempty child group excludes the root
    and at least one child from the adjusted sum. -/
theorem no92_group_size_bound (n : Nat) (ns : List Nat)
    (hpos : ∀ v ∈ ns, 1 ≤ v) (hne : ns ≠ [])
    (hsize : ns.sum + 1 ≤ n) :
    (ns.map (fun v => v - 1)).sum ≤ n - 2 := by
  have hsum := no92_group_sum_identity ns hpos
  have hlen : 1 ≤ ns.length := by
    cases ns with
    | nil => exact False.elim (hne rfl)
    | cons v vs => simp
  omega

#print axioms no92_child_slot_bound
#print axioms no92_group_sum_identity
#print axioms no92_group_size_bound

/-- The sum of local slot demands plus the number of children is
    bounded by the sum of their sizes. Each pair is (size, slots). -/
theorem no92_group_slot_sum (ps : List (Nat × Nat))
    (h : ∀ p ∈ ps, 1 ≤ p.1 ∧ p.2 ≤ p.1 - 1) :
    (ps.map Prod.snd).sum + ps.length ≤ (ps.map Prod.fst).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    have hp := h p (by simp)
    have ht : ∀ q ∈ ps, 1 ≤ q.1 ∧ q.2 ≤ q.1 - 1 := by
      intro q hq
      exact h q (by simp [hq])
    have hi := ih ht
    simp only [List.map_cons, List.sum_cons, List.length_cons]
    omega

theorem no92_group_slot_total_bound (n : Nat) (ps : List (Nat × Nat))
    (hn : 2 ≤ n)
    (h : ∀ p ∈ ps, 1 ≤ p.1 ∧ p.2 ≤ p.1 - 1)
    (hs : (ps.map Prod.fst).sum + 1 ≤ n) :
    (ps.map Prod.snd).sum ≤ n - 2 := by
  cases ps with
  | nil => simp
  | cons p ps =>
    have hb := no92_group_slot_sum (p :: ps) h
    simp only [List.length_cons] at hb
    omega

/-- The maximum slot demand of a list of groups, with empty maximum zero. -/
theorem no92_max_slot_bound (B : Nat) (ms : List Nat)
    (h : ∀ m ∈ ms, m ≤ B) : ms.foldr max 0 ≤ B := by
  induction ms with
  | nil => simp
  | cons m ms ih =>
    have hm := h m (by simp)
    have ht : ∀ k ∈ ms, k ≤ B := by
      intro k hk
      exact h k (by simp [hk])
    have hi := ih ht
    simp only [List.foldr_cons]
    exact max_le hm hi

/-- Composition of the arithmetic bounds for the paper's recurrence.
    The graph-derived size and local demand conditions remain assumptions. -/
theorem no92_recurrence_bound_from_groups
    (n : Nat) (a b : Bool) (groups : List (List (Nat × Nat)))
    (hn : 2 ≤ n)
    (hlocal : ∀ g ∈ groups, ∀ p ∈ g, 1 ≤ p.1 ∧ p.2 ≤ p.1 - 1)
    (hsize : ∀ g ∈ groups, (g.map Prod.fst).sum + 1 ≤ n) :
    let M := (groups.map (fun g => (g.map Prod.snd).sum)).foldr max 0
    max (2 - (if a = b then 0 else 1))
      (2 * M + (if a = b then 0 else 1) +
        (if a = false ∧ b = false then 2 else 0)) ≤ 2 * n - 2 := by
  have hg : ∀ m ∈ groups.map (fun g => (g.map Prod.snd).sum), m ≤ n - 2 := by
    intro m hm
    rcases List.mem_map.mp hm with ⟨g, hg, rfl⟩
    exact no92_group_slot_total_bound n g hn (hlocal g hg) (hsize g hg)
  exact no92_slot_bound_arithmetic n _ a b hn (no92_max_slot_bound _ _ hg)

#print axioms no92_group_slot_sum
#print axioms no92_group_slot_total_bound
#print axioms no92_max_slot_bound
#print axioms no92_recurrence_bound_from_groups

end LeanLab
