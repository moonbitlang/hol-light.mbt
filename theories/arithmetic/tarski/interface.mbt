// Checked-in human-readable theory interface for Arithmetic/tarski.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/arithmetic/tarski`.

///|
pub let theory_interface : String =
  #|theory "Arithmetic/tarski"
  #|
  #|const number : num -> num
  #|const denumber : num -> num
  #|const gterm : term -> num
  #|const gform : form -> num
  #|const gnumeral : num -> num -> bool
  #|const arith_gnumeral1 : term -> term -> form
  #|const arith_gnumeral1' : term -> term -> form
  #|const arith_gnumeral : term -> term -> form
  #|const qdiag : num -> form -> form
  #|const arith_qdiag : num -> term -> term -> form
  #|const diagonalize : num -> form -> form
  #|const fixpoint : num -> form -> form
  #|const definable_by : (form -> bool) -> (num -> bool) -> bool
  #|const definable : (num -> bool) -> bool
  #|
  #|def number = (λ _v1 : num, 2 * DIV _v1 2 + (1 - MOD _v1 2))
  #|def denumber = number
  #|def gterm = `@` (λ gterm : prod(num, prod(num, prod(num, prod(num, num)))) -> term -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ x : num, gterm _v1 (V x) = NPAIR 0 (number x)) ∧ gterm _v1 Z = NPAIR 1 0 ∧ (∀ t : term, gterm _v1 (Suc t) = NPAIR 2 (gterm _v1 t)) ∧ (∀ s t : term, gterm _v1 (`++` s t) = NPAIR 3 (NPAIR (gterm _v1 s) (gterm _v1 t))) ∧ (∀ s t : term, gterm _v1 (`**` s t) = NPAIR 4 (NPAIR (gterm _v1 s) (gterm _v1 t)))) (103, 116, 101, 114, 109)
  #|def gform = `@` (λ gform : prod(num, prod(num, prod(num, prod(num, num)))) -> form -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), gform _v1 False = NPAIR 0 0 ∧ gform _v1 True = NPAIR 0 1 ∧ (∀ s t : term, gform _v1 (`===` s t) = NPAIR 1 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform _v1 (`<<` s t) = NPAIR 2 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform _v1 (`<<=` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ p : form, gform _v1 (Not p) = NPAIR 4 (gform _v1 p)) ∧ (∀ p q : form, gform _v1 (`&&` p q) = NPAIR 5 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`||` p q) = NPAIR 6 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`-->` p q) = NPAIR 7 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`<->` p q) = NPAIR 8 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ x : num, ∀ p : form, gform _v1 (`!!` x p) = NPAIR 9 (NPAIR (number x) (gform _v1 p))) ∧ (∀ x : num, ∀ p : form, gform _v1 (`??` x p) = NPAIR 10 (NPAIR (number x) (gform _v1 p)))) (103, 102, 111, 114, 109)
  #|def gnumeral = (λ _v1 _v2 : num, gterm (numeral _v1) = _v2)
  #|def arith_gnumeral1 = (λ _v1 _v2 : term, formsubst (`|->` 3 _v1 (`|->` 4 _v2 V)) (`??` 0 (`??` 1 (`&&` (`===` (V 3) (arith_pair (V 0) (V 1))) (`===` (V 4) (arith_pair (Suc (V 0)) (arith_pair (numeral 2) (V 1))))))))
  #|def arith_gnumeral1' = (λ _v1 _v2 : term, arith_rtc arith_gnumeral1 _v1 _v2)
  #|def arith_gnumeral = (λ _v1 _v2 : term, formsubst (`|->` 0 _v1 (`|->` 1 _v2 V)) (arith_gnumeral1' (arith_pair Z (numeral 3)) (arith_pair (V 0) (V 1))))
  #|def qdiag = (λ _v1 : num, λ _v2 : form, qsubst (_v1, numeral (gform _v2)) _v2)
  #|def arith_qdiag = (λ _v1 : num, λ _v2 _v3 : term, formsubst (`|->` 1 _v2 (`|->` 2 _v3 V)) (`??` 3 (`&&` (arith_gnumeral (V 1) (V 3)) (`===` (arith_pair (numeral 10) (arith_pair (numeral (number _v1)) (arith_pair (numeral 5) (arith_pair (arith_pair (numeral 1) (arith_pair (arith_pair (numeral 0) (numeral (number _v1))) (V 3))) (V 1))))) (V 2)))))
  #|def diagonalize = (λ _v1 : num, λ _v2 : form, LET (λ y : num, LET_END (`??` y (`&&` (arith_qdiag _v1 (V _v1) (V y)) (formsubst (`|->` _v1 (V y) V) _v2)))) (VARIANT (INSERT _v1 (FV _v2))))
  #|def fixpoint = (λ _v1 : num, λ _v2 : form, qdiag _v1 (diagonalize _v1 _v2))
  #|def definable_by = (λ _v1 : form -> bool, λ _v2 : num -> bool, ∃ p : form, ∃ x : num, _v1 p ∧ (∀ v : num -> num, holds v p <=> IN (v x) _v2))
  #|def definable = (λ _v1 : num -> bool, ∃ p : form, ∃ x : num, ∀ v : num -> num, holds v p <=> IN (v x) _v1)
  #|
  #|thm number = |- ∀ x : num, number x = 2 * DIV x 2 + (1 - MOD x 2)
  #|thm denumber = |- denumber = number
  #|thm NUMBER_DENUMBER = |- (∀ s : num, denumber (number s) = s) ∧ (∀ n : num, number (denumber n) = n)
  #|thm NUMBER_INJ = |- ∀ x y : num, number x = number y <=> x = y
  #|thm NUMBER_SURJ = |- ∀ y : num, ∃ x : num, number x = y
  #|thm gterm = [x : num, s : term, t : term] |- gterm (V x) = NPAIR 0 (number x) ∧ gterm Z = NPAIR 1 0 ∧ gterm (Suc t) = NPAIR 2 (gterm t) ∧ gterm (`++` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t)) ∧ gterm (`**` s t) = NPAIR 4 (NPAIR (gterm s) (gterm t))
  #|thm gform = [s : term, t : term, q : form, x : num, p : form] |- gform False = NPAIR 0 0 ∧ gform True = NPAIR 0 1 ∧ gform (`===` s t) = NPAIR 1 (NPAIR (gterm s) (gterm t)) ∧ gform (`<<` s t) = NPAIR 2 (NPAIR (gterm s) (gterm t)) ∧ gform (`<<=` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t)) ∧ gform (Not p) = NPAIR 4 (gform p) ∧ gform (`&&` p q) = NPAIR 5 (NPAIR (gform p) (gform q)) ∧ gform (`||` p q) = NPAIR 6 (NPAIR (gform p) (gform q)) ∧ gform (`-->` p q) = NPAIR 7 (NPAIR (gform p) (gform q)) ∧ gform (`<->` p q) = NPAIR 8 (NPAIR (gform p) (gform q)) ∧ gform (`!!` x p) = NPAIR 9 (NPAIR (number x) (gform p)) ∧ gform (`??` x p) = NPAIR 10 (NPAIR (number x) (gform p))
  #|thm GTERM_INJ = |- ∀ s t : term, gterm s = gterm t <=> s = t
  #|thm GFORM_INJ = |- ∀ p q : form, gform p = gform q <=> p = q
  #|thm GTERM_CASES = [x : num, u : term, m : num, n : num] |- (gterm u = NPAIR 0 (number x) <=> u = V x) ∧ (gterm u = NPAIR 1 0 <=> u = Z) ∧ (gterm u = NPAIR 2 n <=> (∃ t : term, u = Suc t ∧ gterm t = n)) ∧ (gterm u = NPAIR 3 (NPAIR m n) <=> (∃ s t : term, u = `++` s t ∧ gterm s = m ∧ gterm t = n)) ∧ (gterm u = NPAIR 4 (NPAIR m n) <=> (∃ s t : term, u = `**` s t ∧ gterm s = m ∧ gterm t = n))
  #|thm GFORM_CASES = [m : num, r : form, x : num, n : num] |- (gform r = NPAIR 0 0 <=> r = False) ∧ (gform r = NPAIR 0 1 <=> r = True) ∧ (gform r = NPAIR 1 (NPAIR m n) <=> (∃ s t : term, r = `===` s t ∧ gterm s = m ∧ gterm t = n)) ∧ (gform r = NPAIR 2 (NPAIR m n) <=> (∃ s t : term, r = `<<` s t ∧ gterm s = m ∧ gterm t = n)) ∧ (gform r = NPAIR 3 (NPAIR m n) <=> (∃ s t : term, r = `<<=` s t ∧ gterm s = m ∧ gterm t = n)) ∧ (gform r = NPAIR 4 n <=> (∃ p : form, r = Not p ∧ gform p = n)) ∧ (gform r = NPAIR 5 (NPAIR m n) <=> (∃ p q : form, r = `&&` p q ∧ gform p = m ∧ gform q = n)) ∧ (gform r = NPAIR 6 (NPAIR m n) <=> (∃ p q : form, r = `||` p q ∧ gform p = m ∧ gform q = n)) ∧ (gform r = NPAIR 7 (NPAIR m n) <=> (∃ p q : form, r = `-->` p q ∧ gform p = m ∧ gform q = n)) ∧ (gform r = NPAIR 8 (NPAIR m n) <=> (∃ p q : form, r = `<->` p q ∧ gform p = m ∧ gform q = n)) ∧ (gform r = NPAIR 9 (NPAIR (number x) n) <=> (∃ p : form, r = `!!` x p ∧ gform p = n)) ∧ (gform r = NPAIR 10 (NPAIR (number x) n) <=> (∃ p : form, r = `??` x p ∧ gform p = n))
  #|thm gnumeral = |- ∀ m n : num, gnumeral m n <=> gterm (numeral m) = n
  #|thm arith_gnumeral1 = |- ∀ a b : term, arith_gnumeral1 a b = formsubst (`|->` 3 a (`|->` 4 b V)) (`??` 0 (`??` 1 (`&&` (`===` (V 3) (arith_pair (V 0) (V 1))) (`===` (V 4) (arith_pair (Suc (V 0)) (arith_pair (numeral 2) (V 1)))))))
  #|thm ARITH_GNUMERAL1 = |- ∀ v : num -> num, ∀ a b : term, holds v (arith_gnumeral1 a b) <=> (∃ x y : num, termval v a = NPAIR x y ∧ termval v b = NPAIR (SUC x) (NPAIR 2 y))
  #|thm FV_GNUMERAL1 = |- ∀ s t : term, FV (arith_gnumeral1 s t) = UNION (FVT s) (FVT t)
  #|thm arith_gnumeral1' = |- ∀ x y : term, arith_gnumeral1' x y = arith_rtc arith_gnumeral1 x y
  #|thm ARITH_GNUMERAL1' = |- ∀ v : num -> num, ∀ s t : term, holds v (arith_gnumeral1' s t) <=> RTC (λ a b : num, ∃ x y : num, a = NPAIR x y ∧ b = NPAIR (SUC x) (NPAIR 2 y)) (termval v s) (termval v t)
  #|thm FV_GNUMERAL1' = |- ∀ s t : term, FV (arith_gnumeral1' s t) = UNION (FVT s) (FVT t)
  #|thm arith_gnumeral = |- ∀ n p : term, arith_gnumeral n p = formsubst (`|->` 0 n (`|->` 1 p V)) (arith_gnumeral1' (arith_pair Z (numeral 3)) (arith_pair (V 0) (V 1)))
  #|thm ARITH_GNUMERAL = |- ∀ v : num -> num, ∀ s t : term, holds v (arith_gnumeral s t) <=> gnumeral (termval v s) (termval v t)
  #|thm FV_GNUMERAL = |- ∀ s t : term, FV (arith_gnumeral s t) = UNION (FVT s) (FVT t)
  #|thm qdiag = |- ∀ x : num, ∀ q : form, qdiag x q = qsubst (x, numeral (gform q)) q
  #|thm arith_qdiag = |- ∀ s t : term, ∀ x : num, arith_qdiag x s t = formsubst (`|->` 1 s (`|->` 2 t V)) (`??` 3 (`&&` (arith_gnumeral (V 1) (V 3)) (`===` (arith_pair (numeral 10) (arith_pair (numeral (number x)) (arith_pair (numeral 5) (arith_pair (arith_pair (numeral 1) (arith_pair (arith_pair (numeral 0) (numeral (number x))) (V 3))) (V 1))))) (V 2))))
  #|thm QDIAG_FV = [q : form, x : num] |- FV (qdiag x q) = DELETE (FV q) x
  #|thm HOLDS_QDIAG = |- ∀ v : num -> num, ∀ x : num, ∀ q : form, holds v (qdiag x q) <=> holds (`|->` x (gform q) v) q
  #|thm ARITH_QDIAG = [s : term, v : num -> num, t : term, x : num, p : form] |- termval v s = gform p ==> (holds v (arith_qdiag x s t) <=> termval v t = gform (qdiag x p))
  #|thm FV_QDIAG = |- ∀ x : num, ∀ s t : term, FV (arith_qdiag x s t) = UNION (FVT s) (FVT t)
  #|thm diagonalize = |- ∀ x : num, ∀ q : form, diagonalize x q = LET (λ y : num, LET_END (`??` y (`&&` (arith_qdiag x (V x) (V y)) (formsubst (`|->` x (V y) V) q)))) (VARIANT (INSERT x (FV q)))
  #|thm FV_DIAGONALIZE = |- ∀ x : num, ∀ q : form, FV (diagonalize x q) = INSERT x (FV q)
  #|thm ARITH_DIAGONALIZE = [x : num, p : form, v : num -> num] |- v x = gform p ==> (∀ q : form, holds v (diagonalize x q) <=> holds (`|->` x (gform (qdiag x p)) v) q)
  #|thm fixpoint = |- ∀ x : num, ∀ q : form, fixpoint x q = qdiag x (diagonalize x q)
  #|thm FV_FIXPOINT = |- ∀ x : num, ∀ p : form, FV (fixpoint x p) = DELETE (FV p) x
  #|thm HOLDS_FIXPOINT = |- ∀ x : num, ∀ p : form, ∀ v : num -> num, holds v (fixpoint x p) <=> holds (`|->` x (gform (fixpoint x p)) v) p
  #|thm HOLDS_IFF_FIXPOINT = |- ∀ x : num, ∀ p : form, ∀ v : num -> num, holds v (`<->` (fixpoint x p) (qsubst (x, numeral (gform (fixpoint x p))) p))
  #|thm CARNAP = |- ∀ x : num, ∀ q : form, ∃ p : form, FV p = DELETE (FV q) x ∧ arithtrue (`<->` p (qsubst (x, numeral (gform p)) q))
  #|thm definable_by = |- ∀ P : form -> bool, ∀ s : num -> bool, definable_by P s <=> (∃ p : form, ∃ x : num, P p ∧ (∀ v : num -> num, holds v p <=> IN (v x) s))
  #|thm definable = |- ∀ s : num -> bool, definable s <=> (∃ p : form, ∃ x : num, ∀ v : num -> num, holds v p <=> IN (v x) s)
  #|thm TARSKI_THEOREM = |- ¬definable (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : form, SETSPEC `GEN%PVAR%1` (arithtrue p) (gform p)))
  #|
  #|state pair_def number
  #|state pair_def denumber
  #|state pair_def (|- gterm = `@` (λ gterm : prod(num, prod(num, prod(num, prod(num, num)))) -> term -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ x : num, gterm _v1 (V x) = NPAIR 0 (number x)) ∧ gterm _v1 Z = NPAIR 1 0 ∧ (∀ t : term, gterm _v1 (Suc t) = NPAIR 2 (gterm _v1 t)) ∧ (∀ s t : term, gterm _v1 (`++` s t) = NPAIR 3 (NPAIR (gterm _v1 s) (gterm _v1 t))) ∧ (∀ s t : term, gterm _v1 (`**` s t) = NPAIR 4 (NPAIR (gterm _v1 s) (gterm _v1 t)))) (103, 116, 101, 114, 109))
  #|state pair_def (|- gform = `@` (λ gform : prod(num, prod(num, prod(num, prod(num, num)))) -> form -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), gform _v1 False = NPAIR 0 0 ∧ gform _v1 True = NPAIR 0 1 ∧ (∀ s t : term, gform _v1 (`===` s t) = NPAIR 1 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform _v1 (`<<` s t) = NPAIR 2 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform _v1 (`<<=` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ p : form, gform _v1 (Not p) = NPAIR 4 (gform _v1 p)) ∧ (∀ p q : form, gform _v1 (`&&` p q) = NPAIR 5 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`||` p q) = NPAIR 6 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`-->` p q) = NPAIR 7 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ p q : form, gform _v1 (`<->` p q) = NPAIR 8 (NPAIR (gform _v1 p) (gform _v1 q))) ∧ (∀ x : num, ∀ p : form, gform _v1 (`!!` x p) = NPAIR 9 (NPAIR (number x) (gform _v1 p))) ∧ (∀ x : num, ∀ p : form, gform _v1 (`??` x p) = NPAIR 10 (NPAIR (number x) (gform _v1 p)))) (103, 102, 111, 114, 109))
  #|state pair_def gnumeral
  #|state pair_def arith_gnumeral1
  #|state pair_def arith_gnumeral1'
  #|state pair_def arith_gnumeral
  #|state pair_def qdiag
  #|state pair_def arith_qdiag
  #|state pair_def diagonalize
  #|state pair_def fixpoint
  #|state pair_def definable_by
  #|state pair_def definable
  #|state spec ["gterm"] (|- ∃ gterm : term -> num, (∀ x : num, gterm (V x) = NPAIR 0 (number x)) ∧ gterm Z = NPAIR 1 0 ∧ (∀ t : term, gterm (Suc t) = NPAIR 2 (gterm t)) ∧ (∀ s t : term, gterm (`++` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gterm (`**` s t) = NPAIR 4 (NPAIR (gterm s) (gterm t)))) => (|- (∀ x : num, gterm (V x) = NPAIR 0 (number x)) ∧ gterm Z = NPAIR 1 0 ∧ (∀ t : term, gterm (Suc t) = NPAIR 2 (gterm t)) ∧ (∀ s t : term, gterm (`++` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gterm (`**` s t) = NPAIR 4 (NPAIR (gterm s) (gterm t))))
  #|state spec ["gform"] (|- ∃ gform : form -> num, gform False = NPAIR 0 0 ∧ gform True = NPAIR 0 1 ∧ (∀ s t : term, gform (`===` s t) = NPAIR 1 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform (`<<` s t) = NPAIR 2 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform (`<<=` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ p : form, gform (Not p) = NPAIR 4 (gform p)) ∧ (∀ p q : form, gform (`&&` p q) = NPAIR 5 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`||` p q) = NPAIR 6 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`-->` p q) = NPAIR 7 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`<->` p q) = NPAIR 8 (NPAIR (gform p) (gform q))) ∧ (∀ x : num, ∀ p : form, gform (`!!` x p) = NPAIR 9 (NPAIR (number x) (gform p))) ∧ (∀ x : num, ∀ p : form, gform (`??` x p) = NPAIR 10 (NPAIR (number x) (gform p)))) => (|- gform False = NPAIR 0 0 ∧ gform True = NPAIR 0 1 ∧ (∀ s t : term, gform (`===` s t) = NPAIR 1 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform (`<<` s t) = NPAIR 2 (NPAIR (gterm s) (gterm t))) ∧ (∀ s t : term, gform (`<<=` s t) = NPAIR 3 (NPAIR (gterm s) (gterm t))) ∧ (∀ p : form, gform (Not p) = NPAIR 4 (gform p)) ∧ (∀ p q : form, gform (`&&` p q) = NPAIR 5 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`||` p q) = NPAIR 6 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`-->` p q) = NPAIR 7 (NPAIR (gform p) (gform q))) ∧ (∀ p q : form, gform (`<->` p q) = NPAIR 8 (NPAIR (gform p) (gform q))) ∧ (∀ x : num, ∀ p : form, gform (`!!` x p) = NPAIR 9 (NPAIR (number x) (gform p))) ∧ (∀ x : num, ∀ p : form, gform (`??` x p) = NPAIR 10 (NPAIR (number x) (gform p))))

///|
fn init {
  @theory.register_interface("Arithmetic/tarski", theory_interface)
}
