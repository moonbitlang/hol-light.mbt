// Checked-in human-readable theory interface for EC/edwards25519.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/edwards25519`.

///|
pub let theory_interface : String =
  #|theory "EC/edwards25519"
  #|
  #|const p_25519 : num
  #|const n_25519 : num
  #|const e_25519 : num
  #|const d_25519 : num
  #|const E_25519 : prod(int, int)
  #|const EE_25519 : prod(int, int)
  #|const edwards25519 : prod(ring(int), prod(int, int))
  #|const edwards25519_group : group(prod(int, int))
  #|
  #|def p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57)
  #|def n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57)
  #|def e_25519 = `@` (λ e_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), e_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819948) (101, 95, 50, 53, 53, 49, 57)
  #|def d_25519 = `@` (λ d_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), d_25519 _v1 = 37095705934669439343138083508754565189542113879843219016388785533085940283555) (100, 95, 50, 53, 53, 49, 57)
  #|def E_25519 = `@` (λ E_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), E_25519 _v1 = (int_of_num 15112221349535400772501151409588531511454012693041857206046113283949847762202, int_of_num 46316835694926478169428394003475163141307993866256225615783033603165251855960)) (69, 95, 50, 53, 53, 49, 57)
  #|def EE_25519 = `@` (λ EE_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), EE_25519 _v1 = (int_of_num 31673755162551823185009131889882229316567966938545344397180697279978689160235, int_of_num 44332021396607921014542692927380285321101622747762054416338596910403709737434)) (69, 69, 95, 50, 53, 53, 49, 57)
  #|def edwards25519 = `@` (λ edwards25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), edwards25519 _v1 = (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57)
  #|def edwards25519_group = `@` (λ edwards25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))) -> group(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))), edwards25519_group _v1 = edwards_group (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_25519 = |- p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949
  #|thm n_25519 = |- n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989
  #|thm e_25519 = |- e_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819948
  #|thm d_25519 = |- d_25519 = 37095705934669439343138083508754565189542113879843219016388785533085940283555
  #|thm E_25519 = |- E_25519 = (int_of_num 15112221349535400772501151409588531511454012693041857206046113283949847762202, int_of_num 46316835694926478169428394003475163141307993866256225615783033603165251855960)
  #|thm EE_25519 = |- EE_25519 = (int_of_num 31673755162551823185009131889882229316567966938545344397180697279978689160235, int_of_num 44332021396607921014542692927380285321101622747762054416338596910403709737434)
  #|thm edwards25519 = |- edwards25519 = (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)
  #|thm P_25519 = |- p_25519 = EXP 2 255 - 19
  #|thm N_25519 = |- n_25519 = EXP 2 252 + 27742317777372353535851937790883648493
  #|thm PRIME_P25519 = |- prime p_25519
  #|thm PRIME_N25519 = |- prime n_25519
  #|thm edwards25519_group = |- edwards25519_group = edwards_group (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)
  #|thm EDWARDS_NONSINGULAR_25519 = |- edwards_nonsingular (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)
  #|thm EDWARDS25519_GROUP = |- group_carrier edwards25519_group = edwards_curve (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519) ∧ group_id edwards25519_group = edwards_0 (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519) ∧ group_inv edwards25519_group = edwards_neg (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519) ∧ group_mul edwards25519_group = edwards_add (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)
  #|thm FINITE_GROUP_CARRIER_EDWARDS25519 = |- FINITE (group_carrier edwards25519_group)
  #|thm GENERATOR_IN_GROUP_CARRIER_EDWARDS25519 = |- IN E_25519 (group_carrier edwards25519_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS25519_E25519 = |- group_element_order edwards25519_group E_25519 = n_25519
  #|thm FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS25519 = |- IN EE_25519 (group_carrier edwards25519_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS25519_EE25519 = |- group_element_order edwards25519_group EE_25519 = 8 * n_25519
  #|thm SIZE_EDWARDS25519_GROUP = |- HAS_SIZE (group_carrier edwards25519_group) (8 * n_25519)
  #|thm GENERATED_EDWARDS25519_GROUP = |- subgroup_generated edwards25519_group (INSERT EE_25519 EMPTY[prod(int, int)]) = edwards25519_group
  #|thm CYCLIC_EDWARDS25519_GROUP = |- cyclic_group edwards25519_group
  #|thm ABELIAN_EDWARDS25519_GROUP = |- abelian_group edwards25519_group
  #|
  #|state pair_def (|- p_25519 = `@` (λ p_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) (112, 95, 50, 53, 53, 49, 57))
  #|state pair_def p_25519
  #|state pair_def (|- n_25519 = `@` (λ n_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_25519 _v1 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) (110, 95, 50, 53, 53, 49, 57))
  #|state pair_def n_25519
  #|state pair_def (|- e_25519 = `@` (λ e_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), e_25519 _v1 = 57896044618658097711785492504343953926634992332820282019728792003956564819948) (101, 95, 50, 53, 53, 49, 57))
  #|state pair_def e_25519
  #|state pair_def (|- d_25519 = `@` (λ d_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), d_25519 _v1 = 37095705934669439343138083508754565189542113879843219016388785533085940283555) (100, 95, 50, 53, 53, 49, 57))
  #|state pair_def d_25519
  #|state pair_def (|- E_25519 = `@` (λ E_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), E_25519 _v1 = (int_of_num 15112221349535400772501151409588531511454012693041857206046113283949847762202, int_of_num 46316835694926478169428394003475163141307993866256225615783033603165251855960)) (69, 95, 50, 53, 53, 49, 57))
  #|state pair_def E_25519
  #|state pair_def (|- EE_25519 = `@` (λ EE_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), EE_25519 _v1 = (int_of_num 31673755162551823185009131889882229316567966938545344397180697279978689160235, int_of_num 44332021396607921014542692927380285321101622747762054416338596910403709737434)) (69, 69, 95, 50, 53, 53, 49, 57))
  #|state pair_def EE_25519
  #|state pair_def (|- edwards25519 = `@` (λ edwards25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), edwards25519 _v1 = (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57))
  #|state pair_def edwards25519
  #|state pair_def (|- edwards25519_group = `@` (λ edwards25519_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))) -> group(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))), edwards25519_group _v1 = edwards_group (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57, 95, 103, 114, 111, 117, 112))
  #|state pair_def edwards25519_group
  #|state spec ["p_25519"] (|- ∃ p_25519 : num, p_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819949) => p_25519
  #|state spec ["n_25519"] (|- ∃ n_25519 : num, n_25519 = 7237005577332262213973186563042994240857116359379907606001950938285454250989) => n_25519
  #|state spec ["e_25519"] (|- ∃ e_25519 : num, e_25519 = 57896044618658097711785492504343953926634992332820282019728792003956564819948) => e_25519
  #|state spec ["d_25519"] (|- ∃ d_25519 : num, d_25519 = 37095705934669439343138083508754565189542113879843219016388785533085940283555) => d_25519
  #|state spec ["E_25519"] (|- ∃ E_25519 : prod(int, int), E_25519 = (int_of_num 15112221349535400772501151409588531511454012693041857206046113283949847762202, int_of_num 46316835694926478169428394003475163141307993866256225615783033603165251855960)) => E_25519
  #|state spec ["EE_25519"] (|- ∃ EE_25519 : prod(int, int), EE_25519 = (int_of_num 31673755162551823185009131889882229316567966938545344397180697279978689160235, int_of_num 44332021396607921014542692927380285321101622747762054416338596910403709737434)) => EE_25519
  #|state spec ["edwards25519"] (|- ∃ edwards25519 : prod(ring(int), prod(int, int)), edwards25519 = (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) => edwards25519
  #|state spec ["edwards25519_group"] (|- ∃ edwards25519_group : group(prod(int, int)), edwards25519_group = edwards_group (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519)) => edwards25519_group

///|
fn init {
  @theory.register_interface("EC/edwards25519", theory_interface)
}
