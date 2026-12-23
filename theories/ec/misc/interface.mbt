// Checked-in human-readable theory interface for EC/misc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/misc`.

///|
pub let theory_interface : String =
  #|theory "EC/misc"
  #|
  #|thm FINITE_QUADRATIC_CURVE = |- ∀ r : ring('A), ∀ h : 'A -> 'A, integral_domain r ∧ FINITE (ring_carrier r) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A), ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_pow r y 2 = h x) (x, y))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : prod('A, 'A), ∃ x y : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_pow r y 2 = h x) (x, y))) <= 2 * CARD (ring_carrier r)
  #|thm FIELD_CHAR_NOT2 = |- ∀ f : ring('A), ∀ P : bool, field f ∧ ¬(ring_char f = 2) ∧ P <=> field f ∧ ¬num_divides (ring_char f) 2 ∧ P
  #|thm FIELD_CHAR_NOT3 = |- ∀ f : ring('A), ∀ P : bool, field f ∧ ¬(ring_char f = 3) ∧ P <=> field f ∧ ¬num_divides (ring_char f) 3 ∧ P
  #|thm FIELD_CHAR_NOT23 = |- ∀ f : ring('A), ∀ P : bool, field f ∧ ¬(ring_char f = 2) ∧ ¬(ring_char f = 3) ∧ P <=> field f ∧ ¬num_divides (ring_char f) 2 ∧ ¬num_divides (ring_char f) 3 ∧ P
  #|thm CAUCHY_GROUP_THEOREM_2 = |- ∀ G : group('A), FINITE (group_carrier G) ∧ EVEN (CARD (group_carrier G)) ==> (∃ x : 'A, IN x (group_carrier G) ∧ group_element_order G x = 2)
  #|thm GROUP_ADHOC_ORDER_UNIQUE_LEMMA = |- ∀ G : group('A), ∀ a : 'A, ∀ p : num, FINITE (group_carrier G) ∧ CARD (group_carrier G) < 3 * p ∧ (∀ x : 'A, IN x (group_carrier G) ∧ group_inv G x = x ==> x = group_id G) ∧ IN a (group_carrier G) ∧ group_element_order G a = p ==> HAS_SIZE (group_carrier G) p
  #|thm SYMMETRY_LEMMA = |- ∀ P : 'A -> bool, ∀ eq : 'A -> 'A -> bool, ∀ add : 'A -> 'A -> 'A, (∀ x y : 'A, P x ∧ P y ∧ eq x y ==> eq y x) ∧ (∀ x y : 'A, P x ∧ P y ==> P (add x y)) ∧ (∀ x y : 'A, P x ∧ P y ==> add x y = add y x) ∧ (∀ x y z : 'A, P x ∧ P y ∧ P z ∧ (eq x y ∨ eq (add x y) z) ==> add x (add y z) = add (add x y) z) ∧ (∀ x y z : 'A, P x ∧ P y ∧ P z ∧ ¬eq x y ∧ ¬eq y z ∧ ¬eq x z ∧ ¬eq (add x y) z ∧ ¬eq (add y z) x ==> add x (add y z) = add (add x y) z) ==> (∀ x y z : 'A, P x ∧ P y ∧ P z ==> add x (add y z) = add (add x y) z)
  #|thm ASSOCIATIVITY_LEMMA = |- ∀ P : 'A -> bool, ∀ add : 'A -> 'A -> 'A, ∀ neg : 'A -> 'A, ∀ id : 'A, P id ∧ (∀ x : 'A, P x ==> P (neg x)) ∧ (∀ x y : 'A, P x ∧ P y ==> P (add x y)) ∧ (∀ x : 'A, P x ==> add id x = x) ∧ (∀ x : 'A, P x ==> add (neg x) x = id) ∧ (∀ x y : 'A, P x ∧ P y ==> add x y = add y x) ∧ (∀ x : 'A, P x ==> neg (neg x) = x) ∧ (∀ x y : 'A, P x ∧ P y ==> neg (add x y) = add (neg x) (neg y)) ∧ (∀ x y : 'A, P x ∧ P y ==> add x (add x y) = add (add x x) y) ∧ (∀ x y : 'A, P x ∧ P y ==> add (neg x) (add x y) = y) ∧ (∀ x y z u v : 'A, P x ∧ P y ∧ P z ∧ P u ∧ P v ==> ¬(x = id) ∧ ¬(y = id) ∧ ¬(z = id) ∧ ¬(u = id) ∧ ¬(v = id) ∧ ¬(y = x ∨ y = neg x) ∧ ¬(z = y ∨ z = neg y) ∧ ¬(z = x ∨ z = neg x) ∧ ¬(z = u ∨ z = neg u) ∧ ¬(x = v ∨ x = neg v) ==> add x y = u ∧ add y z = v ==> add x v = add u z) ==> (∀ x y z : 'A, P x ∧ P y ∧ P z ==> add x (add y z) = add (add x y) z)
  #|thm INTEGER_MOD_RING_ROOT_EXISTS = |- ∀ n a k : num, (∃ b : int, IN b (ring_carrier (integer_mod_ring n)) ∧ ring_pow (integer_mod_ring n) b k = int_of_num a) <=> (n = 0 ∨ a < n) ∧ (∃ b : num, `==` (EXP b k) a (num_mod n))

///|
fn init {
  @theory.register_interface("EC/misc", theory_interface)
}
