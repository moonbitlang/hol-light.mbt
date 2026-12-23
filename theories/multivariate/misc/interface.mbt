// Checked-in human-readable theory interface for Multivariate/misc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/misc`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/misc"
  #|
  #|const is_realinterval : (real -> bool) -> bool
  #|const open_real_interval : prod(real, real) -> real -> bool
  #|const closed_real_interval : list(prod(real, real)) -> real -> bool
  #|const vectorize : cart(cart('A, 'N), 'M) -> cart('A, finite_prod('M, 'N))
  #|const matrify : cart('A, finite_prod('M, 'N)) -> cart(cart('A, 'N), 'M)
  #|const hull : (('?1 -> bool) -> bool) -> ('?1 -> bool) -> '?1 -> bool
  #|const from : num -> num -> bool
  #|const relative_to : (('?1 -> bool) -> bool) -> ('?1 -> bool) -> ('?1 -> bool) -> bool
  #|const suslin_operation : (list(num) -> 'A -> bool) -> 'A -> bool
  #|const suslin : (('?1 -> bool) -> bool) -> ('?1 -> bool) -> bool
  #|
  #|def is_realinterval = (λ _v1 : real -> bool, ∀ a b c : real, IN a _v1 ∧ IN b _v1 ∧ real_le a c ∧ real_le c b ==> IN c _v1)
  #|def open_real_interval = (λ _v1 : prod(real, real), GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt (FST _v1) x ∧ real_lt x (SND _v1)) x))
  #|def closed_real_interval = `@` (λ closed_real_interval : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))) -> list(prod(real, real)) -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))), ∀ a b : real, closed_real_interval _v1 (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x)) (99, 108, 111, 115, 101, 100, 95, 114, 101, 97, 108, 95, 105, 110, 116, 101, 114, 118, 97, 108)
  #|def vectorize['A, 'N, 'M] = (λ x : cart(cart('A, 'N), 'M), lambda['A, finite_prod('M, 'N)] (λ i : num, `$` (`$` x (1 + DIV (i - 1) (dimindex UNIV['N]))) (1 + MOD (i - 1) (dimindex UNIV['N]))))
  #|def matrify['A, 'M, 'N] = (λ x : cart('A, finite_prod('M, 'N)), lambda[cart('A, 'N), 'M] (λ i : num, lambda['A, 'N] (λ j : num, `$` x ((i - 1) * dimindex UNIV['N] + j))))
  #|def hull['?1] = (λ _v1 : ('?1 -> bool) -> bool, λ _v2 : '?1 -> bool, INTERS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ t : '?1 -> bool, SETSPEC `GEN%PVAR%1` (_v1 t ∧ SUBSET _v2 t) t)))
  #|def from = (λ _v1 : num, GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (_v1 <= m) m))
  #|def relative_to['?1] = `@` (λ relative_to : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> (('?1 -> bool) -> bool) -> ('?1 -> bool) -> ('?1 -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, relative_to _v1 P s t <=> (∃ u : '?1 -> bool, P u ∧ INTER s u = t)) (114, 101, 108, 97, 116, 105, 118, 101, 95, 116, 111)
  #|def suslin_operation['A] = (λ _v1 : list(num) -> 'A -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : num -> num, SETSPEC `GEN%PVAR%1` (IN s UNIV[num -> num]) (INTERS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (1 <= n) (_v1 (list_of_seq s n))))))))
  #|def suslin['?1] = (λ _v1 : ('?1 -> bool) -> bool, GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ f : list(num) -> '?1 -> bool, SETSPEC `GEN%PVAR%1` (∀ l : list(num), ¬(l = NIL[num]) ==> IN (f l) _v1) (suslin_operation f)))
  #|
  #|thm FORALL_DIFF = [P : ('A -> bool) -> bool] |- (∀ s : 'A -> bool, P (DIFF UNIV['A] s)) <=> (∀ s : 'A -> bool, P s)
  #|thm EXISTS_DIFF = [P : ('A -> bool) -> bool] |- (∃ s : 'A -> bool, P (DIFF UNIV['A] s)) <=> (∃ s : 'A -> bool, P s)
  #|thm FORALL_DIFF_ALT = [P : ('A -> bool) -> bool] |- ∀ u : 'A -> bool, (∀ s : 'A -> bool, SUBSET s u ==> P (DIFF u s)) <=> (∀ s : 'A -> bool, SUBSET s u ==> P s)
  #|thm FORALL_DIFF_GEN = [P : ('A -> bool) -> bool] |- ∀ u : 'A -> bool, (∀ s : 'A -> bool, P (DIFF u s)) <=> (∀ s : 'A -> bool, SUBSET s u ==> P s)
  #|thm GE_REFL = |- ∀ n : num, n >= n
  #|thm FORALL_SUC = [P : num -> bool] |- (∀ n : num, ¬(n = 0) ==> P n) <=> (∀ n : num, P (SUC n))
  #|thm SEQ_MONO_LEMMA = [m : num] |- ∀ d e : num -> real, (∀ n : num, n >= m ==> real_lt (d n) (e n)) ∧ (∀ n : num, n >= m ==> real_le (e n) (e m)) ==> (∀ n : num, n >= m ==> real_lt (d n) (e m))
  #|thm REAL_HALF = |- (∀ e : real, real_lt (real_of_num 0) (real_div e (real_of_num 2)) <=> real_lt (real_of_num 0) e) ∧ (∀ e : real, real_add (real_div e (real_of_num 2)) (real_div e (real_of_num 2)) = e) ∧ (∀ e : real, real_mul (real_of_num 2) (real_div e (real_of_num 2)) = e)
  #|thm ABS_SQUARE_LT_1 = |- ∀ x : real, real_lt (real_pow x 2) (real_of_num 1) <=> real_lt (real_abs x) (real_of_num 1)
  #|thm ABS_SQUARE_LE_1 = |- ∀ x : real, real_le (real_pow x 2) (real_of_num 1) <=> real_le (real_abs x) (real_of_num 1)
  #|thm ABS_SQUARE_EQ_1 = |- ∀ x : real, real_pow x 2 = real_of_num 1 <=> real_abs x = real_of_num 1
  #|thm UPPER_BOUND_FINITE_SET = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> (∃ a : num, ∀ x : 'A, IN x s ==> f x <= a)
  #|thm UPPER_BOUND_FINITE_SET_REAL = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ==> (∃ a : real, ∀ x : 'A, IN x s ==> real_le (f x) a)
  #|thm LOWER_BOUND_FINITE_SET = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> (∃ a : num, ∀ x : 'A, IN x s ==> a <= f x)
  #|thm LOWER_BOUND_FINITE_SET_REAL = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ==> (∃ a : real, ∀ x : 'A, IN x s ==> real_le a (f x))
  #|thm REAL_CONVEX_SUM_BOUND_LE = |- ∀ s : 'A -> bool, ∀ d : real, ∀ a : 'A -> real, ∀ b : real, ∀ x : 'A -> real, (∀ i : 'A, IN i s ==> real_le (real_of_num 0) (x i)) ∧ sum s x = real_of_num 1 ∧ (∀ i : 'A, IN i s ==> real_le (real_abs (real_sub (a i) b)) d) ==> real_le (real_abs (real_sub (sum s (λ i : 'A, real_mul (a i) (x i))) b)) d
  #|thm REAL_CONVEX_SUM_BOUND_LT = |- ∀ s : 'A -> bool, ∀ d : real, ∀ a : 'A -> real, ∀ b : real, ∀ x : 'A -> real, (∀ i : 'A, IN i s ==> real_le (real_of_num 0) (x i)) ∧ sum s x = real_of_num 1 ∧ (∀ i : 'A, IN i s ==> real_lt (real_abs (real_sub (a i) b)) d) ==> real_lt (real_abs (real_sub (sum s (λ i : 'A, real_mul (a i) (x i))) b)) d
  #|thm APPROACHABLE_LT_LE = |- ∀ P : '?1 -> bool, ∀ f : '?1 -> real, (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : '?1, real_lt (f x) d ==> P x)) <=> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : '?1, real_le (f x) d ==> P x))
  #|thm REAL_LE_BETWEEN = |- ∀ a b : real, real_le a b <=> (∃ x : real, real_le a x ∧ real_le x b)
  #|thm REAL_LET_BETWEEN = |- ∀ a b : real, real_lt a b <=> (∃ x : real, real_le a x ∧ real_lt x b)
  #|thm REAL_LTE_BETWEEN = |- ∀ a b : real, real_lt a b <=> (∃ x : real, real_lt a x ∧ real_le x b)
  #|thm REAL_LT_BETWEEN = |- ∀ a b : real, real_lt a b <=> (∃ x : real, real_lt a x ∧ real_lt x b)
  #|thm REAL_LT_BETWEEN_GEN = |- ∀ s t : real -> bool, FINITE s ∧ FINITE t ==> ((∃ x : real, (∀ a : real, IN a s ==> real_lt a x) ∧ (∀ b : real, IN b t ==> real_lt x b)) <=> (∀ a b : real, IN a s ∧ IN b t ==> real_lt a b))
  #|thm TRIANGLE_LEMMA = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ∧ real_le (real_of_num 0) z ∧ real_le (real_pow x 2) (real_add (real_pow y 2) (real_pow z 2)) ==> real_le x (real_add y z)
  #|thm LAMBDA_SKOLEM = [P : num -> 'A -> bool] |- (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> (∃ x : 'A, P i x)) <=> (∃ x : cart('A, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> P i (`$` x i))
  #|thm EPSILON_DELTA_MINIMAL = |- ∀ P : real -> 'A -> bool, ∀ Q : 'A -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (Q x) x)) ∧ (∀ d e : real, ∀ x : 'A, Q x ∧ real_lt (real_of_num 0) e ∧ real_lt e d ==> P d x ==> P e x) ∧ (∀ x : 'A, Q x ==> (∃ d : real, real_lt (real_of_num 0) d ∧ P d x)) ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : 'A, Q x ==> P d x))
  #|thm HAS_SIZE_1_EXISTS = |- ∀ s : '?1 -> bool, HAS_SIZE s 1 <=> (∃! x : '?1, IN x s)
  #|thm LINEAR_EQUATIONS_1_EQ = |- ∀ a b : real, (∃ x : real, real_mul a x = b) <=> a = real_of_num 0 ==> b = real_of_num 0
  #|thm LINEAR_EQUATIONS_2_EQ = |- ∀ a b c d u v : real, (∃ x y : real, real_add (real_mul a x) (real_mul b y) = u ∧ real_add (real_mul c x) (real_mul d y) = v) <=> (real_mul a d = real_mul b c ==> real_mul d u = real_mul b v ∧ real_mul c u = real_mul a v) ∧ (a = real_of_num 0 ∧ b = real_of_num 0 ∧ c = real_of_num 0 ∧ d = real_of_num 0 ==> u = real_of_num 0 ∧ v = real_of_num 0)
  #|thm is_realinterval = |- ∀ s : real -> bool, is_realinterval s <=> (∀ a b c : real, IN a s ∧ IN b s ∧ real_le a c ∧ real_le c b ==> IN c s)
  #|thm IS_REALINTERVAL_EMPTY = |- is_realinterval EMPTY[real]
  #|thm IS_REALINTERVAL_UNION = |- ∀ s t : real -> bool, is_realinterval s ∧ is_realinterval t ∧ ¬(INTER s t = EMPTY[real]) ==> is_realinterval (UNION s t)
  #|thm IS_REALINTERVAL_UNIV = |- is_realinterval UNIV[real]
  #|thm IS_REALINTERVAL_INTER = |- ∀ s t : real -> bool, is_realinterval s ∧ is_realinterval t ==> is_realinterval (INTER s t)
  #|thm open_real_interval = |- ∀ a b : real, open_real_interval (a, b) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt a x ∧ real_lt x b) x)
  #|thm closed_real_interval = [a : real, b : real] |- closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x)
  #|thm real_interval = [a : real, b : real] |- open_real_interval (a, b) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_lt a x ∧ real_lt x b) x) ∧ closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%2` : real, ∃ x : real, SETSPEC `GEN%PVAR%2` (real_le a x ∧ real_le x b) x)
  #|thm IN_REAL_INTERVAL = |- ∀ a b x : real, (IN x (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) <=> real_le a x ∧ real_le x b) ∧ (IN x (open_real_interval (a, b)) <=> real_lt a x ∧ real_lt x b)
  #|thm EMPTY_AS_REAL_INTERVAL = |- EMPTY[real] = closed_real_interval (CONS (real_of_num 1, real_of_num 0) NIL[prod(real, real)])
  #|thm REAL_INTERVAL_OPEN_SUBSET_CLOSED = |- ∀ a b : real, SUBSET (open_real_interval (a, b)) (closed_real_interval (CONS (a, b) NIL[prod(real, real)]))
  #|thm REAL_INTERVAL_EQ_EMPTY = |- (∀ a b : real, closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = EMPTY[real] <=> real_lt b a) ∧ (∀ a b : real, open_real_interval (a, b) = EMPTY[real] <=> real_le b a)
  #|thm REAL_INTERVAL_NE_EMPTY = |- (∀ a b : real, ¬(closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = EMPTY[real]) <=> real_le a b) ∧ (∀ a b : real, ¬(open_real_interval (a, b) = EMPTY[real]) <=> real_lt a b)
  #|thm REAL_INTERVAL_SING = |- ∀ a : real, closed_real_interval (CONS (a, a) NIL[prod(real, real)]) = INSERT a EMPTY[real] ∧ open_real_interval (a, a) = EMPTY[real]
  #|thm ENDS_IN_REAL_INTERVAL = |- (∀ a b : real, IN a (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) <=> ¬(closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = EMPTY[real])) ∧ (∀ a b : real, IN b (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) <=> ¬(closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = EMPTY[real])) ∧ (∀ a b : real, ¬IN a (open_real_interval (a, b))) ∧ (∀ a b : real, ¬IN b (open_real_interval (a, b)))
  #|thm IN_REAL_INTERVAL_REFLECT = |- (∀ a b x : real, IN (real_neg x) (closed_real_interval (CONS (real_neg b, real_neg a) NIL[prod(real, real)])) <=> IN x (closed_real_interval (CONS (a, b) NIL[prod(real, real)]))) ∧ (∀ a b x : real, IN (real_neg x) (open_real_interval (real_neg b, real_neg a)) <=> IN x (open_real_interval (a, b)))
  #|thm REFLECT_REAL_INTERVAL = |- (∀ a b : real, IMAGE real_neg (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) = closed_real_interval (CONS (real_neg b, real_neg a) NIL[prod(real, real)])) ∧ (∀ a b : real, IMAGE real_neg (open_real_interval (a, b)) = open_real_interval (real_neg b, real_neg a))
  #|thm IS_REALINTERVAL_INTERVAL = |- ∀ a b : real, is_realinterval (open_real_interval (a, b)) ∧ is_realinterval (closed_real_interval (CONS (a, b) NIL[prod(real, real)]))
  #|thm ENDS_IN_UNIT_REAL_INTERVAL = |- IN (real_of_num 0) (closed_real_interval (CONS (real_of_num 0, real_of_num 1) NIL[prod(real, real)])) ∧ IN (real_of_num 1) (closed_real_interval (CONS (real_of_num 0, real_of_num 1) NIL[prod(real, real)]))
  #|thm INTER_REAL_INTERVAL = |- ∀ a b c d : real, INTER (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) (closed_real_interval (CONS (c, d) NIL[prod(real, real)])) = closed_real_interval (CONS (real_max a c, real_min b d) NIL[prod(real, real)])
  #|thm REAL_OPEN_CLOSED_INTERVAL = |- ∀ a b : real, open_real_interval (a, b) = DIFF (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) (INSERT a (INSERT b EMPTY[real]))
  #|thm REAL_CLOSED_OPEN_INTERVAL = |- ∀ a b : real, real_le a b ==> closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = UNION (open_real_interval (a, b)) (INSERT a (INSERT b EMPTY[real]))
  #|thm IS_REALINTERVAL_SING = |- ∀ a : real, is_realinterval (INSERT a EMPTY[real])
  #|thm IS_REALINTERVAL_CONTAINS_INTERVAL = |- ∀ s : real -> bool, ∀ a b : real, is_realinterval s ∧ IN a s ∧ IN b s ==> SUBSET (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) s
  #|thm IS_REALINTERVAL_SHRINK = |- ∀ s : real -> bool, is_realinterval (IMAGE (λ x : real, real_div x (real_add (real_of_num 1) (real_abs x))) s) <=> is_realinterval s
  #|thm SUBSET_REAL_INTERVAL = |- ∀ a b c d : real, (SUBSET (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) (closed_real_interval (CONS (c, d) NIL[prod(real, real)])) <=> real_lt b a ∨ real_le c a ∧ real_le a b ∧ real_le b d) ∧ (SUBSET (closed_real_interval (CONS (a, b) NIL[prod(real, real)])) (open_real_interval (c, d)) <=> real_lt b a ∨ real_lt c a ∧ real_le a b ∧ real_lt b d) ∧ (SUBSET (open_real_interval (a, b)) (closed_real_interval (CONS (c, d) NIL[prod(real, real)])) <=> real_le b a ∨ real_le c a ∧ real_lt a b ∧ real_le b d) ∧ (SUBSET (open_real_interval (a, b)) (open_real_interval (c, d)) <=> real_le b a ∨ real_le c a ∧ real_lt a b ∧ real_le b d)
  #|thm vectorize = |- vectorize['A, 'N, 'M] = (λ x : cart(cart('A, 'N), 'M), lambda['A, finite_prod('M, 'N)] (λ i : num, `$` (`$` x (1 + DIV (i - 1) (dimindex UNIV['N]))) (1 + MOD (i - 1) (dimindex UNIV['N]))))
  #|thm matrify = |- matrify['A, 'M, 'N] = (λ x : cart('A, finite_prod('M, 'N)), lambda[cart('A, 'N), 'M] (λ i : num, lambda['A, 'N] (λ j : num, `$` x ((i - 1) * dimindex UNIV['N] + j))))
  #|thm VECTORIZE_COMPONENT = |- ∀ m : cart(cart('A, 'N), 'M), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['M] * dimindex UNIV['N] ==> `$` (vectorize m) i = `$` (`$` m (1 + DIV (i - 1) (dimindex UNIV['N]))) (1 + MOD (i - 1) (dimindex UNIV['N]))
  #|thm MATRIFY_COMPONENT = |- ∀ v : cart('A, finite_prod('M, 'N)), ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['M] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> `$` (`$` (matrify v) i) j = `$` v ((i - 1) * dimindex UNIV['N] + j)
  #|thm VECTORIZE_MATRIFY = |- ∀ a : cart('A, finite_prod('M, 'N)), vectorize (matrify a) = a
  #|thm MATRIFY_VECTORIZE = |- ∀ m : cart(cart('A, 'N), 'M), matrify (vectorize m) = m
  #|thm FORALL_VECTORIZE = |- ∀ P : cart('?1, finite_prod('?2, '?3)) -> bool, (∀ x : cart('?1, finite_prod('?2, '?3)), P x) <=> (∀ x : cart(cart('?1, '?3), '?2), P (vectorize x))
  #|thm FORALL_MATRIFY = |- ∀ P : cart(cart('?1, '?2), '?3) -> bool, (∀ x : cart(cart('?1, '?2), '?3), P x) <=> (∀ x : cart('?1, finite_prod('?3, '?2)), P (matrify x))
  #|thm EXISTS_VECTORIZE = |- ∀ P : cart('?1, finite_prod('?2, '?3)) -> bool, (∃ x : cart('?1, finite_prod('?2, '?3)), P x) <=> (∃ x : cart(cart('?1, '?3), '?2), P (vectorize x))
  #|thm EXISTS_MATRIFY = |- ∀ P : cart(cart('?1, '?2), '?3) -> bool, (∃ x : cart(cart('?1, '?2), '?3), P x) <=> (∃ x : cart('?1, finite_prod('?3, '?2)), P (matrify x))
  #|thm VECTORIZE_GSPEC = |- ∀ P : cart(cart('A, 'N), 'M) -> bool, GSPEC (λ `GEN%PVAR%1` : cart('A, finite_prod('M, 'N)), ∃ m : cart(cart('A, 'N), 'M), SETSPEC `GEN%PVAR%1` (P m) (vectorize m)) = GSPEC (λ `GEN%PVAR%2` : cart('A, finite_prod('M, 'N)), ∃ v : cart('A, finite_prod('M, 'N)), SETSPEC `GEN%PVAR%2` (P (matrify v)) v)
  #|thm VECTORIZE_EQ = |- ∀ m1 m2 : cart(cart(real, 'N), 'M), vectorize m1 = vectorize m2 <=> m1 = m2
  #|thm MATRIFY_EQ = |- ∀ m1 m2 : cart(real, finite_prod('M, 'N)), matrify m1 = matrify m2 <=> m1 = m2
  #|thm hull = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, hull P s = INTERS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ t : '?1 -> bool, SETSPEC `GEN%PVAR%1` (P t ∧ SUBSET s t) t))
  #|thm HULL_P = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, P s ==> hull P s = s
  #|thm P_HULL = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> P s) ==> P (INTERS f)) ==> P (hull P s)
  #|thm HULL_EQ = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> P s) ==> P (INTERS f)) ==> (hull P s = s <=> P s)
  #|thm HULL_HULL = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, hull P (hull P s) = hull P s
  #|thm HULL_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, SUBSET s (hull P s)
  #|thm HULL_MONO = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, SUBSET s t ==> SUBSET (hull P s) (hull P t)
  #|thm HULL_ANTIMONO = |- ∀ P Q : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, SUBSET P Q ==> SUBSET (hull Q s) (hull P s)
  #|thm HULL_UNIV = |- ∀ P : ('A -> bool) -> bool, hull P UNIV['A] = UNIV['A]
  #|thm HULL_MINIMAL = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, SUBSET s t ∧ P t ==> SUBSET (hull P s) t
  #|thm SUBSET_HULL = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, P t ==> (SUBSET (hull P s) t <=> SUBSET s t)
  #|thm HULL_UNIQUE = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, SUBSET s t ∧ P t ∧ (∀ t' : '?1 -> bool, SUBSET s t' ∧ P t' ==> SUBSET t t') ==> hull P s = t
  #|thm HULL_UNION_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, SUBSET (UNION (hull P s) (hull P t)) (hull P (UNION s t))
  #|thm HULL_UNION = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, hull P (UNION s t) = hull P (UNION (hull P s) (hull P t))
  #|thm HULL_UNION_LEFT = |- ∀ P : ('A -> bool) -> bool, ∀ s t : 'A -> bool, hull P (UNION s t) = hull P (UNION (hull P s) t)
  #|thm HULL_UNION_RIGHT = |- ∀ P : ('A -> bool) -> bool, ∀ s t : 'A -> bool, hull P (UNION s t) = hull P (UNION s (hull P t))
  #|thm HULL_INSERT = |- ∀ P : ('?1 -> bool) -> bool, ∀ a : '?1, ∀ s : '?1 -> bool, hull P (INSERT a s) = hull P (INSERT a (hull P s))
  #|thm HULL_REDUNDANT_EQ = |- ∀ P : ('?1 -> bool) -> bool, ∀ a : '?1, ∀ s : '?1 -> bool, IN a (hull P s) <=> hull P (INSERT a s) = hull P s
  #|thm HULL_REDUNDANT = |- ∀ P : ('?1 -> bool) -> bool, ∀ a : '?1, ∀ s : '?1 -> bool, IN a (hull P s) ==> hull P (INSERT a s) = hull P s
  #|thm HULL_INDUCT = |- ∀ P : ('A -> bool) -> bool, ∀ p s : 'A -> bool, (∀ x : 'A, IN x s ==> p x) ∧ P (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (p x) x)) ==> (∀ x : 'A, IN x (hull P s) ==> p x)
  #|thm HULL_INC = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, ∀ x : '?1, IN x s ==> IN x (hull P s)
  #|thm HULL_IMAGE_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, ∀ f : '?1 -> '?1, ∀ s : '?1 -> bool, P (hull P s) ∧ (∀ s : '?1 -> bool, P s ==> P (IMAGE f s)) ==> SUBSET (hull P (IMAGE f s)) (IMAGE f (hull P s))
  #|thm HULL_IMAGE_GALOIS = |- ∀ P : ('?1 -> bool) -> bool, ∀ f g : '?1 -> '?1, ∀ s : '?1 -> bool, (∀ s : '?1 -> bool, P (hull P s)) ∧ (∀ s : '?1 -> bool, P s ==> P (IMAGE f s)) ∧ (∀ s : '?1 -> bool, P s ==> P (IMAGE g s)) ∧ (∀ s t : '?1 -> bool, SUBSET s (IMAGE g t) <=> SUBSET (IMAGE f s) t) ==> hull P (IMAGE f s) = IMAGE f (hull P s)
  #|thm HULL_IMAGE = |- ∀ P : ('A -> bool) -> bool, ∀ f : 'A -> 'A, ∀ s : 'A -> bool, (∀ s : 'A -> bool, P (hull P s)) ∧ (∀ s : 'A -> bool, P (IMAGE f s) <=> P s) ∧ (∀ x y : 'A, f x = f y ==> x = y) ∧ (∀ y : 'A, ∃ x : 'A, f x = y) ==> hull P (IMAGE f s) = IMAGE f (hull P s)
  #|thm IS_HULL = |- ∀ P : ('?1 -> bool) -> bool, ∀ s : '?1 -> bool, (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> P s) ==> P (INTERS f)) ==> (P s <=> (∃ t : '?1 -> bool, s = hull P t))
  #|thm HULLS_EQ = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> P s) ==> P (INTERS f)) ∧ SUBSET s (hull P t) ∧ SUBSET t (hull P s) ==> hull P s = hull P t
  #|thm HULL_P_AND_Q = [s : '?1 -> bool] |- ∀ P Q : ('?1 -> bool) -> bool, (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> P s) ==> P (INTERS f)) ∧ (∀ f : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, IN s f ==> Q s) ==> Q (INTERS f)) ∧ (∀ s : '?1 -> bool, Q s ==> Q (hull P s)) ==> hull (λ x : '?1 -> bool, P x ∧ Q x) s = hull P (hull Q s)
  #|thm HULL_UNIONS_SUBSET = |- ∀ P f : ('?1 -> bool) -> bool, SUBSET (UNIONS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ s : '?1 -> bool, SETSPEC `GEN%PVAR%1` (IN s f) (hull P s)))) (hull P (UNIONS f))
  #|thm HULL_INTERS_SUBSET = |- ∀ P f : ('?1 -> bool) -> bool, SUBSET (hull P (INTERS f)) (INTERS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ s : '?1 -> bool, SETSPEC `GEN%PVAR%1` (IN s f) (hull P s))))
  #|thm HULL_INTER_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, SUBSET (hull P (INTER s t)) (INTER (hull P s) (hull P t))
  #|thm FORALL_POS_MONO = |- ∀ P : real -> bool, (∀ d e : real, real_lt d e ∧ P d ==> P e) ∧ (∀ n : num, ¬(n = 0) ==> P (real_inv (real_of_num n))) ==> (∀ e : real, real_lt (real_of_num 0) e ==> P e)
  #|thm FORALL_POS_MONO_1 = |- ∀ P : real -> bool, (∀ d e : real, real_lt d e ∧ P d ==> P e) ∧ (∀ n : num, P (real_inv (real_add (real_of_num n) (real_of_num 1)))) ==> (∀ e : real, real_lt (real_of_num 0) e ==> P e)
  #|thm FORALL_POS_MONO_EQ = |- ∀ P : real -> bool, (∀ d e : real, real_lt d e ∧ P d ==> P e) ==> ((∀ e : real, real_lt (real_of_num 0) e ==> P e) <=> (∀ n : num, ¬(n = 0) ==> P (real_inv (real_of_num n))))
  #|thm FORALL_POS_MONO_1_EQ = |- ∀ P : real -> bool, (∀ d e : real, real_lt d e ∧ P d ==> P e) ==> ((∀ e : real, real_lt (real_of_num 0) e ==> P e) <=> (∀ n : num, P (real_inv (real_add (real_of_num n) (real_of_num 1)))))
  #|thm REAL_ARCH_RDIV_EQ_0 = |- ∀ x c : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) c ∧ (∀ m : num, 0 < m ==> real_le (real_mul (real_of_num m) x) c) ==> x = real_of_num 0
  #|thm FINITE_INDEX_NUMSEG_SPECIAL = |- ∀ s : 'A -> bool, ∀ a : 'A, FINITE s ∧ IN a s ==> (∃ f : num -> 'A, (∀ i j : num, IN i (`..` 1 (CARD s)) ∧ IN j (`..` 1 (CARD s)) ∧ f i = f j ==> i = j) ∧ s = IMAGE f (`..` 1 (CARD s)) ∧ f 1 = a)
  #|thm SUM_GP_BASIC = |- ∀ x : real, ∀ n : num, real_mul (real_sub (real_of_num 1) x) (sum (`..` 0 n) (λ i : num, real_pow x i)) = real_sub (real_of_num 1) (real_pow x (SUC n))
  #|thm SUM_GP_MULTIPLIED = |- ∀ x : real, ∀ m n : num, m <= n ==> real_mul (real_sub (real_of_num 1) x) (sum (`..` m n) (λ i : num, real_pow x i)) = real_sub (real_pow x m) (real_pow x (SUC n))
  #|thm SUM_GP = |- ∀ x : real, ∀ m n : num, sum (`..` m n) (λ i : num, real_pow x i) = COND (n < m) (real_of_num 0) (COND (x = real_of_num 1) (real_of_num (n + 1 - m)) (real_div (real_sub (real_pow x m) (real_pow x (SUC n))) (real_sub (real_of_num 1) x)))
  #|thm SUM_GP_OFFSET = |- ∀ x : real, ∀ m n : num, sum (`..` m (m + n)) (λ i : num, real_pow x i) = COND (x = real_of_num 1) (real_add (real_of_num n) (real_of_num 1)) (real_mul (real_pow x m) (real_div (real_sub (real_of_num 1) (real_pow x (SUC n))) (real_sub (real_of_num 1) x)))
  #|thm from = |- ∀ n : num, from n = GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (n <= m) m)
  #|thm FROM_0 = |- from 0 = UNIV[num]
  #|thm IN_FROM = |- ∀ m n : num, IN m (from n) <=> n <= m
  #|thm FROM_MONO = |- ∀ m n : num, SUBSET (from m) (from n) <=> n <= m
  #|thm FROM_INTER_NUMSEG_GEN = |- ∀ k m n : num, INTER (from k) (`..` m n) = COND (m < k) (`..` k n) (`..` m n)
  #|thm FROM_INTER_NUMSEG_MAX = |- ∀ m n p : num, INTER (from p) (`..` m n) = `..` (MAX p m) n
  #|thm FROM_INTER_NUMSEG = |- ∀ k n : num, INTER (from k) (`..` 0 n) = `..` k n
  #|thm INFINITE_FROM = |- ∀ n : num, INFINITE (from n)
  #|thm FINITE_INTER_NUMSEG = |- ∀ s : num -> bool, ∀ m n : num, FINITE (INTER s (`..` m n))
  #|thm FROM_NONEMPTY = |- ∀ n : num, ¬(from n = EMPTY[num])
  #|thm SUBSEQUENCE_STEPWISE = |- ∀ r : num -> num, (∀ m n : num, m < n ==> r m < r n) <=> (∀ n : num, r n < r (SUC n))
  #|thm SUBSEQUENCE_IMP_INJECTIVE = |- ∀ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ==> (∀ m n : num, r m = r n <=> m = n)
  #|thm MONOTONE_BIGGER = |- ∀ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ==> (∀ n : num, n <= r n)
  #|thm INFINITE_ENUMERATE_WEAK = |- ∀ s : num -> bool, INFINITE s ==> (∃ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ∧ (∀ n : num, IN (r n) s))
  #|thm INFINITE_ENUMERATE_EQ_ALT = |- ∀ s : num -> bool, INFINITE s <=> (∃ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ∧ (∀ n : num, IN (r n) s))
  #|thm MONOTONE_SUBSEQUENCE = |- ∀ s : num -> real, ∃ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ∧ ((∀ m n : num, m <= n ==> real_le (s (r m)) (s (r n))) ∨ (∀ m n : num, m <= n ==> real_le (s (r n)) (s (r m))))
  #|thm CONVERGENT_BOUNDED_INCREASING = |- ∀ s : num -> real, ∀ b : real, (∀ m n : num, m <= n ==> real_le (s m) (s n)) ∧ (∀ n : num, real_le (real_abs (s n)) b) ==> (∃ l : real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, N <= n ==> real_lt (real_abs (real_sub (s n) l)) e))
  #|thm CONVERGENT_BOUNDED_MONOTONE = |- ∀ s : num -> real, ∀ b : real, (∀ n : num, real_le (real_abs (s n)) b) ∧ ((∀ m n : num, m <= n ==> real_le (s m) (s n)) ∨ (∀ m n : num, m <= n ==> real_le (s n) (s m))) ==> (∃ l : real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, N <= n ==> real_lt (real_abs (real_sub (s n) l)) e))
  #|thm STRICTLY_INCREASING_ALT = |- ∀ P : real -> bool, ∀ f : real -> real, (∀ x y : real, P x ∧ P y ∧ real_lt x y ==> real_lt (f x) (f y)) <=> (∀ x y : real, P x ∧ P y ∧ real_le x y ==> real_le (f x) (f y)) ∧ (∀ x y : real, P x ∧ P y ∧ f x = f y ==> x = y)
  #|thm STRICTLY_DECREASING_ALT = |- ∀ P : real -> bool, ∀ f : real -> real, (∀ x y : real, P x ∧ P y ∧ real_lt x y ==> real_lt (f y) (f x)) <=> (∀ x y : real, P x ∧ P y ∧ real_le x y ==> real_le (f y) (f x)) ∧ (∀ x y : real, P x ∧ P y ∧ f x = f y ==> x = y)
  #|thm REAL_NON_MONOTONE = |- ∀ P : real -> bool, ∀ f : real -> real, (∀ x y : real, P x ∧ P y ∧ real_le x y ==> real_le (f x) (f y)) ∨ (∀ x y : real, P x ∧ P y ∧ real_le x y ==> real_le (f y) (f x)) <=> ¬(∃ x y z : real, P x ∧ P y ∧ P z ∧ real_lt x y ∧ real_lt y z ∧ (real_lt (f x) (f y) ∧ real_lt (f z) (f y) ∨ real_lt (f y) (f x) ∧ real_lt (f y) (f z)))
  #|thm SUBSEQUENCE_DIAGONALIZATION_LEMMA = |- ∀ P : num -> (num -> 'A) -> bool, (∀ i : num, ∀ r : num -> 'A, ∃ k : num -> num, (∀ m n : num, m < n ==> k m < k n) ∧ P i (o r k)) ∧ (∀ i : num, ∀ r : num -> 'A, ∀ k1 k2 : num -> num, ∀ N : num, P i (o r k1) ∧ (∀ j : num, N <= j ==> (∃ j' : num, j <= j' ∧ k2 j = k1 j')) ==> P i (o r k2)) ==> (∀ r : num -> 'A, ∃ k : num -> num, (∀ m n : num, m < n ==> k m < k n) ∧ (∀ i : num, P i (o r k)))
  #|thm COUNTABLE_INTEGER = |- COUNTABLE integer
  #|thm CARD_EQ_INTEGER = |- `=_c` integer UNIV[num]
  #|thm COUNTABLE_RATIONAL = |- COUNTABLE rational
  #|thm CARD_EQ_RATIONAL = |- `=_c` rational UNIV[num]
  #|thm COUNTABLE_INTEGER_COORDINATES = |- COUNTABLE (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> integer (`$` x i)) x))
  #|thm COUNTABLE_RATIONAL_COORDINATES = |- COUNTABLE (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> rational (`$` x i)) x))
  #|thm IRRATIONAL_APPROXIMATION = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ y : real, ¬rational y ∧ real_lt (real_abs (real_sub y x)) e)
  #|thm IRRATIONAL_BETWEEN = |- ∀ a b : real, real_lt a b ==> (∃ q : real, ¬rational q ∧ real_lt a q ∧ real_lt q b)
  #|thm IRRATIONAL_BETWEEN_EQ = |- ∀ a b : real, (∃ q : real, ¬rational q ∧ real_lt a q ∧ real_lt q b) <=> real_lt a b
  #|thm IRRATIONAL_APPROXIMATION_STRADDLE = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ a b : real, ¬rational a ∧ ¬rational b ∧ real_lt a x ∧ real_lt x b ∧ real_lt (real_abs (real_sub b a)) e)
  #|thm IRRATIONAL_APPROXIMATION_ABOVE = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ q : real, ¬rational q ∧ real_lt x q ∧ real_lt q (real_add x e))
  #|thm IRRATIONAL_APPROXIMATION_BELOW = |- ∀ x e : real, real_lt (real_of_num 0) e ==> (∃ q : real, ¬rational q ∧ real_lt (real_sub x e) q ∧ real_lt q x)
  #|thm INFINITE_IRRATIONAL_IN_RANGE = |- ∀ a b : real, real_lt a b ==> INFINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ q : real, SETSPEC `GEN%PVAR%1` (¬rational q ∧ real_lt a q ∧ real_lt q b) q))
  #|thm COUNTABLE_LOCAL_MAXIMA = |- ∀ f : real -> real, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_abs (real_sub x' x)) d ==> real_le (f x') (f x))) (f x)))
  #|thm COUNTABLE_LOCAL_MINIMA = |- ∀ f : real -> real, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_abs (real_sub x' x)) d ==> real_le (f x) (f x'))) (f x)))
  #|thm COUNTABLE_STRICT_LOCAL_MAXIMA = |- ∀ f : real -> real, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_abs (real_sub x' x)) d ∧ ¬(x' = x) ==> real_lt (f x') (f x))) x))
  #|thm COUNTABLE_STRICT_LOCAL_MINIMA = |- ∀ f : real -> real, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_abs (real_sub x' x)) d ∧ ¬(x' = x) ==> real_lt (f x) (f x'))) x))
  #|thm relative_to = [P : ('?1 -> bool) -> bool, s : '?1 -> bool, t : '?1 -> bool] |- relative_to P s t <=> (∃ u : '?1 -> bool, P u ∧ INTER s u = t)
  #|thm RELATIVE_TO_UNIV = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, relative_to P UNIV['A] s <=> P s
  #|thm RELATIVE_TO_IMP_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, relative_to P s t ==> SUBSET t s
  #|thm FORALL_RELATIVE_TO = [P : ('?1 -> bool) -> bool, Q : ('?1 -> bool) -> bool, u : '?1 -> bool] |- (∀ s : '?1 -> bool, relative_to P u s ==> Q s) <=> (∀ s : '?1 -> bool, P s ==> Q (INTER u s))
  #|thm RELATIVE_TO_INC = |- ∀ P : ('?1 -> bool) -> bool, ∀ u s : '?1 -> bool, P s ==> relative_to P u (INTER u s)
  #|thm RELATIVE_TO = [P : ('?1 -> bool) -> bool, u : '?1 -> bool] |- relative_to P u = GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ s : '?1 -> bool, SETSPEC `GEN%PVAR%1` (P s) (INTER u s))
  #|thm RELATIVE_TO_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ s t : 'A -> bool, relative_to (relative_to P s) t = relative_to P (INTER s t)
  #|thm RELATIVE_TO_COMPL = |- ∀ P : ('A -> bool) -> bool, ∀ u s : 'A -> bool, SUBSET s u ==> (relative_to P u (DIFF u s) <=> relative_to (λ c : 'A -> bool, P (DIFF UNIV['A] c)) u s)
  #|thm RELATIVE_TO_SUBSET = |- ∀ P : ('A -> bool) -> bool, ∀ s t : 'A -> bool, SUBSET s t ∧ P s ==> relative_to P t s
  #|thm RELATIVE_TO_SUBSET_TRANS = |- ∀ P : ('A -> bool) -> bool, ∀ u s t : 'A -> bool, relative_to P u s ∧ SUBSET s t ∧ SUBSET t u ==> relative_to P t s
  #|thm RELATIVE_TO_MONO = [s : '?1 -> bool] |- ∀ P Q : ('?1 -> bool) -> bool, (∀ s : '?1 -> bool, P s ==> Q s) ==> (∀ u : '?1 -> bool, relative_to P u s ==> relative_to Q u s)
  #|thm RELATIVE_TO_SUBSET_INC = |- ∀ P : ('A -> bool) -> bool, ∀ u s : 'A -> bool, SUBSET s u ∧ P s ==> relative_to P u s
  #|thm RELATIVE_TO_INTER = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, (∀ c d : 'A -> bool, P c ∧ P d ==> P (INTER c d)) ==> (∀ c d : 'A -> bool, relative_to P s c ∧ relative_to P s d ==> relative_to P s (INTER c d))
  #|thm RELATIVE_TO_UNION = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, (∀ c d : 'A -> bool, P c ∧ P d ==> P (UNION c d)) ==> (∀ c d : 'A -> bool, relative_to P s c ∧ relative_to P s d ==> relative_to P s (UNION c d))
  #|thm ARBITRARY_UNION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (UNION_OF ARBITRARY['A] P) u = UNION_OF ARBITRARY['A] (relative_to P u)
  #|thm FINITE_UNION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (UNION_OF FINITE['A -> bool] P) u = UNION_OF FINITE['A -> bool] (relative_to P u)
  #|thm COUNTABLE_UNION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (UNION_OF COUNTABLE['A -> bool] P) u = UNION_OF COUNTABLE['A -> bool] (relative_to P u)
  #|thm ARBITRARY_INTERSECTION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (INTERSECTION_OF ARBITRARY['A] P) u = relative_to (INTERSECTION_OF ARBITRARY['A] (relative_to P u)) u
  #|thm FINITE_INTERSECTION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (INTERSECTION_OF FINITE['A -> bool] P) u = relative_to (INTERSECTION_OF FINITE['A -> bool] (relative_to P u)) u
  #|thm COUNTABLE_INTERSECTION_OF_RELATIVE_TO = |- ∀ P : ('A -> bool) -> bool, ∀ u : 'A -> bool, relative_to (INTERSECTION_OF COUNTABLE['A -> bool] P) u = relative_to (INTERSECTION_OF COUNTABLE['A -> bool] (relative_to P u)) u
  #|thm FINITE_INTERSECTION_OF_RELATIVE_TO_ALT = |- ∀ P : ('A -> bool) -> bool, ∀ u s : 'A -> bool, P u ==> (relative_to (INTERSECTION_OF FINITE['A -> bool] P) u s <=> INTERSECTION_OF FINITE['A -> bool] P s ∧ SUBSET s u)
  #|thm COUNTABLE_INTERSECTION_OF_RELATIVE_TO_ALT = |- ∀ P : ('A -> bool) -> bool, ∀ u s : 'A -> bool, P u ==> (relative_to (INTERSECTION_OF COUNTABLE['A -> bool] P) u s <=> INTERSECTION_OF COUNTABLE['A -> bool] P s ∧ SUBSET s u)
  #|thm ARBITRARY_UNION_OF_NONEMPTY_FINITE_INTERSECTION = |- ∀ u : ('A -> bool) -> bool, UNION_OF ARBITRARY['A] (INTERSECTION_OF (λ s : ('A -> bool) -> bool, FINITE s ∧ ¬(s = EMPTY['A -> bool])) u) = UNION_OF ARBITRARY['A] (relative_to (INTERSECTION_OF FINITE['A -> bool] u) (UNIONS u))
  #|thm GENERAL_REDUCTION_THEOREM = |- ∀ P : ('A -> bool) -> bool, P EMPTY['A] ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (UNION s t)) ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (DIFF s t)) ==> (∀ s : num -> 'A -> bool, (∀ n : num, UNION_OF COUNTABLE['A -> bool] P (s n)) ==> (∃ t : num -> 'A -> bool, (∀ n : num, UNION_OF COUNTABLE['A -> bool] P (t n)) ∧ (∀ n : num, SUBSET (t n) (s n)) ∧ pairwise (λ m n : num, DISJOINT (t m) (t n)) UNIV[num] ∧ UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (t n))) = UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (s n)))))
  #|thm GENERAL_REDUCTION_THEOREM_2 = |- ∀ P : ('A -> bool) -> bool, P EMPTY['A] ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (UNION s t)) ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (DIFF s t)) ==> (∀ s t : 'A -> bool, UNION_OF COUNTABLE['A -> bool] P s ∧ UNION_OF COUNTABLE['A -> bool] P t ==> (∃ s' t' : 'A -> bool, UNION_OF COUNTABLE['A -> bool] P s' ∧ UNION_OF COUNTABLE['A -> bool] P t' ∧ SUBSET s' s ∧ SUBSET t' t ∧ DISJOINT s' t' ∧ UNION s' t' = UNION s t))
  #|thm BACK_AND_FORTH_ALT = |- ∀ P : prod('A, 'B) -> prod('A, 'B) -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE s ∧ COUNTABLE t ∧ (∀ R : prod('A, 'B) -> bool, FINITE R ∧ SUBSET R (CROSS s t) ∧ pairwise P R ==> (∀ x : 'A, IN x s ==> (∃ y : 'B, IN y t ∧ pairwise P (INSERT (x, y) R))) ∧ (∀ y : 'B, IN y t ==> (∃ x : 'A, IN x s ∧ pairwise P (INSERT (x, y) R)))) ==> (∃ R : prod('A, 'B) -> bool, SUBSET R (CROSS s t) ∧ pairwise P R ∧ (∀ x : 'A, IN x s ==> (∃ y : 'B, IN y t ∧ IN (x, y) R)) ∧ (∀ y : 'B, IN y t ==> (∃ x : 'A, IN x s ∧ IN (x, y) R)))
  #|thm BACK_AND_FORTH = |- ∀ R : 'A -> 'A -> 'B -> 'B -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ x : 'A, ∀ y : 'B, IN x s ∧ IN y t ==> R x x y y) ∧ (∀ x : 'A, ∀ y : 'B, ∀ x' : 'A, ∀ y' : 'B, IN x s ∧ IN x' s ∧ IN y t ∧ IN y' t ∧ ¬(x = x') ∧ ¬(y = y') ∧ R x x' y y' ==> R x' x y' y) ∧ COUNTABLE s ∧ COUNTABLE t ∧ (∀ f : 'A -> 'B, ∀ s' : 'A -> bool, ∀ t' : 'B -> bool, FINITE s' ∧ SUBSET s' s ∧ FINITE t' ∧ SUBSET t' t ∧ IMAGE f s' = t' ∧ (∀ x y : 'A, IN x s' ∧ IN y s' ==> (f x = f y <=> x = y)) ∧ (∀ x y : 'A, IN x s' ∧ IN y s' ==> R x y (f x) (f y)) ==> (∀ x : 'A, IN x (DIFF s s') ==> (∃ y : 'B, IN y (DIFF t t') ∧ (∀ z : 'A, IN z s' ==> R x z y (f z)))) ∧ (∀ y : 'B, IN y (DIFF t t') ==> (∃ x : 'A, IN x (DIFF s s') ∧ (∀ z : 'A, IN z s' ==> R x z y (f z))))) ==> (∃ f : 'A -> 'B, IMAGE f s = t ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> R x y (f x) (f y)))
  #|thm BACK_AND_FORTH_2 = |- ∀ R : 'A -> 'A -> 'B -> 'B -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ x : 'A, ∀ y : 'B, IN x s ∧ IN y t ==> R x x y y) ∧ (∀ x : 'A, ∀ y : 'B, ∀ x' : 'A, ∀ y' : 'B, IN x s ∧ IN x' s ∧ IN y t ∧ IN y' t ∧ ¬(x = x') ∧ ¬(y = y') ∧ R x x' y y' ==> R x' x y' y) ∧ COUNTABLE s ∧ COUNTABLE t ∧ (∀ f : 'A -> 'B, ∀ s' : 'A -> bool, ∀ t' : 'B -> bool, ∀ x : 'A, FINITE s' ∧ SUBSET s' s ∧ FINITE t' ∧ SUBSET t' t ∧ IMAGE f s' = t' ∧ (∀ x y : 'A, IN x s' ∧ IN y s' ==> (f x = f y <=> x = y)) ∧ (∀ x y : 'A, IN x s' ∧ IN y s' ==> R x y (f x) (f y)) ∧ IN x (DIFF s s') ==> (∃ y : 'B, IN y (DIFF t t') ∧ (∀ z : 'A, IN z s' ==> R x z y (f z)))) ∧ (∀ f : 'B -> 'A, ∀ t' : 'B -> bool, ∀ s' : 'A -> bool, ∀ x : 'B, FINITE t' ∧ SUBSET t' t ∧ FINITE s' ∧ SUBSET s' s ∧ IMAGE f t' = s' ∧ (∀ x y : 'B, IN x t' ∧ IN y t' ==> (f x = f y <=> x = y)) ∧ (∀ x y : 'B, IN x t' ∧ IN y t' ==> R (f x) (f y) x y) ∧ IN x (DIFF t t') ==> (∃ y : 'A, IN y (DIFF s s') ∧ (∀ z : 'B, IN z t' ==> R y (f z) x z))) ==> (∃ f : 'A -> 'B, IMAGE f s = t ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> R x y (f x) (f y)))
  #|thm RECURSION_ON_DYADIC_FRACTIONS = |- ∀ R : 'A -> 'A -> bool, ∀ a b : 'A, (∀ x y z : 'A, R x y ∧ R y z ==> R x z) ∧ R a b ∧ (∀ x y : 'A, R x y ==> (∃ z : 'A, R x z ∧ R z y)) ==> (∃ f : real -> 'A, f (real_of_num 0) = a ∧ f (real_of_num 1) = b ∧ (∀ x y : real, IN x (GSPEC (λ `GEN%PVAR%1` : real, ∃ k n : num, SETSPEC `GEN%PVAR%1` (k <= EXP 2 n) (real_div (real_of_num k) (real_pow (real_of_num 2) n)))) ∧ IN y (GSPEC (λ `GEN%PVAR%2` : real, ∃ k n : num, SETSPEC `GEN%PVAR%2` (k <= EXP 2 n) (real_div (real_of_num k) (real_pow (real_of_num 2) n)))) ∧ real_lt x y ==> R (f x) (f y)))
  #|thm suslin_operation = |- ∀ f : list(num) -> 'A -> bool, suslin_operation f = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : num -> num, SETSPEC `GEN%PVAR%1` (IN s UNIV[num -> num]) (INTERS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (1 <= n) (f (list_of_seq s n)))))))
  #|thm suslin = |- ∀ u : ('?1 -> bool) -> bool, suslin u = GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ f : list(num) -> '?1 -> bool, SETSPEC `GEN%PVAR%1` (∀ l : list(num), ¬(l = NIL[num]) ==> IN (f l) u) (suslin_operation f))
  #|thm SUSLIN_INC = |- ∀ C : ('A -> bool) -> bool, ∀ s : 'A -> bool, C s ==> suslin C s
  #|thm SUSLIN_SUPERSET = |- ∀ u : ('A -> bool) -> bool, SUBSET u (suslin u)
  #|thm SUSLIN_SUBSET = |- ∀ C D : ('A -> bool) -> bool, SUBSET C D ==> SUBSET (suslin C) (suslin D)
  #|thm SUSLIN_MONO = |- ∀ C D : ('A -> bool) -> bool, ∀ s : 'A -> bool, (∀ t : 'A -> bool, C t ==> D t) ∧ suslin C s ==> suslin D s
  #|thm SUSLIN_REGULAR = |- ∀ u : ('A -> bool) -> bool, (∀ c : ('A -> bool) -> bool, FINITE c ∧ ¬(c = EMPTY['A -> bool]) ∧ SUBSET c u ==> IN (INTERS c) u) ==> suslin u = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ f : list(num) -> 'A -> bool, SETSPEC `GEN%PVAR%1` ((∀ l : list(num), ¬(l = NIL[num]) ==> IN (f l) u) ∧ (∀ s : num -> num, ∀ m n : num, 1 <= m ∧ m <= n ==> SUBSET (f (list_of_seq s n)) (f (list_of_seq s m)))) (suslin_operation f))
  #|thm SUSLIN_SUSLIN = |- ∀ u : ('A -> bool) -> bool, suslin (suslin u) = suslin u
  #|thm SUSLIN_INTERS = |- ∀ C f : ('A -> bool) -> bool, COUNTABLE f ∧ ¬(f = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s f ==> suslin C s) ==> suslin C (INTERS f)
  #|thm SUSLIN_INTER = |- ∀ C : ('A -> bool) -> bool, ∀ s t : 'A -> bool, suslin C s ∧ suslin C t ==> suslin C (INTER s t)
  #|thm SUSLIN_UNIONS = |- ∀ C f : ('A -> bool) -> bool, COUNTABLE f ∧ ¬(f = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s f ==> suslin C s) ==> suslin C (UNIONS f)
  #|thm SUSLIN_UNION = |- ∀ C : ('A -> bool) -> bool, ∀ s t : 'A -> bool, suslin C s ∧ suslin C t ==> suslin C (UNION s t)
  #|thm CARD_SUSLIN_LE = |- ∀ C : ('A -> bool) -> bool, `<=_c` C UNIV[real] ==> `<=_c` (suslin C) UNIV[real]
  #|thm CARD_SUSLIN_EQ = |- ∀ C : ('A -> bool) -> bool, `=_c` C UNIV[real] ==> `=_c` (suslin C) UNIV[real]
  #|
  #|state pair_def is_realinterval
  #|state pair_def open_real_interval
  #|state pair_def (|- closed_real_interval = `@` (λ closed_real_interval : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))) -> list(prod(real, real)) -> real -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))), ∀ a b : real, closed_real_interval _v1 (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x)) (99, 108, 111, 115, 101, 100, 95, 114, 101, 97, 108, 95, 105, 110, 116, 101, 114, 118, 97, 108))
  #|state pair_def closed_real_interval
  #|state pair_def vectorize
  #|state pair_def matrify
  #|state pair_def hull
  #|state pair_def from
  #|state pair_def (|- relative_to['?1] = `@` (λ relative_to : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> (('?1 -> bool) -> bool) -> ('?1 -> bool) -> ('?1 -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, relative_to _v1 P s t <=> (∃ u : '?1 -> bool, P u ∧ INTER s u = t)) (114, 101, 108, 97, 116, 105, 118, 101, 95, 116, 111))
  #|state pair_def relative_to
  #|state pair_def suslin_operation
  #|state pair_def suslin
  #|state spec ["closed_real_interval"] (|- ∃ closed_real_interval : list(prod(real, real)) -> real -> bool, ∀ a b : real, closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x)) => (|- ∀ a b : real, closed_real_interval (CONS (a, b) NIL[prod(real, real)]) = GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (real_le a x ∧ real_le x b) x))
  #|state spec ["relative_to"] (|- ∃ relative_to : (('?1 -> bool) -> bool) -> ('?1 -> bool) -> ('?1 -> bool) -> bool, ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, relative_to P s t <=> (∃ u : '?1 -> bool, P u ∧ INTER s u = t)) => (|- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, relative_to P s t <=> (∃ u : '?1 -> bool, P u ∧ INTER s u = t))

///|
fn init {
  @theory.register_interface("Multivariate/misc", theory_interface)
}
