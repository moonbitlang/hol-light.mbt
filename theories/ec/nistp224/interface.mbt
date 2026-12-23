// Checked-in human-readable theory interface for EC/nistp224.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/nistp224`.

///|
pub let theory_interface : String =
  #|theory "EC/nistp224"
  #|
  #|const p_224 : num
  #|const n_224 : num
  #|const SEED_224 : num
  #|const c_224 : num
  #|const b_224 : num
  #|const G_224 : option(prod(int, int))
  #|const p224_group : group(option(prod(int, int)))
  #|
  #|def p_224 = 26959946667150639794667015087019630673557916260026308143510066298881
  #|def n_224 = 26959946667150639794667015087019625940457807714424391721682722368061
  #|def SEED_224 = 1081523794096538032233653362262598443316043615173
  #|def c_224 = 9585649763196999776159690989286240671136085803543320687376622326267
  #|def b_224 = 18958286285566608000408668544493926415504680968679321075787234672564
  #|def G_224 = SOME (int_of_num 19277929113566293071110308034699488026831934219452440156649784352033, int_of_num 19926808758034470970197974370888749184205991990603949537637343198772)
  #|def p224_group = `@` (λ p224_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p224_group _v1 = weierstrass_group (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224)) (112, 50, 50, 52, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_224 = |- p_224 = 26959946667150639794667015087019630673557916260026308143510066298881
  #|thm n_224 = |- n_224 = 26959946667150639794667015087019625940457807714424391721682722368061
  #|thm SEED_224 = |- SEED_224 = 1081523794096538032233653362262598443316043615173
  #|thm c_224 = |- c_224 = 9585649763196999776159690989286240671136085803543320687376622326267
  #|thm b_224 = |- b_224 = 18958286285566608000408668544493926415504680968679321075787234672564
  #|thm G_224 = |- G_224 = SOME (int_of_num 19277929113566293071110308034699488026831934219452440156649784352033, int_of_num 19926808758034470970197974370888749184205991990603949537637343198772)
  #|thm P_224 = |- p_224 = EXP 2 224 - EXP 2 96 + 1
  #|thm PRIME_P224 = |- prime p_224
  #|thm PRIME_N224 = |- prime n_224
  #|thm SANITY_CHECK_224 = |- `==` (int_mul (int_pow (int_of_num b_224) 2) (int_of_num c_224)) (int_neg (int_of_num 27)) (int_mod (int_of_num p_224))
  #|thm p224_group = |- p224_group = weierstrass_group (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224)
  #|thm P224_GROUP = |- group_carrier p224_group = weierstrass_curve (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224) ∧ group_id p224_group = NONE[prod(int, int)] ∧ group_inv p224_group = weierstrass_neg (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224) ∧ group_mul p224_group = weierstrass_add (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224)
  #|thm NO_ROOTS_P224 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_224)) (int_of_num 0) (int_mod (int_of_num p_224))
  #|thm GENERATOR_IN_GROUP_CARRIER_224 = |- IN G_224 (group_carrier p224_group)
  #|thm GROUP_ELEMENT_ORDER_G224 = |- group_element_order p224_group G_224 = n_224
  #|thm FINITE_GROUP_CARRIER_P224 = |- FINITE (group_carrier p224_group)
  #|thm SIZE_P224_GROUP = |- HAS_SIZE (group_carrier p224_group) n_224
  #|thm P256_GROUP_ORDER = |- CARD (group_carrier p224_group) = n_224
  #|thm P224_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p224_group) ==> group_element_order p224_group P = COND (P = group_id p224_group) 1 n_224
  #|thm GENERATED_P224_GROUP = |- subgroup_generated p224_group (INSERT G_224 EMPTY[option(prod(int, int))]) = p224_group
  #|thm CYCLIC_P224_GROUP = |- cyclic_group p224_group
  #|thm ABELIAN_P224_GROUP = |- abelian_group p224_group
  #|
  #|state pair_def p_224
  #|state pair_def n_224
  #|state pair_def SEED_224
  #|state pair_def c_224
  #|state pair_def b_224
  #|state pair_def G_224
  #|state pair_def (|- p224_group = `@` (λ p224_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p224_group _v1 = weierstrass_group (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224)) (112, 50, 50, 52, 95, 103, 114, 111, 117, 112))
  #|state pair_def p224_group
  #|state spec ["p224_group"] (|- ∃ p224_group : group(option(prod(int, int))), p224_group = weierstrass_group (integer_mod_ring p_224, ring_neg (integer_mod_ring p_224) (int_of_num 3), int_of_num b_224)) => p224_group

///|
fn init {
  @theory.register_interface("EC/nistp224", theory_interface)
}
