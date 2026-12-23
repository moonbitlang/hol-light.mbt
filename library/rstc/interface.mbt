// Checked-in human-readable theory interface for Library/rstc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/rstc`.

///|
pub let theory_interface : String =
  #|theory "Library/rstc"
  #|
  #|const RC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const SC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const TC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const RSC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const RTC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const STC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const RSTC : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const INV : ('B -> 'A -> bool) -> 'A -> 'B -> bool
  #|const RELPOW : num -> ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|
  #|def RC['A] = (λ R : 'A -> 'A -> bool, λ a0 a1 : 'A, ∀ RC' : 'A -> 'A -> bool, (∀ a0 a1 : 'A, R a0 a1 ∨ a1 = a0 ==> RC' a0 a1) ==> RC' a0 a1)
  #|def SC['A] = (λ R : 'A -> 'A -> bool, λ a0 a1 : 'A, ∀ SC' : 'A -> 'A -> bool, (∀ a0 a1 : 'A, R a0 a1 ∨ SC' a1 a0 ==> SC' a0 a1) ==> SC' a0 a1)
  #|def TC['A] = (λ R : 'A -> 'A -> bool, λ a0 a1 : 'A, ∀ TC' : 'A -> 'A -> bool, (∀ a0 a1 : 'A, R a0 a1 ∨ (∃ y : 'A, TC' a0 y ∧ TC' y a1) ==> TC' a0 a1) ==> TC' a0 a1)
  #|def RSC['A] = (λ _v1 : 'A -> 'A -> bool, RC (SC _v1))
  #|def RTC['A] = (λ _v1 : 'A -> 'A -> bool, RC (TC _v1))
  #|def STC['A] = (λ _v1 : 'A -> 'A -> bool, TC (SC _v1))
  #|def RSTC['A] = (λ _v1 : 'A -> 'A -> bool, RC (TC (SC _v1)))
  #|def INV['B, 'A] = (λ _v1 : 'B -> 'A -> bool, λ _v2 : 'A, λ _v3 : 'B, _v1 _v3 _v2)
  #|def RELPOW['A] = `@` (λ RELPOW : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> ('A -> 'A -> bool) -> 'A -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RELPOW _v1 0 R x y <=> x = y) ∧ (∀ n : num, ∀ x : 'A, ∀ R : 'A -> 'A -> bool, ∀ y : 'A, RELPOW _v1 (SUC n) R x y <=> (∃ z : 'A, RELPOW _v1 n R x z ∧ R z y))) (82, 69, 76, 80, 79, 87)
  #|
  #|thm SYM_ALT = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> R y x) <=> (∀ x y : 'A, R x y <=> R y x)
  #|thm TRANS_ALT = |- ∀ R S U : 'A -> 'A -> bool, (∀ x z : 'A, (∃ y : 'A, R x y ∧ S y z) ==> U x z) <=> (∀ x y z : 'A, R x y ∧ S y z ==> U x z)
  #|thm RC_RULES = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> RC R x y) ∧ (∀ x : 'A, RC R x x)
  #|thm RC_INDUCT = |- ∀ R RC' : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> RC' x y) ∧ (∀ x : 'A, RC' x x) ==> (∀ a0 a1 : 'A, RC R a0 a1 ==> RC' a0 a1)
  #|thm RC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ a0 a1 : 'A, RC R a0 a1 <=> R a0 a1 ∨ a1 = a0
  #|thm RC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> RC R x y
  #|thm RC_REFL = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, RC R x x
  #|thm RC_EXPLICIT = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RC R x y <=> R x y ∨ x = y
  #|thm RC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, RC R x y ==> RC S x y)
  #|thm RC_CLOSED = |- ∀ R : 'A -> 'A -> bool, RC R = R <=> (∀ x : 'A, R x x)
  #|thm RC_IDEMP = |- ∀ R : 'A -> 'A -> bool, RC (RC R) = RC R
  #|thm RC_SYM = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> R y x) ==> (∀ x y : 'A, RC R x y ==> RC R y x)
  #|thm RC_TRANS = |- ∀ R : 'A -> 'A -> bool, (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ==> (∀ x y z : 'A, RC R x y ∧ RC R y z ==> RC R x z)
  #|thm SC_RULES = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> SC R x y) ∧ (∀ x y : 'A, SC R x y ==> SC R y x)
  #|thm SC_INDUCT = |- ∀ R SC' : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> SC' x y) ∧ (∀ x y : 'A, SC' x y ==> SC' y x) ==> (∀ a0 a1 : 'A, SC R a0 a1 ==> SC' a0 a1)
  #|thm SC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ a0 a1 : 'A, SC R a0 a1 <=> R a0 a1 ∨ SC R a1 a0
  #|thm SC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> SC R x y
  #|thm SC_SYM = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC R x y ==> SC R y x
  #|thm SC_EXPLICIT = [y : 'A, x : 'A] |- ∀ R : 'A -> 'A -> bool, SC R x y <=> R x y ∨ R y x
  #|thm SC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, SC R x y ==> SC S x y)
  #|thm SC_CLOSED = |- ∀ R : 'A -> 'A -> bool, SC R = R <=> (∀ x y : 'A, R x y ==> R y x)
  #|thm SC_IDEMP = |- ∀ R : 'A -> 'A -> bool, SC (SC R) = SC R
  #|thm SC_REFL = |- ∀ R : 'A -> 'A -> bool, (∀ x : 'A, R x x) ==> (∀ x : 'A, SC R x x)
  #|thm TC_RULES = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> TC R x y) ∧ (∀ x y z : 'A, TC R x y ∧ TC R y z ==> TC R x z)
  #|thm TC_INDUCT = |- ∀ R TC' : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> TC' x y) ∧ (∀ x y z : 'A, TC' x y ∧ TC' y z ==> TC' x z) ==> (∀ a0 a1 : 'A, TC R a0 a1 ==> TC' a0 a1)
  #|thm TC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ a0 a1 : 'A, TC R a0 a1 <=> R a0 a1 ∨ (∃ y : 'A, TC R a0 y ∧ TC R y a1)
  #|thm TC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> TC R x y
  #|thm TC_TRANS = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, TC R x y ∧ TC R y z ==> TC R x z
  #|thm TC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, TC R x y ==> TC S x y)
  #|thm TC_CLOSED = |- ∀ R : 'A -> 'A -> bool, TC R = R <=> (∀ x y z : 'A, R x y ∧ R y z ==> R x z)
  #|thm TC_IDEMP = |- ∀ R : 'A -> 'A -> bool, TC (TC R) = TC R
  #|thm TC_REFL = |- ∀ R : 'A -> 'A -> bool, (∀ x : 'A, R x x) ==> (∀ x : 'A, TC R x x)
  #|thm TC_SYM = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> R y x) ==> (∀ x y : 'A, TC R x y ==> TC R y x)
  #|thm RC_SC = |- ∀ R : 'A -> 'A -> bool, RC (SC R) = SC (RC R)
  #|thm SC_RC = |- ∀ R : 'A -> 'A -> bool, SC (RC R) = RC (SC R)
  #|thm RC_TC = |- ∀ R : 'A -> 'A -> bool, RC (TC R) = TC (RC R)
  #|thm TC_RC = |- ∀ R : 'A -> 'A -> bool, TC (RC R) = RC (TC R)
  #|thm TC_SC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC (TC R) x y ==> TC (SC R) x y
  #|thm SC_TC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC (TC R) x y ==> TC (SC R) x y
  #|thm TC_TRANS_L = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, TC R x y ∧ R y z ==> TC R x z
  #|thm TC_TRANS_R = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, R x y ∧ TC R y z ==> TC R x z
  #|thm TC_CASES_L = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, TC R x z <=> R x z ∨ (∃ y : 'A, TC R x y ∧ R y z)
  #|thm TC_CASES_R = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, TC R x z <=> R x z ∨ (∃ y : 'A, R x y ∧ TC R y z)
  #|thm TC_INDUCT_L = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x y z : 'A, P x y ∧ R y z ==> P x z) ==> (∀ x y : 'A, TC R x y ==> P x y)
  #|thm TC_INDUCT_R = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x z : 'A, (∃ y : 'A, R x y ∧ P y z) ==> P x z) ==> (∀ x y : 'A, TC R x y ==> P x y)
  #|thm WF_TC = |- ∀ R : 'A -> 'A -> bool, WF (TC R) <=> WF R
  #|thm RSC = |- ∀ R : 'A -> 'A -> bool, RSC R = RC (SC R)
  #|thm RSC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> RSC R x y
  #|thm RSC_REFL = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, RSC R x x
  #|thm RSC_SYM = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RSC R x y ==> RSC R y x
  #|thm RSC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RSC R x y <=> x = y ∨ R x y ∨ R y x
  #|thm RSC_INDUCT = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x : 'A, P x x) ∧ (∀ x y : 'A, P x y ==> P y x) ==> (∀ x y : 'A, RSC R x y ==> P x y)
  #|thm RSC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, RSC R x y ==> RSC S x y)
  #|thm RSC_CLOSED = |- ∀ R : 'A -> 'A -> bool, RSC R = R <=> (∀ x : 'A, R x x) ∧ (∀ x y : 'A, R x y ==> R y x)
  #|thm RSC_IDEMP = |- ∀ R : 'A -> 'A -> bool, RSC (RSC R) = RSC R
  #|thm RTC = |- ∀ R : 'A -> 'A -> bool, RTC R = RC (TC R)
  #|thm RTC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> RTC R x y
  #|thm RTC_REFL = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, RTC R x x
  #|thm RTC_TRANS = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, RTC R x y ∧ RTC R y z ==> RTC R x z
  #|thm RTC_RULES = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> RTC R x y) ∧ (∀ x : 'A, RTC R x x) ∧ (∀ x y z : 'A, RTC R x y ∧ RTC R y z ==> RTC R x z)
  #|thm RTC_TRANS_L = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, RTC R x y ∧ R y z ==> RTC R x z
  #|thm RTC_TRANS_R = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, R x y ∧ RTC R y z ==> RTC R x z
  #|thm RTC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RTC R x z <=> x = z ∨ (∃ y : 'A, RTC R x y ∧ RTC R y z)
  #|thm RTC_CASES_L = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RTC R x z <=> x = z ∨ (∃ y : 'A, RTC R x y ∧ R y z)
  #|thm RTC_CASES_R = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RTC R x z <=> x = z ∨ (∃ y : 'A, R x y ∧ RTC R y z)
  #|thm RTC_INDUCT = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x : 'A, P x x) ∧ (∀ x y z : 'A, P x y ∧ P y z ==> P x z) ==> (∀ x y : 'A, RTC R x y ==> P x y)
  #|thm RTC_INDUCT_L = |- ∀ R P : 'A -> 'A -> bool, (∀ x : 'A, P x x) ∧ (∀ x y z : 'A, P x y ∧ R y z ==> P x z) ==> (∀ x y : 'A, RTC R x y ==> P x y)
  #|thm RTC_INDUCT_R = |- ∀ R P : 'A -> 'A -> bool, (∀ x : 'A, P x x) ∧ (∀ x y z : 'A, R x y ∧ P y z ==> P x z) ==> (∀ x y : 'A, RTC R x y ==> P x y)
  #|thm RTC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, RTC R x y ==> RTC S x y)
  #|thm RTC_CLOSED = |- ∀ R : 'A -> 'A -> bool, RTC R = R <=> (∀ x : 'A, R x x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z)
  #|thm RTC_IDEMP = |- ∀ R : 'A -> 'A -> bool, RTC (RTC R) = RTC R
  #|thm RTC_SYM = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> R y x) ==> (∀ x y : 'A, RTC R x y ==> RTC R y x)
  #|thm RTC_STUTTER = [R : '?1 -> '?1 -> bool] |- RTC R = RTC (λ x y : '?1, R x y ∧ ¬(x = y))
  #|thm TC_RTC_CASES_L = [x : '?1, R : '?1 -> '?1 -> bool, z : '?1] |- TC R x z <=> (∃ y : '?1, RTC R x y ∧ R y z)
  #|thm TC_RTC_CASES_R = |- ∀ R : '?1 -> '?1 -> bool, ∀ x z : '?1, TC R x z <=> (∃ y : '?1, R x y ∧ RTC R y z)
  #|thm TC_TC_RTC_CASES = |- ∀ R : '?1 -> '?1 -> bool, ∀ x z : '?1, TC R x z <=> (∃ y : '?1, TC R x y ∧ RTC R y z)
  #|thm TC_RTC_TC_CASES = |- ∀ R : '?1 -> '?1 -> bool, ∀ x z : '?1, TC R x z <=> (∃ y : '?1, RTC R x y ∧ TC R y z)
  #|thm RTC_NE_IMP_TC = |- ∀ R : '?1 -> '?1 -> bool, ∀ x y : '?1, RTC R x y ∧ ¬(x = y) ==> TC R x y
  #|thm STC = |- ∀ R : 'A -> 'A -> bool, STC R = TC (SC R)
  #|thm STC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> STC R x y
  #|thm STC_SYM = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, STC R x y ==> STC R y x
  #|thm STC_TRANS = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, STC R x y ∧ STC R y z ==> STC R x z
  #|thm STC_TRANS_L = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, STC R x y ∧ R y z ==> STC R x z
  #|thm STC_TRANS_R = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, R x y ∧ STC R y z ==> STC R x z
  #|thm STC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, STC R x z <=> R x z ∨ STC R z x ∨ (∃ y : 'A, STC R x y ∧ STC R y z)
  #|thm STC_CASES_L = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, STC R x z <=> R x z ∨ STC R z x ∨ (∃ y : 'A, STC R x y ∧ R y z)
  #|thm STC_CASES_R = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, STC R x z <=> R x z ∨ STC R z x ∨ (∃ y : 'A, R x y ∧ STC R y z)
  #|thm STC_INDUCT = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x y : 'A, P x y ==> P y x) ∧ (∀ x y z : 'A, P x y ∧ P y z ==> P x z) ==> (∀ x y : 'A, STC R x y ==> P x y)
  #|thm STC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, STC R x y ==> STC S x y)
  #|thm STC_CLOSED = |- ∀ R : 'A -> 'A -> bool, STC R = R <=> (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z)
  #|thm STC_IDEMP = |- ∀ R : 'A -> 'A -> bool, STC (STC R) = STC R
  #|thm STC_REFL = |- ∀ R : 'A -> 'A -> bool, (∀ x : 'A, R x x) ==> (∀ x : 'A, STC R x x)
  #|thm RSTC = |- ∀ R : 'A -> 'A -> bool, RSTC R = RC (TC (SC R))
  #|thm RSTC_INC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, R x y ==> RSTC R x y
  #|thm RSTC_REFL = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, RSTC R x x
  #|thm RSTC_SYM = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RSTC R x y ==> RSTC R y x
  #|thm RSTC_TRANS = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, RSTC R x y ∧ RSTC R y z ==> RSTC R x z
  #|thm RSTC_RULES = |- ∀ R : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> RSTC R x y) ∧ (∀ x : 'A, RSTC R x x) ∧ (∀ x y : 'A, RSTC R x y ==> RSTC R y x) ∧ (∀ x y z : 'A, RSTC R x y ∧ RSTC R y z ==> RSTC R x z)
  #|thm RSTC_TRANS_L = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, RSTC R x y ∧ R y z ==> RSTC R x z
  #|thm RSTC_TRANS_R = |- ∀ R : 'A -> 'A -> bool, ∀ x y z : 'A, R x y ∧ RSTC R y z ==> RSTC R x z
  #|thm RSTC_CASES = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RSTC R x z <=> x = z ∨ R x z ∨ RSTC R z x ∨ (∃ y : 'A, RSTC R x y ∧ RSTC R y z)
  #|thm RSTC_CASES_L = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RSTC R x z <=> x = z ∨ R x z ∨ RSTC R z x ∨ (∃ y : 'A, RSTC R x y ∧ R y z)
  #|thm RSTC_CASES_R = |- ∀ R : 'A -> 'A -> bool, ∀ x z : 'A, RSTC R x z <=> x = z ∨ R x z ∨ RSTC R z x ∨ (∃ y : 'A, R x y ∧ RSTC R y z)
  #|thm RSTC_INDUCT = |- ∀ R P : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> P x y) ∧ (∀ x : 'A, P x x) ∧ (∀ x y : 'A, P x y ==> P y x) ∧ (∀ x y z : 'A, P x y ∧ P y z ==> P x z) ==> (∀ x y : 'A, RSTC R x y ==> P x y)
  #|thm RSTC_MONO = |- ∀ R S : 'A -> 'A -> bool, (∀ x y : 'A, R x y ==> S x y) ==> (∀ x y : 'A, RSTC R x y ==> RSTC S x y)
  #|thm RSTC_CLOSED = |- ∀ R : 'A -> 'A -> bool, RSTC R = R <=> (∀ x : 'A, R x x) ∧ (∀ x y : 'A, R x y ==> R y x) ∧ (∀ x y z : 'A, R x y ∧ R y z ==> R x z)
  #|thm RSTC_IDEMP = |- ∀ R : 'A -> 'A -> bool, RSTC (RSTC R) = RSTC R
  #|thm RSC_INC_RC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RC R x y ==> RSC R x y
  #|thm RSC_INC_SC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC R x y ==> RSC R x y
  #|thm RTC_INC_RC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RC R x y ==> RTC R x y
  #|thm RTC_INC_TC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, TC R x y ==> RTC R x y
  #|thm STC_INC_SC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC R x y ==> STC R x y
  #|thm STC_INC_TC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, TC R x y ==> STC R x y
  #|thm RSTC_INC_RC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RC R x y ==> RSTC R x y
  #|thm RSTC_INC_SC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, SC R x y ==> RSTC R x y
  #|thm RSTC_INC_TC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, TC R x y ==> RSTC R x y
  #|thm RSTC_INC_RSC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RSC R x y ==> RSTC R x y
  #|thm RSTC_INC_RTC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RTC R x y ==> RSTC R x y
  #|thm RSTC_INC_STC = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, STC R x y ==> RSTC R x y
  #|thm INV = |- ∀ R : 'B -> 'A -> bool, ∀ y : 'B, ∀ x : 'A, INV R x y <=> R y x
  #|thm RC_INV = [R : '?1 -> '?1 -> bool] |- RC (INV R) = INV (RC R)
  #|thm SC_INV = [R : '?1 -> '?1 -> bool] |- SC (INV R) = INV (SC R)
  #|thm SC_INV_STRONG = [R : '?1 -> '?1 -> bool] |- SC (INV R) = SC R
  #|thm TC_INV = [R : '?1 -> '?1 -> bool] |- TC (INV R) = INV (TC R)
  #|thm RSC_INV = [R : '?1 -> '?1 -> bool] |- RSC (INV R) = INV (RSC R)
  #|thm RTC_INV = [R : '?1 -> '?1 -> bool] |- RTC (INV R) = INV (RTC R)
  #|thm STC_INV = [R : '?1 -> '?1 -> bool] |- STC (INV R) = INV (STC R)
  #|thm RSTC_INV = [R : '?1 -> '?1 -> bool] |- RSTC (INV R) = INV (RSTC R)
  #|thm RELPOW = [n : num, x : 'A, R : 'A -> 'A -> bool, y : 'A] |- (RELPOW 0 R x y <=> x = y) ∧ (RELPOW (SUC n) R x y <=> (∃ z : 'A, RELPOW n R x z ∧ R z y))
  #|thm RELPOW_R = [x : 'A, n : num, R : 'A -> 'A -> bool, y : 'A] |- (RELPOW 0 R x y <=> x = y) ∧ (RELPOW (SUC n) R x y <=> (∃ z : 'A, R x z ∧ RELPOW n R z y))
  #|thm RELPOW_M = [R : 'A -> 'A -> bool] |- ∀ m n : num, ∀ x y : 'A, RELPOW (m + n) R x y <=> (∃ z : 'A, RELPOW m R x z ∧ RELPOW n R z y)
  #|thm RTC_RELPOW = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RTC R x y <=> (∃ n : num, RELPOW n R x y)
  #|thm TC_RELPOW = |- ∀ R : 'A -> 'A -> bool, ∀ x y : 'A, TC R x y <=> (∃ n : num, RELPOW (SUC n) R x y)
  #|thm RELPOW_SEQUENCE = |- ∀ R : 'A -> 'A -> bool, ∀ n : num, ∀ x y : 'A, RELPOW n R x y <=> (∃ f : num -> 'A, f 0 = x ∧ f n = y ∧ (∀ i : num, i < n ==> R (f i) (f (SUC i))))
  #|
  #|state pair_def RSC
  #|state pair_def RTC
  #|state pair_def STC
  #|state pair_def RSTC
  #|state pair_def INV
  #|state pair_def (|- RELPOW['A] = `@` (λ RELPOW : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> ('A -> 'A -> bool) -> 'A -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RELPOW _v1 0 R x y <=> x = y) ∧ (∀ n : num, ∀ x : 'A, ∀ R : 'A -> 'A -> bool, ∀ y : 'A, RELPOW _v1 (SUC n) R x y <=> (∃ z : 'A, RELPOW _v1 n R x z ∧ R z y))) (82, 69, 76, 80, 79, 87))
  #|state spec ["RELPOW"] (|- ∃ RELPOW : num -> ('A -> 'A -> bool) -> 'A -> 'A -> bool, (∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RELPOW 0 R x y <=> x = y) ∧ (∀ n : num, ∀ x : 'A, ∀ R : 'A -> 'A -> bool, ∀ y : 'A, RELPOW (SUC n) R x y <=> (∃ z : 'A, RELPOW n R x z ∧ R z y))) => (|- (∀ R : 'A -> 'A -> bool, ∀ x y : 'A, RELPOW 0 R x y <=> x = y) ∧ (∀ n : num, ∀ x : 'A, ∀ R : 'A -> 'A -> bool, ∀ y : 'A, RELPOW (SUC n) R x y <=> (∃ z : 'A, RELPOW n R x z ∧ R z y)))
  #|state ind_def RC_RULES RC_INDUCT RC_CASES
  #|state ind_def SC_RULES SC_INDUCT SC_CASES
  #|state ind_def TC_RULES TC_INDUCT TC_CASES

///|
fn init {
  @theory.register_interface("Library/rstc", theory_interface)
}
