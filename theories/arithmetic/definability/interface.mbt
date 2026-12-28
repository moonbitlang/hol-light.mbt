// Checked-in human-readable theory interface for Arithmetic/definability.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/arithmetic/definability`.

///|
pub let theory_interface : String =
  #|theory "Arithmetic/definability"
  #|
  #|const NPAIR : num -> num -> num
  #|const primepow : num -> num -> bool
  #|const PSEQ : num -> (num -> num) -> num -> num -> num
  #|const arith_pair : term -> term -> term
  #|const arith_divides : term -> term -> form
  #|const arith_prime : term -> form
  #|const arith_primepow : term -> term -> form
  #|const arith_rtc : (term -> term -> form) -> term -> term -> form
  #|const RTCP : ('?1 -> '?2 -> '?2 -> bool) -> '?1 -> '?2 -> '?2 -> bool
  #|const arith_rtcp : (term -> term -> term -> form) -> term -> term -> term -> form
  #|const arith_primrecstep : (term -> term -> term -> form) -> term -> term -> form
  #|const arith_primrec : (term -> term -> term -> form) -> term -> term -> term -> form
  #|
  #|def NPAIR = (λ _v1 _v2 : num, EXP (_v1 + _v2) 2 + (_v1 + 1))
  #|def primepow = (λ _v1 _v2 : num, prime _v1 ∧ (∃ n : num, _v2 = EXP _v1 n))
  #|def PSEQ = `@` (λ PSEQ : prod(num, prod(num, prod(num, num))) -> num -> (num -> num) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ p : num, ∀ f : num -> num, ∀ m : num, PSEQ _v1 p f m 0 = 0) ∧ (∀ p : num, ∀ f : num -> num, ∀ m n : num, PSEQ _v1 p f m (SUC n) = f m + p * PSEQ _v1 p f (SUC m) n)) (80, 83, 69, 81)
  #|def arith_pair = (λ _v1 _v2 : term, `++` (`**` (`++` _v1 _v2) (`++` _v1 _v2)) (`++` _v1 (Suc Z)))
  #|def arith_divides = (λ _v1 _v2 : term, formsubst (`|->` 1 _v1 (`|->` 2 _v2 V)) (`??` 3 (`&&` (`<<=` (V 3) (V 2)) (`===` (V 2) (`**` (V 1) (V 3))))))
  #|def arith_prime = (λ _v1 : term, formsubst (`|->` 1 _v1 V) (`&&` (`<<=` (numeral 2) (V 1)) (`!!` 2 (`-->` (`<<` (V 2) (V 1)) (`-->` (arith_divides (V 2) (V 1)) (`===` (V 2) (numeral 1)))))))
  #|def arith_primepow = (λ _v1 _v2 : term, formsubst (`|->` 1 _v1 (`|->` 2 _v2 V)) (`&&` (arith_prime (V 1)) (`&&` (Not (`===` (V 2) Z)) (`!!` 3 (`-->` (`<<=` (V 3) (V 2)) (`-->` (arith_divides (V 3) (V 2)) (`||` (`===` (V 3) (numeral 1)) (arith_divides (V 1) (V 3)))))))))
  #|def arith_rtc = (λ _v1 : term -> term -> form, λ _v2 _v3 : term, formsubst (`|->` 1 _v2 (`|->` 2 _v3 V)) (`??` 3 (`??` 4 (`??` 5 (`&&` (arith_primepow (V 4) (V 5)) (`&&` (`<<` (V 1) (V 4)) (`&&` (`<<` (V 2) (V 4)) (`&&` (`??` 6 (`===` (V 3) (`++` (V 1) (`**` (V 4) (V 6))))) (`&&` (`??` 6 (`&&` (`<<` (V 6) (V 5)) (`===` (V 3) (`++` (V 6) (`**` (V 5) (V 2)))))) (`!!` 6 (`-->` (`<<` (V 6) (V 5)) (`-->` (arith_primepow (V 4) (V 6)) (`??` 7 (`??` 8 (`??` 9 (`??` 10 (`&&` (`===` (V 3) (`++` (V 7) (`**` (V 6) (`++` (V 8) (`**` (V 4) (`++` (V 9) (`**` (V 4) (V 10)))))))) (`&&` (`<<` (V 7) (V 6)) (`&&` (`<<` (V 8) (V 4)) (`&&` (`<<` (V 9) (V 4)) (_v1 (V 8) (V 9))))))))))))))))))))))
  #|def RTCP['?1, '?2] = (λ _v1 : '?1 -> '?2 -> '?2 -> bool, λ _v2 : '?1, λ _v3 _v4 : '?2, RTC (_v1 _v2) _v3 _v4)
  #|def arith_rtcp = (λ _v1 : term -> term -> term -> form, λ _v2 _v3 _v4 : term, formsubst (`|->` 1 _v2 (`|->` 2 _v3 (`|->` 3 _v4 V))) (`??` 4 (`??` 5 (`??` 6 (`&&` (arith_primepow (V 5) (V 6)) (`&&` (`<<` (V 2) (V 5)) (`&&` (`<<` (V 3) (V 5)) (`&&` (`??` 7 (`===` (V 4) (`++` (V 2) (`**` (V 5) (V 7))))) (`&&` (`??` 7 (`&&` (`<<` (V 7) (V 6)) (`===` (V 4) (`++` (V 7) (`**` (V 6) (V 3)))))) (`!!` 7 (`-->` (`<<` (V 7) (V 6)) (`-->` (arith_primepow (V 5) (V 7)) (`??` 8 (`??` 9 (`??` 10 (`??` 11 (`&&` (`===` (V 4) (`++` (V 8) (`**` (V 7) (`++` (V 9) (`**` (V 5) (`++` (V 10) (`**` (V 5) (V 11)))))))) (`&&` (`<<` (V 8) (V 7)) (`&&` (`<<` (V 9) (V 5)) (`&&` (`<<` (V 10) (V 5)) (_v1 (V 1) (V 9) (V 10))))))))))))))))))))))
  #|def arith_primrecstep = (λ _v1 : term -> term -> term -> form, λ _v2 _v3 : term, formsubst (`|->` 0 _v2 (`|->` 1 _v3 V)) (`??` 2 (`??` 3 (`??` 4 (`&&` (`===` (V 0) (arith_pair (V 2) (V 3))) (`&&` (`===` (V 1) (arith_pair (Suc (V 2)) (V 4))) (_v1 (V 3) (V 2) (V 4))))))))
  #|def arith_primrec = (λ _v1 : term -> term -> term -> form, λ _v2 _v3 _v4 : term, arith_rtc (arith_primrecstep _v1) (arith_pair Z _v2) (arith_pair _v3 _v4))
  #|
  #|thm NPAIR = |- ∀ y x : num, NPAIR x y = EXP (x + y) 2 + (x + 1)
  #|thm NPAIR_NONZERO = |- ∀ x y : num, ¬(NPAIR x y = 0)
  #|thm NPAIR_INJ_LEMMA = [x1 : num, y1 : num, x2 : num, y2 : num] |- x1 + y1 < x2 + y2 ==> NPAIR x1 y1 < NPAIR x2 y2
  #|thm NPAIR_INJ = [x : num, x' : num, y : num, y' : num] |- NPAIR x y = NPAIR x' y' <=> x = x' ∧ y = y'
  #|thm NPAIR_LT = |- ∀ x y : num, x < NPAIR x y ∧ y < NPAIR x y
  #|thm primepow = |- ∀ x p : num, primepow p x <=> prime p ∧ (∃ n : num, x = EXP p n)
  #|thm divides_DELTA = [n : num, m : num] |- num_divides m n <=> (∃ x : num, x <= n ∧ n = m * x)
  #|thm prime_DELTA = [p : num] |- prime p <=> 2 <= p ∧ (∀ n : num, n < p ==> num_divides n p ==> n = 1)
  #|thm primepow_DELTA = [x : num, p : num] |- primepow p x <=> prime p ∧ ¬(x = 0) ∧ (∀ z : num, z <= x ==> num_divides z x ==> z = 1 ∨ num_divides p z)
  #|thm PSEQ = [p : num, f : num -> num, m : num, n : num] |- PSEQ p f m 0 = 0 ∧ PSEQ p f m (SUC n) = f m + p * PSEQ p f (SUC m) n
  #|thm PSEQ_SPLIT = |- ∀ f : num -> num, ∀ p n m r : num, PSEQ p f m (n + r) = PSEQ p f m n + EXP p n * PSEQ p f (m + n) r
  #|thm PSEQ_1 = [p : num, f : num -> num, m : num] |- PSEQ p f m 1 = f m
  #|thm PSEQ_BOUND = [f : num -> num, p : num] |- ∀ n : num, ¬(p = 0) ∧ (∀ i : num, i < n ==> f i < p) ==> PSEQ p f 0 n < EXP p n
  #|thm RELPOW_LEMMA_1 = [f : num -> num, x : num, y : num, n : num, R : num -> num -> bool] |- f 0 = x ∧ f n = y ∧ (∀ i : num, i < n ==> R (f i) (f (SUC i))) ==> (∃ p : num, (∃ i : num, i <= n ∧ p <= SUC (FACT (f i))) ∧ prime p ∧ (∃ m : num, m < EXP p (SUC n) ∧ x < p ∧ y < p ∧ (∃ qx : num, m = x + p * qx) ∧ (∃ ry : num, ry < EXP p n ∧ m = ry + EXP p n * y) ∧ (∀ q : num, q < EXP p n ==> primepow p q ==> (∃ r : num, r < q ∧ (∃ a : num, a < p ∧ (∃ b : num, b < p ∧ R a b ∧ (∃ s : num, s <= m ∧ m = r + q * (a + p * (b + p * s)))))))))
  #|thm RELPOW_LEMMA_2 = [m : num, p : num, n : num, R : num -> num -> bool, x : num, y : num] |- prime p ∧ x < p ∧ y < p ∧ (∃ qx : num, m = x + p * qx) ∧ (∃ ry : num, ry < EXP p n ∧ m = ry + EXP p n * y) ∧ (∀ q : num, q < EXP p n ==> primepow p q ==> (∃ r a b s : num, m = r + q * (a + p * (b + p * s)) ∧ r < q ∧ a < p ∧ b < p ∧ R a b)) ==> RELPOW n R x y
  #|thm RELPOW_LEMMA = [x : num, y : num, n : num, R : num -> num -> bool] |- RELPOW n R x y <=> (∃ m p : num, prime p ∧ x < p ∧ y < p ∧ (∃ qx : num, m = x + p * qx) ∧ (∃ ry : num, ry < EXP p n ∧ m = ry + EXP p n * y) ∧ (∀ q : num, q < EXP p n ==> primepow p q ==> (∃ r a b s : num, m = r + q * (a + p * (b + p * s)) ∧ r < q ∧ a < p ∧ b < p ∧ R a b)))
  #|thm RTC_SIGMA = [x : num, y : num, R : num -> num -> bool] |- RTC R x y <=> (∃ m p Q : num, primepow p Q ∧ x < p ∧ y < p ∧ (∃ s : num, m = x + p * s) ∧ (∃ r : num, r < Q ∧ m = r + Q * y) ∧ (∀ q : num, q < Q ==> primepow p q ==> (∃ r a b s : num, m = r + q * (a + p * (b + p * s)) ∧ r < q ∧ a < p ∧ b < p ∧ R a b)))
  #|thm arith_pair = |- ∀ t s : term, arith_pair s t = `++` (`**` (`++` s t) (`++` s t)) (`++` s (Suc Z))
  #|thm ARITH_PAIR = |- ∀ s t : term, ∀ v : num -> num, termval v (arith_pair s t) = NPAIR (termval v s) (termval v t)
  #|thm FVT_PAIR = [s : term, t : term] |- FVT (arith_pair s t) = UNION (FVT s) (FVT t)
  #|thm arith_divides = |- ∀ m n : term, arith_divides m n = formsubst (`|->` 1 m (`|->` 2 n V)) (`??` 3 (`&&` (`<<=` (V 3) (V 2)) (`===` (V 2) (`**` (V 1) (V 3)))))
  #|thm ARITH_DIVIDES = |- ∀ v : num -> num, ∀ m n : term, holds v (arith_divides m n) <=> num_divides (termval v m) (termval v n)
  #|thm FV_DIVIDES = |- ∀ s t : term, FV (arith_divides s t) = UNION (FVT s) (FVT t)
  #|thm arith_prime = |- ∀ p : term, arith_prime p = formsubst (`|->` 1 p V) (`&&` (`<<=` (numeral 2) (V 1)) (`!!` 2 (`-->` (`<<` (V 2) (V 1)) (`-->` (arith_divides (V 2) (V 1)) (`===` (V 2) (numeral 1))))))
  #|thm ARITH_PRIME = |- ∀ v : num -> num, ∀ p : term, holds v (arith_prime p) <=> prime (termval v p)
  #|thm FV_PRIME = |- ∀ t : term, FV (arith_prime t) = FVT t
  #|thm arith_primepow = |- ∀ p x : term, arith_primepow p x = formsubst (`|->` 1 p (`|->` 2 x V)) (`&&` (arith_prime (V 1)) (`&&` (Not (`===` (V 2) Z)) (`!!` 3 (`-->` (`<<=` (V 3) (V 2)) (`-->` (arith_divides (V 3) (V 2)) (`||` (`===` (V 3) (numeral 1)) (arith_divides (V 1) (V 3))))))))
  #|thm ARITH_PRIMEPOW = |- ∀ v : num -> num, ∀ p x : term, holds v (arith_primepow p x) <=> primepow (termval v p) (termval v x)
  #|thm FV_PRIMEPOW = |- ∀ s t : term, FV (arith_primepow s t) = UNION (FVT s) (FVT t)
  #|thm arith_rtc = |- ∀ x y : term, ∀ R : term -> term -> form, arith_rtc R x y = formsubst (`|->` 1 x (`|->` 2 y V)) (`??` 3 (`??` 4 (`??` 5 (`&&` (arith_primepow (V 4) (V 5)) (`&&` (`<<` (V 1) (V 4)) (`&&` (`<<` (V 2) (V 4)) (`&&` (`??` 6 (`===` (V 3) (`++` (V 1) (`**` (V 4) (V 6))))) (`&&` (`??` 6 (`&&` (`<<` (V 6) (V 5)) (`===` (V 3) (`++` (V 6) (`**` (V 5) (V 2)))))) (`!!` 6 (`-->` (`<<` (V 6) (V 5)) (`-->` (arith_primepow (V 4) (V 6)) (`??` 7 (`??` 8 (`??` 9 (`??` 10 (`&&` (`===` (V 3) (`++` (V 7) (`**` (V 6) (`++` (V 8) (`**` (V 4) (`++` (V 9) (`**` (V 4) (V 10)))))))) (`&&` (`<<` (V 7) (V 6)) (`&&` (`<<` (V 8) (V 4)) (`&&` (`<<` (V 9) (V 4)) (R (V 8) (V 9)))))))))))))))))))))
  #|thm ARITH_RTC = [R : term -> term -> form, r : num -> num -> bool] |- (∀ v : num -> num, ∀ s t : term, holds v (R s t) <=> r (termval v s) (termval v t)) ==> (∀ v : num -> num, ∀ x y : term, holds v (arith_rtc R x y) <=> RTC r (termval v x) (termval v y))
  #|thm FV_RTC = |- ∀ R : term -> term -> form, (∀ s t : term, FV (R s t) = UNION (FVT s) (FVT t)) ==> (∀ s t : term, FV (arith_rtc R s t) = UNION (FVT s) (FVT t))
  #|thm RTCP = |- ∀ R : '?1 -> '?2 -> '?2 -> bool, ∀ m : '?1, ∀ x y : '?2, RTCP R m x y <=> RTC (R m) x y
  #|thm RTCP_SIGMA = [x : num, y : num, R : num -> num -> num -> bool, m : num] |- RTCP R m x y <=> (∃ m' p Q : num, primepow p Q ∧ x < p ∧ y < p ∧ (∃ s : num, m' = x + p * s) ∧ (∃ r : num, r < Q ∧ m' = r + Q * y) ∧ (∀ q : num, q < Q ==> primepow p q ==> (∃ r a b s : num, m' = r + q * (a + p * (b + p * s)) ∧ r < q ∧ a < p ∧ b < p ∧ R m a b)))
  #|thm arith_rtcp = |- ∀ m x y : term, ∀ R : term -> term -> term -> form, arith_rtcp R m x y = formsubst (`|->` 1 m (`|->` 2 x (`|->` 3 y V))) (`??` 4 (`??` 5 (`??` 6 (`&&` (arith_primepow (V 5) (V 6)) (`&&` (`<<` (V 2) (V 5)) (`&&` (`<<` (V 3) (V 5)) (`&&` (`??` 7 (`===` (V 4) (`++` (V 2) (`**` (V 5) (V 7))))) (`&&` (`??` 7 (`&&` (`<<` (V 7) (V 6)) (`===` (V 4) (`++` (V 7) (`**` (V 6) (V 3)))))) (`!!` 7 (`-->` (`<<` (V 7) (V 6)) (`-->` (arith_primepow (V 5) (V 7)) (`??` 8 (`??` 9 (`??` 10 (`??` 11 (`&&` (`===` (V 4) (`++` (V 8) (`**` (V 7) (`++` (V 9) (`**` (V 5) (`++` (V 10) (`**` (V 5) (V 11)))))))) (`&&` (`<<` (V 8) (V 7)) (`&&` (`<<` (V 9) (V 5)) (`&&` (`<<` (V 10) (V 5)) (R (V 1) (V 9) (V 10)))))))))))))))))))))
  #|thm ARITH_RTCP = [R : term -> term -> term -> form, r : num -> num -> num -> bool] |- (∀ v : num -> num, ∀ m s t : term, holds v (R m s t) <=> r (termval v m) (termval v s) (termval v t)) ==> (∀ v : num -> num, ∀ m x y : term, holds v (arith_rtcp R m x y) <=> RTCP r (termval v m) (termval v x) (termval v y))
  #|thm ARITH_RTC_PARAMETRIZED = [R : term -> term -> term -> form, r : num -> num -> num -> bool] |- (∀ v : num -> num, ∀ m s t : term, holds v (R m s t) <=> r (termval v m) (termval v s) (termval v t)) ==> (∀ v : num -> num, ∀ m x y : term, holds v (arith_rtcp R m x y) <=> RTC (r (termval v m)) (termval v x) (termval v y))
  #|thm FV_RTCP = |- ∀ R : term -> term -> term -> form, (∀ s t u : term, FV (R s t u) = UNION (FVT s) (UNION (FVT t) (FVT u))) ==> (∀ s t u : term, FV (arith_rtcp R s t u) = UNION (FVT s) (UNION (FVT t) (FVT u)))
  #|thm PRIMREC_SIGMA = [f : num -> num -> num, e : num, fn_ : num -> num] |- fn_ 0 = e ∧ (∀ n : num, fn_ (SUC n) = f (fn_ n) n) ==> (∀ x y : num, RTC (λ x y : num, ∃ n r : num, x = NPAIR n r ∧ y = NPAIR (SUC n) (f r n)) (NPAIR 0 e) (NPAIR x y) <=> fn_ x = y)
  #|thm arith_primrecstep = |- ∀ s t : term, ∀ R : term -> term -> term -> form, arith_primrecstep R s t = formsubst (`|->` 0 s (`|->` 1 t V)) (`??` 2 (`??` 3 (`??` 4 (`&&` (`===` (V 0) (arith_pair (V 2) (V 3))) (`&&` (`===` (V 1) (arith_pair (Suc (V 2)) (V 4))) (R (V 3) (V 2) (V 4)))))))
  #|thm ARITH_PRIMRECSTEP = [R : term -> term -> term -> form, f : num -> num -> num] |- (∀ v : num -> num, ∀ x y z : term, holds v (R x y z) <=> f (termval v x) (termval v y) = termval v z) ==> (∀ v : num -> num, ∀ s t : term, holds v (arith_primrecstep R s t) <=> (∃ n r : num, termval v s = NPAIR n r ∧ termval v t = NPAIR (SUC n) (f r n)))
  #|thm FV_PRIMRECSTEP = |- ∀ R : term -> term -> term -> form, (∀ s t u : term, SUBSET (FV (R s t u)) (UNION (FVT s) (UNION (FVT t) (FVT u)))) ==> (∀ s t : term, FV (arith_primrecstep R s t) = UNION (FVT s) (FVT t))
  #|thm arith_primrec = |- ∀ R : term -> term -> term -> form, ∀ c s t : term, arith_primrec R c s t = arith_rtc (arith_primrecstep R) (arith_pair Z c) (arith_pair s t)
  #|thm ARITH_PRIMREC = |- ∀ fn_ : num -> num, ∀ e : num, ∀ f : num -> num -> num, ∀ R : term -> term -> term -> form, ∀ c : term, fn_ 0 = e ∧ (∀ n : num, fn_ (SUC n) = f (fn_ n) n) ∧ (∀ v : num -> num, termval v c = e) ∧ (∀ v : num -> num, ∀ x y z : term, holds v (R x y z) <=> f (termval v x) (termval v y) = termval v z) ==> (∀ v : num -> num, ∀ s t : term, holds v (arith_primrec R c s t) <=> fn_ (termval v s) = termval v t)
  #|thm FV_PRIMREC = |- ∀ R : term -> term -> term -> form, ∀ c : term, FVT c = EMPTY[num] ∧ (∀ s t u : term, SUBSET (FV (R s t u)) (UNION (FVT s) (UNION (FVT t) (FVT u)))) ==> (∀ s t : term, FV (arith_primrec R c s t) = UNION (FVT s) (FVT t))
  #|
  #|state pair_def NPAIR
  #|state pair_def primepow
  #|state pair_def (|- PSEQ = `@` (λ PSEQ : prod(num, prod(num, prod(num, num))) -> num -> (num -> num) -> num -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ p : num, ∀ f : num -> num, ∀ m : num, PSEQ _v1 p f m 0 = 0) ∧ (∀ p : num, ∀ f : num -> num, ∀ m n : num, PSEQ _v1 p f m (SUC n) = f m + p * PSEQ _v1 p f (SUC m) n)) (80, 83, 69, 81))
  #|state pair_def arith_pair
  #|state pair_def arith_divides
  #|state pair_def arith_prime
  #|state pair_def arith_primepow
  #|state pair_def arith_rtc
  #|state pair_def RTCP
  #|state pair_def arith_rtcp
  #|state pair_def arith_primrecstep
  #|state pair_def arith_primrec
  #|state spec ["PSEQ"] (|- ∃ PSEQ : num -> (num -> num) -> num -> num -> num, (∀ p : num, ∀ f : num -> num, ∀ m : num, PSEQ p f m 0 = 0) ∧ (∀ p : num, ∀ f : num -> num, ∀ m n : num, PSEQ p f m (SUC n) = f m + p * PSEQ p f (SUC m) n)) => (|- (∀ p : num, ∀ f : num -> num, ∀ m : num, PSEQ p f m 0 = 0) ∧ (∀ p : num, ∀ f : num -> num, ∀ m n : num, PSEQ p f m (SUC n) = f m + p * PSEQ p f (SUC m) n))

///|
fn init {
  @theory.register_interface("Arithmetic/definability", theory_interface)
}
