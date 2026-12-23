// Checked-in human-readable theory interface for EC/nistp384.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/nistp384`.

///|
pub let theory_interface : String =
  #|theory "EC/nistp384"
  #|
  #|const p_384 : num
  #|const n_384 : num
  #|const SEED_384 : num
  #|const c_384 : num
  #|const b_384 : num
  #|const G_384 : option(prod(int, int))
  #|const nistp384 : prod(ring(int), prod(int, int))
  #|const p384_group : group(option(prod(int, int)))
  #|
  #|def p_384 = 39402006196394479212279040100143613805079739270465446667948293404245721771496870329047266088258938001861606973112319
  #|def n_384 = 39402006196394479212279040100143613805079739270465446667946905279627659399113263569398956308152294913554433653942643
  #|def SEED_384 = 931760189820282162251563369853285143354633202803
  #|def c_384 = 18749801867098873471821070971353888788690339003065439021780101954060871745882341382251168574711376101826101037376643
  #|def b_384 = 27580193559959705877849011840389048093056905856361568521428707301988689241309860865136260764883745107765439761230575
  #|def G_384 = SOME (int_of_num 26247035095799689268623156744566981891852923491109213387815615900925518854738050089022388053975719786650872476732087, int_of_num 8325710961489029985546751289520108179287853048861315594709205902480503199884419224438643760392947333078086511627871)
  #|def nistp384 = `@` (λ nistp384 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp384 _v1 = (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) (110, 105, 115, 116, 112, 51, 56, 52)
  #|def p384_group = `@` (λ p384_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p384_group _v1 = weierstrass_group (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) (112, 51, 56, 52, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_384 = |- p_384 = 39402006196394479212279040100143613805079739270465446667948293404245721771496870329047266088258938001861606973112319
  #|thm n_384 = |- n_384 = 39402006196394479212279040100143613805079739270465446667946905279627659399113263569398956308152294913554433653942643
  #|thm SEED_384 = |- SEED_384 = 931760189820282162251563369853285143354633202803
  #|thm c_384 = |- c_384 = 18749801867098873471821070971353888788690339003065439021780101954060871745882341382251168574711376101826101037376643
  #|thm b_384 = |- b_384 = 27580193559959705877849011840389048093056905856361568521428707301988689241309860865136260764883745107765439761230575
  #|thm G_384 = |- G_384 = SOME (int_of_num 26247035095799689268623156744566981891852923491109213387815615900925518854738050089022388053975719786650872476732087, int_of_num 8325710961489029985546751289520108179287853048861315594709205902480503199884419224438643760392947333078086511627871)
  #|thm nistp384 = |- nistp384 = (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)
  #|thm P_384 = |- p_384 = EXP 2 384 - EXP 2 128 - EXP 2 96 + (EXP 2 32 - 1)
  #|thm PRIME_P384 = |- prime p_384
  #|thm PRIME_N384 = |- prime n_384
  #|thm SANITY_CHECK_384 = |- `==` (int_mul (int_pow (int_of_num b_384) 2) (int_of_num c_384)) (int_neg (int_of_num 27)) (int_mod (int_of_num p_384))
  #|thm p384_group = |- p384_group = weierstrass_group (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)
  #|thm P384_GROUP = |- group_carrier p384_group = weierstrass_curve (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384) ∧ group_id p384_group = NONE[prod(int, int)] ∧ group_inv p384_group = weierstrass_neg (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384) ∧ group_mul p384_group = weierstrass_add (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)
  #|thm NO_ROOTS_P384 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_384)) (int_of_num 0) (int_mod (int_of_num p_384))
  #|thm GENERATOR_IN_GROUP_CARRIER_384 = |- IN G_384 (group_carrier p384_group)
  #|thm GROUP_ELEMENT_ORDER_G384 = |- group_element_order p384_group G_384 = n_384
  #|thm FINITE_GROUP_CARRIER_P384 = |- FINITE (group_carrier p384_group)
  #|thm SIZE_P384_GROUP = |- HAS_SIZE (group_carrier p384_group) n_384
  #|thm P384_GROUP_ORDER = |- CARD (group_carrier p384_group) = n_384
  #|thm P384_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p384_group) ==> group_element_order p384_group P = COND (P = group_id p384_group) 1 n_384
  #|thm GENERATED_P384_GROUP = |- subgroup_generated p384_group (INSERT G_384 EMPTY[option(prod(int, int))]) = p384_group
  #|thm CYCLIC_P384_GROUP = |- cyclic_group p384_group
  #|thm ABELIAN_P384_GROUP = |- abelian_group p384_group
  #|
  #|state pair_def p_384
  #|state pair_def n_384
  #|state pair_def SEED_384
  #|state pair_def c_384
  #|state pair_def b_384
  #|state pair_def G_384
  #|state pair_def (|- nistp384 = `@` (λ nistp384 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp384 _v1 = (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) (110, 105, 115, 116, 112, 51, 56, 52))
  #|state pair_def nistp384
  #|state pair_def (|- p384_group = `@` (λ p384_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p384_group _v1 = weierstrass_group (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) (112, 51, 56, 52, 95, 103, 114, 111, 117, 112))
  #|state pair_def p384_group
  #|state spec ["nistp384"] (|- ∃ nistp384 : prod(ring(int), prod(int, int)), nistp384 = (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) => nistp384
  #|state spec ["p384_group"] (|- ∃ p384_group : group(option(prod(int, int))), p384_group = weierstrass_group (integer_mod_ring p_384, ring_neg (integer_mod_ring p_384) (int_of_num 3), int_of_num b_384)) => p384_group

///|
fn init {
  @theory.register_interface("EC/nistp384", theory_interface)
}
