// Checked-in human-readable theory interface for EC/secp256k1.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/secp256k1`.

///|
pub let theory_interface : String =
  #|theory "EC/secp256k1"
  #|
  #|const p_256k1 : num
  #|const n_256k1 : num
  #|const G_256K1 : option(prod(int, int))
  #|const secp256k1 : prod(ring(int), prod(int, int))
  #|const p256k1_beta : num
  #|const p256k1_lambda : num
  #|const p256k1_group : group(option(prod(int, int)))
  #|
  #|def p_256k1 = `@` (λ p_256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_256k1 _v1 = 115792089237316195423570985008687907853269984665640564039457584007908834671663) (112, 95, 50, 53, 54, 107, 49)
  #|def n_256k1 = `@` (λ n_256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_256k1 _v1 = 115792089237316195423570985008687907852837564279074904382605163141518161494337) (110, 95, 50, 53, 54, 107, 49)
  #|def G_256K1 = `@` (λ G_256K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_256K1 _v1 = SOME (int_of_num 55066263022277343669578718895168534326250603453777594175500187360389116729240, int_of_num 32670510020758816978083085130507043184471273380659243275938904335757337482424)) (71, 95, 50, 53, 54, 75, 49)
  #|def secp256k1 = `@` (λ secp256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), secp256k1 _v1 = (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) (115, 101, 99, 112, 50, 53, 54, 107, 49)
  #|def p256k1_beta = `@` (λ p256k1_beta : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), p256k1_beta _v1 = 55594575648329892869085402983802832744385952214688224221778511981742606582254) (112, 50, 53, 54, 107, 49, 95, 98, 101, 116, 97)
  #|def p256k1_lambda = `@` (λ p256k1_lambda : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), p256k1_lambda _v1 = 37718080363155996902926221483475020450927657555482586988616620542887997980018) (112, 50, 53, 54, 107, 49, 95, 108, 97, 109, 98, 100, 97)
  #|def p256k1_group = `@` (λ p256k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p256k1_group _v1 = weierstrass_group (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) (112, 50, 53, 54, 107, 49, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_256k1 = |- p_256k1 = 115792089237316195423570985008687907853269984665640564039457584007908834671663
  #|thm n_256k1 = |- n_256k1 = 115792089237316195423570985008687907852837564279074904382605163141518161494337
  #|thm G_256K1 = |- G_256K1 = SOME (int_of_num 55066263022277343669578718895168534326250603453777594175500187360389116729240, int_of_num 32670510020758816978083085130507043184471273380659243275938904335757337482424)
  #|thm secp256k1 = |- secp256k1 = (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)
  #|thm p256k1_beta = |- p256k1_beta = 55594575648329892869085402983802832744385952214688224221778511981742606582254
  #|thm p256k1_lambda = |- p256k1_lambda = 37718080363155996902926221483475020450927657555482586988616620542887997980018
  #|thm P_256K1 = |- p_256k1 = EXP 2 256 - EXP 2 32 - 977
  #|thm P_256K1_ALT = |- p_256k1 = EXP 2 256 - EXP 2 32 - EXP 2 9 - EXP 2 8 - EXP 2 7 - EXP 2 6 - EXP 2 4 - 1
  #|thm PRIME_P256K1 = |- prime p_256k1
  #|thm PRIME_N256K1 = |- prime n_256k1
  #|thm p256k1_group = |- p256k1_group = weierstrass_group (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)
  #|thm P256K1_GROUP = |- group_carrier p256k1_group = weierstrass_curve (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7) ∧ group_id p256k1_group = NONE[prod(int, int)] ∧ group_inv p256k1_group = weierstrass_neg (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7) ∧ group_mul p256k1_group = weierstrass_add (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)
  #|thm NO_ROOTS_256K1 = |- ∀ x : int, ¬`==` (int_add (int_pow x 3) (int_of_num 7)) (int_of_num 0) (int_mod (int_of_num p_256k1))
  #|thm GENERATOR_IN_GROUP_CARRIER_256K1 = |- IN G_256K1 (group_carrier p256k1_group)
  #|thm GROUP_ELEMENT_ORDER_G256K1 = |- group_element_order p256k1_group G_256K1 = n_256k1
  #|thm FINITE_GROUP_CARRIER_P256K1 = |- FINITE (group_carrier p256k1_group)
  #|thm SIZE_P256K1_GROUP = |- HAS_SIZE (group_carrier p256k1_group) n_256k1
  #|thm P256K1_GROUP_ORDER = |- CARD (group_carrier p256k1_group) = n_256k1
  #|thm P256K1_GROUP_ELEMENT_ORDER = |- ∀ P : option(prod(int, int)), IN P (group_carrier p256k1_group) ==> group_element_order p256k1_group P = COND (P = group_id p256k1_group) 1 n_256k1
  #|thm GENERATED_P256K1_GROUP = |- subgroup_generated p256k1_group (INSERT G_256K1 EMPTY[option(prod(int, int))]) = p256k1_group
  #|thm CYCLIC_P256K1_GROUP = |- cyclic_group p256k1_group
  #|thm ABELIAN_P256K1_GROUP = |- abelian_group p256k1_group
  #|thm GROUP_ENDOMORPHISM_TRIPLEX_BETA = |- group_endomorphism p256k1_group (weierstrass_triplex (integer_mod_ring p_256k1) (int_of_num p256k1_beta))
  #|thm P256K1_TRIPLEX_BETA = |- ∀ x : option(prod(int, int)), IN x (group_carrier p256k1_group) ==> weierstrass_triplex (integer_mod_ring p_256k1) (int_of_num p256k1_beta) x = group_pow p256k1_group x p256k1_lambda
  #|
  #|state pair_def (|- p_256k1 = `@` (λ p_256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), p_256k1 _v1 = 115792089237316195423570985008687907853269984665640564039457584007908834671663) (112, 95, 50, 53, 54, 107, 49))
  #|state pair_def p_256k1
  #|state pair_def (|- n_256k1 = `@` (λ n_256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), n_256k1 _v1 = 115792089237316195423570985008687907852837564279074904382605163141518161494337) (110, 95, 50, 53, 54, 107, 49))
  #|state pair_def n_256k1
  #|state pair_def (|- G_256K1 = `@` (λ G_256K1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), G_256K1 _v1 = SOME (int_of_num 55066263022277343669578718895168534326250603453777594175500187360389116729240, int_of_num 32670510020758816978083085130507043184471273380659243275938904335757337482424)) (71, 95, 50, 53, 54, 75, 49))
  #|state pair_def G_256K1
  #|state pair_def (|- secp256k1 = `@` (λ secp256k1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> prod(ring(int), prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), secp256k1 _v1 = (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) (115, 101, 99, 112, 50, 53, 54, 107, 49))
  #|state pair_def secp256k1
  #|state pair_def (|- p256k1_beta = `@` (λ p256k1_beta : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), p256k1_beta _v1 = 55594575648329892869085402983802832744385952214688224221778511981742606582254) (112, 50, 53, 54, 107, 49, 95, 98, 101, 116, 97))
  #|state pair_def p256k1_beta
  #|state pair_def (|- p256k1_lambda = `@` (λ p256k1_lambda : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), p256k1_lambda _v1 = 37718080363155996902926221483475020450927657555482586988616620542887997980018) (112, 50, 53, 54, 107, 49, 95, 108, 97, 109, 98, 100, 97))
  #|state pair_def p256k1_lambda
  #|state pair_def (|- p256k1_group = `@` (λ p256k1_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))) -> group(option(prod(int, int))), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))), p256k1_group _v1 = weierstrass_group (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) (112, 50, 53, 54, 107, 49, 95, 103, 114, 111, 117, 112))
  #|state pair_def p256k1_group
  #|state spec ["p_256k1"] (|- ∃ p_256k1 : num, p_256k1 = 115792089237316195423570985008687907853269984665640564039457584007908834671663) => p_256k1
  #|state spec ["n_256k1"] (|- ∃ n_256k1 : num, n_256k1 = 115792089237316195423570985008687907852837564279074904382605163141518161494337) => n_256k1
  #|state spec ["G_256K1"] (|- ∃ G_256K1 : option(prod(int, int)), G_256K1 = SOME (int_of_num 55066263022277343669578718895168534326250603453777594175500187360389116729240, int_of_num 32670510020758816978083085130507043184471273380659243275938904335757337482424)) => G_256K1
  #|state spec ["secp256k1"] (|- ∃ secp256k1 : prod(ring(int), prod(int, int)), secp256k1 = (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) => secp256k1
  #|state spec ["p256k1_beta"] (|- ∃ p256k1_beta : num, p256k1_beta = 55594575648329892869085402983802832744385952214688224221778511981742606582254) => p256k1_beta
  #|state spec ["p256k1_lambda"] (|- ∃ p256k1_lambda : num, p256k1_lambda = 37718080363155996902926221483475020450927657555482586988616620542887997980018) => p256k1_lambda
  #|state spec ["p256k1_group"] (|- ∃ p256k1_group : group(option(prod(int, int))), p256k1_group = weierstrass_group (integer_mod_ring p_256k1, int_of_num 0, int_of_num 7)) => p256k1_group

///|
fn init {
  @theory.register_interface("EC/secp256k1", theory_interface)
}
