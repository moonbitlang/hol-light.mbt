// Checked-in human-readable theory interface for Rqe/asym.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/asym`.

///|
pub let theory_interface : String =
  #|theory "Rqe/asym"
  #|
  #|const mono_inc : (num -> real) -> bool
  #|const mono_dec : (num -> real) -> bool
  #|const mono_unbounded_above : (num -> real) -> bool
  #|const mono_unbounded_below : (num -> real) -> bool
  #|const normal : list(real) -> bool
  #|const nonconstant : list(real) -> bool
  #|const mono_unbounded : (num -> real) -> bool
  #|const pneg_aux : num -> list(real) -> list(real)
  #|const pneg : list(real) -> list(real)
  #|
  #|def mono_inc = (λ _v1 : num -> real, ∀ m n : num, m <= n ==> real_le (_v1 m) (_v1 n))
  #|def mono_dec = (λ _v1 : num -> real, ∀ m n : num, m <= n ==> real_le (_v1 n) (_v1 m))
  #|def mono_unbounded_above = (λ _v1 : num -> real, ∀ c : real, ∃ N : num, ∀ n : num, N <= n ==> real_lt c (_v1 n))
  #|def mono_unbounded_below = (λ _v1 : num -> real, ∀ c : real, ∃ N : num, ∀ n : num, N <= n ==> real_lt (_v1 n) c)
  #|def normal = (λ _v1 : list(real), normalize _v1 = _v1 ∧ ¬(_v1 = NIL[real]))
  #|def nonconstant = (λ _v1 : list(real), normal _v1 ∧ (∀ x : real, ¬(_v1 = CONS x NIL[real])))
  #|def mono_unbounded = (λ _v1 : num -> real, mono_unbounded_above _v1 ∨ mono_unbounded_below _v1)
  #|def pneg_aux = `@` (λ pneg_aux : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ n : num, pneg_aux _v1 n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), pneg_aux _v1 n (CONS h t) = CONS (real_mul (real_pow (real_neg (real_of_num 1)) n) h) (pneg_aux _v1 (SUC n) t))) (112, 110, 101, 103, 95, 97, 117, 120)
  #|def pneg = `@` (λ pneg : prod(num, prod(num, prod(num, num))) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, num))), pneg _v1 NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), pneg _v1 (CONS h t) = pneg_aux 0 (CONS h t))) (112, 110, 101, 103)
  #|
  #|thm LIM_INV_1N = |- tends_num_real (λ n : num, real_div (real_of_num 1) (real_of_num n)) (real_of_num 0)
  #|thm LIM_INV_CONST = |- ∀ c : real, tends_num_real (λ n : num, real_div c (real_of_num n)) (real_of_num 0)
  #|thm LIM_INV_1NP = |- ∀ c : real, ∀ k : num, 0 < k ==> tends_num_real (λ n : num, real_div c (real_pow (real_of_num n) k)) (real_of_num 0)
  #|thm LIM_INV_CON = |- ∀ c d : real, ∀ k : num, 0 < k ==> tends_num_real (λ n : num, real_div c (real_mul d (real_pow (real_of_num n) k))) (real_of_num 0)
  #|thm LIM_NN = |- tends_num_real (λ n : num, real_div (real_of_num n) (real_of_num n)) (real_of_num 1)
  #|thm LIM_NNC = [k : real] |- ¬(k = real_of_num 0) ==> tends_num_real (λ n : num, real_div (real_mul k (real_of_num n)) (real_mul k (real_of_num n))) (real_of_num 1)
  #|thm LIM_MONO = |- ∀ c d : real, ∀ a b : num, ¬(d = real_of_num 0) ∧ a < b ==> tends_num_real (λ n : num, real_div (real_mul c (real_pow (real_of_num n) a)) (real_mul d (real_pow (real_of_num n) b))) (real_of_num 0)
  #|thm LIM_POLY_LT = |- ∀ p : list(real), ∀ k : num, LENGTH p <= k ==> tends_num_real (λ n : num, real_div (poly p (real_of_num n)) (real_pow (real_of_num n) k)) (real_of_num 0)
  #|thm LIM_POLY = |- ∀ p : list(real), 0 < LENGTH p ∧ ¬(LAST p = real_of_num 0) ==> tends_num_real (λ n : num, real_div (poly p (real_of_num n)) (real_mul (LAST p) (real_pow (real_of_num n) (PRE (LENGTH p))))) (real_of_num 1)
  #|thm mono_inc = |- ∀ f : num -> real, mono_inc f <=> (∀ m n : num, m <= n ==> real_le (f m) (f n))
  #|thm mono_dec = |- ∀ f : num -> real, mono_dec f <=> (∀ m n : num, m <= n ==> real_le (f n) (f m))
  #|thm mono_inc_dec = |- ∀ f : num -> real, mono f <=> mono_inc f ∨ mono_dec f
  #|thm mono_inc_pow = |- ∀ k : num, mono_inc (λ n : num, real_pow (real_of_num n) k)
  #|thm mono_inc_pow_const = |- ∀ k : num, ∀ c : real, real_lt (real_of_num 0) c ==> mono_inc (λ n : num, real_mul c (real_pow (real_of_num n) k))
  #|thm mono_unbounded_above = |- ∀ f : num -> real, mono_unbounded_above f <=> (∀ c : real, ∃ N : num, ∀ n : num, N <= n ==> real_lt c (f n))
  #|thm mono_unbounded_below = |- ∀ f : num -> real, mono_unbounded_below f <=> (∀ c : real, ∃ N : num, ∀ n : num, N <= n ==> real_lt (f n) c)
  #|thm mono_unbounded_above_pos = [f : num -> real] |- mono_unbounded_above f <=> (∀ c : real, real_le (real_of_num 0) c ==> (∃ N : num, ∀ n : num, N <= n ==> real_lt c (f n)))
  #|thm mono_unbounded_below_neg = [f : num -> real] |- mono_unbounded_below f <=> (∀ c : real, real_le c (real_of_num 0) ==> (∃ N : num, ∀ n : num, N <= n ==> real_lt (f n) c))
  #|thm mua_quotient_limit = |- ∀ k : real, ∀ f g : num -> real, real_lt (real_of_num 0) k ∧ tends_num_real (λ n : num, real_div (f n) (g n)) k ∧ mono_unbounded_above g ==> mono_unbounded_above f
  #|thm mua_neg = |- ∀ f : num -> real, mono_unbounded_above f <=> mono_unbounded_below (λ n : num, real_neg (f n))
  #|thm mua_neg2 = |- ∀ f : num -> real, mono_unbounded_below f <=> mono_unbounded_above (λ n : num, real_neg (f n))
  #|thm mua_quotient_limit_neg = |- ∀ k : real, ∀ f g : num -> real, real_lt (real_of_num 0) k ∧ tends_num_real (λ n : num, real_div (f n) (g n)) k ∧ mono_unbounded_below g ==> mono_unbounded_below f
  #|thm normal = |- ∀ p : list(real), normal p <=> normalize p = p ∧ ¬(p = NIL[real])
  #|thm nonconstant = |- ∀ p : list(real), nonconstant p <=> normal p ∧ (∀ x : real, ¬(p = CONS x NIL[real]))
  #|thm NORMALIZE_SING = |- ∀ x : real, normalize (CONS x NIL[real]) = CONS x NIL[real] <=> ¬(x = real_of_num 0)
  #|thm NORMALIZE_PAIR = |- ∀ x y : real, ¬(y = real_of_num 0) <=> normalize (CONS x (CONS y NIL[real])) = CONS x (CONS y NIL[real])
  #|thm POLY_NORMALIZE = |- ∀ p : list(real), poly (normalize p) = poly p
  #|thm NORMAL_CONS = |- ∀ h : real, ∀ t : list(real), normal t ==> normal (CONS h t)
  #|thm NORMAL_TAIL = |- ∀ h : real, ∀ t : list(real), ¬(t = NIL[real]) ∧ normal (CONS h t) ==> normal t
  #|thm NORMAL_LAST_NONZERO = |- ∀ p : list(real), normal p ==> ¬(LAST p = real_of_num 0)
  #|thm NORMAL_LENGTH = |- ∀ p : list(real), normal p ==> 0 < LENGTH p
  #|thm NORMAL_LAST_LENGTH = |- ∀ p : list(real), 0 < LENGTH p ∧ ¬(LAST p = real_of_num 0) ==> normal p
  #|thm NORMAL_ID = |- ∀ p : list(real), normal p <=> 0 < LENGTH p ∧ ¬(LAST p = real_of_num 0)
  #|thm LIM_POLY2 = |- ∀ p : list(real), normal p ==> tends_num_real (λ n : num, real_div (poly p (real_of_num n)) (real_mul (LAST p) (real_pow (real_of_num n) (degree p)))) (real_of_num 1)
  #|thm POW_UNB = |- ∀ k : num, 0 < k ==> mono_unbounded_above (λ n : num, real_pow (real_of_num n) k)
  #|thm POW_UNB_CON = |- ∀ k : num, ∀ a : real, 0 < k ∧ real_lt (real_of_num 0) a ==> mono_unbounded_above (λ n : num, real_mul a (real_pow (real_of_num n) k))
  #|thm POW_UNBB_CON = |- ∀ k : num, ∀ a : real, 0 < k ∧ real_lt a (real_of_num 0) ==> mono_unbounded_below (λ n : num, real_mul a (real_pow (real_of_num n) k))
  #|thm POLY_SING = |- ∀ x y : real, poly (CONS x NIL[real]) y = x
  #|thm POLY_LAST_GT = |- ∀ p : list(real), normal p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (real_of_num 0) (poly p x)) ==> real_lt (real_of_num 0) (LAST p)
  #|thm POLY_LAST_LT = |- ∀ p : list(real), normal p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (poly p x) (real_of_num 0)) ==> real_lt (LAST p) (real_of_num 0)
  #|thm NORMALIZE_LENGTH_MONO = |- ∀ l : list(real), LENGTH (normalize l) <= LENGTH l
  #|thm DEGREE_SING = |- ∀ x : real, degree (CONS x NIL[real]) = 0
  #|thm DEGREE_CONS = |- ∀ h : real, ∀ t : list(real), normal t ==> degree (CONS h t) = 1 + degree t
  #|thm PDA_LENGTH = |- ∀ p : list(real), ∀ n : num, ¬(p = NIL[real]) ==> LENGTH (poly_diff_aux n p) = LENGTH p
  #|thm POLY_DIFF_LENGTH = |- ∀ p : list(real), LENGTH (poly_diff p) = PRE (LENGTH p)
  #|thm POLY_DIFF_SING = |- ∀ p : list(real), ∀ h : real, poly_diff p = CONS h NIL[real] <=> (∃ x : real, p = CONS x (CONS h NIL[real]))
  #|thm `lem#v1` = |- ∀ p : list(real), ∀ n : num, ¬(p = NIL[real]) ==> LAST (poly_diff_aux n p) = real_mul (LAST p) (real_of_num (PRE (LENGTH p) + n))
  #|thm NONCONSTANT_LENGTH = |- ∀ p : list(real), nonconstant p ==> 1 < LENGTH p
  #|thm NONCONSTANT_DIFF_NIL = |- ∀ p : list(real), nonconstant p ==> ¬(poly_diff p = NIL[real])
  #|thm NONCONSTANT_DEGREE = |- ∀ p : list(real), nonconstant p ==> 0 < degree p
  #|thm POLY_DIFF_LAST_LEM = |- ∀ p : list(real), nonconstant p ==> LAST (poly_diff p) = real_mul (LAST p) (real_of_num (degree p))
  #|thm NONCONSTANT_DIFF_0 = |- ∀ p : list(real), nonconstant p ==> ¬(poly_diff p = CONS (real_of_num 0) NIL[real])
  #|thm POLY_DIFF_LAST_LT = |- ∀ p : list(real), nonconstant p ==> (real_lt (LAST (poly_diff p)) (real_of_num 0) <=> real_lt (LAST p) (real_of_num 0))
  #|thm POLY_DIFF_LAST_GT = |- ∀ p : list(real), nonconstant p ==> (real_lt (real_of_num 0) (LAST (poly_diff p)) <=> real_lt (real_of_num 0) (LAST p))
  #|thm NONCONSTANT_DIFF_NORMAL = |- ∀ p : list(real), nonconstant p ==> normal (poly_diff p)
  #|thm PDIFF_POS_LAST = |- ∀ p : list(real), nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (real_of_num 0) (poly (poly_diff p) x)) ==> real_lt (real_of_num 0) (LAST p)
  #|thm LAST_UNB = |- ∀ p : list(real), nonconstant p ∧ real_lt (real_of_num 0) (LAST p) ==> mono_unbounded_above (λ n : num, poly p (real_of_num n))
  #|thm POLY_DIFF_UP_RIGHT = [p : list(real)] |- nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (real_of_num 0) (poly (poly_diff p) x)) ==> (∃ Y : real, ∀ y : real, real_lt Y y ==> real_lt (real_of_num 0) (poly p y))
  #|thm PDIFF_NEG_LAST = |- ∀ p : list(real), nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (poly (poly_diff p) x) (real_of_num 0)) ==> real_lt (LAST p) (real_of_num 0)
  #|thm LAST_UNB_NEG = |- ∀ p : list(real), nonconstant p ∧ real_lt (LAST p) (real_of_num 0) ==> mono_unbounded_below (λ n : num, poly p (real_of_num n))
  #|thm POLY_DIFF_DOWN_RIGHT = [p : list(real)] |- nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt X x ==> real_lt (poly (poly_diff p) x) (real_of_num 0)) ==> (∃ Y : real, ∀ y : real, real_lt Y y ==> real_lt (poly p y) (real_of_num 0))
  #|thm UNB_LEFT_EVEN = |- ∀ k : num, 0 < k ∧ EVEN k ==> mono_unbounded_above (λ n : num, real_pow (real_neg (real_of_num n)) k)
  #|thm UNB_LEFT_ODD = |- ∀ k : num, 0 < k ∧ ODD k ==> mono_unbounded_below (λ n : num, real_pow (real_neg (real_of_num n)) k)
  #|thm EVEN_CONS = |- ∀ t : list('?1), ∀ h : '?1, ODD (LENGTH (CONS h t)) <=> EVEN (LENGTH t)
  #|thm ODD_CONS = |- ∀ t : list('?1), ∀ h : '?1, EVEN (LENGTH (CONS h t)) <=> ODD (LENGTH t)
  #|thm MUA_DIV_CONST = |- ∀ a b : real, ∀ p : num -> real, mono_unbounded_above (λ n : num, p n) ==> tends_num_real (λ n : num, real_div a (real_add b (p n))) (real_of_num 0)
  #|thm SEQ_0_NEG = |- ∀ p : num -> real, tends_num_real (λ n : num, p n) (real_of_num 0) <=> tends_num_real (λ n : num, real_neg (p n)) (real_of_num 0)
  #|thm lem = |- ∀ x y z : real, real_neg (real_div x (real_add y z)) = real_div x (real_add (real_neg y) (real_neg z))
  #|thm MUB_DIV_CONST = |- ∀ a b : real, ∀ p : num -> real, mono_unbounded_below (λ n : num, p n) ==> tends_num_real (λ n : num, real_div a (real_add b (p n))) (real_of_num 0)
  #|thm mono_unbounded = |- ∀ p : num -> real, mono_unbounded p <=> mono_unbounded_above p ∨ mono_unbounded_below p
  #|thm MU_DIV_CONST = |- ∀ a b : real, ∀ p : num -> real, mono_unbounded p ==> tends_num_real (λ n : num, real_div a (real_add b (p n))) (real_of_num 0)
  #|thm MUA_MUA = |- ∀ p q : num -> real, mono_unbounded_above (λ n : num, p n) ∧ mono_unbounded_above (λ n : num, q n) ==> mono_unbounded_above (λ n : num, real_mul (p n) (q n))
  #|thm MUA_MUB = |- ∀ p q : num -> real, mono_unbounded_above (λ n : num, p n) ∧ mono_unbounded_below (λ n : num, q n) ==> mono_unbounded_below (λ n : num, real_mul (p n) (q n))
  #|thm MUB_MUA = |- ∀ p q : num -> real, mono_unbounded_below (λ n : num, p n) ∧ mono_unbounded_above (λ n : num, q n) ==> mono_unbounded_below (λ n : num, real_mul (p n) (q n))
  #|thm MUB_MUB = |- ∀ p q : num -> real, mono_unbounded_below (λ n : num, p n) ∧ mono_unbounded_below (λ n : num, q n) ==> mono_unbounded_above (λ n : num, real_mul (p n) (q n))
  #|thm MU_PROD = |- ∀ p q : num -> real, mono_unbounded (λ n : num, p n) ∧ mono_unbounded (λ n : num, q n) ==> mono_unbounded (λ n : num, real_mul (p n) (q n))
  #|thm mub_quotient_limit = |- ∀ k : real, ∀ f g : num -> real, real_lt (real_of_num 0) k ∧ tends_num_real (λ n : num, real_div (f n) (g n)) k ∧ mono_unbounded_below g ==> mono_unbounded_below f
  #|thm POLY_UB = |- ∀ p : list(real), nonconstant p ==> mono_unbounded (λ n : num, poly p (real_of_num n))
  #|thm pneg_aux = [h : real, n : num, t : list(real)] |- pneg_aux n NIL[real] = NIL[real] ∧ pneg_aux n (CONS h t) = CONS (real_mul (real_pow (real_neg (real_of_num 1)) n) h) (pneg_aux (SUC n) t)
  #|thm pneg = [h : real, t : list(real)] |- pneg NIL[real] = NIL[real] ∧ pneg (CONS h t) = pneg_aux 0 (CONS h t)
  #|thm POLY_PNEG_AUX_SUC = |- ∀ t : list(real), ∀ n : num, pneg_aux (SUC (SUC n)) t = pneg_aux n t
  #|thm POLY_NEG_NEG = |- ∀ p : list(real), poly_neg (poly_neg p) = p
  #|thm POLY_PNEG_NEG = |- ∀ p : list(real), ∀ n : num, poly_neg (pneg_aux (SUC n) p) = pneg_aux n p
  #|thm POLY_PNEG_AUX = |- ∀ k : real, ∀ p : list(real), ∀ n : num, EVEN n ==> poly p (real_neg k) = poly (pneg_aux n p) k
  #|thm POLY_PNEG = |- ∀ p : list(real), ∀ x : real, poly p (real_neg x) = poly (pneg p) x
  #|thm DEGREE_0 = |- degree NIL[real] = 0
  #|thm EVEN_ODD = |- ∀ x : num, EVEN (SUC x) <=> ODD x
  #|thm ODD_EVEN = |- ∀ x : num, ODD (SUC x) <=> EVEN x
  #|thm PNEG_CONS = [h : real, t : list(real)] |- ∀ p : '?1, pneg (CONS h t) = CONS h (poly_neg (pneg t))
  #|thm PNEG_NIL = |- ∀ p : list(real), pneg p = NIL[real] <=> p = NIL[real]
  #|thm PNEG_AUX_NIL = |- ∀ p : list(real), ∀ n : num, pneg_aux n p = NIL[real] <=> p = NIL[real]
  #|thm POLY_CMUL_NIL = [c : real] |- ∀ p : list(real), poly_cmul c p = NIL[real] <=> p = NIL[real]
  #|thm POLY_NEG_NIL = |- ∀ p : list(real), poly_neg p = NIL[real] <=> p = NIL[real]
  #|thm NEG_LAST = |- ∀ p : list(real), ¬(p = NIL[real]) ==> LAST (poly_neg p) = real_neg (LAST p)
  #|thm POLY_PNEG_LAST = |- ∀ p : list(real), normal p ==> (EVEN (degree p) ==> LAST p = LAST (pneg p)) ∧ (ODD (degree p) ==> LAST p = real_neg (LAST (pneg p)))
  #|thm PNEG_AUX_LENGTH = |- ∀ p : list(real), ∀ n : num, LENGTH (pneg_aux n p) = LENGTH p
  #|thm PNEG_LENGTH = |- ∀ p : list(real), LENGTH (pneg p) = LENGTH p
  #|thm LAST_PNEG_AUX_0 = |- ∀ p : list(real), ∀ n : num, ¬(p = NIL[real]) ==> (LAST p = real_of_num 0 <=> LAST (pneg_aux n p) = real_of_num 0)
  #|thm LAST_PNEG_0 = |- ∀ p : list(real), ∀ n : '?1, ¬(p = NIL[real]) ==> (LAST p = real_of_num 0 <=> LAST (pneg p) = real_of_num 0)
  #|thm PNEG_LAST = |- ∀ p : list(real), ¬(p = NIL[real]) ==> LAST (pneg p) = LAST p ∨ LAST (pneg p) = real_neg (LAST p)
  #|thm NORMAL_PNEG = |- ∀ p : list(real), normal p <=> normal (pneg p)
  #|thm PNEG_AUX_NORMALIZE_LENGTH = |- ∀ p : list(real), ∀ n : num, LENGTH (normalize (pneg_aux n p)) = LENGTH (normalize p)
  #|thm `PNEG_NORMALIZE_LENGTH#v1` = |- ∀ p : list(real), ∀ n : '?1, LENGTH (normalize (pneg p)) = LENGTH (normalize p)
  #|thm DEGREE_PNEG = |- ∀ p : list(real), degree (pneg p) = degree p
  #|thm PNEG_SING = [x : real] |- ∀ p : list(real), pneg p = CONS x NIL[real] <=> p = CONS x NIL[real]
  #|thm PNEG_NONCONSTANT = |- ∀ p : list(real), nonconstant (pneg p) <=> nonconstant p
  #|thm LAST_UNBB_EVEN_NEG = |- ∀ p : list(real), nonconstant p ∧ EVEN (degree p) ∧ real_lt (LAST p) (real_of_num 0) ==> mono_unbounded_below (λ n : num, poly p (real_neg (real_of_num n)))
  #|thm POLY_PNEG_LAST2 = |- ∀ p : list(real), normal p ==> (EVEN (degree p) ==> LAST (pneg p) = LAST p) ∧ (ODD (degree p) ==> LAST (pneg p) = real_neg (LAST p))
  #|thm LAST_UNB_ODD_NEG = |- ∀ p : list(real), nonconstant p ∧ ODD (degree p) ∧ real_lt (LAST p) (real_of_num 0) ==> mono_unbounded_above (λ n : num, poly p (real_neg (real_of_num n)))
  #|thm LAST_UNB_EVEN_POS = |- ∀ p : list(real), nonconstant p ∧ EVEN (degree p) ∧ real_lt (real_of_num 0) (LAST p) ==> mono_unbounded_above (λ n : num, poly p (real_neg (real_of_num n)))
  #|thm LAST_UNB_ODD_POS = |- ∀ p : list(real), nonconstant p ∧ ODD (degree p) ∧ real_lt (real_of_num 0) (LAST p) ==> mono_unbounded_below (λ n : num, poly p (real_neg (real_of_num n)))
  #|thm PNEG_NORMALIZE_LENGTH = |- ∀ p : list(real), ∀ n : '?1, LENGTH (normalize (pneg p)) = LENGTH (normalize p)
  #|thm POLY_DIFF_AUX_NORMAL = |- ∀ p : list(real), ∀ n : num, ¬(n = 0) ==> (normal p <=> normal (poly_diff_aux n p))
  #|thm POLY_DIFF_NORMAL = |- ∀ p : list(real), nonconstant p ==> normal (poly_diff p)
  #|thm POLY_DIFF_AUX_NORMAL2 = |- ∀ p : list(real), ∀ n : num, ¬(n = 0) ==> (normal (poly_diff_aux n p) <=> normal p)
  #|thm POLY_DIFF_AUX_DEGREE = |- ∀ p : list(real), ∀ m n : num, ¬(n = 0) ∧ ¬(m = 0) ∧ normal p ==> degree (poly_diff_aux n p) = degree (poly_diff_aux m p)
  #|thm poly_diff_aux_odd = |- ∀ p : list(real), ∀ n : num, nonconstant p ==> (EVEN (degree p) <=> EVEN (degree (poly_diff_aux n p))) ∧ (ODD (degree p) <=> ODD (degree (poly_diff_aux n p)))
  #|thm poly_diff_parity = |- ∀ p : list(real), ∀ n : '?1, nonconstant p ==> (EVEN (degree p) <=> ODD (degree (poly_diff p))) ∧ (ODD (degree p) <=> EVEN (degree (poly_diff p)))
  #|thm poly_diff_parity2 = |- ∀ p : list(real), ∀ n : '?1, nonconstant p ==> (ODD (degree (poly_diff p)) <=> EVEN (degree p)) ∧ (EVEN (degree (poly_diff p)) <=> ODD (degree p))
  #|thm normal_nonconstant = |- ∀ p : list(real), normal p ∧ 0 < degree p ==> nonconstant p
  #|thm nmax_le = |- ∀ n m : num, n <= nmax n m ∧ m <= nmax n m
  #|thm POLY_DIFF_UP_LEFT = |- ∀ p : list(real), nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt x X ==> real_lt (poly (poly_diff p) x) (real_of_num 0)) ==> (∃ Y : real, ∀ y : real, real_lt y Y ==> real_lt (real_of_num 0) (poly p y))
  #|thm POLY_DIFF_DOWN_LEFT = |- ∀ p : list(real), nonconstant p ∧ (∃ X : real, ∀ x : real, real_lt x X ==> real_lt (real_of_num 0) (poly (poly_diff p) x)) ==> (∃ Y : real, ∀ y : real, real_lt y Y ==> real_lt (poly p y) (real_of_num 0))
  #|thm POLY_DIFF_DOWN_LEFT2 = |- ∀ p : list(real), ∀ X : real, nonconstant p ∧ (∀ x : real, real_lt x X ==> real_lt (real_of_num 0) (poly (poly_diff p) x)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_lt y Y ==> real_lt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_UP_LEFT2 = |- ∀ p : list(real), ∀ X : real, nonconstant p ∧ (∀ x : real, real_lt x X ==> real_lt (poly (poly_diff p) x) (real_of_num 0)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_lt y Y ==> real_lt (real_of_num 0) (poly p y)))
  #|thm POLY_DIFF_DOWN_LEFT3 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_lt (real_of_num 0) (poly p' x)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_lt y Y ==> real_lt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_UP_LEFT3 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_lt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_lt y Y ==> real_lt (real_of_num 0) (poly p y)))
  #|thm POLY_DIFF_DOWN_LEFT4 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_lt (real_of_num 0) (poly p' x)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_le y Y ==> real_lt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_UP_LEFT4 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_lt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_le y Y ==> real_lt (real_of_num 0) (poly p y)))
  #|thm POLY_DIFF_DOWN_LEFT5 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_gt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_le y Y ==> real_lt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_UP_LEFT5 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt x X ==> real_lt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt Y X ∧ (∀ y : real, real_le y Y ==> real_gt (poly p y) (real_of_num 0)))
  #|thm NORMAL_PDIFF_LEM = |- ∀ p : list(real), normal (poly_diff p) ==> nonconstant p
  #|thm NORMAL_PDIFF = |- ∀ p : list(real), nonconstant p <=> normal (poly_diff p)
  #|thm POLY_DIFF_UP_RIGHT2 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt X x ==> real_lt (real_of_num 0) (poly p' x)) ==> (∃ Y : real, real_lt X Y ∧ (∀ y : real, real_le Y y ==> real_lt (real_of_num 0) (poly p y)))
  #|thm POLY_DIFF_DOWN_RIGHT2 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt X x ==> real_lt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt X Y ∧ (∀ y : real, real_le Y y ==> real_lt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_UP_RIGHT3 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt X x ==> real_gt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt X Y ∧ (∀ y : real, real_le Y y ==> real_gt (poly p y) (real_of_num 0)))
  #|thm POLY_DIFF_DOWN_RIGHT3 = |- ∀ p p' : list(real), ∀ X : real, nonconstant p ==> poly_diff p = p' ==> (∀ x : real, real_lt X x ==> real_lt (poly p' x) (real_of_num 0)) ==> (∃ Y : real, real_lt X Y ∧ (∀ y : real, real_le Y y ==> real_lt (poly p y) (real_of_num 0)))
  #|
  #|state pair_def mono_inc
  #|state pair_def mono_dec
  #|state pair_def mono_unbounded_above
  #|state pair_def mono_unbounded_below
  #|state pair_def normal
  #|state pair_def nonconstant
  #|state pair_def mono_unbounded
  #|state pair_def (|- pneg_aux = `@` (λ pneg_aux : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> num -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ n : num, pneg_aux _v1 n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), pneg_aux _v1 n (CONS h t) = CONS (real_mul (real_pow (real_neg (real_of_num 1)) n) h) (pneg_aux _v1 (SUC n) t))) (112, 110, 101, 103, 95, 97, 117, 120))
  #|state pair_def (|- pneg = `@` (λ pneg : prod(num, prod(num, prod(num, num))) -> list(real) -> list(real), ∀ _v1 : prod(num, prod(num, prod(num, num))), pneg _v1 NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), pneg _v1 (CONS h t) = pneg_aux 0 (CONS h t))) (112, 110, 101, 103))
  #|state spec ["pneg_aux"] (|- ∃ pneg_aux : num -> list(real) -> list(real), (∀ n : num, pneg_aux n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), pneg_aux n (CONS h t) = CONS (real_mul (real_pow (real_neg (real_of_num 1)) n) h) (pneg_aux (SUC n) t))) => (|- (∀ n : num, pneg_aux n NIL[real] = NIL[real]) ∧ (∀ h : real, ∀ n : num, ∀ t : list(real), pneg_aux n (CONS h t) = CONS (real_mul (real_pow (real_neg (real_of_num 1)) n) h) (pneg_aux (SUC n) t)))
  #|state spec ["pneg"] (|- ∃ pneg : list(real) -> list(real), pneg NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), pneg (CONS h t) = pneg_aux 0 (CONS h t))) => (|- pneg NIL[real] = NIL[real] ∧ (∀ h : real, ∀ t : list(real), pneg (CONS h t) = pneg_aux 0 (CONS h t)))

///|
fn init {
  @theory.register_interface("Rqe/asym", theory_interface)
}
