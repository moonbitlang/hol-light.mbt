// Checked-in human-readable theory interface for EC/family25519.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/family25519`.

///|
pub let theory_interface : String =
  #|theory "EC/family25519"
  #|
  #|const c_25519 : num
  #|const curve25519_of_edwards25519 : prod(int, int) -> option(prod(int, int))
  #|const edwards25519_of_curve25519 : option(prod(int, int)) -> prod(int, int)
  #|const wei25519_of_curve25519 : option(prod(int, int)) -> option(prod(int, int))
  #|const curve25519_of_wei25519 : option(prod(int, int)) -> option(prod(int, int))
  #|
  #|def c_25519 = `@` (λ c_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), c_25519 _v1 = 51042569399160536130206135233146329284152202253034631822681833788666877215207) (99, 95, 50, 53, 53, 49, 57)
  #|def curve25519_of_edwards25519 = `@` (λ curve25519_of_edwards25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> prod(int, int) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), curve25519_of_edwards25519 _v1 = montgomery_of_edwards (integer_mod_ring p_25519) (int_of_num c_25519)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 111, 102, 95, 101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57)
  #|def edwards25519_of_curve25519 = `@` (λ edwards25519_of_curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> option(prod(int, int)) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), edwards25519_of_curve25519 _v1 = edwards_of_montgomery (integer_mod_ring p_25519) (int_of_num c_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57, 95, 111, 102, 95, 99, 117, 114, 118, 101, 50, 53, 53, 49, 57)
  #|def wei25519_of_curve25519 = `@` (λ wei25519_of_curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> option(prod(int, int)) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), wei25519_of_curve25519 _v1 = weierstrass_of_montgomery (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (119, 101, 105, 50, 53, 53, 49, 57, 95, 111, 102, 95, 99, 117, 114, 118, 101, 50, 53, 53, 49, 57)
  #|def curve25519_of_wei25519 = `@` (λ curve25519_of_wei25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> option(prod(int, int)) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), curve25519_of_wei25519 _v1 = montgomery_of_weierstrass (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 111, 102, 95, 119, 101, 105, 50, 53, 53, 49, 57)
  #|
  #|thm c_25519 = |- c_25519 = 51042569399160536130206135233146329284152202253034631822681833788666877215207
  #|thm curve25519_of_edwards25519 = |- curve25519_of_edwards25519 = montgomery_of_edwards (integer_mod_ring p_25519) (int_of_num c_25519)
  #|thm edwards25519_of_curve25519 = |- edwards25519_of_curve25519 = edwards_of_montgomery (integer_mod_ring p_25519) (int_of_num c_25519)
  #|thm MCURVE_OF_ECURVE_25519 = |- mcurve_of_ecurve (integer_mod_ring p_25519, int_of_num e_25519, int_of_num d_25519) (int_of_num c_25519) = (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm GROUP_ISOMORPHISMS_EDWARDS25519_CURVE25519 = |- group_isomorphisms (edwards25519_group, curve25519_group) (curve25519_of_edwards25519, edwards25519_of_curve25519)
  #|thm ISOMORPHIC_GROUPS_EDWARDS25519_CURVE25519 = |- isomorphic_group edwards25519_group curve25519_group
  #|thm ISOMORPHIC_GROUPS_CURVE25519_EDWARDS25519 = |- isomorphic_group curve25519_group edwards25519_group
  #|thm CURVE25519_OF_EDWARDS25519_E25519 = |- curve25519_of_edwards25519 E_25519 = C_25519
  #|thm CURVE25519_OF_EDWARDS25519_EE25519 = |- curve25519_of_edwards25519 EE_25519 = CC_25519
  #|thm EDWARDS25519_OF_CURVE25519_C25519 = |- edwards25519_of_curve25519 C_25519 = E_25519
  #|thm EDWARDS25519_OF_CURVE25519_CC25519 = |- edwards25519_of_curve25519 CC_25519 = EE_25519
  #|thm wei25519_of_curve25519 = |- wei25519_of_curve25519 = weierstrass_of_montgomery (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm curve25519_of_wei25519 = |- curve25519_of_wei25519 = montgomery_of_weierstrass (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)
  #|thm WCURVE_OF_MCURVE_25519 = |- wcurve_of_mcurve (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1) = (integer_mod_ring p_25519, int_of_num a_25519, int_of_num b_25519)
  #|thm GROUP_ISOMORPHISMS_CURVE25519_WEI25519 = |- group_isomorphisms (curve25519_group, wei25519_group) (wei25519_of_curve25519, curve25519_of_wei25519)
  #|thm ISOMORPHIC_GROUPS_CURVE25519_WEI25519 = |- isomorphic_group curve25519_group wei25519_group
  #|thm ISOMORPHIC_GROUPS_WEI25519_CURVE25519 = |- isomorphic_group wei25519_group curve25519_group
  #|thm WEI25519_OF_CURVE25519_C25519 = |- wei25519_of_curve25519 C_25519 = G_25519
  #|thm WEI25519_OF_CURVE25519_CC25519 = |- wei25519_of_curve25519 CC_25519 = GG_25519
  #|thm CURVE25519_OF_WEI25519_G25519 = |- curve25519_of_wei25519 G_25519 = C_25519
  #|thm CURVE25519_OF_WEI25519_GG25519 = |- curve25519_of_wei25519 GG_25519 = CC_25519
  #|
  #|state pair_def (|- c_25519 = `@` (λ c_25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), c_25519 _v1 = 51042569399160536130206135233146329284152202253034631822681833788666877215207) (99, 95, 50, 53, 53, 49, 57))
  #|state pair_def c_25519
  #|state pair_def (|- curve25519_of_edwards25519 = `@` (λ curve25519_of_edwards25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> prod(int, int) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), curve25519_of_edwards25519 _v1 = montgomery_of_edwards (integer_mod_ring p_25519) (int_of_num c_25519)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 111, 102, 95, 101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57))
  #|state pair_def curve25519_of_edwards25519
  #|state pair_def (|- edwards25519_of_curve25519 = `@` (λ edwards25519_of_curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> option(prod(int, int)) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), edwards25519_of_curve25519 _v1 = edwards_of_montgomery (integer_mod_ring p_25519) (int_of_num c_25519)) (101, 100, 119, 97, 114, 100, 115, 50, 53, 53, 49, 57, 95, 111, 102, 95, 99, 117, 114, 118, 101, 50, 53, 53, 49, 57))
  #|state pair_def edwards25519_of_curve25519
  #|state pair_def (|- wei25519_of_curve25519 = `@` (λ wei25519_of_curve25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> option(prod(int, int)) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), wei25519_of_curve25519 _v1 = weierstrass_of_montgomery (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (119, 101, 105, 50, 53, 53, 49, 57, 95, 111, 102, 95, 99, 117, 114, 118, 101, 50, 53, 53, 49, 57))
  #|state pair_def wei25519_of_curve25519
  #|state pair_def (|- curve25519_of_wei25519 = `@` (λ curve25519_of_wei25519 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))) -> option(prod(int, int)) -> option(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))), curve25519_of_wei25519 _v1 = montgomery_of_weierstrass (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) (99, 117, 114, 118, 101, 50, 53, 53, 49, 57, 95, 111, 102, 95, 119, 101, 105, 50, 53, 53, 49, 57))
  #|state pair_def curve25519_of_wei25519
  #|state spec ["c_25519"] (|- ∃ c_25519 : num, c_25519 = 51042569399160536130206135233146329284152202253034631822681833788666877215207) => c_25519
  #|state spec ["curve25519_of_edwards25519"] (|- ∃ curve25519_of_edwards25519 : prod(int, int) -> option(prod(int, int)), curve25519_of_edwards25519 = montgomery_of_edwards (integer_mod_ring p_25519) (int_of_num c_25519)) => curve25519_of_edwards25519
  #|state spec ["edwards25519_of_curve25519"] (|- ∃ edwards25519_of_curve25519 : option(prod(int, int)) -> prod(int, int), edwards25519_of_curve25519 = edwards_of_montgomery (integer_mod_ring p_25519) (int_of_num c_25519)) => edwards25519_of_curve25519
  #|state spec ["wei25519_of_curve25519"] (|- ∃ wei25519_of_curve25519 : option(prod(int, int)) -> option(prod(int, int)), wei25519_of_curve25519 = weierstrass_of_montgomery (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) => wei25519_of_curve25519
  #|state spec ["curve25519_of_wei25519"] (|- ∃ curve25519_of_wei25519 : option(prod(int, int)) -> option(prod(int, int)), curve25519_of_wei25519 = montgomery_of_weierstrass (integer_mod_ring p_25519, int_of_num A_25519, int_of_num 1)) => curve25519_of_wei25519

///|
fn init {
  @theory.register_interface("EC/family25519", theory_interface)
}
