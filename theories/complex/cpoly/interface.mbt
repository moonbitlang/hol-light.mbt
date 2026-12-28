// Checked-in human-readable theory interface for Complex/cpoly.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/complex/cpoly`.

///|
pub let theory_interface : String =
  #|theory "Complex/cpoly"
  #|
  #|const poly : list(complex) -> complex -> complex
  #|const poly_add : list(complex) -> list(complex) -> list(complex)
  #|const poly_cmul : complex -> list(complex) -> list(complex)
  #|const poly_neg : list(complex) -> list(complex)
  #|const poly_mul : list(complex) -> list(complex) -> list(complex)
  #|const poly_exp : list(complex) -> num -> list(complex)
  #|const poly_divides : list(complex) -> list(complex) -> bool
  #|const order : complex -> list(complex) -> num
  #|const normalize : list(complex) -> list(complex)
  #|const degree : list(complex) -> num
  #|
  #|def poly = `@` (λ poly : prod(num, prod(num, prod(num, num))) -> list(complex) -> complex -> complex, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : complex, poly _v1 NIL[complex] x = Cx (real_of_num 0)) ∧ (∀ h : complex, ∀ t : list(complex), ∀ x : complex, poly _v1 (CONS h t) x = complex_add h (complex_mul x (poly _v1 t x)))) (112, 111, 108, 121)
  #|def poly_add = `@` (λ poly_add : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(complex), poly_add _v1 NIL[complex] l2 = l2) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_add _v1 (CONS h t) l2 = COND (l2 = NIL[complex]) (CONS h t) (CONS (complex_add h (HD l2)) (poly_add _v1 t (TL l2))))) (112, 111, 108, 121, 95, 97, 100, 100)
  #|def poly_cmul = `@` (λ poly_cmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> complex -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ c : complex, poly_cmul _v1 c NIL[complex] = NIL[complex]) ∧ (∀ h c : complex, ∀ t : list(complex), poly_cmul _v1 c (CONS h t) = CONS (complex_mul c h) (poly_cmul _v1 c t))) (112, 111, 108, 121, 95, 99, 109, 117, 108)
  #|def poly_neg = poly_cmul (complex_neg (Cx (real_of_num 1)))
  #|def poly_mul = `@` (λ poly_mul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(complex), poly_mul _v1 NIL[complex] l2 = NIL[complex]) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_mul _v1 (CONS h t) l2 = COND (t = NIL[complex]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (Cx (real_of_num 0)) (poly_mul _v1 t l2))))) (112, 111, 108, 121, 95, 109, 117, 108)
  #|def poly_exp = `@` (λ poly_exp : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> num -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ p : list(complex), poly_exp _v1 p 0 = CONS (Cx (real_of_num 1)) NIL[complex]) ∧ (∀ p : list(complex), ∀ n : num, poly_exp _v1 p (SUC n) = poly_mul p (poly_exp _v1 p n))) (112, 111, 108, 121, 95, 101, 120, 112)
  #|def poly_divides = (λ _v1 _v2 : list(complex), ∃ q : list(complex), poly _v2 = poly (poly_mul _v1 q))
  #|def order = (λ _v1 : complex, λ _v2 : list(complex), `@` (λ n : num, poly_divides (poly_exp (CONS (complex_neg _v1) (CONS (Cx (real_of_num 1)) NIL[complex])) n) _v2 ∧ ¬poly_divides (poly_exp (CONS (complex_neg _v1) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) _v2))
  #|def normalize = `@` (λ normalize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), normalize _v1 NIL[complex] = NIL[complex] ∧ (∀ h : complex, ∀ t : list(complex), normalize _v1 (CONS h t) = COND (normalize _v1 t = NIL[complex]) (COND (h = Cx (real_of_num 0)) NIL[complex] (CONS h NIL[complex])) (CONS h (normalize _v1 t)))) (110, 111, 114, 109, 97, 108, 105, 122, 101)
  #|def degree = (λ _v1 : list(complex), PRE (LENGTH (normalize _v1)))
  #|
  #|thm poly = [h : complex, t : list(complex), x : complex] |- poly NIL[complex] x = Cx (real_of_num 0) ∧ poly (CONS h t) x = complex_add h (complex_mul x (poly t x))
  #|thm poly_add = [h : complex, t : list(complex), l2 : list(complex)] |- poly_add NIL[complex] l2 = l2 ∧ poly_add (CONS h t) l2 = COND (l2 = NIL[complex]) (CONS h t) (CONS (complex_add h (HD l2)) (poly_add t (TL l2)))
  #|thm poly_cmul = [h : complex, c : complex, t : list(complex)] |- poly_cmul c NIL[complex] = NIL[complex] ∧ poly_cmul c (CONS h t) = CONS (complex_mul c h) (poly_cmul c t)
  #|thm poly_neg = |- poly_neg = poly_cmul (complex_neg (Cx (real_of_num 1)))
  #|thm poly_mul = [h : complex, t : list(complex), l2 : list(complex)] |- poly_mul NIL[complex] l2 = NIL[complex] ∧ poly_mul (CONS h t) l2 = COND (t = NIL[complex]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (Cx (real_of_num 0)) (poly_mul t l2)))
  #|thm poly_exp = [p : list(complex), n : num] |- poly_exp p 0 = CONS (Cx (real_of_num 1)) NIL[complex] ∧ poly_exp p (SUC n) = poly_mul p (poly_exp p n)
  #|thm POLY_ADD_CLAUSES = [p2 : list(complex), p1 : list(complex), h1 : complex, h2 : complex, t1 : list(complex), t2 : list(complex)] |- poly_add NIL[complex] p2 = p2 ∧ poly_add p1 NIL[complex] = p1 ∧ poly_add (CONS h1 t1) (CONS h2 t2) = CONS (complex_add h1 h2) (poly_add t1 t2)
  #|thm POLY_CMUL_CLAUSES = [h : complex, c : complex, t : list(complex)] |- poly_cmul c NIL[complex] = NIL[complex] ∧ poly_cmul c (CONS h t) = CONS (complex_mul c h) (poly_cmul c t)
  #|thm POLY_NEG_CLAUSES = [h : complex, t : list(complex)] |- poly_neg NIL[complex] = NIL[complex] ∧ poly_neg (CONS h t) = CONS (complex_neg h) (poly_neg t)
  #|thm POLY_MUL_CLAUSES = [h1 : complex, k1 : complex, t1 : list(complex), p2 : list(complex)] |- poly_mul NIL[complex] p2 = NIL[complex] ∧ poly_mul (CONS h1 NIL[complex]) p2 = poly_cmul h1 p2 ∧ poly_mul (CONS h1 (CONS k1 t1)) p2 = poly_add (poly_cmul h1 p2) (CONS (Cx (real_of_num 0)) (poly_mul (CONS k1 t1) p2))
  #|thm POLY_ADD = |- ∀ p1 p2 : list(complex), ∀ x : complex, poly (poly_add p1 p2) x = complex_add (poly p1 x) (poly p2 x)
  #|thm POLY_CMUL = |- ∀ p : list(complex), ∀ c x : complex, poly (poly_cmul c p) x = complex_mul c (poly p x)
  #|thm POLY_NEG = |- ∀ p : list(complex), ∀ x : complex, poly (poly_neg p) x = complex_neg (poly p x)
  #|thm POLY_MUL = |- ∀ x : complex, ∀ p1 p2 : list(complex), poly (poly_mul p1 p2) x = complex_mul (poly p1 x) (poly p2 x)
  #|thm POLY_EXP = |- ∀ p : list(complex), ∀ n : num, ∀ x : complex, poly (poly_exp p n) x = complex_pow (poly p x) n
  #|thm POLY_ADD_RZERO = |- ∀ p : list(complex), poly (poly_add p NIL[complex]) = poly p
  #|thm POLY_MUL_ASSOC = |- ∀ p q r : list(complex), poly (poly_mul p (poly_mul q r)) = poly (poly_mul (poly_mul p q) r)
  #|thm POLY_EXP_ADD = |- ∀ d n : num, ∀ p : list(complex), poly (poly_exp p (n + d)) = poly (poly_mul (poly_exp p n) (poly_exp p d))
  #|thm POLY_LINEAR_REM = [a : complex] |- ∀ t : list(complex), ∀ h : complex, ∃ q : list(complex), ∃ r : complex, CONS h t = poly_add (CONS r NIL[complex]) (poly_mul (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) q)
  #|thm POLY_LINEAR_DIVIDES = |- ∀ a : complex, ∀ p : list(complex), poly p a = Cx (real_of_num 0) <=> p = NIL[complex] ∨ (∃ q : list(complex), p = poly_mul (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) q)
  #|thm POLY_LENGTH_MUL = [a : complex] |- ∀ q : list(complex), LENGTH (poly_mul (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) q) = SUC (LENGTH q)
  #|thm POLY_ROOTS_INDEX_LEMMA = |- ∀ n : num, ∀ p : list(complex), ¬(poly p = poly NIL[complex]) ∧ LENGTH p = n ==> (∃ i : num -> complex, ∀ x : complex, poly p x = Cx (real_of_num 0) ==> (∃ m : num, m <= n ∧ x = i m))
  #|thm POLY_ROOTS_INDEX_LENGTH = |- ∀ p : list(complex), ¬(poly p = poly NIL[complex]) ==> (∃ i : num -> complex, ∀ x : complex, poly p x = Cx (real_of_num 0) ==> (∃ n : num, n <= LENGTH p ∧ x = i n))
  #|thm POLY_ROOTS_FINITE_LEMMA = |- ∀ p : list(complex), ¬(poly p = poly NIL[complex]) ==> (∃ N : num, ∃ i : num -> complex, ∀ x : complex, poly p x = Cx (real_of_num 0) ==> (∃ n : num, n < N ∧ x = i n))
  #|thm FINITE_LEMMA = |- ∀ i : num -> complex, ∀ N : num, ∀ P : complex -> bool, (∀ x : complex, P x ==> (∃ n : num, n < N ∧ x = i n)) ==> (∃ a : real, ∀ x : complex, P x ==> real_lt (complex_norm x) a)
  #|thm POLY_ROOTS_FINITE = |- ∀ p : list(complex), ¬(poly p = poly NIL[complex]) <=> (∃ N : num, ∃ i : num -> complex, ∀ x : complex, poly p x = Cx (real_of_num 0) ==> (∃ n : num, n < N ∧ x = i n))
  #|thm POLY_ENTIRE_LEMMA = |- ∀ p q : list(complex), ¬(poly p = poly NIL[complex]) ∧ ¬(poly q = poly NIL[complex]) ==> ¬(poly (poly_mul p q) = poly NIL[complex])
  #|thm POLY_ENTIRE = |- ∀ p q : list(complex), poly (poly_mul p q) = poly NIL[complex] <=> poly p = poly NIL[complex] ∨ poly q = poly NIL[complex]
  #|thm POLY_MUL_LCANCEL = |- ∀ p q r : list(complex), poly (poly_mul p q) = poly (poly_mul p r) <=> poly p = poly NIL[complex] ∨ poly q = poly r
  #|thm POLY_EXP_EQ_0 = |- ∀ p : list(complex), ∀ n : num, poly (poly_exp p n) = poly NIL[complex] <=> poly p = poly NIL[complex] ∧ ¬(n = 0)
  #|thm POLY_PRIME_EQ_0 = |- ∀ a : complex, ¬(poly (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) = poly NIL[complex])
  #|thm POLY_EXP_PRIME_EQ_0 = |- ∀ a : complex, ∀ n : num, ¬(poly (poly_exp (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) n) = poly NIL[complex])
  #|thm POLY_ZERO_LEMMA = |- ∀ h : complex, ∀ t : list(complex), poly (CONS h t) = poly NIL[complex] ==> h = Cx (real_of_num 0) ∧ poly t = poly NIL[complex]
  #|thm POLY_ZERO = |- ∀ p : list(complex), poly p = poly NIL[complex] <=> ALL (λ c : complex, c = Cx (real_of_num 0)) p
  #|thm divides = |- ∀ p2 p1 : list(complex), poly_divides p1 p2 <=> (∃ q : list(complex), poly p2 = poly (poly_mul p1 q))
  #|thm POLY_PRIMES = |- ∀ a : complex, ∀ p q : list(complex), poly_divides (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) (poly_mul p q) <=> poly_divides (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) p ∨ poly_divides (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) q
  #|thm POLY_DIVIDES_REFL = |- ∀ p : list(complex), poly_divides p p
  #|thm POLY_DIVIDES_TRANS = |- ∀ p q r : list(complex), poly_divides p q ∧ poly_divides q r ==> poly_divides p r
  #|thm POLY_DIVIDES_EXP = |- ∀ p : list(complex), ∀ m n : num, m <= n ==> poly_divides (poly_exp p m) (poly_exp p n)
  #|thm POLY_EXP_DIVIDES = |- ∀ p q : list(complex), ∀ m n : num, poly_divides (poly_exp p n) q ∧ m <= n ==> poly_divides (poly_exp p m) q
  #|thm POLY_DIVIDES_ADD = |- ∀ p q r : list(complex), poly_divides p q ∧ poly_divides p r ==> poly_divides p (poly_add q r)
  #|thm POLY_DIVIDES_SUB = |- ∀ p q r : list(complex), poly_divides p q ∧ poly_divides p (poly_add q r) ==> poly_divides p r
  #|thm POLY_DIVIDES_SUB2 = |- ∀ p q r : list(complex), poly_divides p r ∧ poly_divides p (poly_add q r) ==> poly_divides p q
  #|thm POLY_DIVIDES_ZERO = |- ∀ p q : list(complex), poly p = poly NIL[complex] ==> poly_divides q p
  #|thm POLY_ORDER_EXISTS = |- ∀ a : complex, ∀ d : num, ∀ p : list(complex), LENGTH p = d ∧ ¬(poly p = poly NIL[complex]) ==> (∃ n : num, poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) p)
  #|thm POLY_ORDER = |- ∀ p : list(complex), ∀ a : complex, ¬(poly p = poly NIL[complex]) ==> (∃! n : num, poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) p)
  #|thm order = |- ∀ a : complex, ∀ p : list(complex), order a p = `@` (λ n : num, poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) p)
  #|thm ORDER = |- ∀ p : list(complex), ∀ a : complex, ∀ n : num, poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) p <=> n = order a p ∧ ¬(poly p = poly NIL[complex])
  #|thm ORDER_THM = |- ∀ p : list(complex), ∀ a : complex, ¬(poly p = poly NIL[complex]) ==> poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (order a p)) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC (order a p))) p
  #|thm ORDER_UNIQUE = |- ∀ p : list(complex), ∀ a : complex, ∀ n : num, ¬(poly p = poly NIL[complex]) ∧ poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p ∧ ¬poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (SUC n)) p ==> n = order a p
  #|thm ORDER_POLY = |- ∀ p q : list(complex), ∀ a : complex, poly p = poly q ==> order a p = order a q
  #|thm ORDER_ROOT = |- ∀ p : list(complex), ∀ a : complex, poly p a = Cx (real_of_num 0) <=> poly p = poly NIL[complex] ∨ ¬(order a p = 0)
  #|thm ORDER_DIVIDES = |- ∀ p : list(complex), ∀ a : complex, ∀ n : num, poly_divides (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) n) p <=> poly p = poly NIL[complex] ∨ n <= order a p
  #|thm ORDER_DECOMP = |- ∀ p : list(complex), ∀ a : complex, ¬(poly p = poly NIL[complex]) ==> (∃ q : list(complex), poly p = poly (poly_mul (poly_exp (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) (order a p)) q) ∧ ¬poly_divides (CONS (complex_neg a) (CONS (Cx (real_of_num 1)) NIL[complex])) q)
  #|thm ORDER_MUL = |- ∀ a : complex, ∀ p q : list(complex), ¬(poly (poly_mul p q) = poly NIL[complex]) ==> order a (poly_mul p q) = order a p + order a q
  #|thm normalize = [h : complex, t : list(complex)] |- normalize NIL[complex] = NIL[complex] ∧ normalize (CONS h t) = COND (normalize t = NIL[complex]) (COND (h = Cx (real_of_num 0)) NIL[complex] (CONS h NIL[complex])) (CONS h (normalize t))
  #|thm POLY_NORMALIZE = |- ∀ p : list(complex), poly (normalize p) = poly p
  #|thm LENGTH_NORMALIZE_LE = |- ∀ p : list(complex), LENGTH (normalize p) <= LENGTH p
  #|thm degree = |- ∀ p : list(complex), degree p = PRE (LENGTH (normalize p))
  #|thm DEGREE_ZERO = |- ∀ p : list(complex), poly p = poly NIL[complex] ==> degree p = 0
  #|thm POLY_CONS_EQ = [h1 : complex, h2 : complex, t1 : list(complex), t2 : list(complex)] |- poly (CONS h1 t1) = poly (CONS h2 t2) <=> h1 = h2 ∧ poly t1 = poly t2
  #|thm POLY_NORMALIZE_ZERO = |- ∀ p : list(complex), poly p = poly NIL[complex] <=> normalize p = NIL[complex]
  #|thm POLY_NORMALIZE_EQ_LEMMA = |- ∀ p q : list(complex), poly p = poly q ==> normalize p = normalize q
  #|thm POLY_NORMALIZE_EQ = |- ∀ p q : list(complex), poly p = poly q <=> normalize p = normalize q
  #|thm DEGREE_WELLDEF = |- ∀ p q : list(complex), poly p = poly q ==> degree p = degree q
  #|thm NORMALIZE_EQ = |- ∀ p : list(complex), ¬(LAST p = Cx (real_of_num 0)) ==> normalize p = p
  #|thm NORMAL_DEGREE = |- ∀ p : list(complex), ¬(LAST p = Cx (real_of_num 0)) ==> degree p = LENGTH p - 1
  #|thm LAST_LINEAR_MUL_LEMMA = |- ∀ p : list(complex), ∀ a b x : complex, LAST (poly_add (poly_cmul a p) (CONS x (poly_cmul b p))) = COND (p = NIL[complex]) x (complex_mul b (LAST p))
  #|thm LAST_LINEAR_MUL = [a : complex] |- ∀ p : list(complex), ¬(p = NIL[complex]) ==> LAST (poly_mul (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) p) = LAST p
  #|thm NORMAL_NORMALIZE = |- ∀ p : list(complex), ¬(normalize p = NIL[complex]) ==> ¬(LAST (normalize p) = Cx (real_of_num 0))
  #|thm LINEAR_MUL_DEGREE = |- ∀ p : list(complex), ∀ a : complex, ¬(poly p = poly NIL[complex]) ==> degree (poly_mul (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) p) = degree p + 1
  #|thm LINEAR_POW_MUL_DEGREE = |- ∀ n : num, ∀ a : complex, ∀ p : list(complex), degree (poly_mul (poly_exp (CONS a (CONS (Cx (real_of_num 1)) NIL[complex])) n) p) = COND (poly p = poly NIL[complex]) 0 (degree p + n)
  #|thm ORDER_DEGREE = |- ∀ a : complex, ∀ p : list(complex), ¬(poly p = poly NIL[complex]) ==> order a p <= degree p
  #|thm POLY_ROOTS_FINITE_SET = |- ∀ p : list(complex), ¬(poly p = poly NIL[complex]) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : complex, ∃ x : complex, SETSPEC `GEN%PVAR%1` (poly p x = Cx (real_of_num 0)) x))
  #|
  #|state pair_def (|- poly = `@` (λ poly : prod(num, prod(num, prod(num, num))) -> list(complex) -> complex -> complex, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : complex, poly _v1 NIL[complex] x = Cx (real_of_num 0)) ∧ (∀ h : complex, ∀ t : list(complex), ∀ x : complex, poly _v1 (CONS h t) x = complex_add h (complex_mul x (poly _v1 t x)))) (112, 111, 108, 121))
  #|state pair_def (|- poly_add = `@` (λ poly_add : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(complex), poly_add _v1 NIL[complex] l2 = l2) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_add _v1 (CONS h t) l2 = COND (l2 = NIL[complex]) (CONS h t) (CONS (complex_add h (HD l2)) (poly_add _v1 t (TL l2))))) (112, 111, 108, 121, 95, 97, 100, 100))
  #|state pair_def (|- poly_cmul = `@` (λ poly_cmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> complex -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ c : complex, poly_cmul _v1 c NIL[complex] = NIL[complex]) ∧ (∀ h c : complex, ∀ t : list(complex), poly_cmul _v1 c (CONS h t) = CONS (complex_mul c h) (poly_cmul _v1 c t))) (112, 111, 108, 121, 95, 99, 109, 117, 108))
  #|state pair_def poly_neg
  #|state pair_def (|- poly_mul = `@` (λ poly_mul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(complex), poly_mul _v1 NIL[complex] l2 = NIL[complex]) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_mul _v1 (CONS h t) l2 = COND (t = NIL[complex]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (Cx (real_of_num 0)) (poly_mul _v1 t l2))))) (112, 111, 108, 121, 95, 109, 117, 108))
  #|state pair_def (|- poly_exp = `@` (λ poly_exp : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(complex) -> num -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ p : list(complex), poly_exp _v1 p 0 = CONS (Cx (real_of_num 1)) NIL[complex]) ∧ (∀ p : list(complex), ∀ n : num, poly_exp _v1 p (SUC n) = poly_mul p (poly_exp _v1 p n))) (112, 111, 108, 121, 95, 101, 120, 112))
  #|state pair_def divides
  #|state pair_def order
  #|state pair_def (|- normalize = `@` (λ normalize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(complex) -> list(complex), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), normalize _v1 NIL[complex] = NIL[complex] ∧ (∀ h : complex, ∀ t : list(complex), normalize _v1 (CONS h t) = COND (normalize _v1 t = NIL[complex]) (COND (h = Cx (real_of_num 0)) NIL[complex] (CONS h NIL[complex])) (CONS h (normalize _v1 t)))) (110, 111, 114, 109, 97, 108, 105, 122, 101))
  #|state pair_def degree
  #|state spec ["poly"] (|- ∃ poly : list(complex) -> complex -> complex, (∀ x : complex, poly NIL[complex] x = Cx (real_of_num 0)) ∧ (∀ h : complex, ∀ t : list(complex), ∀ x : complex, poly (CONS h t) x = complex_add h (complex_mul x (poly t x)))) => (|- (∀ x : complex, poly NIL[complex] x = Cx (real_of_num 0)) ∧ (∀ h : complex, ∀ t : list(complex), ∀ x : complex, poly (CONS h t) x = complex_add h (complex_mul x (poly t x))))
  #|state spec ["poly_add"] (|- ∃ poly_add : list(complex) -> list(complex) -> list(complex), (∀ l2 : list(complex), poly_add NIL[complex] l2 = l2) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_add (CONS h t) l2 = COND (l2 = NIL[complex]) (CONS h t) (CONS (complex_add h (HD l2)) (poly_add t (TL l2))))) => (|- (∀ l2 : list(complex), poly_add NIL[complex] l2 = l2) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_add (CONS h t) l2 = COND (l2 = NIL[complex]) (CONS h t) (CONS (complex_add h (HD l2)) (poly_add t (TL l2)))))
  #|state spec ["poly_cmul"] (|- ∃ poly_cmul : complex -> list(complex) -> list(complex), (∀ c : complex, poly_cmul c NIL[complex] = NIL[complex]) ∧ (∀ h c : complex, ∀ t : list(complex), poly_cmul c (CONS h t) = CONS (complex_mul c h) (poly_cmul c t))) => (|- (∀ c : complex, poly_cmul c NIL[complex] = NIL[complex]) ∧ (∀ h c : complex, ∀ t : list(complex), poly_cmul c (CONS h t) = CONS (complex_mul c h) (poly_cmul c t)))
  #|state spec ["poly_mul"] (|- ∃ poly_mul : list(complex) -> list(complex) -> list(complex), (∀ l2 : list(complex), poly_mul NIL[complex] l2 = NIL[complex]) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_mul (CONS h t) l2 = COND (t = NIL[complex]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (Cx (real_of_num 0)) (poly_mul t l2))))) => (|- (∀ l2 : list(complex), poly_mul NIL[complex] l2 = NIL[complex]) ∧ (∀ h : complex, ∀ t l2 : list(complex), poly_mul (CONS h t) l2 = COND (t = NIL[complex]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (Cx (real_of_num 0)) (poly_mul t l2)))))
  #|state spec ["poly_exp"] (|- ∃ poly_exp : list(complex) -> num -> list(complex), (∀ p : list(complex), poly_exp p 0 = CONS (Cx (real_of_num 1)) NIL[complex]) ∧ (∀ p : list(complex), ∀ n : num, poly_exp p (SUC n) = poly_mul p (poly_exp p n))) => (|- (∀ p : list(complex), poly_exp p 0 = CONS (Cx (real_of_num 1)) NIL[complex]) ∧ (∀ p : list(complex), ∀ n : num, poly_exp p (SUC n) = poly_mul p (poly_exp p n)))
  #|state spec ["normalize"] (|- ∃ normalize : list(complex) -> list(complex), normalize NIL[complex] = NIL[complex] ∧ (∀ h : complex, ∀ t : list(complex), normalize (CONS h t) = COND (normalize t = NIL[complex]) (COND (h = Cx (real_of_num 0)) NIL[complex] (CONS h NIL[complex])) (CONS h (normalize t)))) => (|- normalize NIL[complex] = NIL[complex] ∧ (∀ h : complex, ∀ t : list(complex), normalize (CONS h t) = COND (normalize t = NIL[complex]) (COND (h = Cx (real_of_num 0)) NIL[complex] (CONS h NIL[complex])) (CONS h (normalize t))))

///|
fn init {
  @theory.register_interface("Complex/cpoly", theory_interface)
}
