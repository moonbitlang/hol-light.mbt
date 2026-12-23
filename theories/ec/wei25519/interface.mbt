// Checked-in human-readable theory interface for EC/wei25519.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/wei25519`.

///|
pub let theory_interface : String =
  #|theory "EC/wei25519"
  #|
  #|const p_25519 : num
  #|const n_25519 : num
  #|const a_25519 : num
  #|const b_25519 : num
  #|const G_25519 : option(prod(int, int))
  #|const GG_25519 : option(prod(int, int))
  #|const wei25519_group : group(option(prod(int, int)))
  #|
  #|def p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57)
  #|def n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57)
  #|def a_25519 = `@` (λ a_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), a_25519 _v1 = 19298681539552699237261830834781317975544997444273427339909597334573241639236) (97, 95, 50, 53, 53, 49, 57)
  #|def b_25519 = `@` (λ b_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), b_25519 _v1 = 55751746669818908907645289078257140818241103727901012315294400837956729358436) (98, 95, 50, 53, 53, 49, 57)
  #|def G_25519 = `@` (λ G_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_25519 _v1 = SOME (int_of_num 19298681539552699237261830834781317975544997444273427339909597334652188435546, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) (71, 95, 50, 53, 53, 49, 57)
  #|def GG_25519 = `@` (λ GG_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), GG_25519 _v1 = SOME (int_of_num 26209954324546670665403455918906049867068731898706945806410342575476729061509, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) (71, 71, 95, 50, 53, 53, 49, 57)
  #|def wei25519_group = `@` (λ wei25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), wei25519_group _v1 = weierstrass_group (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)) (119, 101, 105, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_25519 = |- p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949
  #|thm n_25519 = |- n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989
  #|thm a_25519 = |- a_25519 = 19298681539552699237261830834781317975544997444273427339909597334573241639236
  #|thm b_25519 = |- b_25519 = 55751746669818908907645289078257140818241103727901012315294400837956729358436
  #|thm G_25519 = |- G_25519 = SOME (int_of_num 19298681539552699237261830834781317975544997444273427339909597334652188435546, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)
  #|thm GG_25519 = |- GG_25519 = SOME (int_of_num 26209954324546670665403455918906049867068731898706945806410342575476729061509, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)
  #|thm P_25519 = |- p_25519 = EXP 2 255 - 19
  #|thm N_25519 = |- n_25519 = EXP 2 252 + 27742317777372353535851937790883648493
  #|thm PRIME_P25519 = |- prime p_25519
  #|thm PRIME_N25519 = |- prime n_25519
  #|thm wei25519_group = |- wei25519_group = weierstrass_group (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)
  #|thm WEI25519_GROUP = |- group_carrier wei25519_group = weierstrass_curve (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519) ∧ group_id wei25519_group = NONE[prod(int, int)] ∧ group_inv wei25519_group = weierstrass_neg (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519) ∧ group_mul wei25519_group = weierstrass_add (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)
  #|thm FINITE_GROUP_CARRIER_WEI25519 = |- FINITE (group_carrier wei25519_group)
  #|thm GENERATOR_IN_GROUP_CARRIER_WEI25519 = |- IN G_25519 (group_carrier wei25519_group)
  #|thm GROUP_ELEMENT_ORDER_WEI25519_G25519 = |- group_element_order wei25519_group G_25519 = n_25519
  #|thm FULLGENERATOR_IN_GROUP_CARRIER_WEI25519 = |- IN GG_25519 (group_carrier wei25519_group)
  #|thm GROUP_ELEMENT_ORDER_WEI25519_GG25519 = |- group_element_order wei25519_group GG_25519 = 8 * n_25519
  #|thm SIZE_WEI25519_GROUP = |- HAS_SIZE (group_carrier wei25519_group) (8 * n_25519)
  #|thm GENERATED_WEI25519_GROUP = |- subgroup_generated wei25519_group (INSERT GG_25519 EMPTY[option(prod(int, int))]) = wei25519_group
  #|thm CYCLIC_WEI25519_GROUP = |- cyclic_group wei25519_group
  #|thm ABELIAN_WEI25519_GROUP = |- abelian_group wei25519_group
  #|
  #|state pair_def (|- p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57))
  #|state pair_def p_25519
  #|state pair_def (|- n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57))
  #|state pair_def n_25519
  #|state pair_def (|- a_25519 = `@` (λ a_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), a_25519 _v1 = 19298681539552699237261830834781317975544997444273427339909597334573241639236) (97, 95, 50, 53, 53, 49, 57))
  #|state pair_def a_25519
  #|state pair_def (|- b_25519 = `@` (λ b_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), b_25519 _v1 = 55751746669818908907645289078257140818241103727901012315294400837956729358436) (98, 95, 50, 53, 53, 49, 57))
  #|state pair_def b_25519
  #|state pair_def (|- G_25519 = `@` (λ G_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_25519 _v1 = SOME (int_of_num 19298681539552699237261830834781317975544997444273427339909597334652188435546, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) (71, 95, 50, 53, 53, 49, 57))
  #|state pair_def G_25519
  #|state pair_def (|- GG_25519 = `@` (λ GG_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), GG_25519 _v1 = SOME (int_of_num 26209954324546670665403455918906049867068731898706945806410342575476729061509, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) (71, 71, 95, 50, 53, 53, 49, 57))
  #|state pair_def GG_25519
  #|state pair_def (|- wei25519_group = `@` (λ wei25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), wei25519_group _v1 = weierstrass_group (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)) (119, 101, 105, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112))
  #|state pair_def wei25519_group
  #|state spec ["p_25519"] (|- ∃ p_25519 : num, p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) => p_25519
  #|state spec ["n_25519"] (|- ∃ n_25519 : num, n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) => n_25519
  #|state spec ["a_25519"] (|- ∃ a_25519 : num, a_25519 = 19298681539552699237261830834781317975544997444273427339909597334573241639236) => a_25519
  #|state spec ["b_25519"] (|- ∃ b_25519 : num, b_25519 = 55751746669818908907645289078257140818241103727901012315294400837956729358436) => b_25519
  #|state spec ["G_25519"] (|- ∃ G_25519 : option(prod(int, int)), G_25519 = SOME (int_of_num 19298681539552699237261830834781317975544997444273427339909597334652188435546, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) => G_25519
  #|state spec ["GG_25519"] (|- ∃ GG_25519 : option(prod(int, int)), GG_25519 = SOME (int_of_num 26209954324546670665403455918906049867068731898706945806410342575476729061509, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) => GG_25519
  #|state spec ["wei25519_group"] (|- ∃ wei25519_group : group(option(prod(int, int))), wei25519_group = weierstrass_group (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)) => wei25519_group

///|
fn init {
  @theory.register_interface("EC/wei25519", theory_interface)
}
