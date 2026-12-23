// Checked-in human-readable theory interface for EC/ccsm2.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/ccsm2`.

///|
pub let theory_interface : String =
  #|theory "EC/ccsm2"
  #|
  #|const p_sm2 : num
  #|const n_sm2 : num
  #|const b_sm2 : num
  #|const g_sm2 : option(prod(int, int))
  #|const ccsm2 : prod(ring(int), prod(int, int))
  #|const sm2_group : group(option(prod(int, int)))
  #|
  #|def p_sm2 = 115792089210356248756420345214020892766250353991924191454421193933289684991999
  #|def n_sm2 = 115792089210356248756420345214020892766061623724957744567843809356293439045923
  #|def b_sm2 = 18505919022281880113072981827955639221458448578012075254857346196103069175443
  #|def g_sm2 = SOME (int_of_num 22963146547237050559479531362550074578802567295341616970375194840604139615431, int_of_num 85132369209828568825618990617112496413088388631904505083283536607588877201568)
  #|def ccsm2 = `@` (λ ccsm2 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ccsm2 _v1 = (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) (99, 99, 115, 109, 50)
  #|def sm2_group = `@` (λ sm2_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), sm2_group _v1 = weierstrass_group (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) (115, 109, 50, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_sm2 = |- p_sm2 = 115792089210356248756420345214020892766250353991924191454421193933289684991999
  #|thm n_sm2 = |- n_sm2 = 115792089210356248756420345214020892766061623724957744567843809356293439045923
  #|thm b_sm2 = |- b_sm2 = 18505919022281880113072981827955639221458448578012075254857346196103069175443
  #|thm g_sm2 = |- g_sm2 = SOME (int_of_num 22963146547237050559479531362550074578802567295341616970375194840604139615431, int_of_num 85132369209828568825618990617112496413088388631904505083283536607588877201568)
  #|thm ccsm2 = |- ccsm2 = (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)
  #|thm P_SM2 = |- p_sm2 = EXP 2 256 - EXP 2 224 - EXP 2 96 + (EXP 2 64 - 1)
  #|thm PRIME_PSM2 = |- prime p_sm2
  #|thm PRIME_NSM2 = |- prime n_sm2
  #|thm sm2_group = |- sm2_group = weierstrass_group (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)
  #|thm SM2_GROUP = |- group_carrier sm2_group = weierstrass_curve (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2) ∧ group_id sm2_group = NONE[prod(int, int)] ∧ group_inv sm2_group = weierstrass_neg (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2) ∧ group_mul sm2_group = weierstrass_add (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)
  #|thm NO_ROOTS_SM2 = |- ∀ x : int, ¬`==` (int_add (int_sub (int_pow x 3) (int_mul (int_of_num 3) x)) (int_of_num b_sm2)) (int_of_num 0) (int_mod (int_of_num p_sm2))
  #|thm GENERATOR_IN_GROUP_CARRIER_SM2 = |- IN g_sm2 (group_carrier sm2_group)
  #|thm GROUP_ELEMENT_ORDER_SM2 = |- group_element_order sm2_group g_sm2 = n_sm2
  #|thm FINITE_GROUP_CARRIER_SM2 = |- FINITE (group_carrier sm2_group)
  #|thm SIZE_SM2_GROUP = |- HAS_SIZE (group_carrier sm2_group) n_sm2
  #|thm SM2_GROUP_ORDER = |- CARD (group_carrier sm2_group) = n_sm2
  #|thm SM2_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier sm2_group) ==> group_element_order sm2_group P = COND (P = group_id sm2_group) 1 n_sm2
  #|thm GENERATED_SM2_GROUP = |- subgroup_generated sm2_group (INSERT g_sm2 EMPTY[option(prod(int, int))]) = sm2_group
  #|thm CYCLIC_SM2_GROUP = |- cyclic_group sm2_group
  #|thm ABELIAN_SM2_GROUP = |- abelian_group sm2_group
  #|
  #|state pair_def p_sm2
  #|state pair_def n_sm2
  #|state pair_def b_sm2
  #|state pair_def g_sm2
  #|state pair_def (|- ccsm2 = `@` (λ ccsm2 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ccsm2 _v1 = (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) (99, 99, 115, 109, 50))
  #|state pair_def ccsm2
  #|state pair_def (|- sm2_group = `@` (λ sm2_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), sm2_group _v1 = weierstrass_group (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) (115, 109, 50, 95, 103, 114, 111, 117, 112))
  #|state pair_def sm2_group
  #|state spec ["ccsm2"] (|- ∃ ccsm2 : prod(ring(int), prod(int, int)), ccsm2 = (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) => ccsm2
  #|state spec ["sm2_group"] (|- ∃ sm2_group : group(option(prod(int, int))), sm2_group = weierstrass_group (integer_mod_ring p_sm2, ring_neg (integer_mod_ring p_sm2) (int_of_num 3), int_of_num b_sm2)) => sm2_group

///|
fn init {
  @theory.register_interface("EC/ccsm2", theory_interface)
}
