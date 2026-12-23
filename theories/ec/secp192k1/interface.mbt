// Checked-in human-readable theory interface for EC/secp192k1.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/secp192k1`.

///|
pub let theory_interface : String =
  #|theory "EC/secp192k1"
  #|
  #|const p_192k1 : num
  #|const n_192k1 : num
  #|const G_192K1 : option(prod(int, int))
  #|const p192k1_group : group(option(prod(int, int)))
  #|
  #|def p_192k1 = `@` (λ p_192k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_192k1 _v1 = 6277101735386680763835789423207666416102355444459739541047) (112, 95, 49, 57, 50, 107, 49)
  #|def n_192k1 = `@` (λ n_192k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_192k1 _v1 = 6277101735386680763835789423061264271957123915200845512077) (110, 95, 49, 57, 50, 107, 49)
  #|def G_192K1 = `@` (λ G_192K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_192K1 _v1 = SOME (int_of_num 5377521262291226325198505011805525673063229037935769709693, int_of_num 3805108391982600717572440947423858335415441070543209377693)) (71, 95, 49, 57, 50, 75, 49)
  #|def p192k1_group = `@` (λ p192k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p192k1_group _v1 = weierstrass_group (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3)) (112, 49, 57, 50, 107, 49, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_192k1 = |- p_192k1 = 6277101735386680763835789423207666416102355444459739541047
  #|thm n_192k1 = |- n_192k1 = 6277101735386680763835789423061264271957123915200845512077
  #|thm G_192K1 = |- G_192K1 = SOME (int_of_num 5377521262291226325198505011805525673063229037935769709693, int_of_num 3805108391982600717572440947423858335415441070543209377693)
  #|thm P_192K1 = |- p_192k1 = EXP 2 192 - EXP 2 32 - 4553
  #|thm P_192K1_ALT = |- p_192k1 = EXP 2 192 - EXP 2 32 - EXP 2 12 - EXP 2 8 - EXP 2 7 - EXP 2 6 - EXP 2 3 - 1
  #|thm PRIME_P192K1 = |- prime p_192k1
  #|thm PRIME_N192K1 = |- prime n_192k1
  #|thm p192k1_group = |- p192k1_group = weierstrass_group (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3)
  #|thm P192K1_GROUP = |- group_carrier p192k1_group = weierstrass_curve (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3) ∧ group_id p192k1_group = NONE[prod(int, int)] ∧ group_inv p192k1_group = weierstrass_neg (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3) ∧ group_mul p192k1_group = weierstrass_add (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3)
  #|thm NO_ROOTS_192K1 = |- ∀ x : int, ¬`==` (int_add (int_pow x 3) (int_of_num 3)) (int_of_num 0) (int_mod (int_of_num p_192k1))
  #|thm GENERATOR_IN_GROUP_CARRIER_192K1 = |- IN G_192K1 (group_carrier p192k1_group)
  #|thm GROUP_ELEMENT_ORDER_G192K1 = |- group_element_order p192k1_group G_192K1 = n_192k1
  #|thm FINITE_GROUP_CARRIER_P192K1 = |- FINITE (group_carrier p192k1_group)
  #|thm SIZE_P192K1_GROUP = |- HAS_SIZE (group_carrier p192k1_group) n_192k1
  #|thm P192K1_GROUP_ORDER = |- CARD (group_carrier p192k1_group) = n_192k1
  #|thm P192K1_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p192k1_group) ==> group_element_order p192k1_group P = COND (P = group_id p192k1_group) 1 n_192k1
  #|thm GENERATED_P192K1_GROUP = |- subgroup_generated p192k1_group (INSERT G_192K1 EMPTY[option(prod(int, int))]) = p192k1_group
  #|thm CYCLIC_P192K1_GROUP = |- cyclic_group p192k1_group
  #|thm ABELIAN_P192K1_GROUP = |- abelian_group p192k1_group
  #|
  #|state pair_def (|- p_192k1 = `@` (λ p_192k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_192k1 _v1 = 6277101735386680763835789423207666416102355444459739541047) (112, 95, 49, 57, 50, 107, 49))
  #|state pair_def p_192k1
  #|state pair_def (|- n_192k1 = `@` (λ n_192k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_192k1 _v1 = 6277101735386680763835789423061264271957123915200845512077) (110, 95, 49, 57, 50, 107, 49))
  #|state pair_def n_192k1
  #|state pair_def (|- G_192K1 = `@` (λ G_192K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_192K1 _v1 = SOME (int_of_num 5377521262291226325198505011805525673063229037935769709693, int_of_num 3805108391982600717572440947423858335415441070543209377693)) (71, 95, 49, 57, 50, 75, 49))
  #|state pair_def G_192K1
  #|state pair_def (|- p192k1_group = `@` (λ p192k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p192k1_group _v1 = weierstrass_group (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3)) (112, 49, 57, 50, 107, 49, 95, 103, 114, 111, 117, 112))
  #|state pair_def p192k1_group
  #|state spec ["p_192k1"] (|- ∃ p_192k1 : num, p_192k1 = 6277101735386680763835789423207666416102355444459739541047) => p_192k1
  #|state spec ["n_192k1"] (|- ∃ n_192k1 : num, n_192k1 = 6277101735386680763835789423061264271957123915200845512077) => n_192k1
  #|state spec ["G_192K1"] (|- ∃ G_192K1 : option(prod(int, int)), G_192K1 = SOME (int_of_num 5377521262291226325198505011805525673063229037935769709693, int_of_num 3805108391982600717572440947423858335415441070543209377693)) => G_192K1
  #|state spec ["p192k1_group"] (|- ∃ p192k1_group : group(option(prod(int, int))), p192k1_group = weierstrass_group (integer_mod_ring p_192k1, int_of_num 0, int_of_num 3)) => p192k1_group

///|
fn init {
  @theory.register_interface("EC/secp192k1", theory_interface)
}
