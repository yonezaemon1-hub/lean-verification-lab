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

end LeanLab
