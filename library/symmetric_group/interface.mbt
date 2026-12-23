// Checked-in human-readable theory interface for Library/symmetric_group.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/symmetric_group`.

///|
pub let theory_interface : String =
  #|theory "Library/symmetric_group"
  #|
  #|const symmetric_group : ('A -> bool) -> group('A -> 'A)
  #|
  #|def symmetric_group['A] = (λ _v1 : 'A -> bool, group (GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p _v1) p), I['A], inverse['A, 'A], o['A, 'A, 'A]))
  #|
  #|thm symmetric_group = |- ∀ s : 'A -> bool, symmetric_group s = group (GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) p), I['A], inverse['A, 'A], o['A, 'A, 'A])
  #|thm SYMMETRIC_GROUP = |- (∀ s : 'A -> bool, group_carrier (symmetric_group s) = GSPEC (λ `GEN%PVAR%1` : 'A -> 'A, ∃ p : 'A -> 'A, SETSPEC `GEN%PVAR%1` (permutes p s) p)) ∧ (∀ s : 'A -> bool, group_id (symmetric_group s) = I['A]) ∧ (∀ s : 'A -> bool, group_inv (symmetric_group s) = inverse['A, 'A]) ∧ (∀ s : 'A -> bool, group_mul (symmetric_group s) = o['A, 'A, 'A])
  #|thm FINITE_SYMMETRIC_GROUP = |- ∀ s : 'A -> bool, FINITE s ==> FINITE (group_carrier (symmetric_group s))
  #|thm CARD_SYMMETRIC_GROUP = |- ∀ s : 'A -> bool, FINITE s ==> CARD (group_carrier (symmetric_group s)) = FACT (CARD s)
  #|thm SYMMETRIC_GROUP_MUL = |- ∀ s : 'A -> bool, ∀ p q : 'A -> 'A, group_mul (symmetric_group s) p q = o p q
  #|thm SYMMETRIC_GROUP_INV = |- ∀ s : 'A -> bool, ∀ p : 'A -> 'A, group_inv (symmetric_group s) p = inverse p
  #|thm SYMMETRIC_GROUP_ID = |- ∀ s : 'A -> bool, group_id (symmetric_group s) = I['A]
  #|thm SWAP_IN_SYMMETRIC_GROUP = |- ∀ s : 'A -> bool, ∀ a b : 'A, IN a s ∧ IN b s ==> IN (swap (a, b)) (group_carrier (symmetric_group s))
  #|thm THREE_CYCLE_IN_SYMMETRIC = |- ∀ s : 'A -> bool, ∀ a b c : 'A, IN a s ∧ IN b s ∧ IN c s ∧ ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> IN (three_cycle a b c) (group_carrier (symmetric_group s))
  #|thm CAYLEY_THEOREM_EXPLICIT = |- ∀ G : group('A), group_monomorphism (G, symmetric_group (group_carrier G)) (λ a x : 'A, COND (IN x (group_carrier G)) (group_mul G a x) x)
  #|thm CAYLEY_THEOREM = |- ∀ G : group('A), ∃ h : ('A -> 'A) -> bool, subgroup_of h (symmetric_group (group_carrier G)) ∧ isomorphic_group (subgroup_generated (symmetric_group (group_carrier G)) h) G
  #|thm SYMMETRIC_GROUP_ACTION = |- ∀ s : 'A -> bool, group_action (symmetric_group s) s (λ f : 'A -> 'A, λ x : 'A, f x)
  #|thm CHAIN_STEP_THREE_CYCLES_GEN = |- ∀ s : 'A -> bool, ∀ H : group('A -> 'A), ∀ n : ('A -> 'A) -> bool, 5 <= CARD s ∧ FINITE s ∧ normal_subgroup_of n H ∧ abelian_group (quotient_group H n) ∧ group_mul H = o['A, 'A, 'A] ∧ group_inv H = inverse['A, 'A] ∧ (∀ a b c : 'A, IN a s ∧ IN b s ∧ IN c s ∧ ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> IN (three_cycle a b c) (group_carrier H)) ==> (∀ a b c : 'A, IN a s ∧ IN b s ∧ IN c s ∧ ¬(a = b) ∧ ¬(b = c) ∧ ¬(a = c) ==> IN (three_cycle a b c) n)
  #|thm NOT_SOLVABLE_SYMMETRIC_GROUP = |- ∀ s : 'A -> bool, FINITE s ∧ 5 <= CARD s ==> ¬solvable_group (symmetric_group s)
  #|thm POINT_TRANSPOSITIONS_GENERATE_ALL = |- ∀ s : 'A -> bool, ∀ a : 'A, ∀ h : ('A -> 'A) -> bool, IN a s ∧ subgroup_of h (symmetric_group s) ∧ (∀ x : 'A, IN x s ∧ ¬(x = a) ==> IN (swap (a, x)) h) ==> (∀ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ==> IN (swap (x, y)) h)
  #|thm RESTRICT_SYMMETRIC_GROUP_HOMOMORPHISM = |- ∀ s t : 'A -> bool, ∀ h : ('A -> 'A) -> bool, FINITE t ∧ SUBSET t s ∧ subgroup_of h (symmetric_group s) ∧ (∀ f : 'A -> 'A, IN f h ==> IMAGE f t = t) ==> group_homomorphism (subgroup_generated (symmetric_group s) h, symmetric_group t) (λ f : 'A -> 'A, λ x : 'A, COND (IN x t) (f x) x)
  #|thm SUBGROUP_RESTRICT_PERMUTES = |- ∀ s t : 'A -> bool, ∀ h : ('A -> 'A) -> bool, SUBSET t s ∧ subgroup_of h (symmetric_group s) ==> subgroup_of (INTER h (group_carrier (symmetric_group t))) (symmetric_group t)
  #|thm ALL_TRANSPOSITIONS_GENERATE_SYMMETRIC = |- ∀ s : 'A -> bool, ∀ h : ('A -> 'A) -> bool, FINITE s ∧ subgroup_of h (symmetric_group s) ∧ (∀ a b : 'A, IN a s ∧ IN b s ∧ ¬(a = b) ==> IN (swap (a, b)) h) ==> SUBSET (group_carrier (symmetric_group s)) h
  #|thm SYMMETRIC_GROUP_POW = |- ∀ s t : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ n : num, group_pow (symmetric_group s) sigma n = group_pow (symmetric_group t) sigma n
  #|thm SYMMETRIC_GROUP_POW_IN = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ n : num, ∀ a : 'A, permutes sigma s ∧ IN a s ==> IN (group_pow (symmetric_group s) sigma n a) s
  #|thm PRIME_ORDER_PERM_NO_FIXPOINT = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ a : 'A, FINITE s ∧ prime (CARD s) ∧ permutes sigma s ∧ group_element_order (symmetric_group s) sigma = CARD s ∧ IN a s ==> ¬(sigma a = a)
  #|thm PRIME_ORDER_POW_PERM = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ d : num, FINITE s ∧ prime (CARD s) ∧ permutes sigma s ∧ group_element_order (symmetric_group s) sigma = CARD s ∧ 0 < d ∧ d < CARD s ==> group_element_order (symmetric_group s) (group_pow (symmetric_group s) sigma d) = CARD s
  #|thm PRIME_ORDER_PERM_ORBIT = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ a x : 'A, FINITE s ∧ prime (CARD s) ∧ permutes sigma s ∧ group_element_order (symmetric_group s) sigma = CARD s ∧ IN a s ∧ IN x s ==> (∃ k : num, k < CARD s ∧ group_pow (symmetric_group s) sigma k a = x)
  #|thm SWAP_CONJUGATE_IN_SUBGROUP = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ a b : 'A, ∀ h : ('A -> 'A) -> bool, ∀ k : num, FINITE s ∧ subgroup_of h (symmetric_group s) ∧ permutes sigma s ∧ IN sigma h ∧ IN (swap (a, b)) h ∧ IN a s ∧ IN b s ==> IN (swap (group_pow (symmetric_group s) sigma k a, group_pow (symmetric_group s) sigma k b)) h
  #|thm TRANSPOSITION_PCYCLE_GENERATES = |- ∀ s : 'A -> bool, ∀ sigma : 'A -> 'A, ∀ a b : 'A, ∀ h : ('A -> 'A) -> bool, FINITE s ∧ prime (CARD s) ∧ subgroup_of h (symmetric_group s) ∧ IN sigma h ∧ group_element_order (symmetric_group s) sigma = CARD s ∧ IN (swap (a, b)) h ∧ IN a s ∧ IN b s ∧ ¬(a = b) ==> SUBSET (group_carrier (symmetric_group s)) h
  #|thm TRANSITIVE_TRANSPOSITION_GENERATES_SYMMETRIC = |- ∀ s : 'A -> bool, ∀ a b : 'A, ∀ h : ('A -> 'A) -> bool, FINITE s ∧ prime (CARD s) ∧ subgroup_of h (symmetric_group s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> (∃ sigma : 'A -> 'A, IN sigma h ∧ sigma x = y)) ∧ IN (swap (a, b)) h ∧ IN a s ∧ IN b s ∧ ¬(a = b) ==> SUBSET (group_carrier (symmetric_group s)) h
  #|
  #|state pair_def symmetric_group

///|
fn init {
  @theory.register_interface("Library/symmetric_group", theory_interface)
}
