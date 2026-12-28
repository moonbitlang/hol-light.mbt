// Checked-in human-readable theory interface for EC/edwards448.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/ec/edwards448`.

///|
pub let theory_interface : String =
  #|theory "EC/edwards448"
  #|
  #|const p_448 : num
  #|const n_448 : num
  #|const e_448 : num
  #|const d_448 : num
  #|const E_448 : prod(int, int)
  #|const EE_448 : prod(int, int)
  #|const F_448 : prod(int, int)
  #|const H_448 : prod(int, int)
  #|const edwards448_group : group(prod(int, int))
  #|
  #|def p_448 = `@` (λ p_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), p_448 _v1 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018365439) (112, 95, 52, 52, 56)
  #|def n_448 = `@` (λ n_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), n_448 _v1 = 181709681073901722637330951972001133588410340171829515070372549795146003961539585716195755291692375963310293709091662304773755859649779) (110, 95, 52, 52, 56)
  #|def e_448 = `@` (λ e_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), e_448 _v1 = 1) (101, 95, 52, 52, 56)
  #|def d_448 = `@` (λ d_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), d_448 _v1 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018326358) (100, 95, 52, 52, 56)
  #|def E_448 = `@` (λ E_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), E_448 _v1 = (int_of_num 484559149530404593699549205258669689569094240458212040187660132787056912146709081364401144455726350866276831544947397859048262938744149, int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069)) (69, 95, 52, 52, 56)
  #|def EE_448 = `@` (λ EE_448 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), EE_448 _v1 = (int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069, int_of_num 242279574765202296849774602629334844784547120229106020093830066393555416020021691321995239242950195063812052916896239502005235079621290)) (69, 69, 95, 52, 52, 56)
  #|def F_448 = `@` (λ F_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), F_448 _v1 = (int_of_num 224580040295924300187604334099896036246789641632564134246125461686950415467406032909029192869357953282578032075146446173674602635247710, int_of_num 298819210078481492676017930443930673437544040154080242095928241372331506189835876003536878655418784733982303233503462500531545062832660)) (70, 95, 52, 52, 56)
  #|def H_448 = `@` (λ H_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), H_448 _v1 = (int_of_num 117812161263436946737282484343310064665180535357016373416879082147939404277809514858788439644911793978499419995990477371552926308078495, int_of_num 19)) (72, 95, 52, 52, 56)
  #|def edwards448_group = `@` (λ edwards448_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> group(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), edwards448_group _v1 = edwards_group (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)) (101, 100, 119, 97, 114, 100, 115, 52, 52, 56, 95, 103, 114, 111, 117, 112)
  #|
  #|thm p_448 = |- p_448 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018365439
  #|thm n_448 = |- n_448 = 181709681073901722637330951972001133588410340171829515070372549795146003961539585716195755291692375963310293709091662304773755859649779
  #|thm e_448 = |- e_448 = 1
  #|thm d_448 = |- d_448 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018326358
  #|thm E_448 = |- E_448 = (int_of_num 484559149530404593699549205258669689569094240458212040187660132787056912146709081364401144455726350866276831544947397859048262938744149, int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069)
  #|thm EE_448 = |- EE_448 = (int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069, int_of_num 242279574765202296849774602629334844784547120229106020093830066393555416020021691321995239242950195063812052916896239502005235079621290)
  #|thm F_448 = |- F_448 = (int_of_num 224580040295924300187604334099896036246789641632564134246125461686950415467406032909029192869357953282578032075146446173674602635247710, int_of_num 298819210078481492676017930443930673437544040154080242095928241372331506189835876003536878655418784733982303233503462500531545062832660)
  #|thm H_448 = |- H_448 = (int_of_num 117812161263436946737282484343310064665180535357016373416879082147939404277809514858788439644911793978499419995990477371552926308078495, int_of_num 19)
  #|thm P_448 = |- p_448 = EXP 2 448 - EXP 2 224 - 1
  #|thm N_448 = |- n_448 = EXP 2 446 - 13818066809895115352007386748515426880336692474882178609894547503885
  #|thm PRIME_P448 = |- prime p_448
  #|thm PRIME_N448 = |- prime n_448
  #|thm edwards448_group = |- edwards448_group = edwards_group (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)
  #|thm EDWARDS_NONSINGULAR_448 = |- edwards_nonsingular (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)
  #|thm EDWARDS448_GROUP = |- group_carrier edwards448_group = edwards_curve (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448) ∧ group_id edwards448_group = edwards_0 (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448) ∧ group_inv edwards448_group = edwards_neg (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448) ∧ group_mul edwards448_group = edwards_add (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)
  #|thm FINITE_GROUP_CARRIER_EDWARDS448 = |- FINITE (group_carrier edwards448_group)
  #|thm GENERATOR_IN_GROUP_CARRIER_EDWARDS448 = |- IN E_448 (group_carrier edwards448_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS448_E448 = |- group_element_order edwards448_group E_448 = n_448
  #|thm GENERATOR_IN_GROUP_CARRIER_F448 = |- IN F_448 (group_carrier edwards448_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS448_F448 = |- group_element_order edwards448_group F_448 = n_448
  #|thm GENERATOR_IN_GROUP_CARRIER_H448 = |- IN H_448 (group_carrier edwards448_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS448_H448 = |- group_element_order edwards448_group H_448 = n_448
  #|thm EDWARDS448_ORDER_1 = |- GSPEC (λ `GEN%PVAR%1` : prod(int, int), ∃ p : prod(int, int), SETSPEC `GEN%PVAR%1` (IN p (group_carrier edwards448_group) ∧ group_element_order edwards448_group p = 1) p) = INSERT (int_of_num 0, int_of_num 1) EMPTY[prod(int, int)]
  #|thm EDWARDS448_ORDER_2 = |- GSPEC (λ `GEN%PVAR%1` : prod(int, int), ∃ p : prod(int, int), SETSPEC `GEN%PVAR%1` (IN p (group_carrier edwards448_group) ∧ group_element_order edwards448_group p = 2) p) = INSERT (int_of_num 0, int_sub (int_of_num p_448) (int_of_num 1)) EMPTY[prod(int, int)]
  #|thm EDWARDS448_ORDER_4 = |- GSPEC (λ `GEN%PVAR%1` : prod(int, int), ∃ p : prod(int, int), SETSPEC `GEN%PVAR%1` (IN p (group_carrier edwards448_group) ∧ group_element_order edwards448_group p = 4) p) = INSERT (int_of_num 1, int_of_num 0) (INSERT (int_sub (int_of_num p_448) (int_of_num 1), int_of_num 0) EMPTY[prod(int, int)])
  #|thm EDWARDS448_ORDER_8 = |- GSPEC (λ `GEN%PVAR%1` : prod(int, int), ∃ p : prod(int, int), SETSPEC `GEN%PVAR%1` (IN p (group_carrier edwards448_group) ∧ group_element_order edwards448_group p = 8) p) = EMPTY[prod(int, int)]
  #|thm FULLGENERATOR_IN_GROUP_CARRIER_EDWARDS448 = |- IN EE_448 (group_carrier edwards448_group)
  #|thm GROUP_ELEMENT_ORDER_EDWARDS448_EE448 = |- group_element_order edwards448_group EE_448 = 4 * n_448
  #|thm SIZE_EDWARDS448_GROUP = |- HAS_SIZE (group_carrier edwards448_group) (4 * n_448)
  #|thm GENERATED_EDWARDS448_GROUP = |- subgroup_generated edwards448_group (INSERT EE_448 EMPTY[prod(int, int)]) = edwards448_group
  #|thm CYCLIC_EDWARDS448_GROUP = |- cyclic_group edwards448_group
  #|thm ABELIAN_EDWARDS448_GROUP = |- abelian_group edwards448_group
  #|
  #|state pair_def (|- p_448 = `@` (λ p_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), p_448 _v1 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018365439) (112, 95, 52, 52, 56))
  #|state pair_def p_448
  #|state pair_def (|- n_448 = `@` (λ n_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), n_448 _v1 = 181709681073901722637330951972001133588410340171829515070372549795146003961539585716195755291692375963310293709091662304773755859649779) (110, 95, 52, 52, 56))
  #|state pair_def n_448
  #|state pair_def (|- e_448 = `@` (λ e_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), e_448 _v1 = 1) (101, 95, 52, 52, 56))
  #|state pair_def e_448
  #|state pair_def (|- d_448 = `@` (λ d_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), d_448 _v1 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018326358) (100, 95, 52, 52, 56))
  #|state pair_def d_448
  #|state pair_def (|- E_448 = `@` (λ E_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), E_448 _v1 = (int_of_num 484559149530404593699549205258669689569094240458212040187660132787056912146709081364401144455726350866276831544947397859048262938744149, int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069)) (69, 95, 52, 52, 56))
  #|state pair_def E_448
  #|state pair_def (|- EE_448 = `@` (λ EE_448 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), EE_448 _v1 = (int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069, int_of_num 242279574765202296849774602629334844784547120229106020093830066393555416020021691321995239242950195063812052916896239502005235079621290)) (69, 69, 95, 52, 52, 56))
  #|state pair_def EE_448
  #|state pair_def (|- F_448 = `@` (λ F_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), F_448 _v1 = (int_of_num 224580040295924300187604334099896036246789641632564134246125461686950415467406032909029192869357953282578032075146446173674602635247710, int_of_num 298819210078481492676017930443930673437544040154080242095928241372331506189835876003536878655418784733982303233503462500531545062832660)) (70, 95, 52, 52, 56))
  #|state pair_def F_448
  #|state pair_def (|- H_448 = `@` (λ H_448 : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(int, int), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), H_448 _v1 = (int_of_num 117812161263436946737282484343310064665180535357016373416879082147939404277809514858788439644911793978499419995990477371552926308078495, int_of_num 19)) (72, 95, 52, 52, 56))
  #|state pair_def H_448
  #|state pair_def (|- edwards448_group = `@` (λ edwards448_group : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))) -> group(prod(int, int)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))), edwards448_group _v1 = edwards_group (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)) (101, 100, 119, 97, 114, 100, 115, 52, 52, 56, 95, 103, 114, 111, 117, 112))
  #|state pair_def edwards448_group
  #|state spec ["p_448"] (|- ∃ p_448 : num, p_448 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018365439) => p_448
  #|state spec ["n_448"] (|- ∃ n_448 : num, n_448 = 181709681073901722637330951972001133588410340171829515070372549795146003961539585716195755291692375963310293709091662304773755859649779) => n_448
  #|state spec ["e_448"] (|- ∃ e_448 : num, e_448 = 1) => e_448
  #|state spec ["d_448"] (|- ∃ d_448 : num, d_448 = 726838724295606890549323807888004534353641360687318060281490199180612328166730772686396383698676545930088884461843637361053498018326358) => d_448
  #|state spec ["E_448"] (|- ∃ E_448 : prod(int, int), E_448 = (int_of_num 484559149530404593699549205258669689569094240458212040187660132787056912146709081364401144455726350866276831544947397859048262938744149, int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069)) => E_448
  #|state spec ["EE_448"] (|- ∃ EE_448 : prod(int, int), EE_448 = (int_of_num 494088759867433727674302672526735089350544552303727723746126484473087719117037293890093462157703888342865036477787453078312060500281069, int_of_num 242279574765202296849774602629334844784547120229106020093830066393555416020021691321995239242950195063812052916896239502005235079621290)) => EE_448
  #|state spec ["F_448"] (|- ∃ F_448 : prod(int, int), F_448 = (int_of_num 224580040295924300187604334099896036246789641632564134246125461686950415467406032909029192869357953282578032075146446173674602635247710, int_of_num 298819210078481492676017930443930673437544040154080242095928241372331506189835876003536878655418784733982303233503462500531545062832660)) => F_448
  #|state spec ["H_448"] (|- ∃ H_448 : prod(int, int), H_448 = (int_of_num 117812161263436946737282484343310064665180535357016373416879082147939404277809514858788439644911793978499419995990477371552926308078495, int_of_num 19)) => H_448
  #|state spec ["edwards448_group"] (|- ∃ edwards448_group : group(prod(int, int)), edwards448_group = edwards_group (integer_mod_ring p_448, int_of_num e_448, int_of_num d_448)) => edwards448_group

///|
fn init {
  @theory.register_interface("EC/edwards448", theory_interface)
}
