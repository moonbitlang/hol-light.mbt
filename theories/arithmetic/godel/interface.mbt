// Checked-in human-readable theory interface for Arithmetic/godel.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/arithmetic/godel`.

///|
pub let theory_interface : String =
  #|theory "Arithmetic/godel"
  #|
  #|const sigmapi : bool -> num -> form -> bool
  #|const SIGMA : num -> form -> bool
  #|const PI : num -> form -> bool
  #|const DELTA : num -> form -> bool
  #|const hsentence : (term -> form) -> form
  #|const gsentence : (term -> form) -> form
  #|const ground : term -> bool
  #|const complete_for : (form -> bool) -> (form -> bool) -> bool
  #|const sound_for : (form -> bool) -> (form -> bool) -> bool
  #|const consistent : (form -> bool) -> bool
  #|
  #|def sigmapi = (λ a0 : bool, λ a1 : num, λ a2 : form, ∀ sigmapi' : bool -> num -> form -> bool, (∀ a0 : bool, ∀ a1 : num, ∀ a2 : form, a2 = False ∨ a2 = True ∨ (∃ s t : term, a2 = `===` s t) ∨ (∃ s t : term, a2 = `<<` s t) ∨ (∃ s t : term, a2 = `<<=` s t) ∨ (∃ p : form, a2 = Not p ∧ sigmapi' (¬a0) a1 p) ∨ (∃ p q : form, a2 = `&&` p q ∧ sigmapi' a0 a1 p ∧ sigmapi' a0 a1 q) ∨ (∃ p q : form, a2 = `||` p q ∧ sigmapi' a0 a1 p ∧ sigmapi' a0 a1 q) ∨ (∃ p q : form, a2 = `-->` p q ∧ sigmapi' (¬a0) a1 p ∧ sigmapi' a0 a1 q) ∨ (∃ p q : form, a2 = `<->` p q ∧ (∀ b : bool, sigmapi' b a1 p) ∧ (∀ b : bool, sigmapi' b a1 q)) ∨ (∃ x : num, ∃ p : form, (a0 <=> T) ∧ a2 = `??` x p ∧ sigmapi' T a1 p ∧ ¬(a1 = 0)) ∨ (∃ x : num, ∃ p : form, (a0 <=> F) ∧ a2 = `!!` x p ∧ sigmapi' F a1 p ∧ ¬(a1 = 0)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `??` x (`&&` (`<<` (V x) t) p) ∧ sigmapi' a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `??` x (`&&` (`<<=` (V x) t) p) ∧ sigmapi' a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `!!` x (`-->` (`<<` (V x) t) p) ∧ sigmapi' a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `!!` x (`-->` (`<<=` (V x) t) p) ∧ sigmapi' a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ b : bool, ∃ n : num, a1 = n + 1 ∧ sigmapi' b n a2) ==> sigmapi' a0 a1 a2) ==> sigmapi' a0 a1 a2)
  #|def SIGMA = sigmapi T
  #|def PI = sigmapi F
  #|def DELTA = (λ _v1 : num, λ _v2 : form, SIGMA _v1 _v2 ∧ PI _v1 _v2)
  #|def hsentence = (λ _v1 : term -> form, fixpoint 0 (arith_prov _v1 (arith_pair (numeral 4) (V 0))))
  #|def gsentence = (λ _v1 : term -> form, Not (hsentence _v1))
  #|def ground = (λ _v1 : term, FVT _v1 = EMPTY[num])
  #|def complete_for = (λ _v1 _v2 : form -> bool, ∀ p : form, _v1 p ∧ arithtrue p ==> `|--` _v2 p)
  #|def sound_for = (λ _v1 _v2 : form -> bool, ∀ p : form, _v1 p ∧ `|--` _v2 p ==> arithtrue p)
  #|def consistent = (λ _v1 : form -> bool, ¬(∃ p : form, `|--` _v1 p ∧ `|--` _v1 (Not p)))
  #|
  #|thm sigmapi_RULES = |- (∀ b : bool, ∀ n : num, sigmapi b n False) ∧ (∀ b : bool, ∀ n : num, sigmapi b n True) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi b n (`===` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi b n (`<<` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi b n (`<<=` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ p : form, sigmapi (¬b) n p ==> sigmapi b n (Not p)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi b n p ∧ sigmapi b n q ==> sigmapi b n (`&&` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi b n p ∧ sigmapi b n q ==> sigmapi b n (`||` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi (¬b) n p ∧ sigmapi b n q ==> sigmapi b n (`-->` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, (∀ b : bool, sigmapi b n p) ∧ (∀ b : bool, sigmapi b n q) ==> sigmapi b n (`<->` p q)) ∧ (∀ n x : num, ∀ p : form, sigmapi T n p ∧ ¬(n = 0) ==> sigmapi T n (`??` x p)) ∧ (∀ n x : num, ∀ p : form, sigmapi F n p ∧ ¬(n = 0) ==> sigmapi F n (`!!` x p)) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi b n p ∧ ¬IN x (FVT t) ==> sigmapi b n (`??` x (`&&` (`<<` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi b n p ∧ ¬IN x (FVT t) ==> sigmapi b n (`??` x (`&&` (`<<=` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi b n p ∧ ¬IN x (FVT t) ==> sigmapi b n (`!!` x (`-->` (`<<` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi b n p ∧ ¬IN x (FVT t) ==> sigmapi b n (`!!` x (`-->` (`<<=` (V x) t) p))) ∧ (∀ b c : bool, ∀ n : num, ∀ p : form, sigmapi b n p ==> sigmapi c (n + 1) p)
  #|thm sigmapi_INDUCT = |- ∀ sigmapi' : bool -> num -> form -> bool, (∀ b : bool, ∀ n : num, sigmapi' b n False) ∧ (∀ b : bool, ∀ n : num, sigmapi' b n True) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi' b n (`===` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi' b n (`<<` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ s t : term, sigmapi' b n (`<<=` s t)) ∧ (∀ b : bool, ∀ n : num, ∀ p : form, sigmapi' (¬b) n p ==> sigmapi' b n (Not p)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi' b n p ∧ sigmapi' b n q ==> sigmapi' b n (`&&` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi' b n p ∧ sigmapi' b n q ==> sigmapi' b n (`||` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, sigmapi' (¬b) n p ∧ sigmapi' b n q ==> sigmapi' b n (`-->` p q)) ∧ (∀ b : bool, ∀ n : num, ∀ p q : form, (∀ b : bool, sigmapi' b n p) ∧ (∀ b : bool, sigmapi' b n q) ==> sigmapi' b n (`<->` p q)) ∧ (∀ n x : num, ∀ p : form, sigmapi' T n p ∧ ¬(n = 0) ==> sigmapi' T n (`??` x p)) ∧ (∀ n x : num, ∀ p : form, sigmapi' F n p ∧ ¬(n = 0) ==> sigmapi' F n (`!!` x p)) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi' b n p ∧ ¬IN x (FVT t) ==> sigmapi' b n (`??` x (`&&` (`<<` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi' b n p ∧ ¬IN x (FVT t) ==> sigmapi' b n (`??` x (`&&` (`<<=` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi' b n p ∧ ¬IN x (FVT t) ==> sigmapi' b n (`!!` x (`-->` (`<<` (V x) t) p))) ∧ (∀ b : bool, ∀ n x : num, ∀ p : form, ∀ t : term, sigmapi' b n p ∧ ¬IN x (FVT t) ==> sigmapi' b n (`!!` x (`-->` (`<<=` (V x) t) p))) ∧ (∀ b c : bool, ∀ n : num, ∀ p : form, sigmapi' b n p ==> sigmapi' c (n + 1) p) ==> (∀ a0 : bool, ∀ a1 : num, ∀ a2 : form, sigmapi a0 a1 a2 ==> sigmapi' a0 a1 a2)
  #|thm sigmapi_CASES = |- ∀ a0 : bool, ∀ a1 : num, ∀ a2 : form, sigmapi a0 a1 a2 <=> a2 = False ∨ a2 = True ∨ (∃ s t : term, a2 = `===` s t) ∨ (∃ s t : term, a2 = `<<` s t) ∨ (∃ s t : term, a2 = `<<=` s t) ∨ (∃ p : form, a2 = Not p ∧ sigmapi (¬a0) a1 p) ∨ (∃ p q : form, a2 = `&&` p q ∧ sigmapi a0 a1 p ∧ sigmapi a0 a1 q) ∨ (∃ p q : form, a2 = `||` p q ∧ sigmapi a0 a1 p ∧ sigmapi a0 a1 q) ∨ (∃ p q : form, a2 = `-->` p q ∧ sigmapi (¬a0) a1 p ∧ sigmapi a0 a1 q) ∨ (∃ p q : form, a2 = `<->` p q ∧ (∀ b : bool, sigmapi b a1 p) ∧ (∀ b : bool, sigmapi b a1 q)) ∨ (∃ x : num, ∃ p : form, (a0 <=> T) ∧ a2 = `??` x p ∧ sigmapi T a1 p ∧ ¬(a1 = 0)) ∨ (∃ x : num, ∃ p : form, (a0 <=> F) ∧ a2 = `!!` x p ∧ sigmapi F a1 p ∧ ¬(a1 = 0)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `??` x (`&&` (`<<` (V x) t) p) ∧ sigmapi a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `??` x (`&&` (`<<=` (V x) t) p) ∧ sigmapi a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `!!` x (`-->` (`<<` (V x) t) p) ∧ sigmapi a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ x : num, ∃ p : form, ∃ t : term, a2 = `!!` x (`-->` (`<<=` (V x) t) p) ∧ sigmapi a0 a1 p ∧ ¬IN x (FVT t)) ∨ (∃ b : bool, ∃ n : num, a1 = n + 1 ∧ sigmapi b n a2)
  #|thm SIGMA = |- SIGMA = sigmapi T
  #|thm PI = |- PI = sigmapi F
  #|thm DELTA = |- ∀ n : num, ∀ p : form, DELTA n p <=> SIGMA n p ∧ PI n p
  #|thm SIGMAPI_PROP = |- (∀ n : num, ∀ b : bool, sigmapi b n False <=> T) ∧ (∀ n : num, ∀ b : bool, sigmapi b n True <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`===` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<=` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ p : form, sigmapi b n (Not p) <=> sigmapi (¬b) n p) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`&&` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`||` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`-->` p q) <=> sigmapi (¬b) n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`<->` p q) <=> (sigmapi b n p ∧ sigmapi (¬b) n p) ∧ sigmapi b n q ∧ sigmapi (¬b) n q)
  #|thm SIGMAPI_MONO_LEMMA = |- (∀ b : bool, ∀ n : num, ∀ p : form, sigmapi b n p ==> sigmapi b (n + 1) p) ∧ (∀ b : bool, ∀ n : num, ∀ p : form, ¬(n = 0) ∧ sigmapi b (n - 1) p ==> sigmapi b n p) ∧ (∀ b : bool, ∀ n : num, ∀ p : form, ¬(n = 0) ∧ sigmapi (¬b) (n - 1) p ==> sigmapi b n p)
  #|thm SIGMAPI_REV_EXISTS = |- ∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`??` x p) ==> sigmapi b n p
  #|thm SIGMAPI_REV_FORALL = |- ∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`!!` x p) ==> sigmapi b n p
  #|thm SIGMAPI_CLAUSES_CODE = |- (∀ n : num, ∀ b : bool, sigmapi b n False <=> T) ∧ (∀ n : num, ∀ b : bool, sigmapi b n True <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`===` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<=` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ p : form, sigmapi b n (Not p) <=> sigmapi (¬b) n p) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`&&` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`||` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`-->` p q) <=> sigmapi (¬b) n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`<->` p q) <=> (sigmapi b n p ∧ sigmapi (¬b) n p) ∧ sigmapi b n q ∧ sigmapi (¬b) n q) ∧ (∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`??` x p) <=> COND (b ∧ ¬(n = 0) ∨ (∃ q : form, ∃ t : term, (p = `&&` (`<<` (V x) t) q ∨ p = `&&` (`<<=` (V x) t) q) ∧ ¬IN x (FVT t))) (sigmapi b n p) (¬(n = 0) ∧ sigmapi (¬b) (n - 1) (`??` x p))) ∧ (∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`!!` x p) <=> COND (¬b ∧ ¬(n = 0) ∨ (∃ q : form, ∃ t : term, (p = `-->` (`<<` (V x) t) q ∨ p = `-->` (`<<=` (V x) t) q) ∧ ¬IN x (FVT t))) (sigmapi b n p) (¬(n = 0) ∧ sigmapi (¬b) (n - 1) (`!!` x p)))
  #|thm SIGMAPI_CLAUSES = |- (∀ n : num, ∀ b : bool, sigmapi b n False <=> T) ∧ (∀ n : num, ∀ b : bool, sigmapi b n True <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`===` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ s t : term, sigmapi b n (`<<=` s t) <=> T) ∧ (∀ n : num, ∀ b : bool, ∀ p : form, sigmapi b n (Not p) <=> sigmapi (¬b) n p) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`&&` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`||` p q) <=> sigmapi b n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`-->` p q) <=> sigmapi (¬b) n p ∧ sigmapi b n q) ∧ (∀ n : num, ∀ b : bool, ∀ p q : form, sigmapi b n (`<->` p q) <=> (sigmapi b n p ∧ sigmapi (¬b) n p) ∧ sigmapi b n q ∧ sigmapi (¬b) n q) ∧ (∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`??` x p) <=> COND (b ∧ ¬(n = 0) ∨ (∃ q : form, ∃ t : term, (p = `&&` (`<<` (V x) t) q ∨ p = `&&` (`<<=` (V x) t) q) ∧ ¬IN x (FVT t))) (sigmapi b n p) (2 <= n ∧ sigmapi (¬b) (n - 1) p)) ∧ (∀ n : num, ∀ b : bool, ∀ x : num, ∀ p : form, sigmapi b n (`!!` x p) <=> COND (¬b ∧ ¬(n = 0) ∨ (∃ q : form, ∃ t : term, (p = `-->` (`<<` (V x) t) q ∨ p = `-->` (`<<=` (V x) t) q) ∧ ¬IN x (FVT t))) (sigmapi b n p) (2 <= n ∧ sigmapi (¬b) (n - 1) p))
  #|thm SIGMAPI_FORMSUBST = |- ∀ p : form, ∀ v : num -> term, ∀ n : num, ∀ b : bool, sigmapi b n p ==> sigmapi b n (formsubst v p)
  #|thm SIGMAPI_DIVIDES = [b : bool] |- ∀ n : num, ∀ s t : term, sigmapi b n (arith_divides s t)
  #|thm SIGMAPI_PRIME = [b : bool] |- ∀ n : num, ∀ t : term, sigmapi b n (arith_prime t)
  #|thm SIGMAPI_PRIMEPOW = [b : bool] |- ∀ n : num, ∀ s t : term, sigmapi b n (arith_primepow s t)
  #|thm SIGMAPI_RTC = [R : term -> term -> form] |- (∀ s t : term, sigmapi T 1 (R s t)) ==> (∀ s t : term, sigmapi T 1 (arith_rtc R s t))
  #|thm SIGMAPI_RTCP = [R : term -> term -> term -> form] |- (∀ s t u : term, sigmapi T 1 (R s t u)) ==> (∀ s t u : term, sigmapi T 1 (arith_rtcp R s t u))
  #|thm SIGMAPI_TERM1 = |- ∀ s t : term, sigmapi T 1 (arith_term1 s t)
  #|thm SIGMAPI_TERM = |- ∀ t : term, sigmapi T 1 (arith_term t)
  #|thm SIGMAPI_FORM1 = |- ∀ s t : term, sigmapi T 1 (arith_form1 s t)
  #|thm SIGMAPI_FORM = |- ∀ t : term, sigmapi T 1 (arith_form t)
  #|thm SIGMAPI_FREETERM1 = |- ∀ s t u : term, sigmapi T 1 (arith_freeterm1 s t u)
  #|thm SIGMAPI_FREETERM = |- ∀ s t : term, sigmapi T 1 (arith_freeterm s t)
  #|thm SIGMAPI_FREEFORM1 = |- ∀ s t u : term, sigmapi T 1 (arith_freeform1 s t u)
  #|thm SIGMAPI_FREEFORM = |- ∀ s t : term, sigmapi T 1 (arith_freeform s t)
  #|thm SIGMAPI_AXIOM = |- ∀ t : term, sigmapi T 1 (arith_axiom t)
  #|thm SIGMAPI_PROV1 = |- ∀ A : term -> form, (∀ t : term, sigmapi T 1 (A t)) ==> (∀ s t : term, sigmapi T 1 (arith_prov1 A s t))
  #|thm SIGMAPI_PROV = [A : term -> form] |- (∀ t : term, sigmapi T 1 (A t)) ==> (∀ t : term, sigmapi T 1 (arith_prov A t))
  #|thm SIGMAPI_PRIMRECSTEP = [R : term -> term -> term -> form] |- (∀ s t u : term, sigmapi T 1 (R s t u)) ==> (∀ s t : term, sigmapi T 1 (arith_primrecstep R s t))
  #|thm SIGMAPI_PRIMREC = [R : term -> term -> term -> form, c : term] |- (∀ s t u : term, sigmapi T 1 (R s t u)) ==> (∀ s t : term, sigmapi T 1 (arith_primrec R c s t))
  #|thm SIGMAPI_GNUMERAL1 = |- ∀ s t : term, sigmapi T 1 (arith_gnumeral1 s t)
  #|thm SIGMAPI_GNUMERAL = |- ∀ s t : term, sigmapi T 1 (arith_gnumeral s t)
  #|thm SIGMAPI_QSUBST = |- ∀ x : num, ∀ n : term, ∀ p : form, sigmapi T 1 p ==> sigmapi T 1 (qsubst (x, n) p)
  #|thm SIGMAPI_QDIAG = |- ∀ x : num, ∀ s t : term, sigmapi T 1 (arith_qdiag x s t)
  #|thm SIGMAPI_DIAGONALIZE = |- ∀ x : num, ∀ p : form, sigmapi T 1 p ==> sigmapi T 1 (diagonalize x p)
  #|thm SIGMAPI_FIXPOINT = |- ∀ x : num, ∀ p : form, sigmapi T 1 p ==> sigmapi T 1 (fixpoint x p)
  #|thm hsentence = |- ∀ Arep : term -> form, hsentence Arep = fixpoint 0 (arith_prov Arep (arith_pair (numeral 4) (V 0)))
  #|thm gsentence = |- ∀ Arep : term -> form, gsentence Arep = Not (hsentence Arep)
  #|thm FV_HSENTENCE = |- ∀ Arep : term -> form, (∀ t : term, FV (Arep t) = FVT t) ==> FV (hsentence Arep) = EMPTY[num]
  #|thm FV_GSENTENCE = |- ∀ Arep : term -> form, (∀ t : term, FV (Arep t) = FVT t) ==> FV (gsentence Arep) = EMPTY[num]
  #|thm SIGMAPI_HSENTENCE = |- ∀ Arep : term -> form, (∀ t : term, sigmapi T 1 (Arep t)) ==> sigmapi T 1 (hsentence Arep)
  #|thm SIGMAPI_GSENTENCE = |- ∀ Arep : term -> form, (∀ t : term, sigmapi T 1 (Arep t)) ==> sigmapi F 1 (gsentence Arep)
  #|thm HSENTENCE_FIX_STRONG = |- ∀ A : form -> bool, ∀ Arep : term -> form, (∀ v : num -> num, ∀ t : term, holds v (Arep t) <=> IN (termval v t) (IMAGE gform A)) ==> (∀ v : num -> num, holds v (hsentence Arep) <=> `|--` A (Not (hsentence Arep)))
  #|thm HSENTENCE_FIX = |- ∀ A : form -> bool, ∀ Arep : term -> form, (∀ v : num -> num, ∀ t : term, holds v (Arep t) <=> IN (termval v t) (IMAGE gform A)) ==> (arithtrue (hsentence Arep) <=> `|--` A (Not (hsentence Arep)))
  #|thm GSENTENCE_FIX = |- ∀ A : form -> bool, ∀ Arep : term -> form, (∀ v : num -> num, ∀ t : term, holds v (Arep t) <=> IN (termval v t) (IMAGE gform A)) ==> (arithtrue (gsentence Arep) <=> ¬`|--` A (gsentence Arep))
  #|thm ground = |- ∀ t : term, ground t <=> FVT t = EMPTY[num]
  #|thm complete_for = |- ∀ P A : form -> bool, complete_for P A <=> (∀ p : form, P p ∧ arithtrue p ==> `|--` A p)
  #|thm sound_for = |- ∀ P A : form -> bool, sound_for P A <=> (∀ p : form, P p ∧ `|--` A p ==> arithtrue p)
  #|thm consistent = |- ∀ A : form -> bool, consistent A <=> ¬(∃ p : form, `|--` A p ∧ `|--` A (Not p))
  #|thm CONSISTENT_ALT = |- ∀ A : form -> bool, ∀ p : form, `|--` A p ∧ `|--` A (Not p) <=> `|--` A False
  #|thm DEFINABLE_BY_ONEVAR = [s : num -> bool] |- definable_by (SIGMA 1) s <=> (∃ p : form, ∃ x : num, SIGMA 1 p ∧ FV p = INSERT x EMPTY[num] ∧ (∀ v : num -> num, holds v p <=> IN (v x) s))
  #|thm CLOSED_NOT_TRUE = |- ∀ p : form, closed p ==> (arithtrue (Not p) <=> ¬arithtrue p)
  #|thm G1 = |- ∀ A : form -> bool, definable_by (SIGMA 1) (IMAGE gform A) ==> (∃ G : form, PI 1 G ∧ closed G ∧ (sound_for (INTER (PI 1) closed) A ==> arithtrue G ∧ ¬`|--` A G) ∧ (sound_for (INTER (SIGMA 1) closed) A ==> ¬`|--` A (Not G)))
  #|thm COMPLETE_SOUND_SENTENCE = [b : bool, n : num, A : form -> bool] |- consistent A ∧ complete_for (INTER (sigmapi (¬b) n) closed) A ==> sound_for (INTER (sigmapi b n) closed) A
  #|thm G1_TRAD = |- ∀ A : form -> bool, consistent A ∧ complete_for (INTER (SIGMA 1) closed) A ∧ definable_by (SIGMA 1) (IMAGE gform A) ==> (∃ G : form, PI 1 G ∧ closed G ∧ arithtrue G ∧ ¬`|--` A G ∧ (sound_for (INTER (SIGMA 1) closed) A ==> ¬`|--` A (Not G)))
  #|
  #|state pair_def SIGMA
  #|state pair_def PI
  #|state pair_def DELTA
  #|state pair_def hsentence
  #|state pair_def gsentence
  #|state pair_def ground
  #|state pair_def complete_for
  #|state pair_def sound_for
  #|state pair_def consistent
  #|state ind_def sigmapi_RULES sigmapi_INDUCT sigmapi_CASES

///|
fn init {
  @theory.register_interface("Arithmetic/godel", theory_interface)
}
