# No.92 — arithmetic pilot (NOT a proof of the full theorem)

Source: Research No.92, publication v1.0, No92.md
https://github.com/yonezaemon1-hub/no92-root-toggling-independent-set-reconfiguration/blob/main/No92.md
Source Git blob: 02fa6aa0dbb6083b5af0b08c73b797fbe8fbde9b

Theorem 1/3 gives the recurrence for unequal restrictions.
Theorem 4 derives the sharp diameter bound from M <= n-2 for n >= 2.
The Lean declaration no92_slot_bound_arithmetic formalizes only the final
arithmetic inequality, using natural numbers n, M and Boolean endpoint
occupancies a, b. The antecedent M <= n-2 is assumed, not proved.
Equal restrictions, the graph model, scheduling, slot bound, connectivity,
path sharpness, and complexity are not formalized in this pilot.
The initial rfl tactic is deliberately incorrect to test log-driven repair.
No original research repository is modified.

## Extension 2
Theorem 4 local slot bound: for a nonsingleton child assume its inductive demand bound e <= 2*nv-2; then (e-x-y)/2 <= nv-1. The slot expression uses truncated Nat subtraction, agreeing with the paper on the domain e >= x+y. The group bound uses a nonempty list of positive subtree sizes whose sum plus the root is <= n. This formalizes the size arithmetic only, not the graph-derived premises, singleton case, or group maximum. The first pilot's statement remains unchanged.

## Extension 3
Added four declarations composing the numeric bounds for Theorem 4. Each child is represented by a pair (subtree size, slot demand). The local slot and subtree disjointness/size hypotheses are assumed, and maximum is folded from zero. The composed result bounds the recurrence expression, not the independently defined graph distance. This does not prove the full paper theorem or its sharpness.
