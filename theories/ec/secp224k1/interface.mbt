// Checked-in human-readable theory interface for EC/secp224k1.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/secp224k1`.

///|
pub let theory_interface : String =
  #|theory "EC/secp224k1"
  #|
  #|const p_224k1 : num
  #|const n_224k1 : num
  #|const G_224K1 : option(prod(int, int))
  #|const p224k1_group : group(option(prod(int, int)))
  #|
  #|def p_224k1 = `@` (λ p_224k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_224k1 _v1 = 26959946667150639794667015087019630673637144422540572481099315275117) (112, 95, 50, 50, 52, 107, 49)
  #|def n_224k1 = `@` (λ n_224k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_224k1 _v1 = 26959946667150639794667015087019640346510327083120074548994958668279) (110, 95, 50, 50, 52, 107, 49)
  #|def G_224K1 = `@` (λ G_224K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_224K1 _v1 = SOME (int_of_num 16983810465656793445178183341822322175883642221536626637512293983324, int_of_num 13272896753306862154536785447615077600479862871316829862783613755813)) (71, 95, 50, 50, 52, 75, 49)
  #|def p224k1_group = `@` (λ p224k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p224k1_group _v1 = weierstrass_group (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5)) (112, 50, 50, 52, 107, 49, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_224k1 = |- p_224k1 = 26959946667150639794667015087019630673637144422540572481099315275117
  #|thm n_224k1 = |- n_224k1 = 26959946667150639794667015087019640346510327083120074548994958668279
  #|thm G_224K1 = |- G_224K1 = SOME (int_of_num 16983810465656793445178183341822322175883642221536626637512293983324, int_of_num 13272896753306862154536785447615077600479862871316829862783613755813)
  #|thm P_224K1 = |- p_224k1 = EXP 2 224 - EXP 2 32 - 6803
  #|thm P_224K1_ALT = |- p_224k1 = EXP 2 224 - EXP 2 32 - EXP 2 12 - EXP 2 11 - EXP 2 9 - EXP 2 7 - EXP 2 4 - 2 - 1
  #|thm PRIME_P224K1 = |- prime p_224k1
  #|thm PRIME_N224K1 = |- prime n_224k1
  #|thm p224k1_group = |- p224k1_group = weierstrass_group (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5)
  #|thm P224K1_GROUP = |- group_carrier p224k1_group = weierstrass_curve (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5) ∧ group_id p224k1_group = NONE[prod(int, int)] ∧ group_inv p224k1_group = weierstrass_neg (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5) ∧ group_mul p224k1_group = weierstrass_add (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5)
  #|thm NO_ROOTS_224K1 = |- ∀ x : int, ¬`==` (int_add (int_pow x 3) (int_of_num 5)) (int_of_num 0) (int_mod (int_of_num p_224k1))
  #|thm GENERATOR_IN_GROUP_CARRIER_224K1 = |- IN G_224K1 (group_carrier p224k1_group)
  #|thm GROUP_ELEMENT_ORDER_G224K1 = |- group_element_order p224k1_group G_224K1 = n_224k1
  #|thm FINITE_GROUP_CARRIER_P224K1 = |- FINITE (group_carrier p224k1_group)
  #|thm SIZE_P224K1_GROUP = |- HAS_SIZE (group_carrier p224k1_group) n_224k1
  #|thm P224K1_GROUP_ORDER = |- CARD (group_carrier p224k1_group) = n_224k1
  #|thm P224K1_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p224k1_group) ==> group_element_order p224k1_group P = COND (P = group_id p224k1_group) 1 n_224k1
  #|thm GENERATED_P224K1_GROUP = |- subgroup_generated p224k1_group (INSERT G_224K1 EMPTY[option(prod(int, int))]) = p224k1_group
  #|thm CYCLIC_P224K1_GROUP = |- cyclic_group p224k1_group
  #|thm ABELIAN_P224K1_GROUP = |- abelian_group p224k1_group
  #|
  #|state pair_def (|- p_224k1 = `@` (λ p_224k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_224k1 _v1 = 26959946667150639794667015087019630673637144422540572481099315275117) (112, 95, 50, 50, 52, 107, 49))
  #|state pair_def p_224k1
  #|state pair_def (|- n_224k1 = `@` (λ n_224k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_224k1 _v1 = 26959946667150639794667015087019640346510327083120074548994958668279) (110, 95, 50, 50, 52, 107, 49))
  #|state pair_def n_224k1
  #|state pair_def (|- G_224K1 = `@` (λ G_224K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_224K1 _v1 = SOME (int_of_num 16983810465656793445178183341822322175883642221536626637512293983324, int_of_num 13272896753306862154536785447615077600479862871316829862783613755813)) (71, 95, 50, 50, 52, 75, 49))
  #|state pair_def G_224K1
  #|state pair_def (|- p224k1_group = `@` (λ p224k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p224k1_group _v1 = weierstrass_group (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5)) (112, 50, 50, 52, 107, 49, 95, 103, 114, 111, 117, 112))
  #|state pair_def p224k1_group
  #|state spec ["p_224k1"] (|- ∃ p_224k1 : num, p_224k1 = 26959946667150639794667015087019630673637144422540572481099315275117) => p_224k1
  #|state spec ["n_224k1"] (|- ∃ n_224k1 : num, n_224k1 = 26959946667150639794667015087019640346510327083120074548994958668279) => n_224k1
  #|state spec ["G_224K1"] (|- ∃ G_224K1 : option(prod(int, int)), G_224K1 = SOME (int_of_num 16983810465656793445178183341822322175883642221536626637512293983324, int_of_num 13272896753306862154536785447615077600479862871316829862783613755813)) => G_224K1
  #|state spec ["p224k1_group"] (|- ∃ p224k1_group : group(option(prod(int, int))), p224k1_group = weierstrass_group (integer_mod_ring p_224k1, int_of_num 0, int_of_num 5)) => p224k1_group

///|
fn init {
  @theory.register_interface("EC/secp224k1", theory_interface)
}
