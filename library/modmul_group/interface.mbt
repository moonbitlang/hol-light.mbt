// Checked-in human-readable theory interface for Library/modmul_group.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/modmul_group`.

///|
pub let theory_interface : String =
  #|theory "Library/modmul_group"
  #|
  #|const modmul_group : num -> group(num)
  #|
  #|def modmul_group = (λ _v1 : num, COND (_v1 <= 1) (singleton_group 1) (group (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (m < _v1 ∧ num_coprime (m, _v1)) m), 1, inverse_mod _v1, λ a b : num, MOD (a * b) _v1)))
  #|
  #|thm MULT_EQ_2 = |- ∀ m n : num, m * n = 2 <=> m = 1 ∧ n = 2 ∨ m = 2 ∧ n = 1
  #|thm modmul_group = |- ∀ n : num, modmul_group n = COND (n <= 1) (singleton_group 1) (group (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (m < n ∧ num_coprime (m, n)) m), 1, inverse_mod n, λ a b : num, MOD (a * b) n))
  #|thm MODMUL_GROUP = |- (∀ n : num, group_carrier (modmul_group n) = COND (n <= 1) (INSERT 1 EMPTY[num]) (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (m < n ∧ num_coprime (m, n)) m))) ∧ (∀ n : num, group_id (modmul_group n) = 1) ∧ (∀ n : num, group_inv (modmul_group n) = inverse_mod n) ∧ (∀ n : num, group_mul (modmul_group n) = COND (n <= 1) (λ a b : num, 1) (λ a b : num, MOD (a * b) n))
  #|thm FINITE_MODMUL_GROUP = |- ∀ n : num, FINITE (group_carrier (modmul_group n))
  #|thm ORDER_MODMUL_GROUP = |- ∀ n : num, CARD (group_carrier (modmul_group n)) = COND (n = 0) 1 (phi n)
  #|thm HAS_SIZE_MODMUL_GROUP = |- ∀ n : num, ¬(n = 0) ==> HAS_SIZE (group_carrier (modmul_group n)) (phi n)
  #|thm ABELIAN_MODMUL_GROUP = |- ∀ n : num, abelian_group (modmul_group n)
  #|thm TRIVIAL_MODMUL_GROUP = |- ∀ n : num, trivial_group (modmul_group n) <=> n <= 2
  #|thm GROUP_HOMOMORPHISM_PROD_MODMUL_GROUP = |- ∀ m n : num, 2 <= m ∧ 2 <= n ==> group_homomorphism (modmul_group (m * n), prod_group (modmul_group m) (modmul_group n)) (λ a : num, (MOD a m, MOD a n))
  #|thm GROUP_ISOMORPHISM_PROD_MODMUL_GROUP = |- ∀ m n : num, 2 <= m ∧ 2 <= n ∧ num_coprime (m, n) ==> group_isomorphism (modmul_group (m * n), prod_group (modmul_group m) (modmul_group n)) (λ a : num, (MOD a m, MOD a n))
  #|thm ISOMORPHIC_GROUP_MODMUL_GROUP = |- ∀ m n : num, num_coprime (m, n) ==> isomorphic_group (prod_group (modmul_group m) (modmul_group n)) (modmul_group (m * n))
  #|thm GROUP_POW_MODMUL_GROUP = |- ∀ n a k : num, group_pow (modmul_group n) a k = COND (n <= 1) 1 (MOD (EXP a k) n)
  #|thm GROUP_ELEMENT_ORDER_MODMUL_GROUP = |- ∀ n a : num, IN a (group_carrier (modmul_group n)) ==> group_element_order (modmul_group n) a = order n a
  #|thm CYCLIC_MODMUL_GROUP = |- ∀ n : num, cyclic_group (modmul_group n) <=> n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ (n = EXP p k ∨ n = 2 * EXP p k))
  #|
  #|state pair_def modmul_group

///|
fn init {
  @theory.register_interface("Library/modmul_group", theory_interface)
}
