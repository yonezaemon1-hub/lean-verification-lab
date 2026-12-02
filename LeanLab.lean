module

public import Mathlib.Combinatorics.SimpleGraph.Basic

public section

namespace LeanLab

theorem addition_commutative (a b : Nat) : a + b = b + a := by
  exact Nat.add_comm a b

theorem adjacency_symmetric {V : Type} (G : SimpleGraph V) (u v : V)
    (h : G.Adj u v) : G.Adj v u := by
  exact h.symm

#print axioms addition_commutative
#print axioms adjacency_symmetric

end LeanLab
