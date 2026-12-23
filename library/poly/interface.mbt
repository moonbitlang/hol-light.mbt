// Checked-in human-readable theory interface for Library/poly.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/poly`.

///|
pub let theory_interface : String =
  #|theory "Library/poly"
  #|
  #|const poly : list(real) -> real -> real
  #|const poly_add : list(real) -> list(real) -> list(real)
  #|const poly_cmul : real -> list(real) -> list(real)
  #|const poly_neg : list(real) -> list(real)
  #|const poly_mul : list(real) -> list(real) -> list(real)
  #|const poly_exp : list(real) -> num -> list(real)
  #|const poly_diff_aux : num -> list(real) -> list(real)
  #|const poly_diff : list(real) -> list(real)
  #|const poly_divides : list(real) -> list(real) -> bool
  #|const order : real -> list(real) -> num
  #|const rsquarefree : list(real) -> bool
  #|const normalize : list(real) -> list(real)
  #|const degree : list(real) -> num
  #|
  #|def poly = `@` (λ poly : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : real, poly _v1 NIL[real] x = real_of_num 0) ∧ (∀ h : real, ∀ t : list(real), ∀ x : real, poly _v1 (CONS h t) x = real_add h (real_mul x (poly _v1 t x)))) (112, 111, 108, 121)
  #|def poly_add = `@` (λ poly_add : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(real), poly_add _v1 NIL[real] l2 = l2) ∧ (∀ h : real, ∀ t l2 : list(real), poly_add _v1 (CONS h t) l2 = COND (l2 = NIL[real]) (CONS h t) (CONS (real_add h (HD l2)) (poly_add _v1 t (TL l2))))) (112, 111, 108, 121, 95, 97, 100, 100)
  #|def poly_cmul = `@` (λ poly_cmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> real -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ c : real, poly_cmul _v1 c NIL[real] = NIL[real]) ∧ (∀ h c : real, ∀ t : list(real), poly_cmul _v1 c (CONS h t) = CONS (real_mul c h) (poly_cmul _v1 c t))) (112, 111, 108, 121, 95, 99, 109, 117, 108)
  #|def poly_neg = poly_cmul (real_neg (real_of_num 1))
  #|def poly_mul = `@` (λ poly_mul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(real), poly_mul _v1 NIL[real] l2 = NIL[real]) ∧ (∀ h : real, ∀ t l2 : list(real), poly_mul _v1 (CONS h t) l2 = COND (t = NIL[real]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (real_of_num 0) (poly_mul _v1 t l2))))) (112, 111, 108, 121, 95, 109, 117, 108)
  #|def poly_exp = `@` (λ poly_exp : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> num -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ p : list(real), poly_exp _v1 p 0 = CONS (real_of_num 1) NIL[real]) ∧ (∀ p : list(real), ∀ n : num, poly_exp _v1 p (SUC n) = poly_mul p (poly_exp _v1 p n))) (112, 111, 108, 121, 95, 101, 120, 112)
  #|def poly_diff_aux = `@` (λ poly_diff_aux : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> num -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), (∀ n : num, poly_diff_aux _v1 n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), poly_diff_aux _v1 n (CONS h t) = CONS (real_mul (real_of_num n) h) (poly_diff_aux _v1 (SUC n) t))) (112, 111, 108, 121, 95, 100, 105, 102, 102, 95, 97, 117, 120)
  #|def poly_diff = (λ _v1 : list(real), COND (_v1 = NIL[real]) NIL[real] (poly_diff_aux 1 (TL _v1)))
  #|def poly_divides = (λ _v1 _v2 : list(real), ∃ q : list(real), poly _v2 = poly (poly_mul _v1 q))
  #|def order = (λ _v1 : real, λ _v2 : list(real), `@` (λ n : num, poly_divides (poly_exp (CONS (real_neg _v1) (CONS (real_of_num 1) NIL[real])) n) _v2 ∧ ¬poly_divides (poly_exp (CONS (real_neg _v1) (CONS (real_of_num 1) NIL[real])) (SUC n)) _v2))
  #|def rsquarefree = (λ _v1 : list(real), ¬(poly _v1 = poly NIL[real]) ∧ (∀ a : real, order a _v1 = 0 ∨ order a _v1 = 1))
  #|def normalize = `@` (λ normalize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), normalize _v1 NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), normalize _v1 (CONS h t) = COND (normalize _v1 t = NIL[real]) (COND (h = real_of_num 0) NIL[real] (CONS h NIL[real])) (CONS h (normalize _v1 t)))) (110, 111, 114, 109, 97, 108, 105, 122, 101)
  #|def degree = (λ _v1 : list(real), PRE (LENGTH (normalize _v1)))
  #|
  #|thm poly = [h : real, t : list(real), x : real] |- poly NIL[real] x = real_of_num 0 ∧ poly (CONS h t) x = real_add h (real_mul x (poly t x))
  #|thm POLY_CONST = |- ∀ c x : real, poly (CONS c NIL[real]) x = c
  #|thm POLY_X = |- ∀ c : '?1, ∀ x : real, poly (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) x = x
  #|thm poly_add = [h : real, t : list(real), l2 : list(real)] |- poly_add NIL[real] l2 = l2 ∧ poly_add (CONS h t) l2 = COND (l2 = NIL[real]) (CONS h t) (CONS (real_add h (HD l2)) (poly_add t (TL l2)))
  #|thm poly_cmul = [h : real, c : real, t : list(real)] |- poly_cmul c NIL[real] = NIL[real] ∧ poly_cmul c (CONS h t) = CONS (real_mul c h) (poly_cmul c t)
  #|thm poly_neg = |- poly_neg = poly_cmul (real_neg (real_of_num 1))
  #|thm poly_mul = [h : real, t : list(real), l2 : list(real)] |- poly_mul NIL[real] l2 = NIL[real] ∧ poly_mul (CONS h t) l2 = COND (t = NIL[real]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (real_of_num 0) (poly_mul t l2)))
  #|thm poly_exp = [p : list(real), n : num] |- poly_exp p 0 = CONS (real_of_num 1) NIL[real] ∧ poly_exp p (SUC n) = poly_mul p (poly_exp p n)
  #|thm poly_diff_aux = [h : real, n : num, t : list(real)] |- poly_diff_aux n NIL[real] = NIL[real] ∧ poly_diff_aux n (CONS h t) = CONS (real_mul (real_of_num n) h) (poly_diff_aux (SUC n) t)
  #|thm poly_diff = |- ∀ l : list(real), poly_diff l = COND (l = NIL[real]) NIL[real] (poly_diff_aux 1 (TL l))
  #|thm LENGTH_POLY_DIFF_AUX = |- ∀ l : list(real), ∀ n : num, LENGTH (poly_diff_aux n l) = LENGTH l
  #|thm LENGTH_POLY_DIFF = |- ∀ l : list(real), LENGTH (poly_diff l) = PRE (LENGTH l)
  #|thm POLY_ADD_CLAUSES = [p2 : list(real), p1 : list(real), h1 : real, h2 : real, t1 : list(real), t2 : list(real)] |- poly_add NIL[real] p2 = p2 ∧ poly_add p1 NIL[real] = p1 ∧ poly_add (CONS h1 t1) (CONS h2 t2) = CONS (real_add h1 h2) (poly_add t1 t2)
  #|thm POLY_CMUL_CLAUSES = [h : real, c : real, t : list(real)] |- poly_cmul c NIL[real] = NIL[real] ∧ poly_cmul c (CONS h t) = CONS (real_mul c h) (poly_cmul c t)
  #|thm POLY_NEG_CLAUSES = [h : real, t : list(real)] |- poly_neg NIL[real] = NIL[real] ∧ poly_neg (CONS h t) = CONS (real_neg h) (poly_neg t)
  #|thm POLY_MUL_CLAUSES = [h1 : real, k1 : real, t1 : list(real), p2 : list(real)] |- poly_mul NIL[real] p2 = NIL[real] ∧ poly_mul (CONS h1 NIL[real]) p2 = poly_cmul h1 p2 ∧ poly_mul (CONS h1 (CONS k1 t1)) p2 = poly_add (poly_cmul h1 p2) (CONS (real_of_num 0) (poly_mul (CONS k1 t1) p2))
  #|thm POLY_DIFF_CLAUSES = [c : real, h : real, t : list(real)] |- poly_diff NIL[real] = NIL[real] ∧ poly_diff (CONS c NIL[real]) = NIL[real] ∧ poly_diff (CONS h t) = poly_diff_aux 1 t
  #|thm POLY_ADD = |- ∀ p1 p2 : list(real), ∀ x : real, poly (poly_add p1 p2) x = real_add (poly p1 x) (poly p2 x)
  #|thm POLY_CMUL = |- ∀ p : list(real), ∀ c x : real, poly (poly_cmul c p) x = real_mul c (poly p x)
  #|thm POLY_NEG = |- ∀ p : list(real), ∀ x : real, poly (poly_neg p) x = real_neg (poly p x)
  #|thm POLY_MUL = |- ∀ x : real, ∀ p1 p2 : list(real), poly (poly_mul p1 p2) x = real_mul (poly p1 x) (poly p2 x)
  #|thm POLY_EXP = |- ∀ p : list(real), ∀ n : num, ∀ x : real, poly (poly_exp p n) x = real_pow (poly p x) n
  #|thm POLY_DIFF_LEMMA = |- ∀ l : list(real), ∀ n : num, ∀ x : real, diffl (λ x : real, real_mul (real_pow x (SUC n)) (poly l x)) (real_mul (real_pow x n) (poly (poly_diff_aux (SUC n) l) x)) x
  #|thm POLY_DIFF = |- ∀ l : list(real), ∀ x : real, diffl (λ x : real, poly l x) (poly (poly_diff l) x) x
  #|thm POLY_DIFFERENTIABLE = |- ∀ l : list(real), ∀ x : real, differentiable (λ x : real, poly l x) x
  #|thm POLY_CONT = |- ∀ l : list(real), ∀ x : real, contl (λ x : real, poly l x) x
  #|thm POLY_IVT_POS = |- ∀ p : list(real), ∀ a b : real, real_lt a b ∧ real_lt (poly p a) (real_of_num 0) ∧ real_gt (poly p b) (real_of_num 0) ==> (∃ x : real, real_lt a x ∧ real_lt x b ∧ poly p x = real_of_num 0)
  #|thm POLY_IVT_NEG = |- ∀ p : list(real), ∀ a b : real, real_lt a b ∧ real_gt (poly p a) (real_of_num 0) ∧ real_lt (poly p b) (real_of_num 0) ==> (∃ x : real, real_lt a x ∧ real_lt x b ∧ poly p x = real_of_num 0)
  #|thm POLY_MVT = |- ∀ p : list(real), ∀ a b : real, real_lt a b ==> (∃ x : real, real_lt a x ∧ real_lt x b ∧ real_sub (poly p b) (poly p a) = real_mul (real_sub b a) (poly (poly_diff p) x))
  #|thm POLY_MVT_ADD = |- ∀ p : list(real), ∀ a x : real, ∃ y : real, real_le (real_abs y) (real_abs x) ∧ poly p (real_add a x) = real_add (poly p a) (real_mul x (poly (poly_diff p) (real_add a y)))
  #|thm POLY_ADD_RZERO = |- ∀ p : list(real), poly (poly_add p NIL[real]) = poly p
  #|thm POLY_MUL_ASSOC = |- ∀ p q r : list(real), poly (poly_mul p (poly_mul q r)) = poly (poly_mul (poly_mul p q) r)
  #|thm POLY_EXP_ADD = |- ∀ d n : num, ∀ p : list(real), poly (poly_exp p (n + d)) = poly (poly_mul (poly_exp p n) (poly_exp p d))
  #|thm POLY_DIFF_AUX_ADD = |- ∀ p1 p2 : list(real), ∀ n : num, poly (poly_diff_aux n (poly_add p1 p2)) = poly (poly_add (poly_diff_aux n p1) (poly_diff_aux n p2))
  #|thm POLY_DIFF_AUX_CMUL = |- ∀ p : list(real), ∀ c : real, ∀ n : num, poly (poly_diff_aux n (poly_cmul c p)) = poly (poly_cmul c (poly_diff_aux n p))
  #|thm POLY_DIFF_AUX_NEG = |- ∀ p : list(real), ∀ n : num, poly (poly_diff_aux n (poly_neg p)) = poly (poly_neg (poly_diff_aux n p))
  #|thm POLY_DIFF_AUX_MUL_LEMMA = |- ∀ p : list(real), ∀ n : num, poly (poly_diff_aux (SUC n) p) = poly (poly_add (poly_diff_aux n p) p)
  #|thm POLY_DIFF_ADD = |- ∀ p1 p2 : list(real), poly (poly_diff (poly_add p1 p2)) = poly (poly_add (poly_diff p1) (poly_diff p2))
  #|thm POLY_DIFF_CMUL = |- ∀ p : list(real), ∀ c : real, poly (poly_diff (poly_cmul c p)) = poly (poly_cmul c (poly_diff p))
  #|thm POLY_DIFF_NEG = |- ∀ p : list(real), poly (poly_diff (poly_neg p)) = poly (poly_neg (poly_diff p))
  #|thm POLY_DIFF_MUL_LEMMA = |- ∀ t : list(real), ∀ h : real, poly (poly_diff (CONS h t)) = poly (poly_add (CONS (real_of_num 0) (poly_diff t)) t)
  #|thm POLY_DIFF_MUL = |- ∀ p1 p2 : list(real), poly (poly_diff (poly_mul p1 p2)) = poly (poly_add (poly_mul p1 (poly_diff p2)) (poly_mul (poly_diff p1) p2))
  #|thm POLY_DIFF_EXP = |- ∀ p : list(real), ∀ n : num, poly (poly_diff (poly_exp p (SUC n))) = poly (poly_mul (poly_cmul (real_of_num (SUC n)) (poly_exp p n)) (poly_diff p))
  #|thm POLY_DIFF_EXP_PRIME = |- ∀ n : num, ∀ a : real, poly (poly_diff (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n))) = poly (poly_cmul (real_of_num (SUC n)) (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n))
  #|thm POLY_LINEAR_REM = [a : real] |- ∀ t : list(real), ∀ h : real, ∃ q : list(real), ∃ r : real, CONS h t = poly_add (CONS r NIL[real]) (poly_mul (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) q)
  #|thm POLY_LINEAR_DIVIDES = |- ∀ a : real, ∀ p : list(real), poly p a = real_of_num 0 <=> p = NIL[real] ∨ (∃ q : list(real), p = poly_mul (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) q)
  #|thm POLY_LENGTH_MUL = [a : real] |- ∀ q : list(real), LENGTH (poly_mul (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) q) = SUC (LENGTH q)
  #|thm POLY_ROOTS_INDEX_LEMMA = |- ∀ n : num, ∀ p : list(real), ¬(poly p = poly NIL[real]) ∧ LENGTH p = n ==> (∃ i : num -> real, ∀ x : real, poly p x = real_of_num 0 ==> (∃ m : num, m <= n ∧ x = i m))
  #|thm POLY_ROOTS_INDEX_LENGTH = |- ∀ p : list(real), ¬(poly p = poly NIL[real]) ==> (∃ i : num -> real, ∀ x : real, poly p x = real_of_num 0 ==> (∃ n : num, n <= LENGTH p ∧ x = i n))
  #|thm POLY_ROOTS_FINITE_LEMMA = |- ∀ p : list(real), ¬(poly p = poly NIL[real]) ==> (∃ N : num, ∃ i : num -> real, ∀ x : real, poly p x = real_of_num 0 ==> (∃ n : num, n < N ∧ x = i n))
  #|thm FINITE_LEMMA = |- ∀ i : num -> real, ∀ N : num, ∀ P : real -> bool, (∀ x : real, P x ==> (∃ n : num, n < N ∧ x = i n)) ==> (∃ a : real, ∀ x : real, P x ==> real_lt x a)
  #|thm POLY_ROOTS_FINITE = |- ∀ p : list(real), ¬(poly p = poly NIL[real]) <=> (∃ N : num, ∃ i : num -> real, ∀ x : real, poly p x = real_of_num 0 ==> (∃ n : num, n < N ∧ x = i n))
  #|thm POLY_ENTIRE_LEMMA = |- ∀ p q : list(real), ¬(poly p = poly NIL[real]) ∧ ¬(poly q = poly NIL[real]) ==> ¬(poly (poly_mul p q) = poly NIL[real])
  #|thm POLY_ENTIRE = |- ∀ p q : list(real), poly (poly_mul p q) = poly NIL[real] <=> poly p = poly NIL[real] ∨ poly q = poly NIL[real]
  #|thm POLY_MUL_LCANCEL = |- ∀ p q r : list(real), poly (poly_mul p q) = poly (poly_mul p r) <=> poly p = poly NIL[real] ∨ poly q = poly r
  #|thm POLY_EXP_EQ_0 = |- ∀ p : list(real), ∀ n : num, poly (poly_exp p n) = poly NIL[real] <=> poly p = poly NIL[real] ∧ ¬(n = 0)
  #|thm POLY_PRIME_EQ_0 = |- ∀ a : real, ¬(poly (CONS a (CONS (real_of_num 1) NIL[real])) = poly NIL[real])
  #|thm POLY_EXP_PRIME_EQ_0 = |- ∀ a : real, ∀ n : num, ¬(poly (poly_exp (CONS a (CONS (real_of_num 1) NIL[real])) n) = poly NIL[real])
  #|thm POLY_ZERO_LEMMA = |- ∀ h : real, ∀ t : list(real), poly (CONS h t) = poly NIL[real] ==> h = real_of_num 0 ∧ poly t = poly NIL[real]
  #|thm POLY_ZERO = |- ∀ p : list(real), poly p = poly NIL[real] <=> ALL (λ c : real, c = real_of_num 0) p
  #|thm POLY_DIFF_AUX_ISZERO = |- ∀ p : list(real), ∀ n : num, ALL (λ c : real, c = real_of_num 0) (poly_diff_aux (SUC n) p) <=> ALL (λ c : real, c = real_of_num 0) p
  #|thm POLY_DIFF_ISZERO = |- ∀ p : list(real), poly (poly_diff p) = poly NIL[real] ==> (∃ h : real, poly p = poly (CONS h NIL[real]))
  #|thm POLY_DIFF_ZERO = |- ∀ p : list(real), poly p = poly NIL[real] ==> poly (poly_diff p) = poly NIL[real]
  #|thm POLY_DIFF_WELLDEF = |- ∀ p q : list(real), poly p = poly q ==> poly (poly_diff p) = poly (poly_diff q)
  #|thm divides = |- ∀ p2 p1 : list(real), poly_divides p1 p2 <=> (∃ q : list(real), poly p2 = poly (poly_mul p1 q))
  #|thm POLY_PRIMES = |- ∀ a : real, ∀ p q : list(real), poly_divides (CONS a (CONS (real_of_num 1) NIL[real])) (poly_mul p q) <=> poly_divides (CONS a (CONS (real_of_num 1) NIL[real])) p ∨ poly_divides (CONS a (CONS (real_of_num 1) NIL[real])) q
  #|thm POLY_DIVIDES_REFL = |- ∀ p : list(real), poly_divides p p
  #|thm POLY_DIVIDES_TRANS = |- ∀ p q r : list(real), poly_divides p q ∧ poly_divides q r ==> poly_divides p r
  #|thm POLY_DIVIDES_EXP = |- ∀ p : list(real), ∀ m n : num, m <= n ==> poly_divides (poly_exp p m) (poly_exp p n)
  #|thm POLY_EXP_DIVIDES = |- ∀ p q : list(real), ∀ m n : num, poly_divides (poly_exp p n) q ∧ m <= n ==> poly_divides (poly_exp p m) q
  #|thm POLY_DIVIDES_ADD = |- ∀ p q r : list(real), poly_divides p q ∧ poly_divides p r ==> poly_divides p (poly_add q r)
  #|thm POLY_DIVIDES_SUB = |- ∀ p q r : list(real), poly_divides p q ∧ poly_divides p (poly_add q r) ==> poly_divides p r
  #|thm POLY_DIVIDES_SUB2 = |- ∀ p q r : list(real), poly_divides p r ∧ poly_divides p (poly_add q r) ==> poly_divides p q
  #|thm POLY_DIVIDES_ZERO = |- ∀ p q : list(real), poly p = poly NIL[real] ==> poly_divides q p
  #|thm POLY_ORDER_EXISTS = |- ∀ a : real, ∀ d : num, ∀ p : list(real), LENGTH p = d ∧ ¬(poly p = poly NIL[real]) ==> (∃ n : num, poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n)) p)
  #|thm POLY_ORDER = |- ∀ p : list(real), ∀ a : real, ¬(poly p = poly NIL[real]) ==> (∃! n : num, poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n)) p)
  #|thm order = |- ∀ a : real, ∀ p : list(real), order a p = `@` (λ n : num, poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n)) p)
  #|thm ORDER = |- ∀ p : list(real), ∀ a : real, ∀ n : num, poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n)) p <=> n = order a p ∧ ¬(poly p = poly NIL[real])
  #|thm ORDER_THM = |- ∀ p : list(real), ∀ a : real, ¬(poly p = poly NIL[real]) ==> poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (order a p)) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC (order a p))) p
  #|thm ORDER_UNIQUE = |- ∀ p : list(real), ∀ a : real, ∀ n : num, ¬(poly p = poly NIL[real]) ∧ poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p ∧ ¬poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (SUC n)) p ==> n = order a p
  #|thm ORDER_POLY = |- ∀ p q : list(real), ∀ a : real, poly p = poly q ==> order a p = order a q
  #|thm ORDER_ROOT = |- ∀ p : list(real), ∀ a : real, poly p a = real_of_num 0 <=> poly p = poly NIL[real] ∨ ¬(order a p = 0)
  #|thm ORDER_DIVIDES = |- ∀ p : list(real), ∀ a : real, ∀ n : num, poly_divides (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) n) p <=> poly p = poly NIL[real] ∨ n <= order a p
  #|thm ORDER_DECOMP = |- ∀ p : list(real), ∀ a : real, ¬(poly p = poly NIL[real]) ==> (∃ q : list(real), poly p = poly (poly_mul (poly_exp (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) (order a p)) q) ∧ ¬poly_divides (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) q)
  #|thm ORDER_MUL = |- ∀ a : real, ∀ p q : list(real), ¬(poly (poly_mul p q) = poly NIL[real]) ==> order a (poly_mul p q) = order a p + order a q
  #|thm ORDER_DIFF = |- ∀ p : list(real), ∀ a : real, ¬(poly (poly_diff p) = poly NIL[real]) ∧ ¬(order a p = 0) ==> order a p = SUC (order a (poly_diff p))
  #|thm POLY_SQUAREFREE_DECOMP_ORDER = |- ∀ p q d e r s : list(real), ¬(poly (poly_diff p) = poly NIL[real]) ∧ poly p = poly (poly_mul q d) ∧ poly (poly_diff p) = poly (poly_mul e d) ∧ poly d = poly (poly_add (poly_mul r p) (poly_mul s (poly_diff p))) ==> (∀ a : real, order a q = COND (order a p = 0) 0 1)
  #|thm rsquarefree = |- ∀ p : list(real), rsquarefree p <=> ¬(poly p = poly NIL[real]) ∧ (∀ a : real, order a p = 0 ∨ order a p = 1)
  #|thm RSQUAREFREE_ROOTS = |- ∀ p : list(real), rsquarefree p <=> (∀ a : real, ¬(poly p a = real_of_num 0 ∧ poly (poly_diff p) a = real_of_num 0))
  #|thm RSQUAREFREE_DECOMP = |- ∀ p : list(real), ∀ a : real, rsquarefree p ∧ poly p a = real_of_num 0 ==> (∃ q : list(real), poly p = poly (poly_mul (CONS (real_neg a) (CONS (real_of_num 1) NIL[real])) q) ∧ ¬(poly q a = real_of_num 0))
  #|thm POLY_SQUAREFREE_DECOMP = |- ∀ p q d e r s : list(real), ¬(poly (poly_diff p) = poly NIL[real]) ∧ poly p = poly (poly_mul q d) ∧ poly (poly_diff p) = poly (poly_mul e d) ∧ poly d = poly (poly_add (poly_mul r p) (poly_mul s (poly_diff p))) ==> rsquarefree q ∧ (∀ a : real, poly q a = real_of_num 0 <=> poly p a = real_of_num 0)
  #|thm normalize = [h : real, t : list(real)] |- normalize NIL[real] = NIL[real] ∧ normalize (CONS h t) = COND (normalize t = NIL[real]) (COND (h = real_of_num 0) NIL[real] (CONS h NIL[real])) (CONS h (normalize t))
  #|thm POLY_NORMALIZE = |- ∀ p : list(real), poly (normalize p) = poly p
  #|thm degree = |- ∀ p : list(real), degree p = PRE (LENGTH (normalize p))
  #|thm DEGREE_ZERO = |- ∀ p : list(real), poly p = poly NIL[real] ==> degree p = 0
  #|thm POLY_ROOTS_FINITE_SET = |- ∀ p : list(real), ¬(poly p = poly NIL[real]) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : real, SETSPEC `GEN%PVAR%1` (poly p x = real_of_num 0) x))
  #|thm POLY_MONO = |- ∀ x k : real, ∀ p : list(real), real_le (real_abs x) k ==> real_le (real_abs (poly p x)) (poly (MAP real_abs p) k)
  #|thm NOT_POLY_CMUL_NIL = |- ∀ h : real, ∀ p : list(real), ¬(p = NIL[real]) ==> ¬(poly_cmul h p = NIL[real])
  #|thm NOT_POLY_MUL_NIL = |- ∀ p1 p2 : list(real), ¬(p1 = NIL[real]) ∧ ¬(p2 = NIL[real]) ==> ¬(poly_mul p1 p2 = NIL[real])
  #|thm NOT_POLY_EXP_NIL = |- ∀ n : num, ∀ p : list(real), ¬(p = NIL[real]) ==> ¬(poly_exp p n = NIL[real])
  #|thm NOT_POLY_EXP_X_NIL = |- ∀ n : num, ¬(poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) n = NIL[real])
  #|thm POLY_CMUL_LID = |- ∀ p : list(real), poly_cmul (real_of_num 1) p = p
  #|thm POLY_MUL_LID = |- ∀ p : list(real), poly_mul (CONS (real_of_num 1) NIL[real]) p = p
  #|thm POLY_MUL_RID = |- ∀ p : list(real), poly_mul p (CONS (real_of_num 1) NIL[real]) = p
  #|thm POLY_ADD_SYM = |- ∀ x y : list(real), poly_add x y = poly_add y x
  #|thm POLY_ADD_ASSOC = |- ∀ x y z : list(real), poly_add x (poly_add y z) = poly_add (poly_add x y) z
  #|thm TL_POLY_MUL_X = |- ∀ p : list(real), TL (poly_mul (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) p) = p
  #|thm HD_POLY_MUL_X = |- ∀ p : list(real), HD (poly_mul (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) p) = real_of_num 0
  #|thm TL_POLY_EXP_X_SUC = |- ∀ n : num, TL (poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) (SUC n)) = poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) n
  #|thm HD_POLY_EXP_X_SUC = |- ∀ n : num, HD (poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) (SUC n)) = real_of_num 0
  #|thm HD_POLY_ADD = |- ∀ p1 p2 : list(real), ¬(p1 = NIL[real]) ∧ ¬(p2 = NIL[real]) ==> HD (poly_add p1 p2) = real_add (HD p1) (HD p2)
  #|thm HD_POLY_CMUL = |- ∀ x : real, ∀ p : list(real), ¬(p = NIL[real]) ==> HD (poly_cmul x p) = real_mul x (HD p)
  #|thm TL_POLY_CMUL = |- ∀ x : real, ∀ p : list(real), ¬(p = NIL[real]) ==> TL (poly_cmul x p) = poly_cmul x (TL p)
  #|thm HD_POLY_MUL = |- ∀ p1 p2 : list(real), ¬(p1 = NIL[real]) ∧ ¬(p2 = NIL[real]) ==> HD (poly_mul p1 p2) = real_mul (HD p1) (HD p2)
  #|thm HD_POLY_EXP = |- ∀ n : num, ∀ p : list(real), ¬(p = NIL[real]) ==> HD (poly_exp p n) = real_pow (HD p) n
  #|thm POLY_ADD_IDENT = |- neutral poly_add = NIL[real]
  #|thm POLY_ADD_NEUTRAL = |- ∀ x : list(real), poly_add (neutral poly_add) x = x
  #|thm MONOIDAL_POLY_ADD = |- monoidal poly_add
  #|thm POLY_DIFF_AUX_ADD_LEMMA = |- ∀ t1 t2 : list(real), ∀ n : num, poly_diff_aux n (poly_add t1 t2) = poly_add (poly_diff_aux n t1) (poly_diff_aux n t2)
  #|thm POLYDIFF_ADD = |- ∀ p1 p2 : list(real), poly_diff (poly_add p1 p2) = poly_add (poly_diff p1) (poly_diff p2)
  #|thm POLY_DIFF_AUX_POLY_CMUL = |- ∀ p : list(real), ∀ c : real, ∀ n : num, poly_diff_aux n (poly_cmul c p) = poly_cmul c (poly_diff_aux n p)
  #|thm POLY_CMUL_POLY_DIFF = |- ∀ p : list(real), ∀ c : real, poly_diff (poly_cmul c p) = poly_cmul c (poly_diff p)
  #|thm POLY_CMUL_LENGTH = |- ∀ c : real, ∀ p : list(real), LENGTH (poly_cmul c p) = LENGTH p
  #|thm POLY_ADD_LENGTH = |- ∀ p q : list(real), LENGTH (poly_add p q) = MAX (LENGTH p) (LENGTH q)
  #|thm POLY_MUL_LENGTH = |- ∀ p : list(real), ∀ h : real, ∀ t : list(real), LENGTH (poly_mul p (CONS h t)) >= LENGTH p
  #|thm POLY_EXP_X_REC = |- ∀ n : num, poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) (SUC n) = CONS (real_of_num 0) (poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) n)
  #|thm POLY_MUL_LENGTH2 = |- ∀ q p : list(real), ¬(q = NIL[real]) ==> LENGTH (poly_mul p q) >= LENGTH p
  #|thm POLY_EXP_X_LENGTH = |- ∀ n : num, LENGTH (poly_exp (CONS (real_of_num 0) (CONS (real_of_num 1) NIL[real])) n) = SUC n
  #|thm POLY_SUM_EQUIV = |- ∀ p : list(real), ∀ x : real, ¬(p = NIL[real]) ==> poly p x = sum (`..` 0 (PRE (LENGTH p))) (λ i : num, real_mul (EL i p) (real_pow x i))
  #|thm ITERATE_RADD_POLYADD = |- ∀ n : num, ∀ x : real, ∀ f : num -> list(real), iterate real_add (`..` 0 n) (λ i : num, poly (f i) x) = poly (iterate poly_add (`..` 0 n) f) x
  #|
  #|state pair_def (|- poly = `@` (λ poly : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ x : real, poly _v1 NIL[real] x = real_of_num 0) ∧ (∀ h : real, ∀ t : list(real), ∀ x : real, poly _v1 (CONS h t) x = real_add h (real_mul x (poly _v1 t x)))) (112, 111, 108, 121))
  #|state pair_def (|- poly_add = `@` (λ poly_add : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(real), poly_add _v1 NIL[real] l2 = l2) ∧ (∀ h : real, ∀ t l2 : list(real), poly_add _v1 (CONS h t) l2 = COND (l2 = NIL[real]) (CONS h t) (CONS (real_add h (HD l2)) (poly_add _v1 t (TL l2))))) (112, 111, 108, 121, 95, 97, 100, 100))
  #|state pair_def (|- poly_cmul = `@` (λ poly_cmul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> real -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ c : real, poly_cmul _v1 c NIL[real] = NIL[real]) ∧ (∀ h c : real, ∀ t : list(real), poly_cmul _v1 c (CONS h t) = CONS (real_mul c h) (poly_cmul _v1 c t))) (112, 111, 108, 121, 95, 99, 109, 117, 108))
  #|state pair_def poly_neg
  #|state pair_def (|- poly_mul = `@` (λ poly_mul : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ l2 : list(real), poly_mul _v1 NIL[real] l2 = NIL[real]) ∧ (∀ h : real, ∀ t l2 : list(real), poly_mul _v1 (CONS h t) l2 = COND (t = NIL[real]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (real_of_num 0) (poly_mul _v1 t l2))))) (112, 111, 108, 121, 95, 109, 117, 108))
  #|state pair_def (|- poly_exp = `@` (λ poly_exp : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> list(real) -> num -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ p : list(real), poly_exp _v1 p 0 = CONS (real_of_num 1) NIL[real]) ∧ (∀ p : list(real), ∀ n : num, poly_exp _v1 p (SUC n) = poly_mul p (poly_exp _v1 p n))) (112, 111, 108, 121, 95, 101, 120, 112))
  #|state pair_def (|- poly_diff_aux = `@` (λ poly_diff_aux : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> num -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), (∀ n : num, poly_diff_aux _v1 n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), poly_diff_aux _v1 n (CONS h t) = CONS (real_mul (real_of_num n) h) (poly_diff_aux _v1 (SUC n) t))) (112, 111, 108, 121, 95, 100, 105, 102, 102, 95, 97, 117, 120))
  #|state pair_def poly_diff
  #|state pair_def divides
  #|state pair_def order
  #|state pair_def rsquarefree
  #|state pair_def (|- normalize = `@` (λ normalize : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), normalize _v1 NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), normalize _v1 (CONS h t) = COND (normalize _v1 t = NIL[real]) (COND (h = real_of_num 0) NIL[real] (CONS h NIL[real])) (CONS h (normalize _v1 t)))) (110, 111, 114, 109, 97, 108, 105, 122, 101))
  #|state pair_def degree
  #|state spec ["poly"] (|- ∃ poly : list(real) -> real -> real, (∀ x : real, poly NIL[real] x = real_of_num 0) ∧ (∀ h : real, ∀ t : list(real), ∀ x : real, poly (CONS h t) x = real_add h (real_mul x (poly t x)))) => (|- (∀ x : real, poly NIL[real] x = real_of_num 0) ∧ (∀ h : real, ∀ t : list(real), ∀ x : real, poly (CONS h t) x = real_add h (real_mul x (poly t x))))
  #|state spec ["poly_add"] (|- ∃ poly_add : list(real) -> list(real) -> list(real), (∀ l2 : list(real), poly_add NIL[real] l2 = l2) ∧ (∀ h : real, ∀ t l2 : list(real), poly_add (CONS h t) l2 = COND (l2 = NIL[real]) (CONS h t) (CONS (real_add h (HD l2)) (poly_add t (TL l2))))) => (|- (∀ l2 : list(real), poly_add NIL[real] l2 = l2) ∧ (∀ h : real, ∀ t l2 : list(real), poly_add (CONS h t) l2 = COND (l2 = NIL[real]) (CONS h t) (CONS (real_add h (HD l2)) (poly_add t (TL l2)))))
  #|state spec ["poly_cmul"] (|- ∃ poly_cmul : real -> list(real) -> list(real), (∀ c : real, poly_cmul c NIL[real] = NIL[real]) ∧ (∀ h c : real, ∀ t : list(real), poly_cmul c (CONS h t) = CONS (real_mul c h) (poly_cmul c t))) => (|- (∀ c : real, poly_cmul c NIL[real] = NIL[real]) ∧ (∀ h c : real, ∀ t : list(real), poly_cmul c (CONS h t) = CONS (real_mul c h) (poly_cmul c t)))
  #|state spec ["poly_mul"] (|- ∃ poly_mul : list(real) -> list(real) -> list(real), (∀ l2 : list(real), poly_mul NIL[real] l2 = NIL[real]) ∧ (∀ h : real, ∀ t l2 : list(real), poly_mul (CONS h t) l2 = COND (t = NIL[real]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (real_of_num 0) (poly_mul t l2))))) => (|- (∀ l2 : list(real), poly_mul NIL[real] l2 = NIL[real]) ∧ (∀ h : real, ∀ t l2 : list(real), poly_mul (CONS h t) l2 = COND (t = NIL[real]) (poly_cmul h l2) (poly_add (poly_cmul h l2) (CONS (real_of_num 0) (poly_mul t l2)))))
  #|state spec ["poly_exp"] (|- ∃ poly_exp : list(real) -> num -> list(real), (∀ p : list(real), poly_exp p 0 = CONS (real_of_num 1) NIL[real]) ∧ (∀ p : list(real), ∀ n : num, poly_exp p (SUC n) = poly_mul p (poly_exp p n))) => (|- (∀ p : list(real), poly_exp p 0 = CONS (real_of_num 1) NIL[real]) ∧ (∀ p : list(real), ∀ n : num, poly_exp p (SUC n) = poly_mul p (poly_exp p n)))
  #|state spec ["poly_diff_aux"] (|- ∃ poly_diff_aux : num -> list(real) -> list(real), (∀ n : num, poly_diff_aux n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), poly_diff_aux n (CONS h t) = CONS (real_mul (real_of_num n) h) (poly_diff_aux (SUC n) t))) => (|- (∀ n : num, poly_diff_aux n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), poly_diff_aux n (CONS h t) = CONS (real_mul (real_of_num n) h) (poly_diff_aux (SUC n) t)))
  #|state spec ["normalize"] (|- ∃ normalize : list(real) -> list(real), normalize NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), normalize (CONS h t) = COND (normalize t = NIL[real]) (COND (h = real_of_num 0) NIL[real] (CONS h NIL[real])) (CONS h (normalize t)))) => (|- normalize NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), normalize (CONS h t) = COND (normalize t = NIL[real]) (COND (h = real_of_num 0) NIL[real] (CONS h NIL[real])) (CONS h (normalize t))))

///|
fn init {
  @theory.register_interface("Library/poly", theory_interface)
}
