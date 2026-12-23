// Checked-in human-readable theory interface for EC/nistp192.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/nistp192`.

///|
pub let theory_interface : String =
  #|theory "EC/nistp192"
  #|
  #|const p_192 : num
  #|const n_192 : num
  #|const SEED_192 : num
  #|const c_192 : num
  #|const b_192 : num
  #|const G_192 : option(prod(int, int))
  #|const p192_group : group(option(prod(int, int)))
  #|
  #|def p_192 = 6277101735386680763835789423207666416083908700390324961279
  #|def n_192 = 6277101735386680763835789423176059013767194773182842284081
  #|def SEED_192 = 275585503993527016686210752207080241786546919125
  #|def c_192 = 1191689908718309326471930603292001425137626342642504031845
  #|def b_192 = 2455155546008943817740293915197451784769108058161191238065
  #|def G_192 = SOME (int_of_num 602046282375688656758213480587526111916698976636884684818, int_of_num 174050332293622031404857552280219410364023488927386650641)
  #|def p192_group = `@` (λ p192_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p192_group _v1 = weierstrass_group (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192)) (112, 49, 57, 50, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_192 = |- p_192 = 6277101735386680763835789423207666416083908700390324961279
  #|thm n_192 = |- n_192 = 6277101735386680763835789423176059013767194773182842284081
  #|thm SEED_192 = |- SEED_192 = 275585503993527016686210752207080241786546919125
  #|thm c_192 = |- c_192 = 1191689908718309326471930603292001425137626342642504031845
  #|thm b_192 = |- b_192 = 2455155546008943817740293915197451784769108058161191238065
  #|thm G_192 = |- G_192 = SOME (int_of_num 602046282375688656758213480587526111916698976636884684818, int_of_num 174050332293622031404857552280219410364023488927386650641)
  #|thm P_192 = |- p_192 = EXP 2 192 - EXP 2 64 - 1
  #|thm PRIME_P192 = |- prime p_192
  #|thm PRIME_N192 = |- prime n_192
  #|thm SANITY_CHECK_192 = |- `==` (int_mul (int_pow (int_of_num b_192) 2) (int_of_num c_192)) (int_neg (int_of_num 27)) (int_mod (int_of_num p_192))
  #|thm p192_group = |- p192_group = weierstrass_group (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192)
  #|thm P192_GROUP = |- group_carrier p192_group = weierstrass_curve (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192) ∧ group_id p192_group = NONE[prod(int, int)] ∧ group_inv p192_group = weierstrass_neg (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192) ∧ group_mul p192_group = weierstrass_add (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192)
  #|thm NO_ROOTS_P192 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_192)) (int_of_num 0) (int_mod (int_of_num p_192))
  #|thm GENERATOR_IN_GROUP_CARRIER_192 = |- IN G_192 (group_carrier p192_group)
  #|thm GROUP_ELEMENT_ORDER_G192 = |- group_element_order p192_group G_192 = n_192
  #|thm FINITE_GROUP_CARRIER_P192 = |- FINITE (group_carrier p192_group)
  #|thm SIZE_P192_GROUP = |- HAS_SIZE (group_carrier p192_group) n_192
  #|thm P192_GROUP_ORDER = |- CARD (group_carrier p192_group) = n_192
  #|thm P192_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p192_group) ==> group_element_order p192_group P = COND (P = group_id p192_group) 1 n_192
  #|thm GENERATED_P192_GROUP = |- subgroup_generated p192_group (INSERT G_192 EMPTY[option(prod(int, int))]) = p192_group
  #|thm CYCLIC_P192_GROUP = |- cyclic_group p192_group
  #|thm ABELIAN_P192_GROUP = |- abelian_group p192_group
  #|
  #|state pair_def p_192
  #|state pair_def n_192
  #|state pair_def SEED_192
  #|state pair_def c_192
  #|state pair_def b_192
  #|state pair_def G_192
  #|state pair_def (|- p192_group = `@` (λ p192_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p192_group _v1 = weierstrass_group (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192)) (112, 49, 57, 50, 95, 103, 114, 111, 117, 112))
  #|state pair_def p192_group
  #|state spec ["p192_group"] (|- ∃ p192_group : group(option(prod(int, int))), p192_group = weierstrass_group (integer_mod_ring p_192, ring_neg (integer_mod_ring p_192) (int_of_num 3), int_of_num b_192)) => p192_group

///|
fn init {
  @theory.register_interface("EC/nistp192", theory_interface)
}
