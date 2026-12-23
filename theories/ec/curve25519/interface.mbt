// Checked-in human-readable theory interface for EC/curve25519.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/curve25519`.

///|
pub let theory_interface : String =
  #|theory "EC/curve25519"
  #|
  #|const p_25519 : num
  #|const n_25519 : num
  #|const A_25519 : num
  #|const B_25519 : num
  #|const C_25519 : option(prod(int, int))
  #|const CC_25519 : option(prod(int, int))
  #|const curve25519 : prod(ring(int), prod(int, int))
  #|const curve25519_group : group(option(prod(int, int)))
  #|
  #|def p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57)
  #|def n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57)
  #|def A_25519 = `@` (λ A_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), A_25519 _v1 = 486662) (65, 95, 50, 53, 53, 49, 57)
  #|def B_25519 = `@` (λ B_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), B_25519 _v1 = 1) (66, 95, 50, 53, 53, 49, 57)
  #|def C_25519 = `@` (λ C_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), C_25519 _v1 = SOME (int_of_num 9, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) (67, 95, 50, 53, 53, 49, 57)
  #|def CC_25519 = `@` (λ CC_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), CC_25519 _v1 = SOME (int_of_num 6911272784993971428141625084124731891523734454433518466500745240824540625972, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) (67, 67, 95, 50, 53, 53, 49, 57)
  #|def curve25519 = `@` (λ curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), curve25519 _v1 = (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57)
  #|def curve25519_group = `@` (λ curve25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), curve25519_group _v1 = montgomery_group (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_25519 = |- p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949
  #|thm n_25519 = |- n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989
  #|thm A_25519 = |- A_25519 = 486662
  #|thm B_25519 = |- B_25519 = 1
  #|thm C_25519 = |- C_25519 = SOME (int_of_num 9, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)
  #|thm CC_25519 = |- CC_25519 = SOME (int_of_num 6911272784993971428141625084124731891523734454433518466500745240824540625972, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)
  #|thm curve25519 = |- curve25519 = (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm P_25519 = |- p_25519 = EXP 2 255 - 19
  #|thm N_25519 = |- n_25519 = EXP 2 252 + 27742317777372353535851937790883648493
  #|thm PRIME_P25519 = |- prime p_25519
  #|thm PRIME_N25519 = |- prime n_25519
  #|thm MONTGOMERY_STRONGLY_NONSINGULAR_CURVE25519 = |- montgomery_strongly_nonsingular curve25519
  #|thm MONTGOMERY_NONSINGULAR_CURVE25519 = |- montgomery_nonsingular curve25519
  #|thm curve25519_group = |- curve25519_group = montgomery_group (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm CURVE25519_GROUP = |- group_carrier curve25519_group = montgomery_curve (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1) ∧ group_id curve25519_group = NONE[prod(int, int)] ∧ group_inv curve25519_group = montgomery_neg (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1) ∧ group_mul curve25519_group = montgomery_add (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm FINITE_GROUP_CARRIER_CURVE25519 = |- FINITE (group_carrier curve25519_group)
  #|thm GENERATOR_IN_GROUP_CARRIER_CURVE25519 = |- IN C_25519 (group_carrier curve25519_group)
  #|thm GROUP_ELEMENT_ORDER_CURVE25519_C25519 = |- group_element_order curve25519_group C_25519 = n_25519
  #|thm FULLGENERATOR_IN_GROUP_CARRIER_CURVE25519 = |- IN CC_25519 (group_carrier curve25519_group)
  #|thm GROUP_ELEMENT_ORDER_CURVE25519_CC25519 = |- group_element_order curve25519_group CC_25519 = 8 * n_25519
  #|thm SIZE_CURVE25519_GROUP = |- HAS_SIZE (group_carrier curve25519_group) (8 * n_25519)
  #|thm GENERATED_CURVE25519_GROUP = |- subgroup_generated curve25519_group (INSERT CC_25519 EMPTY[option(prod(int, int))]) = curve25519_group
  #|thm CYCLIC_CURVE25519_GROUP = |- cyclic_group curve25519_group
  #|thm ABELIAN_CURVE25519_GROUP = |- abelian_group curve25519_group
  #|
  #|state pair_def (|- p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57))
  #|state pair_def p_25519
  #|state pair_def (|- n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57))
  #|state pair_def n_25519
  #|state pair_def (|- A_25519 = `@` (λ A_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), A_25519 _v1 = 486662) (65, 95, 50, 53, 53, 49, 57))
  #|state pair_def A_25519
  #|state pair_def (|- B_25519 = `@` (λ B_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), B_25519 _v1 = 1) (66, 95, 50, 53, 53, 49, 57))
  #|state pair_def B_25519
  #|state pair_def (|- C_25519 = `@` (λ C_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), C_25519 _v1 = SOME (int_of_num 9, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) (67, 95, 50, 53, 53, 49, 57))
  #|state pair_def C_25519
  #|state pair_def (|- CC_25519 = `@` (λ CC_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), CC_25519 _v1 = SOME (int_of_num 6911272784993971428141625084124731891523734454433518466500745240824540625972, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) (67, 67, 95, 50, 53, 53, 49, 57))
  #|state pair_def CC_25519
  #|state pair_def (|- curve25519 = `@` (λ curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), curve25519 _v1 = (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57))
  #|state pair_def curve25519
  #|state pair_def (|- curve25519_group = `@` (λ curve25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), curve25519_group _v1 = montgomery_group (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112))
  #|state pair_def curve25519_group
  #|state spec ["p_25519"] (|- ∃ p_25519 : num, p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) => p_25519
  #|state spec ["n_25519"] (|- ∃ n_25519 : num, n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) => n_25519
  #|state spec ["A_25519"] (|- ∃ A_25519 : num, A_25519 = 486662) => A_25519
  #|state spec ["B_25519"] (|- ∃ B_25519 : num, B_25519 = 1) => B_25519
  #|state spec ["C_25519"] (|- ∃ C_25519 : option(prod(int, int)), C_25519 = SOME (int_of_num 9, int_of_num 14781619447589544791020593568409986887264606134616475288964881837755586237401)) => C_25519
  #|state spec ["CC_25519"] (|- ∃ CC_25519 : option(prod(int, int)), CC_25519 = SOME (int_of_num 6911272784993971428141625084124731891523734454433518466500745240824540625972, int_of_num 35197529511187359173101698576797651179158701633820552795916138355302448607023)) => CC_25519
  #|state spec ["curve25519"] (|- ∃ curve25519 : prod(ring(int), prod(int, int)), curve25519 = (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) => curve25519
  #|state spec ["curve25519_group"] (|- ∃ curve25519_group : group(option(prod(int, int))), curve25519_group = montgomery_group (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) => curve25519_group

///|
fn init {
  @theory.register_interface("EC/curve25519", theory_interface)
}
