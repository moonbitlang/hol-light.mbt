// Checked-in human-readable theory interface for EC/nistp256.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/nistp256`.

///|
pub let theory_interface : String =
  #|theory "EC/nistp256"
  #|
  #|const p_256 : num
  #|const n_256 : num
  #|const SEED_256 : num
  #|const c_256 : num
  #|const b_256 : num
  #|const G_256 : option(prod(int, int))
  #|const nistp256 : prod(ring(int), prod(int, int))
  #|const p256_group : group(option(prod(int, int)))
  #|
  #|def p_256 = 115792089210356248762697446949407573530086143415290314195533631308867097853951
  #|def n_256 = 115792089210356248762697446949407573529996955224135760342422259061068512044369
  #|def SEED_256 = 1122468115042657169822351801880191947498376363664
  #|def c_256 = 57436011470200155964173534038266061871440426244159038175955947309464595790349
  #|def b_256 = 41058363725152142129326129780047268409114441015993725554835256314039467401291
  #|def G_256 = SOME (int_of_num 48439561293906451759052585252797914202762949526041747995844080717082404635286, int_of_num 36134250956749795798585127919587881956611106672985015071877198253568414405109)
  #|def nistp256 = `@` (λ nistp256 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp256 _v1 = (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) (110, 105, 115, 116, 112, 50, 53, 54)
  #|def p256_group = `@` (λ p256_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p256_group _v1 = weierstrass_group (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) (112, 50, 53, 54, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_256 = |- p_256 = 115792089210356248762697446949407573530086143415290314195533631308867097853951
  #|thm n_256 = |- n_256 = 115792089210356248762697446949407573529996955224135760342422259061068512044369
  #|thm SEED_256 = |- SEED_256 = 1122468115042657169822351801880191947498376363664
  #|thm c_256 = |- c_256 = 57436011470200155964173534038266061871440426244159038175955947309464595790349
  #|thm b_256 = |- b_256 = 41058363725152142129326129780047268409114441015993725554835256314039467401291
  #|thm G_256 = |- G_256 = SOME (int_of_num 48439561293906451759052585252797914202762949526041747995844080717082404635286, int_of_num 36134250956749795798585127919587881956611106672985015071877198253568414405109)
  #|thm nistp256 = |- nistp256 = (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)
  #|thm P_256 = |- p_256 = EXP 2 256 - EXP 2 224 + (EXP 2 192 + (EXP 2 96 - 1))
  #|thm PRIME_P256 = |- prime p_256
  #|thm PRIME_N256 = |- prime n_256
  #|thm SANITY_CHECK_256 = |- `==` (int_mul (int_pow (int_of_num b_256) 2) (int_of_num c_256)) (int_neg (int_of_num 27)) (int_mod (int_of_num p_256))
  #|thm p256_group = |- p256_group = weierstrass_group (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)
  #|thm P256_GROUP = |- group_carrier p256_group = weierstrass_curve (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256) ∧ group_id p256_group = NONE[prod(int, int)] ∧ group_inv p256_group = weierstrass_neg (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256) ∧ group_mul p256_group = weierstrass_add (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)
  #|thm NO_ROOTS_P256 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_256)) (int_of_num 0) (int_mod (int_of_num p_256))
  #|thm GENERATOR_IN_GROUP_CARRIER_256 = |- IN G_256 (group_carrier p256_group)
  #|thm GROUP_ELEMENT_ORDER_G256 = |- group_element_order p256_group G_256 = n_256
  #|thm FINITE_GROUP_CARRIER_P256 = |- FINITE (group_carrier p256_group)
  #|thm SIZE_P256_GROUP = |- HAS_SIZE (group_carrier p256_group) n_256
  #|thm P256_GROUP_ORDER = |- CARD (group_carrier p256_group) = n_256
  #|thm P256_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p256_group) ==> group_element_order p256_group P = COND (P = group_id p256_group) 1 n_256
  #|thm GENERATED_P256_GROUP = |- subgroup_generated p256_group (INSERT G_256 EMPTY[option(prod(int, int))]) = p256_group
  #|thm CYCLIC_P256_GROUP = |- cyclic_group p256_group
  #|thm ABELIAN_P256_GROUP = |- abelian_group p256_group
  #|
  #|state pair_def p_256
  #|state pair_def n_256
  #|state pair_def SEED_256
  #|state pair_def c_256
  #|state pair_def b_256
  #|state pair_def G_256
  #|state pair_def (|- nistp256 = `@` (λ nistp256 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp256 _v1 = (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) (110, 105, 115, 116, 112, 50, 53, 54))
  #|state pair_def nistp256
  #|state pair_def (|- p256_group = `@` (λ p256_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p256_group _v1 = weierstrass_group (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) (112, 50, 53, 54, 95, 103, 114, 111, 117, 112))
  #|state pair_def p256_group
  #|state spec ["nistp256"] (|- ∃ nistp256 : prod(ring(int), prod(int, int)), nistp256 = (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) => nistp256
  #|state spec ["p256_group"] (|- ∃ p256_group : group(option(prod(int, int))), p256_group = weierstrass_group (integer_mod_ring p_256, ring_neg (integer_mod_ring p_256) (int_of_num 3), int_of_num b_256)) => p256_group

///|
fn init {
  @theory.register_interface("EC/nistp256", theory_interface)
}
