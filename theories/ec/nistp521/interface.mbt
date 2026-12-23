// Checked-in human-readable theory interface for EC/nistp521.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/nistp521`.

///|
pub let theory_interface : String =
  #|theory "EC/nistp521"
  #|
  #|const p_521 : num
  #|const n_521 : num
  #|const SEED_521 : num
  #|const c_521 : num
  #|const b_521 : num
  #|const G_521 : option(prod(int, int))
  #|const nistp521 : prod(ring(int), prod(int, int))
  #|const p521_group : group(option(prod(int, int)))
  #|
  #|def p_521 = 6864797660130609714981900799081393217269435300143305409394463459185543183397656052122559640661454554977296311391480858037121987999716643812574028291115057151
  #|def n_521 = 6864797660130609714981900799081393217269435300143305409394463459185543183397655394245057746333217197532963996371363321113864768612440380340372808892707005449
  #|def SEED_521 = 1191005445398260649615595456645891205364046259386
  #|def c_521 = 2420736670956961470587751833778383872272949280174637971106318223956010636355557333899035866342650378575221277268886182704643828850020061383251826928984446519
  #|def b_521 = 1093849038073734274511112390766805569936207598951683748994586394495953116150735016013708737573759623248592132296706313309438452531591012912142327488478985984
  #|def G_521 = SOME (int_of_num 2661740802050217063228768716723360960729859168756973147706671368418802944996427808491545080627771902352094241225065558662157113545570916814161637315895999846, int_of_num 3757180025770020463545507224491183603594455134769762486694567779615544477440556316691234405012945539562144444537289428522585666729196580810124344277578376784)
  #|def nistp521 = `@` (λ nistp521 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp521 _v1 = (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) (110, 105, 115, 116, 112, 53, 50, 49)
  #|def p521_group = `@` (λ p521_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p521_group _v1 = weierstrass_group (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) (112, 53, 50, 49, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_521 = |- p_521 = 6864797660130609714981900799081393217269435300143305409394463459185543183397656052122559640661454554977296311391480858037121987999716643812574028291115057151
  #|thm n_521 = |- n_521 = 6864797660130609714981900799081393217269435300143305409394463459185543183397655394245057746333217197532963996371363321113864768612440380340372808892707005449
  #|thm SEED_521 = |- SEED_521 = 1191005445398260649615595456645891205364046259386
  #|thm c_521 = |- c_521 = 2420736670956961470587751833778383872272949280174637971106318223956010636355557333899035866342650378575221277268886182704643828850020061383251826928984446519
  #|thm b_521 = |- b_521 = 1093849038073734274511112390766805569936207598951683748994586394495953116150735016013708737573759623248592132296706313309438452531591012912142327488478985984
  #|thm G_521 = |- G_521 = SOME (int_of_num 2661740802050217063228768716723360960729859168756973147706671368418802944996427808491545080627771902352094241225065558662157113545570916814161637315895999846, int_of_num 3757180025770020463545507224491183603594455134769762486694567779615544477440556316691234405012945539562144444537289428522585666729196580810124344277578376784)
  #|thm nistp521 = |- nistp521 = (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)
  #|thm P_521 = |- p_521 = EXP 2 521 - 1
  #|thm PRIME_P521 = |- prime p_521
  #|thm PRIME_N521 = |- prime n_521
  #|thm SANITY_CHECK_521 = |- `==` (int_mul (int_pow (int_of_num b_521) 2) (int_of_num c_521)) (int_neg (int_of_num 27)) (int_mod (int_of_num p_521))
  #|thm p521_group = |- p521_group = weierstrass_group (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)
  #|thm P521_GROUP = |- group_carrier p521_group = weierstrass_curve (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521) ∧ group_id p521_group = NONE[prod(int, int)] ∧ group_inv p521_group = weierstrass_neg (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521) ∧ group_mul p521_group = weierstrass_add (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)
  #|thm NO_ROOTS_P521 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_521)) (int_of_num 0) (int_mod (int_of_num p_521))
  #|thm GENERATOR_IN_GROUP_CARRIER_521 = |- IN G_521 (group_carrier p521_group)
  #|thm GROUP_ELEMENT_ORDER_G521 = |- group_element_order p521_group G_521 = n_521
  #|thm FINITE_GROUP_CARRIER_P521 = |- FINITE (group_carrier p521_group)
  #|thm SIZE_P521_GROUP = |- HAS_SIZE (group_carrier p521_group) n_521
  #|thm P521_GROUP_ORDER = |- CARD (group_carrier p521_group) = n_521
  #|thm P521_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p521_group) ==> group_element_order p521_group P = COND (P = group_id p521_group) 1 n_521
  #|thm GENERATED_P521_GROUP = |- subgroup_generated p521_group (INSERT G_521 EMPTY[option(prod(int, int))]) = p521_group
  #|thm CYCLIC_P521_GROUP = |- cyclic_group p521_group
  #|thm ABELIAN_P521_GROUP = |- abelian_group p521_group
  #|
  #|state pair_def p_521
  #|state pair_def n_521
  #|state pair_def SEED_521
  #|state pair_def c_521
  #|state pair_def b_521
  #|state pair_def G_521
  #|state pair_def (|- nistp521 = `@` (λ nistp521 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), nistp521 _v1 = (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) (110, 105, 115, 116, 112, 53, 50, 49))
  #|state pair_def nistp521
  #|state pair_def (|- p521_group = `@` (λ p521_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), p521_group _v1 = weierstrass_group (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) (112, 53, 50, 49, 95, 103, 114, 111, 117, 112))
  #|state pair_def p521_group
  #|state spec ["nistp521"] (|- ∃ nistp521 : prod(ring(int), prod(int, int)), nistp521 = (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) => nistp521
  #|state spec ["p521_group"] (|- ∃ p521_group : group(option(prod(int, int))), p521_group = weierstrass_group (integer_mod_ring p_521, ring_neg (integer_mod_ring p_521) (int_of_num 3), int_of_num b_521)) => p521_group

///|
fn init {
  @theory.register_interface("EC/nistp521", theory_interface)
}
