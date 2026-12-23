// Checked-in human-readable theory interface for Examples/reduct.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/reduct`.

///|
pub let theory_interface : String =
  #|theory "Examples/reduct"
  #|
  #|const fld : ('?1 -> '?1 -> bool) -> '?1 -> bool
  #|const NORMAL : ('A -> 'A -> bool) -> 'A -> bool
  #|const CR : ('A -> 'A -> bool) -> bool
  #|const WCR : ('A -> 'A -> bool) -> bool
  #|const WN : ('A -> 'A -> bool) -> bool
  #|const SN : ('A -> 'A -> bool) -> bool
  #|const TREE : ('A -> 'A -> bool) -> bool
  #|const LF : ('A -> 'A -> bool) -> bool
  #|const JOINABLE : ('?1 -> '?1 -> bool) -> '?1 -> '?1 -> bool
  #|
  #|def fld['?1] = (λ _v1 : '?1 -> '?1 -> bool, GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (∃ y : '?1, _v1 x y ∨ _v1 y x) x))
  #|def NORMAL['A] = (λ _v1 : 'A -> 'A -> bool, λ _v2 : 'A, ¬(∃ y : 'A, _v1 _v2 y))
  #|def CR['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x y1 y2 : 'A, _v1 x y1 ∧ _v1 x y2 ==> (∃ z : 'A, _v1 y1 z ∧ _v1 y2 z))
  #|def WCR['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x y1 y2 : 'A, _v1 x y1 ∧ _v1 x y2 ==> (∃ z : 'A, RTC _v1 y1 z ∧ RTC _v1 y2 z))
  #|def WN['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x : 'A, ∃ y : 'A, RTC _v1 x y ∧ NORMAL _v1 y)
  #|def SN['A] = (λ _v1 : 'A -> 'A -> bool, ¬(∃ seq : num -> 'A, ∀ n : num, _v1 (seq n) (seq (SUC n))))
  #|def TREE['A] = (λ _v1 : 'A -> 'A -> bool, (∀ y : 'A, ¬TC _v1 y y) ∧ (∃ a : 'A, IN a (fld _v1) ∧ (∀ y : 'A, IN y (fld _v1) ==> y = a ∨ TC _v1 a y ∧ (∃! x : 'A, _v1 x y))))
  #|def LF['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x : 'A, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (_v1 x y) y)))
  #|def JOINABLE['?1] = (λ _v1 : '?1 -> '?1 -> bool, λ _v2 _v3 : '?1, ∃ u : '?1, RTC _v1 _v2 u ∧ RTC _v1 _v3 u)
  #|
  #|thm fld = |- ∀ R : '?1 -> '?1 -> bool, fld R = GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (∃ y : '?1, R x y ∨ R y x) x)
  #|thm NORMAL = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, NORMAL R x <=> ¬(∃ y : 'A, R x y)
  #|thm CR = |- ∀ R : 'A -> 'A -> bool, CR R <=> (∀ x y1 y2 : 'A, R x y1 ∧ R x y2 ==> (∃ z : 'A, R y1 z ∧ R y2 z))
  #|thm WCR = |- ∀ R : 'A -> 'A -> bool, WCR R <=> (∀ x y1 y2 : 'A, R x y1 ∧ R x y2 ==> (∃ z : 'A, RTC R y1 z ∧ RTC R y2 z))
  #|thm WN = |- ∀ R : 'A -> 'A -> bool, WN R <=> (∀ x : 'A, ∃ y : 'A, RTC R x y ∧ NORMAL R y)
  #|thm SN = |- ∀ R : 'A -> 'A -> bool, SN R <=> ¬(∃ seq : num -> 'A, ∀ n : num, R (seq n) (seq (SUC n)))
  #|thm TREE = |- ∀ R : 'A -> 'A -> bool, TREE R <=> (∀ y : 'A, ¬TC R y y) ∧ (∃ a : 'A, IN a (fld R) ∧ (∀ y : 'A, IN y (fld R) ==> y = a ∨ TC R a y ∧ (∃! x : 'A, R x y)))
  #|thm LF = |- ∀ R : 'A -> 'A -> bool, LF R <=> (∀ x : 'A, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (R x y) y)))
  #|thm SN_WF = |- ∀ R : 'A -> 'A -> bool, SN R <=> WF (INV R)
  #|thm SN_PRESERVE = |- ∀ R : 'A -> 'A -> bool, SN R <=> (∀ P : 'A -> bool, (∀ x : 'A, P x ==> (∃ y : 'A, P y ∧ R x y)) ==> ¬(∃ x : 'A, P x))
  #|thm SN_NOETHERIAN = |- ∀ R : 'A -> 'A -> bool, SN R <=> (∀ P : 'A -> bool, (∀ x : 'A, (∀ y : 'A, R x y ==> P y) ==> P x) ==> (∀ x : 'A, P x))
  #|thm NORMAL_TC = [x : 'A] |- ∀ R : 'A -> 'A -> bool, NORMAL (TC R) x <=> NORMAL R x
  #|thm NORMAL_RTC = [x : 'A] |- ∀ R : 'A -> 'A -> bool, NORMAL R x ==> (∀ y : 'A, RTC R x y <=> x = y)
  #|thm WN_TC = |- ∀ R : 'A -> 'A -> bool, WN (TC R) <=> WN R
  #|thm SN_TC = |- ∀ R : 'A -> 'A -> bool, SN (TC R) <=> SN R
  #|thm SN_WN = |- ∀ R : 'A -> 'A -> bool, SN R ==> WN R
  #|thm RC_CR = |- ∀ R : 'A -> 'A -> bool, CR R ==> CR (RC R)
  #|thm STRIP_LEMMA = |- ∀ R S : 'A -> 'A -> bool, (∀ x y1 y2 : 'A, R x y1 ∧ S x y2 ==> (∃ z : 'A, S y1 z ∧ R y2 z)) ==> (∀ x y1 y2 : 'A, TC R x y1 ∧ S x y2 ==> (∃ z : 'A, S y1 z ∧ TC R y2 z))
  #|thm TC_CR = |- ∀ R : 'A -> 'A -> bool, CR R ==> CR (TC R)
  #|thm RTC_CR = |- ∀ R : 'A -> 'A -> bool, CR R ==> CR (RTC R)
  #|thm STC_CR = |- ∀ R : 'A -> 'A -> bool, CR (RTC R) <=> (∀ x y : 'A, RSTC R x y ==> (∃ z : 'A, RTC R x z ∧ RTC R y z))
  #|thm NORM_CR = |- ∀ R : 'A -> 'A -> bool, WN R ==> (CR (RTC R) <=> (∀ x y1 y2 : 'A, RTC R x y1 ∧ NORMAL R y1 ∧ RTC R x y2 ∧ NORMAL R y2 ==> y1 = y2))
  #|thm CR_NORM = |- ∀ R : 'A -> 'A -> bool, WN R ∧ CR (RTC R) <=> (∀ x : 'A, ∃! y : 'A, RTC R x y ∧ NORMAL R y)
  #|thm NEWMAN_LEMMA = |- ∀ R : 'A -> 'A -> bool, SN R ∧ WCR R ==> CR (RTC R)
  #|thm LF_TC_FINITE = |- ∀ R : 'A -> 'A -> bool, LF R ∧ SN R ==> (∀ x : 'A, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (TC R x y) y)))
  #|thm SN_NOLOOP = |- ∀ R : 'A -> 'A -> bool, SN R ==> (∀ z : 'A, ¬TC R z z)
  #|thm RELPOW_RTC = |- ∀ R : 'A -> 'A -> bool, ∀ n : num, ∀ x y : 'A, RELPOW n R x y ==> RTC R x y
  #|thm RTC_TC_LEMMA = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (RTC R x y) y) = INSERT x (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%2` (TC R x y) y))
  #|thm HAS_SIZE_SUBSET = |- ∀ s t : 'A -> bool, ∀ m n : num, HAS_SIZE s m ∧ HAS_SIZE t n ∧ SUBSET s t ==> m <= n
  #|thm FC_FINITE_BOUND_LEMMA = [x : 'A] |- ∀ R : 'A -> 'A -> bool, (∀ z : 'A, ¬TC R z z) ==> (∀ n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (RTC R x y) y)) n ==> (∀ m : num, ∀ y : 'A, RELPOW m R x y ==> m <= n))
  #|thm FC_FINITE_BOUND = |- ∀ R : 'A -> 'A -> bool, ∀ x : 'A, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (RTC R x y) y)) ∧ (∀ z : 'A, ¬TC R z z) ==> (∃ N : num, ∀ n : num, ∀ y : 'A, RELPOW n R x y ==> n <= N)
  #|thm BOUND_SN = |- ∀ R : 'A -> 'A -> bool, (∀ x : 'A, ∃ N : num, ∀ n : num, ∀ y : 'A, RELPOW n R x y ==> n <= N) ==> SN R
  #|thm LF_SN_BOUND = |- ∀ R : 'A -> 'A -> bool, LF R ==> (SN R <=> (∀ x : 'A, ∃ N : num, ∀ n : num, ∀ y : 'A, RELPOW n R x y ==> n <= N))
  #|thm TREE_FLD = |- ∀ R : 'A -> 'A -> bool, TREE R ==> (∃ a : 'A, fld R = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (RTC R a y) y))
  #|thm KOENIG_LEMMA = |- ∀ R : 'A -> 'A -> bool, TREE R ∧ LF R ∧ SN R ==> FINITE (fld R)
  #|thm JOINABLE = |- ∀ s : '?1, ∀ R : '?1 -> '?1 -> bool, ∀ t : '?1, JOINABLE R s t <=> (∃ u : '?1, RTC R s u ∧ RTC R t u)
  #|thm JOINABLE_REFL = |- ∀ R : '?1 -> '?1 -> bool, ∀ t : '?1, JOINABLE R t t
  #|thm JOINABLE_SYM = |- ∀ R : '?1 -> '?1 -> bool, ∀ s t : '?1, JOINABLE R s t <=> JOINABLE R t s
  #|thm JOINABLE_TRANS_R = |- ∀ R : '?1 -> '?1 -> bool, ∀ s t u : '?1, R s t ∧ JOINABLE R t u ==> JOINABLE R s u
  #|thm CR_RSTC_JOINABLE = |- ∀ R : 'A -> 'A -> bool, CR (RTC R) ==> (∀ x y : 'A, RSTC R x y <=> JOINABLE R x y)
  #|thm JOINABLE_TRANS = |- ∀ R : '?1 -> '?1 -> bool, CR (RTC R) <=> (∀ x y z : '?1, JOINABLE R x y ∧ JOINABLE R y z ==> JOINABLE R x z)
  #|
  #|state pair_def fld
  #|state pair_def NORMAL
  #|state pair_def CR
  #|state pair_def WCR
  #|state pair_def WN
  #|state pair_def SN
  #|state pair_def TREE
  #|state pair_def LF
  #|state pair_def JOINABLE

///|
fn init {
  @theory.register_interface("Examples/reduct", theory_interface)
}
