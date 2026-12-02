namespace LeanLab

theorem addition_commutative (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

#print axioms addition_commutative


theorem deliberatelyInvalid : (0 : Nat) = 1 := by
  rfl

end LeanLab
