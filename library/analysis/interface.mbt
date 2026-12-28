// Checked-in human-readable theory interface for Library/analysis.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/analysis`.

///|
pub let theory_interface : String =
  #|theory "Library/analysis"
  #|
  #|type topology/1
  #|type metric/1
  #|
  #|const psum : prod(num, num) -> (num -> real) -> real
  #|const re_Union : (('A -> bool) -> bool) -> 'A -> bool
  #|const re_union : ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const re_intersect : ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const re_null : 'A -> bool
  #|const re_universe : 'A -> bool
  #|const re_subset : ('A -> bool) -> ('A -> bool) -> bool
  #|const re_compl : ('A -> bool) -> 'A -> bool
  #|const istopology : (('A -> bool) -> bool) -> bool
  #|const topology : (('A -> bool) -> bool) -> topology('A)
  #|const open : topology('A) -> ('A -> bool) -> bool
  #|const neigh : topology('A) -> prod('A -> bool, 'A) -> bool
  #|const closed : topology('A) -> ('A -> bool) -> bool
  #|const limpt : topology('A) -> 'A -> ('A -> bool) -> bool
  #|const ismet : (prod('A, 'A) -> real) -> bool
  #|const metric : (prod('A, 'A) -> real) -> metric('A)
  #|const mdist : metric('A) -> prod('A, 'A) -> real
  #|const mtop : metric('A) -> topology('A)
  #|const ball : metric('A) -> prod('A, real) -> 'A -> bool
  #|const mr1 : metric(real)
  #|const dorder : ('A -> 'A -> bool) -> bool
  #|const tends : ('B -> 'A) -> 'A -> prod(topology('A), 'B -> 'B -> bool) -> bool
  #|const bounded : prod(metric('A), 'B -> 'B -> bool) -> ('B -> 'A) -> bool
  #|const tendsto : prod(metric('A), 'A) -> 'A -> 'A -> bool
  #|const tends_num_real : (num -> real) -> real -> bool
  #|const convergent : (num -> real) -> bool
  #|const cauchy : (num -> real) -> bool
  #|const lim : (num -> real) -> real
  #|const subseq : (num -> num) -> bool
  #|const mono : (num -> real) -> bool
  #|const sums : (num -> real) -> real -> bool
  #|const summable : (num -> real) -> bool
  #|const suminf : (num -> real) -> real
  #|const tends_real_real : (real -> real) -> real -> real -> bool
  #|const diffl : (real -> real) -> real -> real -> bool
  #|const contl : (real -> real) -> real -> bool
  #|const differentiable : (real -> real) -> real -> bool
  #|
  #|def psum = `@` (λ sum : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> (num -> real) -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : num -> real, ∀ n : num, sum _v1 (n, 0) f = real_of_num 0) ∧ (∀ f : num -> real, ∀ m n : num, sum _v1 (n, SUC m) f = real_add (sum _v1 (n, m) f) (f (n + m)))) (112, 115, 117, 109)
  #|def re_Union['A] = (λ _v1 : ('A -> bool) -> bool, λ x : 'A, ∃ s : 'A -> bool, _v1 s ∧ s x)
  #|def re_union['A] = (λ _v1 _v2 : 'A -> bool, λ x : 'A, _v1 x ∨ _v2 x)
  #|def re_intersect['A] = (λ _v1 _v2 : 'A -> bool, λ x : 'A, _v1 x ∧ _v2 x)
  #|def re_null['A] = (λ x : 'A, F)
  #|def re_universe['A] = (λ x : 'A, T)
  #|def re_subset['A] = (λ _v1 _v2 : 'A -> bool, ∀ x : 'A, _v1 x ==> _v2 x)
  #|def re_compl['A] = (λ _v1 : 'A -> bool, λ x : 'A, ¬_v1 x)
  #|def istopology['A] = (λ _v1 : ('A -> bool) -> bool, _v1 re_null['A] ∧ _v1 re_universe['A] ∧ (∀ a b : 'A -> bool, _v1 a ∧ _v1 b ==> _v1 (re_intersect a b)) ∧ (∀ P : ('A -> bool) -> bool, re_subset P _v1 ==> _v1 (re_Union P)))
  #|def neigh['A] = (λ _v1 : topology('A), λ _v2 : prod('A -> bool, 'A), ∃ P : 'A -> bool, open _v1 P ∧ re_subset P (FST _v2) ∧ P (SND _v2))
  #|def closed['A] = (λ _v1 : topology('A), λ _v2 : 'A -> bool, open _v1 (re_compl _v2))
  #|def limpt['A] = (λ _v1 : topology('A), λ _v2 : 'A, λ _v3 : 'A -> bool, ∀ N : 'A -> bool, neigh _v1 (N, _v2) ==> (∃ y : 'A, ¬(_v2 = y) ∧ _v3 y ∧ N y))
  #|def ismet['A] = (λ _v1 : prod('A, 'A) -> real, (∀ x y : 'A, _v1 (x, y) = real_of_num 0 <=> x = y) ∧ (∀ x y z : 'A, real_le (_v1 (y, z)) (real_add (_v1 (x, y)) (_v1 (x, z)))))
  #|def mtop['A] = (λ _v1 : metric('A), topology (λ S : 'A -> bool, ∀ x : 'A, S x ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ y : 'A, real_lt (mdist _v1 (x, y)) e ==> S y))))
  #|def ball['A] = (λ _v1 : metric('A), λ _v2 : prod('A, real), λ y : 'A, real_lt (mdist _v1 (FST _v2, y)) (SND _v2))
  #|def mr1 = metric (GABS (λ f : prod(real, real) -> real, ∀ x y : real, GEQ (f (x, y)) (real_abs (real_sub y x))))
  #|def dorder['A] = (λ _v1 : 'A -> 'A -> bool, ∀ x y : 'A, _v1 x x ∧ _v1 y y ==> (∃ z : 'A, _v1 z z ∧ (∀ w : 'A, _v1 w z ==> _v1 w x ∧ _v1 w y)))
  #|def tends['B, 'A] = (λ _v1 : 'B -> 'A, λ _v2 : 'A, λ _v3 : prod(topology('A), 'B -> 'B -> bool), ∀ N : 'A -> bool, neigh (FST _v3) (N, _v2) ==> (∃ n : 'B, SND _v3 n n ∧ (∀ m : 'B, SND _v3 m n ==> N (_v1 m))))
  #|def bounded['A, 'B] = (λ _v1 : prod(metric('A), 'B -> 'B -> bool), λ _v2 : 'B -> 'A, ∃ k : real, ∃ x : 'A, ∃ N : 'B, SND _v1 N N ∧ (∀ n : 'B, SND _v1 n N ==> real_lt (mdist (FST _v1) (_v2 n, x)) k))
  #|def tendsto['A] = (λ _v1 : prod(metric('A), 'A), λ _v2 _v3 : 'A, real_lt (real_of_num 0) (mdist (FST _v1) (SND _v1, _v2)) ∧ real_le (mdist (FST _v1) (SND _v1, _v2)) (mdist (FST _v1) (SND _v1, _v3)))
  #|def tends_num_real = (λ _v1 : num -> real, λ _v2 : real, tends _v1 _v2 (mtop mr1, `>=`))
  #|def convergent = (λ _v1 : num -> real, ∃ l : real, tends_num_real _v1 l)
  #|def cauchy = (λ _v1 : num -> real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ m n : num, m >= N ∧ n >= N ==> real_lt (real_abs (real_sub (_v1 m) (_v1 n))) e))
  #|def lim = (λ _v1 : num -> real, `@` (λ l : real, tends_num_real _v1 l))
  #|def subseq = (λ _v1 : num -> num, ∀ m n : num, m < n ==> _v1 m < _v1 n)
  #|def mono = (λ _v1 : num -> real, (∀ m n : num, m <= n ==> real_le (_v1 m) (_v1 n)) ∨ (∀ m n : num, m <= n ==> real_ge (_v1 m) (_v1 n)))
  #|def sums = (λ _v1 : num -> real, λ _v2 : real, tends_num_real (λ n : num, psum (0, n) _v1) _v2)
  #|def summable = (λ _v1 : num -> real, ∃ s : real, sums _v1 s)
  #|def suminf = (λ _v1 : num -> real, `@` (λ s : real, sums _v1 s))
  #|def tends_real_real = (λ _v1 : real -> real, λ _v2 _v3 : real, tends _v1 _v2 (mtop mr1, tendsto (mr1, _v3)))
  #|def diffl = (λ _v1 : real -> real, λ _v2 _v3 : real, tends_real_real (λ h : real, real_div (real_sub (_v1 (real_add _v3 h)) (_v1 _v3)) h) _v2 (real_of_num 0))
  #|def contl = (λ _v1 : real -> real, λ _v2 : real, tends_real_real (λ h : real, _v1 (real_add _v2 h)) (_v1 _v2) (real_of_num 0))
  #|def differentiable = (λ _v1 : real -> real, λ _v2 : real, ∃ l : real, diffl _v1 l _v2)
  #|
  #|thm F_IMP = |- ∀ t : bool, ¬t ==> t ==> F
  #|thm LEFT_AND_OVER_OR = |- ∀ t1 t2 t3 : bool, t1 ∧ (t2 ∨ t3) <=> t1 ∧ t2 ∨ t1 ∧ t3
  #|thm RIGHT_AND_OVER_OR = |- ∀ t1 t2 t3 : bool, (t2 ∨ t3) ∧ t1 <=> t2 ∧ t1 ∨ t3 ∧ t1
  #|thm LESS_EQUAL_ANTISYM = |- ∀ m n : num, m <= n ∧ n <= m ==> m = n
  #|thm NOT_LESS_0 = |- ∀ m : num, ¬(m < 0)
  #|thm LESS_LEMMA1 = |- ∀ m n : num, m < SUC n ==> m = n ∨ m < n
  #|thm LESS_SUC_REFL = |- ∀ n : num, n < SUC n
  #|thm LESS_EQ_SUC_REFL = |- ∀ n : num, n <= SUC n
  #|thm LESS_EQUAL_ADD = |- ∀ n m : num, m <= n ==> (∃ d : num, n = m + d)
  #|thm LESS_EQ_IMP_LESS_SUC = |- ∀ m n : num, m <= n ==> m < SUC n
  #|thm LESS_MONO_ADD = |- ∀ m n p : num, m < n ==> m + p < n + p
  #|thm LESS_SUC = |- ∀ m n : num, m < n ==> m < SUC n
  #|thm LESS_ADD_1 = |- ∀ n m : num, m < n ==> (∃ d : num, n = m + (d + 1))
  #|thm SUC_SUB1 = |- ∀ m : num, SUC m - 1 = m
  #|thm LESS_ADD_SUC = |- ∀ m n : num, m < m + SUC n
  #|thm OR_LESS = |- ∀ m n : num, SUC m <= n ==> m < n
  #|thm NOT_SUC_LESS_EQ = |- ∀ n m : num, ¬(SUC n <= m) <=> m <= n
  #|thm LESS_LESS_CASES = |- ∀ m n : num, m = n ∨ m < n ∨ n < m
  #|thm SUB_SUB = |- ∀ b c : num, c <= b ==> (∀ a : num, a - (b - c) = a + c - b)
  #|thm LESS_CASES_IMP = |- ∀ m n : num, ¬(m < n) ∧ ¬(m = n) ==> n < m
  #|thm SUB_LESS_EQ = |- ∀ n m : num, n - m <= n
  #|thm SUB_EQ_EQ_0 = |- ∀ m n : num, m - n = m <=> m = 0 ∨ n = 0
  #|thm SUB_LEFT_LESS_EQ = |- ∀ m n p : num, m <= n - p <=> m + p <= n ∨ m <= 0
  #|thm SUB_LEFT_GREATER_EQ = |- ∀ m n p : num, m >= n - p <=> m + p >= n
  #|thm LESS_0_CASES = |- ∀ m : num, 0 = m ∨ 0 < m
  #|thm LESS_OR = |- ∀ m n : num, m < n ==> SUC m <= n
  #|thm SUB_OLD = |- (∀ m : num, 0 - m = 0) ∧ (∀ m n : num, SUC m - n = COND (m < n) 0 (SUC (m - n)))
  #|thm real_le = |- ∀ x y : real, real_le x y <=> ¬real_lt y x
  #|thm REAL_10 = |- ¬(real_of_num 1 = real_of_num 0)
  #|thm REAL_LDISTRIB = |- ∀ x y z : real, real_mul x (real_add y z) = real_add (real_mul x y) (real_mul x z)
  #|thm REAL_LT_IADD = |- ∀ x y z : real, real_lt y z ==> real_lt (real_add x y) (real_add x z)
  #|thm REAL_MUL_RID = |- ∀ x : real, real_mul x (real_of_num 1) = x
  #|thm REAL_MUL_RINV = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_mul x (real_inv x) = real_of_num 1
  #|thm REAL_RDISTRIB = |- ∀ x y z : real, real_mul (real_add x y) z = real_add (real_mul x z) (real_mul y z)
  #|thm REAL_EQ_LADD = |- ∀ x y z : real, real_add x y = real_add x z <=> y = z
  #|thm REAL_EQ_RADD = |- ∀ x y z : real, real_add x z = real_add y z <=> x = y
  #|thm REAL_ADD_LID_UNIQ = |- ∀ x y : real, real_add x y = y <=> x = real_of_num 0
  #|thm REAL_ADD_RID_UNIQ = |- ∀ x y : real, real_add x y = x <=> y = real_of_num 0
  #|thm REAL_LNEG_UNIQ = |- ∀ x y : real, real_add x y = real_of_num 0 <=> x = real_neg y
  #|thm REAL_RNEG_UNIQ = |- ∀ x y : real, real_add x y = real_of_num 0 <=> y = real_neg x
  #|thm REAL_NEG_ADD = |- ∀ x y : real, real_neg (real_add x y) = real_add (real_neg x) (real_neg y)
  #|thm REAL_MUL_LZERO = |- ∀ x : real, real_mul (real_of_num 0) x = real_of_num 0
  #|thm REAL_MUL_RZERO = |- ∀ x : real, real_mul x (real_of_num 0) = real_of_num 0
  #|thm REAL_NEG_LMUL = |- ∀ x y : real, real_neg (real_mul x y) = real_mul (real_neg x) y
  #|thm REAL_NEG_RMUL = |- ∀ x y : real, real_neg (real_mul x y) = real_mul x (real_neg y)
  #|thm REAL_NEG_NEG = |- ∀ x : real, real_neg (real_neg x) = x
  #|thm REAL_NEG_MUL2 = |- ∀ x y : real, real_mul (real_neg x) (real_neg y) = real_mul x y
  #|thm REAL_LT_LADD = |- ∀ x y z : real, real_lt (real_add x y) (real_add x z) <=> real_lt y z
  #|thm REAL_LT_RADD = |- ∀ x y z : real, real_lt (real_add x z) (real_add y z) <=> real_lt x y
  #|thm REAL_NOT_LT = |- ∀ x y : real, ¬real_lt x y <=> real_le y x
  #|thm REAL_LT_ANTISYM = |- ∀ x y : real, ¬(real_lt x y ∧ real_lt y x)
  #|thm REAL_LT_GT = |- ∀ x y : real, real_lt x y ==> ¬real_lt y x
  #|thm REAL_NOT_LE = |- ∀ x y : real, ¬real_le x y <=> real_lt y x
  #|thm REAL_LE_TOTAL = |- ∀ x y : real, real_le x y ∨ real_le y x
  #|thm REAL_LE_REFL = |- ∀ x : real, real_le x x
  #|thm REAL_LE_LT = |- ∀ x y : real, real_le x y <=> real_lt x y ∨ x = y
  #|thm REAL_LT_LE = |- ∀ x y : real, real_lt x y <=> real_le x y ∧ ¬(x = y)
  #|thm REAL_LT_IMP_LE = |- ∀ x y : real, real_lt x y ==> real_le x y
  #|thm REAL_LTE_TRANS = |- ∀ x y z : real, real_lt x y ∧ real_le y z ==> real_lt x z
  #|thm REAL_LE_TRANS = |- ∀ x y z : real, real_le x y ∧ real_le y z ==> real_le x z
  #|thm REAL_NEG_LT0 = |- ∀ x : real, real_lt (real_neg x) (real_of_num 0) <=> real_lt (real_of_num 0) x
  #|thm REAL_NEG_GT0 = |- ∀ x : real, real_lt (real_of_num 0) (real_neg x) <=> real_lt x (real_of_num 0)
  #|thm REAL_NEG_LE0 = |- ∀ x : real, real_le (real_neg x) (real_of_num 0) <=> real_le (real_of_num 0) x
  #|thm REAL_NEG_GE0 = |- ∀ x : real, real_le (real_of_num 0) (real_neg x) <=> real_le x (real_of_num 0)
  #|thm REAL_LT_NEGTOTAL = |- ∀ x : real, x = real_of_num 0 ∨ real_lt (real_of_num 0) x ∨ real_lt (real_of_num 0) (real_neg x)
  #|thm REAL_LE_NEGTOTAL = |- ∀ x : real, real_le (real_of_num 0) x ∨ real_le (real_of_num 0) (real_neg x)
  #|thm REAL_LE_MUL = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> real_le (real_of_num 0) (real_mul x y)
  #|thm REAL_LE_SQUARE = |- ∀ x : real, real_le (real_of_num 0) (real_mul x x)
  #|thm REAL_LT_01 = |- real_lt (real_of_num 0) (real_of_num 1)
  #|thm REAL_LE_LADD = |- ∀ x y z : real, real_le (real_add x y) (real_add x z) <=> real_le y z
  #|thm REAL_LE_RADD = |- ∀ x y z : real, real_le (real_add x z) (real_add y z) <=> real_le x y
  #|thm REAL_LT_ADD2 = |- ∀ w x y z : real, real_lt w x ∧ real_lt y z ==> real_lt (real_add w y) (real_add x z)
  #|thm REAL_LT_ADD = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_lt (real_of_num 0) y ==> real_lt (real_of_num 0) (real_add x y)
  #|thm REAL_LT_ADDNEG = |- ∀ x y z : real, real_lt y (real_add x (real_neg z)) <=> real_lt (real_add y z) x
  #|thm REAL_LT_ADDNEG2 = |- ∀ x y z : real, real_lt (real_add x (real_neg y)) z <=> real_lt x (real_add z y)
  #|thm REAL_LT_ADD1 = |- ∀ x y : real, real_le x y ==> real_lt x (real_add y (real_of_num 1))
  #|thm REAL_SUB_ADD = |- ∀ x y : real, real_add (real_sub x y) y = x
  #|thm REAL_SUB_ADD2 = |- ∀ x y : real, real_add y (real_sub x y) = x
  #|thm REAL_SUB_REFL = |- ∀ x : real, real_sub x x = real_of_num 0
  #|thm REAL_SUB_0 = |- ∀ x y : real, real_sub x y = real_of_num 0 <=> x = y
  #|thm REAL_LE_DOUBLE = |- ∀ x : real, real_le (real_of_num 0) (real_add x x) <=> real_le (real_of_num 0) x
  #|thm REAL_LE_NEGL = |- ∀ x : real, real_le (real_neg x) x <=> real_le (real_of_num 0) x
  #|thm REAL_LE_NEGR = |- ∀ x : real, real_le x (real_neg x) <=> real_le x (real_of_num 0)
  #|thm REAL_NEG_EQ0 = |- ∀ x : real, real_neg x = real_of_num 0 <=> x = real_of_num 0
  #|thm REAL_NEG_0 = |- real_neg (real_of_num 0) = real_of_num 0
  #|thm REAL_NEG_SUB = |- ∀ x y : real, real_neg (real_sub x y) = real_sub y x
  #|thm REAL_SUB_LT = |- ∀ x y : real, real_lt (real_of_num 0) (real_sub x y) <=> real_lt y x
  #|thm REAL_SUB_LE = |- ∀ x y : real, real_le (real_of_num 0) (real_sub x y) <=> real_le y x
  #|thm REAL_EQ_LMUL = |- ∀ x y z : real, real_mul x y = real_mul x z <=> x = real_of_num 0 ∨ y = z
  #|thm REAL_EQ_RMUL = |- ∀ x y z : real, real_mul x z = real_mul y z <=> z = real_of_num 0 ∨ x = y
  #|thm REAL_SUB_LDISTRIB = |- ∀ x y z : real, real_mul x (real_sub y z) = real_sub (real_mul x y) (real_mul x z)
  #|thm REAL_SUB_RDISTRIB = |- ∀ x y z : real, real_mul (real_sub x y) z = real_sub (real_mul x z) (real_mul y z)
  #|thm REAL_NEG_EQ = |- ∀ x y : real, real_neg x = y <=> x = real_neg y
  #|thm REAL_NEG_MINUS1 = |- ∀ x : real, real_neg x = real_mul (real_neg (real_of_num 1)) x
  #|thm REAL_INV_NZ = |- ∀ x : real, ¬(x = real_of_num 0) ==> ¬(real_inv x = real_of_num 0)
  #|thm REAL_INVINV = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_inv (real_inv x) = x
  #|thm REAL_LT_IMP_NE = |- ∀ x y : real, real_lt x y ==> ¬(x = y)
  #|thm REAL_INV_POS = |- ∀ x : real, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (real_inv x)
  #|thm REAL_LT_LMUL_0 = |- ∀ x y : real, real_lt (real_of_num 0) x ==> (real_lt (real_of_num 0) (real_mul x y) <=> real_lt (real_of_num 0) y)
  #|thm REAL_LT_RMUL_0 = |- ∀ x y : real, real_lt (real_of_num 0) y ==> (real_lt (real_of_num 0) (real_mul x y) <=> real_lt (real_of_num 0) x)
  #|thm REAL_LT_LMUL_EQ = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> (real_lt (real_mul x y) (real_mul x z) <=> real_lt y z)
  #|thm REAL_LT_RMUL_EQ = |- ∀ x y z : real, real_lt (real_of_num 0) z ==> (real_lt (real_mul x z) (real_mul y z) <=> real_lt x y)
  #|thm REAL_LT_RMUL_IMP = |- ∀ x y z : real, real_lt x y ∧ real_lt (real_of_num 0) z ==> real_lt (real_mul x z) (real_mul y z)
  #|thm REAL_LT_LMUL_IMP = |- ∀ x y z : real, real_lt y z ∧ real_lt (real_of_num 0) x ==> real_lt (real_mul x y) (real_mul x z)
  #|thm REAL_LINV_UNIQ = |- ∀ x y : real, real_mul x y = real_of_num 1 ==> x = real_inv y
  #|thm REAL_RINV_UNIQ = |- ∀ x y : real, real_mul x y = real_of_num 1 ==> y = real_inv x
  #|thm REAL_NEG_INV = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_neg (real_inv x) = real_inv (real_neg x)
  #|thm REAL_INV_1OVER = |- ∀ x : real, real_inv x = real_div (real_of_num 1) x
  #|thm REAL = |- ∀ n : num, real_of_num (SUC n) = real_add (real_of_num n) (real_of_num 1)
  #|thm REAL_POS = |- ∀ n : num, real_le (real_of_num 0) (real_of_num n)
  #|thm REAL_LE = |- ∀ m n : num, real_le (real_of_num m) (real_of_num n) <=> m <= n
  #|thm REAL_LT = |- ∀ m n : num, real_lt (real_of_num m) (real_of_num n) <=> m < n
  #|thm REAL_INJ = |- ∀ m n : num, real_of_num m = real_of_num n <=> m = n
  #|thm REAL_ADD = |- ∀ m n : num, real_add (real_of_num m) (real_of_num n) = real_of_num (m + n)
  #|thm REAL_MUL = |- ∀ m n : num, real_mul (real_of_num m) (real_of_num n) = real_of_num (m * n)
  #|thm REAL_INV1 = |- real_inv (real_of_num 1) = real_of_num 1
  #|thm REAL_DIV_LZERO = |- ∀ x : real, real_div (real_of_num 0) x = real_of_num 0
  #|thm REAL_LT_NZ = |- ∀ n : num, ¬(real_of_num n = real_of_num 0) <=> real_lt (real_of_num 0) (real_of_num n)
  #|thm REAL_NZ_IMP_LT = |- ∀ n : num, ¬(n = 0) ==> real_lt (real_of_num 0) (real_of_num n)
  #|thm REAL_LT_RDIV_0 = |- ∀ y z : real, real_lt (real_of_num 0) z ==> (real_lt (real_of_num 0) (real_div y z) <=> real_lt (real_of_num 0) y)
  #|thm REAL_LT_RDIV = |- ∀ x y z : real, real_lt (real_of_num 0) z ==> (real_lt (real_div x z) (real_div y z) <=> real_lt x y)
  #|thm REAL_LT_FRACTION_0 = |- ∀ n : num, ∀ d : real, ¬(n = 0) ==> (real_lt (real_of_num 0) (real_div d (real_of_num n)) <=> real_lt (real_of_num 0) d)
  #|thm REAL_LT_MULTIPLE = |- ∀ n : num, ∀ d : real, 1 < n ==> (real_lt d (real_mul (real_of_num n) d) <=> real_lt (real_of_num 0) d)
  #|thm REAL_LT_FRACTION = |- ∀ n : num, ∀ d : real, 1 < n ==> (real_lt (real_div d (real_of_num n)) d <=> real_lt (real_of_num 0) d)
  #|thm REAL_LT_HALF1 = |- ∀ d : real, real_lt (real_of_num 0) (real_div d (real_of_num 2)) <=> real_lt (real_of_num 0) d
  #|thm REAL_LT_HALF2 = |- ∀ d : real, real_lt (real_div d (real_of_num 2)) d <=> real_lt (real_of_num 0) d
  #|thm REAL_DOUBLE = |- ∀ x : real, real_add x x = real_mul (real_of_num 2) x
  #|thm REAL_HALF_DOUBLE = |- ∀ x : real, real_add (real_div x (real_of_num 2)) (real_div x (real_of_num 2)) = x
  #|thm REAL_SUB_SUB = |- ∀ x y : real, real_sub (real_sub x y) x = real_neg y
  #|thm REAL_LT_ADD_SUB = |- ∀ x y z : real, real_lt (real_add x y) z <=> real_lt x (real_sub z y)
  #|thm REAL_LT_SUB_RADD = |- ∀ x y z : real, real_lt (real_sub x y) z <=> real_lt x (real_add z y)
  #|thm REAL_LT_SUB_LADD = |- ∀ x y z : real, real_lt x (real_sub y z) <=> real_lt (real_add x z) y
  #|thm REAL_LE_SUB_LADD = |- ∀ x y z : real, real_le x (real_sub y z) <=> real_le (real_add x z) y
  #|thm REAL_LE_SUB_RADD = |- ∀ x y z : real, real_le (real_sub x y) z <=> real_le x (real_add z y)
  #|thm REAL_LT_NEG2 = |- ∀ x y : real, real_lt (real_neg x) (real_neg y) <=> real_lt y x
  #|thm REAL_LE_NEG2 = |- ∀ x y : real, real_le (real_neg x) (real_neg y) <=> real_le y x
  #|thm REAL_SUB_LZERO = |- ∀ x : real, real_sub (real_of_num 0) x = real_neg x
  #|thm REAL_SUB_RZERO = |- ∀ x : real, real_sub x (real_of_num 0) = x
  #|thm REAL_LTE_ADD2 = |- ∀ w x y z : real, real_lt w x ∧ real_le y z ==> real_lt (real_add w y) (real_add x z)
  #|thm REAL_LTE_ADD = |- ∀ x y : real, real_lt (real_of_num 0) x ∧ real_le (real_of_num 0) y ==> real_lt (real_of_num 0) (real_add x y)
  #|thm REAL_LT_MUL2_ALT = |- ∀ x1 x2 y1 y2 : real, real_le (real_of_num 0) x1 ∧ real_le (real_of_num 0) y1 ∧ real_lt x1 x2 ∧ real_lt y1 y2 ==> real_lt (real_mul x1 y1) (real_mul x2 y2)
  #|thm REAL_SUB_LNEG = |- ∀ x y : real, real_sub (real_neg x) y = real_neg (real_add x y)
  #|thm REAL_SUB_RNEG = |- ∀ x y : real, real_sub x (real_neg y) = real_add x y
  #|thm REAL_SUB_NEG2 = |- ∀ x y : real, real_sub (real_neg x) (real_neg y) = real_sub y x
  #|thm REAL_SUB_TRIANGLE = |- ∀ a b c : real, real_add (real_sub a b) (real_sub b c) = real_sub a c
  #|thm REAL_INV_MUL_WEAK = |- ∀ x y : real, ¬(x = real_of_num 0) ∧ ¬(y = real_of_num 0) ==> real_inv (real_mul x y) = real_mul (real_inv x) (real_inv y)
  #|thm REAL_LE_LMUL_LOCAL = |- ∀ x y z : real, real_lt (real_of_num 0) x ==> (real_le (real_mul x y) (real_mul x z) <=> real_le y z)
  #|thm REAL_LE_RMUL_EQ = |- ∀ x y z : real, real_lt (real_of_num 0) z ==> (real_le (real_mul x z) (real_mul y z) <=> real_le x y)
  #|thm REAL_SUB_INV2 = |- ∀ x y : real, ¬(x = real_of_num 0) ∧ ¬(y = real_of_num 0) ==> real_sub (real_inv x) (real_inv y) = real_div (real_sub y x) (real_mul x y)
  #|thm REAL_SUB_SUB2 = |- ∀ x y : real, real_sub x (real_sub x y) = y
  #|thm REAL_MEAN = |- ∀ x y : real, real_lt x y ==> (∃ z : real, real_lt x z ∧ real_lt z y)
  #|thm REAL_EQ_LMUL2 = |- ∀ x y z : real, ¬(x = real_of_num 0) ==> (y = z <=> real_mul x y = real_mul x z)
  #|thm REAL_LE_MUL2V = |- ∀ x1 x2 y1 y2 : real, real_le (real_of_num 0) x1 ∧ real_le (real_of_num 0) y1 ∧ real_le x1 x2 ∧ real_le y1 y2 ==> real_le (real_mul x1 y1) (real_mul x2 y2)
  #|thm REAL_LE_LDIV = |- ∀ x y z : real, real_lt (real_of_num 0) x ∧ real_le y (real_mul z x) ==> real_le (real_div y x) z
  #|thm REAL_LE_RDIV = |- ∀ x y z : real, real_lt (real_of_num 0) x ∧ real_le (real_mul y x) z ==> real_le y (real_div z x)
  #|thm REAL_LT_1 = |- ∀ x y : real, real_le (real_of_num 0) x ∧ real_lt x y ==> real_lt (real_div x y) (real_of_num 1)
  #|thm REAL_LE_LMUL_IMP = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le y z ==> real_le (real_mul x y) (real_mul x z)
  #|thm REAL_LE_RMUL_IMP = |- ∀ x y z : real, real_le (real_of_num 0) x ∧ real_le y z ==> real_le (real_mul y x) (real_mul z x)
  #|thm REAL_INV_LT1 = |- ∀ x : real, real_lt (real_of_num 0) x ∧ real_lt x (real_of_num 1) ==> real_lt (real_of_num 1) (real_inv x)
  #|thm REAL_LT_IMP_NZ = |- ∀ x : real, real_lt (real_of_num 0) x ==> ¬(x = real_of_num 0)
  #|thm REAL_EQ_RMUL_IMP = |- ∀ x y z : real, ¬(z = real_of_num 0) ∧ real_mul x z = real_mul y z ==> x = y
  #|thm REAL_EQ_LMUL_IMP = |- ∀ x y z : real, ¬(x = real_of_num 0) ∧ real_mul x y = real_mul x z ==> y = z
  #|thm REAL_FACT_NZ = |- ∀ n : num, ¬(real_of_num (FACT n) = real_of_num 0)
  #|thm REAL_POSSQ = |- ∀ x : real, real_lt (real_of_num 0) (real_mul x x) <=> ¬(x = real_of_num 0)
  #|thm REAL_SUMSQ = |- ∀ x y : real, real_add (real_mul x x) (real_mul y y) = real_of_num 0 <=> x = real_of_num 0 ∧ y = real_of_num 0
  #|thm REAL_EQ_NEG = |- ∀ x y : real, real_neg x = real_neg y <=> x = y
  #|thm REAL_DIV_MUL2 = |- ∀ x z : real, ¬(x = real_of_num 0) ∧ ¬(z = real_of_num 0) ==> (∀ y : real, real_div y z = real_div (real_mul x y) (real_mul x z))
  #|thm REAL_MIDDLE1 = |- ∀ a b : real, real_le a b ==> real_le a (real_div (real_add a b) (real_of_num 2))
  #|thm REAL_MIDDLE2 = |- ∀ a b : real, real_le a b ==> real_le (real_div (real_add a b) (real_of_num 2)) b
  #|thm ABS_ZERO = |- ∀ x : real, real_abs x = real_of_num 0 <=> x = real_of_num 0
  #|thm ABS_0 = |- real_abs (real_of_num 0) = real_of_num 0
  #|thm ABS_1 = |- real_abs (real_of_num 1) = real_of_num 1
  #|thm ABS_NEG = |- ∀ x : real, real_abs (real_neg x) = real_abs x
  #|thm ABS_TRIANGLE = |- ∀ x y : real, real_le (real_abs (real_add x y)) (real_add (real_abs x) (real_abs y))
  #|thm ABS_POS = |- ∀ x : real, real_le (real_of_num 0) (real_abs x)
  #|thm ABS_MUL = |- ∀ x y : real, real_abs (real_mul x y) = real_mul (real_abs x) (real_abs y)
  #|thm ABS_LT_MUL2 = |- ∀ w x y z : real, real_lt (real_abs w) y ∧ real_lt (real_abs x) z ==> real_lt (real_abs (real_mul w x)) (real_mul y z)
  #|thm ABS_SUB = |- ∀ x y : real, real_abs (real_sub x y) = real_abs (real_sub y x)
  #|thm ABS_NZ = |- ∀ x : real, ¬(x = real_of_num 0) <=> real_lt (real_of_num 0) (real_abs x)
  #|thm ABS_INV = |- ∀ x : real, ¬(x = real_of_num 0) ==> real_abs (real_inv x) = real_inv (real_abs x)
  #|thm ABS_ABS = |- ∀ x : real, real_abs (real_abs x) = real_abs x
  #|thm ABS_LE = |- ∀ x : real, real_le x (real_abs x)
  #|thm ABS_REFL = |- ∀ x : real, real_abs x = x <=> real_le (real_of_num 0) x
  #|thm ABS_N = |- ∀ n : num, real_abs (real_of_num n) = real_of_num n
  #|thm ABS_BETWEEN = |- ∀ x y d : real, real_lt (real_of_num 0) d ∧ real_lt (real_sub x d) y ∧ real_lt y (real_add x d) <=> real_lt (real_abs (real_sub y x)) d
  #|thm ABS_BOUND = |- ∀ x y d : real, real_lt (real_abs (real_sub x y)) d ==> real_lt y (real_add x d)
  #|thm ABS_STILLNZ = |- ∀ x y : real, real_lt (real_abs (real_sub x y)) (real_abs y) ==> ¬(x = real_of_num 0)
  #|thm ABS_CASES = |- ∀ x : real, x = real_of_num 0 ∨ real_lt (real_of_num 0) (real_abs x)
  #|thm ABS_BETWEEN1 = |- ∀ x y z : real, real_lt x z ∧ real_lt (real_abs (real_sub y x)) (real_sub z x) ==> real_lt y z
  #|thm ABS_SIGN = |- ∀ x y : real, real_lt (real_abs (real_sub x y)) y ==> real_lt (real_of_num 0) x
  #|thm ABS_SIGN2 = |- ∀ x y : real, real_lt (real_abs (real_sub x y)) (real_neg y) ==> real_lt x (real_of_num 0)
  #|thm ABS_DIV = |- ∀ y : real, ¬(y = real_of_num 0) ==> (∀ x : real, real_abs (real_div x y) = real_div (real_abs x) (real_abs y))
  #|thm ABS_CIRCLE = |- ∀ x y h : real, real_lt (real_abs h) (real_sub (real_abs y) (real_abs x)) ==> real_lt (real_abs (real_add x h)) (real_abs y)
  #|thm REAL_SUB_ABS = |- ∀ x y : real, real_le (real_sub (real_abs x) (real_abs y)) (real_abs (real_sub x y))
  #|thm ABS_SUB_ABS = |- ∀ x y : real, real_le (real_abs (real_sub (real_abs x) (real_abs y))) (real_abs (real_sub x y))
  #|thm ABS_BETWEEN2 = |- ∀ x0 x y0 y : real, real_lt x0 y0 ∧ real_lt (real_abs (real_sub x x0)) (real_div (real_sub y0 x0) (real_of_num 2)) ∧ real_lt (real_abs (real_sub y y0)) (real_div (real_sub y0 x0) (real_of_num 2)) ==> real_lt x y
  #|thm ABS_BOUNDS = |- ∀ x k : real, real_le (real_abs x) k <=> real_le (real_neg k) x ∧ real_le x k
  #|thm pow = [x : real] |- real_pow x 0 = real_of_num 1 ∧ (∀ n : num, real_pow x (SUC n) = real_mul x (real_pow x n))
  #|thm POW_0 = |- ∀ n : num, real_pow (real_of_num 0) (SUC n) = real_of_num 0
  #|thm POW_NZ = |- ∀ c : real, ∀ n : num, ¬(c = real_of_num 0) ==> ¬(real_pow c n = real_of_num 0)
  #|thm POW_INV = |- ∀ c : real, ∀ n : num, ¬(c = real_of_num 0) ==> real_inv (real_pow c n) = real_pow (real_inv c) n
  #|thm POW_ABS = |- ∀ c : real, ∀ n : num, real_pow (real_abs c) n = real_abs (real_pow c n)
  #|thm POW_PLUS1 = |- ∀ e : real, ∀ n : num, real_lt (real_of_num 0) e ==> real_le (real_add (real_of_num 1) (real_mul (real_of_num n) e)) (real_pow (real_add (real_of_num 1) e) n)
  #|thm POW_ADD = |- ∀ c : real, ∀ m n : num, real_pow c (m + n) = real_mul (real_pow c m) (real_pow c n)
  #|thm POW_1 = |- ∀ x : real, real_pow x 1 = x
  #|thm POW_2 = |- ∀ x : real, real_pow x 2 = real_mul x x
  #|thm POW_POS = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ==> real_le (real_of_num 0) (real_pow x n)
  #|thm POW_LE = |- ∀ n : num, ∀ x y : real, real_le (real_of_num 0) x ∧ real_le x y ==> real_le (real_pow x n) (real_pow y n)
  #|thm POW_M1 = |- ∀ n : num, real_abs (real_pow (real_neg (real_of_num 1)) n) = real_of_num 1
  #|thm POW_MUL = |- ∀ n : num, ∀ x y : real, real_pow (real_mul x y) n = real_mul (real_pow x n) (real_pow y n)
  #|thm REAL_LE_SQUARE_POW = |- ∀ x : real, real_le (real_of_num 0) (real_pow x 2)
  #|thm ABS_POW2 = |- ∀ x : real, real_abs (real_pow x 2) = real_pow x 2
  #|thm REAL_LE1_POW2 = |- ∀ x : real, real_le (real_of_num 1) x ==> real_le (real_of_num 1) (real_pow x 2)
  #|thm REAL_LT1_POW2 = |- ∀ x : real, real_lt (real_of_num 1) x ==> real_lt (real_of_num 1) (real_pow x 2)
  #|thm POW_POS_LT = |- ∀ x : real, ∀ n : num, real_lt (real_of_num 0) x ==> real_lt (real_of_num 0) (real_pow x (SUC n))
  #|thm POW_2_LE1 = |- ∀ n : num, real_le (real_of_num 1) (real_pow (real_of_num 2) n)
  #|thm POW_2_LT = |- ∀ n : num, real_lt (real_of_num n) (real_pow (real_of_num 2) n)
  #|thm POW_MINUS1 = |- ∀ n : num, real_pow (real_neg (real_of_num 1)) (2 * n) = real_of_num 1
  #|thm REAL_SUP_EXISTS = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_lt x z) ==> (∃ s : real, ∀ y : real, (∃ x : real, P x ∧ real_lt y x) <=> real_lt y s)
  #|thm sup_def = |- ∀ s : real -> bool, sup s = `@` (λ a : real, (∀ x : real, IN x s ==> real_le x a) ∧ (∀ b : real, (∀ x : real, IN x s ==> real_le x b) ==> real_le a b))
  #|thm sup = [P : real -> bool] |- sup P = `@` (λ s : real, ∀ y : real, (∃ x : real, P x ∧ real_lt y x) <=> real_lt y s)
  #|thm REAL_SUP = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_lt x z) ==> (∀ y : real, (∃ x : real, P x ∧ real_lt y x) <=> real_lt y (sup P))
  #|thm REAL_SUP_UBOUND = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_lt x z) ==> (∀ y : real, P y ==> real_le y (sup P))
  #|thm SETOK_LE_LT = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_le x z) <=> (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_lt x z)
  #|thm REAL_SUP_LE = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_le x z) ==> (∀ y : real, (∃ x : real, P x ∧ real_lt y x) <=> real_lt y (sup P))
  #|thm REAL_SUP_UBOUND_LE = |- ∀ P : real -> bool, (∃ x : real, P x) ∧ (∃ z : real, ∀ x : real, P x ==> real_le x z) ==> (∀ y : real, P y ==> real_le y (sup P))
  #|thm REAL_ARCH_SIMPLE = |- ∀ x : real, ∃ n : num, real_le x (real_of_num n)
  #|thm REAL_ARCH = |- ∀ x : real, real_lt (real_of_num 0) x ==> (∀ y : real, ∃ n : num, real_lt y (real_mul (real_of_num n) x))
  #|thm REAL_ARCH_LEAST = |- ∀ y : real, real_lt (real_of_num 0) y ==> (∀ x : real, real_le (real_of_num 0) x ==> (∃ n : num, real_le (real_mul (real_of_num n) y) x ∧ real_lt x (real_mul (real_of_num (SUC n)) y)))
  #|thm REAL_POW_LBOUND = |- ∀ x : real, ∀ n : num, real_le (real_of_num 0) x ==> real_le (real_add (real_of_num 1) (real_mul (real_of_num n) x)) (real_pow (real_add (real_of_num 1) x) n)
  #|thm REAL_ARCH_POW = |- ∀ x y : real, real_lt (real_of_num 1) x ==> (∃ n : num, real_lt y (real_pow x n))
  #|thm REAL_ARCH_POW2 = |- ∀ x : real, ∃ n : num, real_lt x (real_pow (real_of_num 2) n)
  #|thm sum_EXISTS = |- ∃ sum : prod(num, num) -> (num -> real) -> real, (∀ f : num -> real, ∀ n : num, sum (n, 0) f = real_of_num 0) ∧ (∀ f : num -> real, ∀ m n : num, sum (n, SUC m) f = real_add (sum (n, m) f) (f (n + m)))
  #|thm sum_DEF = |- (∀ f : num -> real, ∀ n : num, psum (n, 0) f = real_of_num 0) ∧ (∀ f : num -> real, ∀ m n : num, psum (n, SUC m) f = real_add (psum (n, m) f) (f (n + m)))
  #|thm sum = [f : num -> real, n : num, m : num] |- psum (n, 0) f = real_of_num 0 ∧ psum (n, SUC m) f = real_add (psum (n, m) f) (f (n + m))
  #|thm PSUM_SUM = |- ∀ f : num -> real, ∀ m n : num, psum (m, n) f = sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (m <= i ∧ i < m + n) i)) f
  #|thm PSUM_SUM_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, ¬(m = 0 ∧ n = 0) ==> psum (m, n) f = sum (`..` m (m + n - 1)) f
  #|thm SUM_TWO = |- ∀ f : num -> real, ∀ n p : num, real_add (psum (0, n) f) (psum (n, p) f) = psum (0, n + p) f
  #|thm SUM_DIFF = |- ∀ f : num -> real, ∀ m n : num, psum (m, n) f = real_sub (psum (0, m + n) f) (psum (0, m) f)
  #|thm ABS_SUM = |- ∀ f : num -> real, ∀ m n : num, real_le (real_abs (psum (m, n) f)) (psum (m, n) (λ n : num, real_abs (f n)))
  #|thm SUM_LE = |- ∀ f g : num -> real, ∀ m n : num, (∀ r : num, m <= r ∧ r < n + m ==> real_le (f r) (g r)) ==> real_le (psum (m, n) f) (psum (m, n) g)
  #|thm SUM_EQ = |- ∀ f g : num -> real, ∀ m n : num, (∀ r : num, m <= r ∧ r < n + m ==> f r = g r) ==> psum (m, n) f = psum (m, n) g
  #|thm SUM_POS = |- ∀ f : num -> real, (∀ n : num, real_le (real_of_num 0) (f n)) ==> (∀ m n : num, real_le (real_of_num 0) (psum (m, n) f))
  #|thm SUM_POS_GEN = |- ∀ f : num -> real, ∀ m n : num, (∀ n : num, m <= n ==> real_le (real_of_num 0) (f n)) ==> real_le (real_of_num 0) (psum (m, n) f)
  #|thm SUM_ABS = |- ∀ f : num -> real, ∀ m n : num, real_abs (psum (m, n) (λ m : num, real_abs (f m))) = psum (m, n) (λ m : num, real_abs (f m))
  #|thm SUM_ABS_LE = |- ∀ f : num -> real, ∀ m n : num, real_le (real_abs (psum (m, n) f)) (psum (m, n) (λ n : num, real_abs (f n)))
  #|thm SUM_ZERO = |- ∀ f : num -> real, ∀ N : num, (∀ n : num, n >= N ==> f n = real_of_num 0) ==> (∀ m n : num, m >= N ==> psum (m, n) f = real_of_num 0)
  #|thm SUM_ADD = |- ∀ f g : num -> real, ∀ m n : num, psum (m, n) (λ n : num, real_add (f n) (g n)) = real_add (psum (m, n) f) (psum (m, n) g)
  #|thm SUM_CMUL = |- ∀ f : num -> real, ∀ c : real, ∀ m n : num, psum (m, n) (λ n : num, real_mul c (f n)) = real_mul c (psum (m, n) f)
  #|thm SUM_NEG = |- ∀ f : num -> real, ∀ n d : num, psum (n, d) (λ n : num, real_neg (f n)) = real_neg (psum (n, d) f)
  #|thm SUM_SUB = |- ∀ f g : num -> real, ∀ m n : num, psum (m, n) (λ n : num, real_sub (f n) (g n)) = real_sub (psum (m, n) f) (psum (m, n) g)
  #|thm SUM_SUBST = |- ∀ f g : num -> real, ∀ m n : num, (∀ p : num, m <= p ∧ p < m + n ==> f p = g p) ==> psum (m, n) f = psum (m, n) g
  #|thm SUM_NSUB = |- ∀ n : num, ∀ f : num -> real, ∀ c : real, real_sub (psum (0, n) f) (real_mul (real_of_num n) c) = psum (0, n) (λ p : num, real_sub (f p) c)
  #|thm SUM_BOUND = |- ∀ f : num -> real, ∀ K : real, ∀ m n : num, (∀ p : num, m <= p ∧ p < m + n ==> real_le (f p) K) ==> real_le (psum (m, n) f) (real_mul (real_of_num n) K)
  #|thm SUM_GROUP = |- ∀ n k : num, ∀ f : num -> real, psum (0, n) (λ m : num, psum (m * k, k) f) = psum (0, n * k) f
  #|thm SUM_1 = |- ∀ f : num -> real, ∀ n : num, psum (n, 1) f = f n
  #|thm SUM_2 = |- ∀ f : num -> real, ∀ n : num, psum (n, 2) f = real_add (f n) (f (n + 1))
  #|thm SUM_OFFSET = |- ∀ f : num -> real, ∀ n k : num, psum (0, n) (λ m : num, f (m + k)) = real_sub (psum (0, n + k) f) (psum (0, k) f)
  #|thm SUM_REINDEX = |- ∀ f : num -> real, ∀ m k n : num, psum (m + k, n) f = psum (m, n) (λ r : num, f (r + k))
  #|thm SUM_0 = |- ∀ m n : num, psum (m, n) (λ r : num, real_of_num 0) = real_of_num 0
  #|thm SUM_CANCEL = |- ∀ f : num -> real, ∀ n d : num, psum (n, d) (λ n : num, real_sub (f (SUC n)) (f n)) = real_sub (f (n + d)) (f n)
  #|thm SUM_HORNER = |- ∀ f : num -> real, ∀ n : num, ∀ x : real, psum (0, SUC n) (λ i : num, real_mul (f i) (real_pow x i)) = real_add (f 0) (real_mul x (psum (0, n) (λ i : num, real_mul (f (SUC i)) (real_pow x i))))
  #|thm SUM_CONST = |- ∀ c : real, ∀ n : num, psum (0, n) (λ m : num, c) = real_mul (real_of_num n) c
  #|thm SUM_SPLIT = [m : num] |- ∀ f : num -> real, ∀ n p : num, real_add (psum (m, n) f) (psum (m + n, p) f) = psum (m, n + p) f
  #|thm SUM_SWAP = |- ∀ f : num -> num -> real, ∀ m1 n1 m2 n2 : num, psum (m1, n1) (λ a : num, psum (m2, n2) (λ b : num, f a b)) = psum (m2, n2) (λ b : num, psum (m1, n1) (λ a : num, f a b))
  #|thm SUM_EQ_0 = [m : num, n : num, f : num -> real] |- (∀ r : num, m <= r ∧ r < m + n ==> f r = real_of_num 0) ==> psum (m, n) f = real_of_num 0
  #|thm SUM_MORETERMS_EQ = [f : num -> real] |- ∀ m n p : num, n <= p ∧ (∀ r : num, m + n <= r ∧ r < m + p ==> f r = real_of_num 0) ==> psum (m, p) f = psum (m, n) f
  #|thm SUM_DIFFERENCES_EQ = [f : num -> real, g : num -> real] |- ∀ m n p : num, n <= p ∧ (∀ r : num, m + n <= r ∧ r < m + p ==> f r = g r) ==> real_sub (psum (m, p) f) (psum (m, n) f) = real_sub (psum (m, p) g) (psum (m, n) g)
  #|thm re_Union = |- ∀ S : ('A -> bool) -> bool, re_Union S = (λ x : 'A, ∃ s : 'A -> bool, S s ∧ s x)
  #|thm re_union = |- ∀ P Q : 'A -> bool, re_union P Q = (λ x : 'A, P x ∨ Q x)
  #|thm re_intersect = |- ∀ P Q : 'A -> bool, re_intersect P Q = (λ x : 'A, P x ∧ Q x)
  #|thm re_null = |- re_null['A] = (λ x : 'A, F)
  #|thm re_universe = |- re_universe['A] = (λ x : 'A, T)
  #|thm re_subset = |- ∀ P Q : 'A -> bool, re_subset P Q <=> (∀ x : 'A, P x ==> Q x)
  #|thm re_compl = |- ∀ S : 'A -> bool, re_compl S = (λ x : 'A, ¬S x)
  #|thm SUBSETA_REFL = |- ∀ S : 'A -> bool, re_subset S S
  #|thm COMPL_MEM = |- ∀ S : 'A -> bool, ∀ x : 'A, S x <=> ¬re_compl S x
  #|thm SUBSETA_ANTISYM = |- ∀ P Q : 'A -> bool, re_subset P Q ∧ re_subset Q P <=> P = Q
  #|thm SUBSETA_TRANS = |- ∀ P Q R : 'A -> bool, re_subset P Q ∧ re_subset Q R ==> re_subset P R
  #|thm istopology = |- ∀ L : ('A -> bool) -> bool, istopology L <=> L re_null['A] ∧ L re_universe['A] ∧ (∀ a b : 'A -> bool, L a ∧ L b ==> L (re_intersect a b)) ∧ (∀ P : ('A -> bool) -> bool, re_subset P L ==> L (re_Union P))
  #|thm topology_tybij = |- (∀ a : topology('A), topology (open a) = a) ∧ (∀ r : ('A -> bool) -> bool, istopology r <=> open (topology r) = r)
  #|thm TOPOLOGY = |- ∀ L : topology('A), open L re_null['A] ∧ open L re_universe['A] ∧ (∀ x y : 'A -> bool, open L x ∧ open L y ==> open L (re_intersect x y)) ∧ (∀ P : ('A -> bool) -> bool, re_subset P (open L) ==> open L (re_Union P))
  #|thm TOPOLOGY_UNION = |- ∀ L : topology('A), ∀ P : ('A -> bool) -> bool, re_subset P (open L) ==> open L (re_Union P)
  #|thm neigh = |- ∀ top : topology('A), ∀ N : 'A -> bool, ∀ x : 'A, neigh top (N, x) <=> (∃ P : 'A -> bool, open top P ∧ re_subset P N ∧ P x)
  #|thm OPEN_OWN_NEIGH = |- ∀ S : 'A -> bool, ∀ top : topology('A), ∀ x : 'A, open top S ∧ S x ==> neigh top (S, x)
  #|thm OPEN_UNOPEN = |- ∀ S : 'A -> bool, ∀ top : topology('A), open top S <=> re_Union (λ P : 'A -> bool, open top P ∧ re_subset P S) = S
  #|thm OPEN_SUBOPEN = |- ∀ S : 'A -> bool, ∀ top : topology('A), open top S <=> (∀ x : 'A, S x ==> (∃ P : 'A -> bool, P x ∧ open top P ∧ re_subset P S))
  #|thm OPEN_NEIGH = |- ∀ S : 'A -> bool, ∀ top : topology('A), open top S <=> (∀ x : 'A, S x ==> (∃ N : 'A -> bool, neigh top (N, x) ∧ re_subset N S))
  #|thm closed = |- ∀ L : topology('A), ∀ S : 'A -> bool, closed L S <=> open L (re_compl S)
  #|thm limpt = |- ∀ top : topology('A), ∀ x : 'A, ∀ S : 'A -> bool, limpt top x S <=> (∀ N : 'A -> bool, neigh top (N, x) ==> (∃ y : 'A, ¬(x = y) ∧ S y ∧ N y))
  #|thm CLOSED_LIMPT = |- ∀ top : topology('A), ∀ S : 'A -> bool, closed top S <=> (∀ x : 'A, limpt top x S ==> S x)
  #|thm ismet = |- ∀ m : prod('A, 'A) -> real, ismet m <=> (∀ x y : 'A, m (x, y) = real_of_num 0 <=> x = y) ∧ (∀ x y z : 'A, real_le (m (y, z)) (real_add (m (x, y)) (m (x, z))))
  #|thm metric_tybij = |- (∀ a : metric('A), metric (mdist a) = a) ∧ (∀ r : prod('A, 'A) -> real, ismet r <=> mdist (metric r) = r)
  #|thm METRIC_ISMET = |- ∀ m : metric('A), ismet (mdist m)
  #|thm METRIC_ZERO = |- ∀ m : metric('A), ∀ x y : 'A, mdist m (x, y) = real_of_num 0 <=> x = y
  #|thm METRIC_SAME = |- ∀ m : metric('A), ∀ x : 'A, mdist m (x, x) = real_of_num 0
  #|thm METRIC_POS = |- ∀ m : metric('A), ∀ x y : 'A, real_le (real_of_num 0) (mdist m (x, y))
  #|thm METRIC_SYM = |- ∀ m : metric('A), ∀ x y : 'A, mdist m (x, y) = mdist m (y, x)
  #|thm METRIC_TRIANGLE = |- ∀ m : metric('A), ∀ x y z : 'A, real_le (mdist m (x, z)) (real_add (mdist m (x, y)) (mdist m (y, z)))
  #|thm METRIC_NZ = |- ∀ m : metric('A), ∀ x y : 'A, ¬(x = y) ==> real_lt (real_of_num 0) (mdist m (x, y))
  #|thm mtop = |- ∀ m : metric('A), mtop m = topology (λ S : 'A -> bool, ∀ x : 'A, S x ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ y : 'A, real_lt (mdist m (x, y)) e ==> S y)))
  #|thm mtop_istopology = |- ∀ m : metric('A), istopology (λ S : 'A -> bool, ∀ x : 'A, S x ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ y : 'A, real_lt (mdist m (x, y)) e ==> S y)))
  #|thm MTOP_OPEN = [S : 'A -> bool] |- ∀ m : metric('A), open (mtop m) S <=> (∀ x : 'A, S x ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ y : 'A, real_lt (mdist m (x, y)) e ==> S y)))
  #|thm ball = |- ∀ m : metric('A), ∀ x : 'A, ∀ e : real, ball m (x, e) = (λ y : 'A, real_lt (mdist m (x, y)) e)
  #|thm BALL_OPEN = |- ∀ m : metric('A), ∀ x : 'A, ∀ e : real, real_lt (real_of_num 0) e ==> open (mtop m) (ball m (x, e))
  #|thm BALL_NEIGH = |- ∀ m : metric('A), ∀ x : 'A, ∀ e : real, real_lt (real_of_num 0) e ==> neigh (mtop m) (ball m (x, e), x)
  #|thm MTOP_LIMPT = |- ∀ m : metric('A), ∀ x : 'A, ∀ S : 'A -> bool, limpt (mtop m) x S <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ y : 'A, ¬(x = y) ∧ S y ∧ real_lt (mdist m (x, y)) e))
  #|thm ISMET_R1 = |- ismet (GABS (λ f : prod(real, real) -> real, ∀ x y : real, GEQ (f (x, y)) (real_abs (real_sub y x))))
  #|thm mr1 = |- mr1 = metric (GABS (λ f : prod(real, real) -> real, ∀ x y : real, GEQ (f (x, y)) (real_abs (real_sub y x))))
  #|thm MR1_DEF = |- ∀ x y : real, mdist mr1 (x, y) = real_abs (real_sub y x)
  #|thm MR1_ADD = |- ∀ x d : real, mdist mr1 (x, real_add x d) = real_abs d
  #|thm MR1_SUB = |- ∀ x d : real, mdist mr1 (x, real_sub x d) = real_abs d
  #|thm MR1_ADD_LE = |- ∀ x d : real, real_le (real_of_num 0) d ==> mdist mr1 (x, real_add x d) = d
  #|thm MR1_SUB_LE = |- ∀ x d : real, real_le (real_of_num 0) d ==> mdist mr1 (x, real_sub x d) = d
  #|thm MR1_ADD_LT = |- ∀ x d : real, real_lt (real_of_num 0) d ==> mdist mr1 (x, real_add x d) = d
  #|thm MR1_SUB_LT = |- ∀ x d : real, real_lt (real_of_num 0) d ==> mdist mr1 (x, real_sub x d) = d
  #|thm MR1_BETWEEN1 = |- ∀ x y z : real, real_lt x z ∧ real_lt (mdist mr1 (x, y)) (real_sub z x) ==> real_lt y z
  #|thm MR1_LIMPT = |- ∀ x : real, limpt (mtop mr1) x re_universe[real]
  #|thm dorder = |- ∀ g : 'A -> 'A -> bool, dorder g <=> (∀ x y : 'A, g x x ∧ g y y ==> (∃ z : 'A, g z z ∧ (∀ w : 'A, g w z ==> g w x ∧ g w y)))
  #|thm tends = |- ∀ top : topology('A), ∀ l : 'A, ∀ g : 'B -> 'B -> bool, ∀ s : 'B -> 'A, tends s l (top, g) <=> (∀ N : 'A -> bool, neigh top (N, l) ==> (∃ n : 'B, g n n ∧ (∀ m : 'B, g m n ==> N (s m))))
  #|thm bounded = |- ∀ g : 'B -> 'B -> bool, ∀ m : metric('A), ∀ f : 'B -> 'A, bounded (m, g) f <=> (∃ k : real, ∃ x : 'A, ∃ N : 'B, g N N ∧ (∀ n : 'B, g n N ==> real_lt (mdist m (f n, x)) k))
  #|thm tendsto = |- ∀ y : 'A, ∀ m : metric('A), ∀ x z : 'A, tendsto (m, x) y z <=> real_lt (real_of_num 0) (mdist m (x, y)) ∧ real_le (mdist m (x, y)) (mdist m (x, z))
  #|thm DORDER_LEMMA = |- ∀ g : 'A -> 'A -> bool, dorder g ==> (∀ P Q : 'A -> bool, (∃ n : 'A, g n n ∧ (∀ m : 'A, g m n ==> P m)) ∧ (∃ n : 'A, g n n ∧ (∀ m : 'A, g m n ==> Q m)) ==> (∃ n : 'A, g n n ∧ (∀ m : 'A, g m n ==> P m ∧ Q m)))
  #|thm DORDER_NGE = |- dorder `>=`
  #|thm DORDER_TENDSTO = |- ∀ m : metric('A), ∀ x : 'A, dorder (tendsto (m, x))
  #|thm MTOP_TENDS = |- ∀ d : metric('A), ∀ g : 'B -> 'B -> bool, ∀ x : 'B -> 'A, ∀ x0 : 'A, tends x x0 (mtop d, g) <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ n : 'B, g n n ∧ (∀ m : 'B, g m n ==> real_lt (mdist d (x m, x0)) e)))
  #|thm MTOP_TENDS_UNIQ = [x : 'B -> 'A, x0 : 'A, x1 : 'A] |- ∀ g : 'B -> 'B -> bool, ∀ d : metric('A), dorder g ==> tends x x0 (mtop d, g) ∧ tends x x1 (mtop d, g) ==> x0 = x1
  #|thm SEQ_TENDS = |- ∀ d : metric('A), ∀ x : num -> 'A, ∀ x0 : 'A, tends x x0 (mtop d, `>=`) <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, n >= N ==> real_lt (mdist d (x n, x0)) e))
  #|thm LIM_TENDS = |- ∀ m1 : metric('A), ∀ m2 : metric('B), ∀ f : 'A -> 'B, ∀ x0 : 'A, ∀ y0 : 'B, limpt (mtop m1) x0 re_universe['A] ==> (tends f y0 (mtop m2, tendsto (m1, x0)) <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : 'A, real_lt (real_of_num 0) (mdist m1 (x, x0)) ∧ real_le (mdist m1 (x, x0)) d ==> real_lt (mdist m2 (f x, y0)) e))))
  #|thm LIM_TENDS2 = |- ∀ m1 : metric('A), ∀ m2 : metric('B), ∀ f : 'A -> 'B, ∀ x0 : 'A, ∀ y0 : 'B, limpt (mtop m1) x0 re_universe['A] ==> (tends f y0 (mtop m2, tendsto (m1, x0)) <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : 'A, real_lt (real_of_num 0) (mdist m1 (x, x0)) ∧ real_lt (mdist m1 (x, x0)) d ==> real_lt (mdist m2 (f x, y0)) e))))
  #|thm MR1_BOUNDED = |- ∀ g : 'A -> 'A -> bool, ∀ f : 'A -> real, bounded (mr1, g) f <=> (∃ k : real, ∃ N : 'A, g N N ∧ (∀ n : 'A, g n N ==> real_lt (real_abs (f n)) k))
  #|thm NET_NULL = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, tends x x0 (mtop mr1, g) <=> tends (λ n : 'A, real_sub (x n) x0) (real_of_num 0) (mtop mr1, g)
  #|thm NET_CONV_BOUNDED = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, tends x x0 (mtop mr1, g) ==> bounded (mr1, g) x
  #|thm NET_CONV_NZ = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, tends x x0 (mtop mr1, g) ∧ ¬(x0 = real_of_num 0) ==> (∃ N : 'A, g N N ∧ (∀ n : 'A, g n N ==> ¬(x n = real_of_num 0)))
  #|thm NET_CONV_IBOUNDED = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, tends x x0 (mtop mr1, g) ∧ ¬(x0 = real_of_num 0) ==> bounded (mr1, g) (λ n : 'A, real_inv (x n))
  #|thm NET_NULL_ADD = |- ∀ g : 'A -> 'A -> bool, dorder g ==> (∀ x y : 'A -> real, tends x (real_of_num 0) (mtop mr1, g) ∧ tends y (real_of_num 0) (mtop mr1, g) ==> tends (λ n : 'A, real_add (x n) (y n)) (real_of_num 0) (mtop mr1, g))
  #|thm NET_NULL_MUL = |- ∀ g : 'A -> 'A -> bool, dorder g ==> (∀ x y : 'A -> real, bounded (mr1, g) x ∧ tends y (real_of_num 0) (mtop mr1, g) ==> tends (λ n : 'A, real_mul (x n) (y n)) (real_of_num 0) (mtop mr1, g))
  #|thm NET_NULL_CMUL = |- ∀ g : 'A -> 'A -> bool, ∀ k : real, ∀ x : 'A -> real, tends x (real_of_num 0) (mtop mr1, g) ==> tends (λ n : 'A, real_mul k (x n)) (real_of_num 0) (mtop mr1, g)
  #|thm NET_ADD = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, ∀ y : 'A -> real, ∀ y0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ tends y y0 (mtop mr1, g) ==> tends (λ n : 'A, real_add (x n) (y n)) (real_add x0 y0) (mtop mr1, g)
  #|thm NET_NEG = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, dorder g ==> (tends x x0 (mtop mr1, g) <=> tends (λ n : 'A, real_neg (x n)) (real_neg x0) (mtop mr1, g))
  #|thm NET_SUB = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, ∀ y : 'A -> real, ∀ y0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ tends y y0 (mtop mr1, g) ==> tends (λ n : 'A, real_sub (x n) (y n)) (real_sub x0 y0) (mtop mr1, g)
  #|thm NET_MUL = |- ∀ g : 'A -> 'A -> bool, ∀ x y : 'A -> real, ∀ x0 y0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ tends y y0 (mtop mr1, g) ==> tends (λ n : 'A, real_mul (x n) (y n)) (real_mul x0 y0) (mtop mr1, g)
  #|thm NET_INV = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ ¬(x0 = real_of_num 0) ==> tends (λ n : 'A, real_inv (x n)) (real_inv x0) (mtop mr1, g)
  #|thm NET_DIV = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, ∀ y : 'A -> real, ∀ y0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ tends y y0 (mtop mr1, g) ∧ ¬(y0 = real_of_num 0) ==> tends (λ n : 'A, real_div (x n) (y n)) (real_div x0 y0) (mtop mr1, g)
  #|thm NET_ABS = [g : 'A -> 'A -> bool] |- ∀ x : 'A -> real, ∀ x0 : real, tends x x0 (mtop mr1, g) ==> tends (λ n : 'A, real_abs (x n)) (real_abs x0) (mtop mr1, g)
  #|thm NET_SUM = [f : num -> '?1 -> real, l : num -> real] |- ∀ g : '?1 -> '?1 -> bool, dorder g ∧ tends (λ x : '?1, real_of_num 0) (real_of_num 0) (mtop mr1, g) ==> (∀ m n : num, (∀ r : num, m <= r ∧ r < m + n ==> tends (f r) (l r) (mtop mr1, g)) ==> tends (λ x : '?1, psum (m, n) (λ r : num, f r x)) (psum (m, n) l) (mtop mr1, g))
  #|thm NET_LE = |- ∀ g : 'A -> 'A -> bool, ∀ x : 'A -> real, ∀ x0 : real, ∀ y : 'A -> real, ∀ y0 : real, dorder g ==> tends x x0 (mtop mr1, g) ∧ tends y y0 (mtop mr1, g) ∧ (∃ N : 'A, g N N ∧ (∀ n : 'A, g n N ==> real_le (x n) (y n))) ==> real_le x0 y0
  #|thm tends_num_real = |- ∀ x : num -> real, ∀ x0 : real, tends_num_real x x0 <=> tends x x0 (mtop mr1, `>=`)
  #|thm SEQ = |- ∀ x : num -> real, ∀ x0 : real, tends_num_real x x0 <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ n : num, n >= N ==> real_lt (real_abs (real_sub (x n) x0)) e))
  #|thm SEQ_CONST = |- ∀ k : real, tends_num_real (λ x : num, k) k
  #|thm SEQ_ADD = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, tends_num_real x x0 ∧ tends_num_real y y0 ==> tends_num_real (λ n : num, real_add (x n) (y n)) (real_add x0 y0)
  #|thm SEQ_MUL = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, tends_num_real x x0 ∧ tends_num_real y y0 ==> tends_num_real (λ n : num, real_mul (x n) (y n)) (real_mul x0 y0)
  #|thm SEQ_NEG = |- ∀ x : num -> real, ∀ x0 : real, tends_num_real x x0 <=> tends_num_real (λ n : num, real_neg (x n)) (real_neg x0)
  #|thm SEQ_INV = |- ∀ x : num -> real, ∀ x0 : real, tends_num_real x x0 ∧ ¬(x0 = real_of_num 0) ==> tends_num_real (λ n : num, real_inv (x n)) (real_inv x0)
  #|thm SEQ_SUB = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, tends_num_real x x0 ∧ tends_num_real y y0 ==> tends_num_real (λ n : num, real_sub (x n) (y n)) (real_sub x0 y0)
  #|thm SEQ_DIV = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, tends_num_real x x0 ∧ tends_num_real y y0 ∧ ¬(y0 = real_of_num 0) ==> tends_num_real (λ n : num, real_div (x n) (y n)) (real_div x0 y0)
  #|thm SEQ_UNIQ = |- ∀ x : num -> real, ∀ x1 x2 : real, tends_num_real x x1 ∧ tends_num_real x x2 ==> x1 = x2
  #|thm SEQ_NULL = |- ∀ s : num -> real, ∀ l : real, tends_num_real s l <=> tends_num_real (λ n : num, real_sub (s n) l) (real_of_num 0)
  #|thm SEQ_SUM = |- ∀ f : num -> num -> real, ∀ l : num -> real, ∀ m n : num, (∀ r : num, m <= r ∧ r < m + n ==> tends_num_real (f r) (l r)) ==> tends_num_real (λ k : num, psum (m, n) (λ r : num, f r k)) (psum (m, n) l)
  #|thm SEQ_TRANSFORM = |- ∀ s t : num -> real, ∀ l : real, ∀ N : num, (∀ n : num, N <= n ==> s n = t n) ∧ tends_num_real s l ==> tends_num_real t l
  #|thm convergent = |- ∀ f : num -> real, convergent f <=> (∃ l : real, tends_num_real f l)
  #|thm cauchy = |- ∀ f : num -> real, cauchy f <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ m n : num, m >= N ∧ n >= N ==> real_lt (real_abs (real_sub (f m) (f n))) e))
  #|thm lim = |- ∀ f : num -> real, lim f = `@` (λ l : real, tends_num_real f l)
  #|thm SEQ_LIM = |- ∀ f : num -> real, convergent f <=> tends_num_real f (lim f)
  #|thm subseq = |- ∀ f : num -> num, subseq f <=> (∀ m n : num, m < n ==> f m < f n)
  #|thm SUBSEQ_SUC = |- ∀ f : num -> num, subseq f <=> (∀ n : num, f n < f (SUC n))
  #|thm mono = |- ∀ f : num -> real, mono f <=> (∀ m n : num, m <= n ==> real_le (f m) (f n)) ∨ (∀ m n : num, m <= n ==> real_ge (f m) (f n))
  #|thm MONO_SUC = |- ∀ f : num -> real, mono f <=> (∀ n : num, real_ge (f (SUC n)) (f n)) ∨ (∀ n : num, real_le (f (SUC n)) (f n))
  #|thm MAX_LEMMA = |- ∀ s : num -> real, ∀ N : num, ∃ k : real, ∀ n : num, n < N ==> real_lt (real_abs (s n)) k
  #|thm SEQ_BOUNDED = |- ∀ s : num -> real, bounded (mr1, `>=`) s <=> (∃ k : real, ∀ n : num, real_lt (real_abs (s n)) k)
  #|thm SEQ_BOUNDED_2 = |- ∀ f : num -> real, ∀ k K : real, (∀ n : num, real_le k (f n) ∧ real_le (f n) K) ==> bounded (mr1, `>=`) f
  #|thm SEQ_CBOUNDED = |- ∀ f : num -> real, cauchy f ==> bounded (mr1, `>=`) f
  #|thm SEQ_ICONV = |- ∀ f : num -> real, bounded (mr1, `>=`) f ∧ (∀ m n : num, m >= n ==> real_ge (f m) (f n)) ==> convergent f
  #|thm SEQ_NEG_CONV = |- ∀ f : num -> real, convergent f <=> convergent (λ n : num, real_neg (f n))
  #|thm SEQ_NEG_BOUNDED = |- ∀ f : num -> real, bounded (mr1, `>=`) (λ n : num, real_neg (f n)) <=> bounded (mr1, `>=`) f
  #|thm SEQ_BCONV = |- ∀ f : num -> real, bounded (mr1, `>=`) f ∧ mono f ==> convergent f
  #|thm SEQ_MONOSUB = |- ∀ s : num -> real, ∃ f : num -> num, subseq f ∧ mono (λ n : num, s (f n))
  #|thm SEQ_SBOUNDED = |- ∀ s : num -> real, ∀ f : num -> num, bounded (mr1, `>=`) s ==> bounded (mr1, `>=`) (λ n : num, s (f n))
  #|thm SEQ_SUBLE = |- ∀ f : num -> num, ∀ n : num, subseq f ==> n <= f n
  #|thm SEQ_DIRECT = |- ∀ f : num -> num, subseq f ==> (∀ N1 N2 : num, ∃ n : num, n >= N1 ∧ f n >= N2)
  #|thm SEQ_CAUCHY = |- ∀ f : num -> real, cauchy f <=> convergent f
  #|thm SEQ_LE = |- ∀ f g : num -> real, ∀ l m : real, tends_num_real f l ∧ tends_num_real g m ∧ (∃ N : num, ∀ n : num, n >= N ==> real_le (f n) (g n)) ==> real_le l m
  #|thm SEQ_LE_0 = |- ∀ f g : num -> real, tends_num_real f (real_of_num 0) ∧ (∃ N : num, ∀ n : num, n >= N ==> real_le (real_abs (g n)) (real_abs (f n))) ==> tends_num_real g (real_of_num 0)
  #|thm SEQ_SUC = |- ∀ f : num -> real, ∀ l : real, tends_num_real f l <=> tends_num_real (λ n : num, f (SUC n)) l
  #|thm SEQ_ABS = |- ∀ f : num -> real, tends_num_real (λ n : num, real_abs (f n)) (real_of_num 0) <=> tends_num_real f (real_of_num 0)
  #|thm SEQ_ABS_IMP = |- ∀ f : num -> real, ∀ l : real, tends_num_real f l ==> tends_num_real (λ n : num, real_abs (f n)) (real_abs l)
  #|thm SEQ_INV0 = |- ∀ f : num -> real, (∀ y : real, ∃ N : num, ∀ n : num, n >= N ==> real_gt (f n) y) ==> tends_num_real (λ n : num, real_inv (f n)) (real_of_num 0)
  #|thm SEQ_POWER_ABS = |- ∀ c : real, real_lt (real_abs c) (real_of_num 1) ==> tends_num_real (λ n : num, real_pow (real_abs c) n) (real_of_num 0)
  #|thm SEQ_POWER = |- ∀ c : real, real_lt (real_abs c) (real_of_num 1) ==> tends_num_real (λ n : num, real_pow c n) (real_of_num 0)
  #|thm SEQ_HARMONIC = |- ∀ a : real, tends_num_real (λ n : num, real_div a (real_of_num n)) (real_of_num 0)
  #|thm SEQ_SUBSEQ = |- ∀ f : num -> real, ∀ l : real, tends_num_real f l ==> (∀ a b : num, ¬(a = 0) ==> tends_num_real (λ n : num, f (a * n + b)) l)
  #|thm SEQ_POW = |- ∀ f : num -> real, ∀ l : real, tends_num_real f l ==> (∀ n : num, tends_num_real (λ i : num, real_pow (f i) n) (real_pow l n))
  #|thm NEST_LEMMA = |- ∀ f g : num -> real, (∀ n : num, real_ge (f (SUC n)) (f n)) ∧ (∀ n : num, real_le (g (SUC n)) (g n)) ∧ (∀ n : num, real_le (f n) (g n)) ==> (∃ l m : real, real_le l m ∧ ((∀ n : num, real_le (f n) l) ∧ tends_num_real f l) ∧ (∀ n : num, real_le m (g n)) ∧ tends_num_real g m)
  #|thm NEST_LEMMA_UNIQ = |- ∀ f g : num -> real, (∀ n : num, real_ge (f (SUC n)) (f n)) ∧ (∀ n : num, real_le (g (SUC n)) (g n)) ∧ (∀ n : num, real_le (f n) (g n)) ∧ tends_num_real (λ n : num, real_sub (f n) (g n)) (real_of_num 0) ==> (∃ l : real, ((∀ n : num, real_le (f n) l) ∧ tends_num_real f l) ∧ (∀ n : num, real_le l (g n)) ∧ tends_num_real g l)
  #|thm BOLZANO_LEMMA = |- ∀ P : prod(real, real) -> bool, (∀ a b c : real, real_le a b ∧ real_le b c ∧ P (a, b) ∧ P (b, c) ==> P (a, c)) ∧ (∀ x : real, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ a b : real, real_le a x ∧ real_le x b ∧ real_lt (real_sub b a) d ==> P (a, b))) ==> (∀ a b : real, real_le a b ==> P (a, b))
  #|thm BOLZANO_LEMMA_ALT = |- ∀ P : real -> real -> bool, (∀ a b c : real, real_le a b ∧ real_le b c ∧ P a b ∧ P b c ==> P a c) ∧ (∀ x : real, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ a b : real, real_le a x ∧ real_le x b ∧ real_lt (real_sub b a) d ==> P a b)) ==> (∀ a b : real, real_le a b ==> P a b)
  #|thm sums = |- ∀ f : num -> real, ∀ s : real, sums f s <=> tends_num_real (λ n : num, psum (0, n) f) s
  #|thm summable = |- ∀ f : num -> real, summable f <=> (∃ s : real, sums f s)
  #|thm suminf = |- ∀ f : num -> real, suminf f = `@` (λ s : real, sums f s)
  #|thm SUM_SUMMABLE = |- ∀ f : num -> real, ∀ l : real, sums f l ==> summable f
  #|thm SUMMABLE_SUM = |- ∀ f : num -> real, summable f ==> sums f (suminf f)
  #|thm SUM_UNIQ = |- ∀ f : num -> real, ∀ x : real, sums f x ==> x = suminf f
  #|thm SER_UNIQ = |- ∀ f : num -> real, ∀ x y : real, sums f x ∧ sums f y ==> x = y
  #|thm SER_0 = |- ∀ f : num -> real, ∀ n : num, (∀ m : num, n <= m ==> f m = real_of_num 0) ==> sums f (psum (0, n) f)
  #|thm SER_POS_LE = |- ∀ f : num -> real, ∀ n : num, summable f ∧ (∀ m : num, n <= m ==> real_le (real_of_num 0) (f m)) ==> real_le (psum (0, n) f) (suminf f)
  #|thm SER_POS_LT = |- ∀ f : num -> real, ∀ n : num, summable f ∧ (∀ m : num, n <= m ==> real_lt (real_of_num 0) (f m)) ==> real_lt (psum (0, n) f) (suminf f)
  #|thm SER_GROUP = |- ∀ f : num -> real, ∀ k : num, summable f ∧ 0 < k ==> sums (λ n : num, psum (n * k, k) f) (suminf f)
  #|thm SER_PAIR = |- ∀ f : num -> real, summable f ==> sums (λ n : num, psum (2 * n, 2) f) (suminf f)
  #|thm SER_OFFSET = |- ∀ f : num -> real, summable f ==> (∀ k : num, sums (λ n : num, f (n + k)) (real_sub (suminf f) (psum (0, k) f)))
  #|thm SER_OFFSET_REV = |- ∀ f : num -> real, ∀ k : num, summable (λ n : num, f (n + k)) ==> sums f (real_add (psum (0, k) f) (suminf (λ n : num, f (n + k))))
  #|thm SER_POS_LT_PAIR = |- ∀ f : num -> real, ∀ n : num, summable f ∧ (∀ d : num, real_lt (real_of_num 0) (real_add (f (n + 2 * d)) (f (n + (2 * d + 1))))) ==> real_lt (psum (0, n) f) (suminf f)
  #|thm SER_ADD = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, sums x x0 ∧ sums y y0 ==> sums (λ n : num, real_add (x n) (y n)) (real_add x0 y0)
  #|thm SER_CMUL = |- ∀ x : num -> real, ∀ x0 c : real, sums x x0 ==> sums (λ n : num, real_mul c (x n)) (real_mul c x0)
  #|thm SER_NEG = |- ∀ x : num -> real, ∀ x0 : real, sums x x0 ==> sums (λ n : num, real_neg (x n)) (real_neg x0)
  #|thm SER_SUB = |- ∀ x : num -> real, ∀ x0 : real, ∀ y : num -> real, ∀ y0 : real, sums x x0 ∧ sums y y0 ==> sums (λ n : num, real_sub (x n) (y n)) (real_sub x0 y0)
  #|thm SER_CDIV = |- ∀ x : num -> real, ∀ x0 c : real, sums x x0 ==> sums (λ n : num, real_div (x n) c) (real_div x0 c)
  #|thm SER_CAUCHY = |- ∀ f : num -> real, summable f <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ m n : num, m >= N ==> real_lt (real_abs (psum (m, n) f)) e))
  #|thm SER_ZERO = |- ∀ f : num -> real, summable f ==> tends_num_real f (real_of_num 0)
  #|thm SER_COMPAR = |- ∀ f g : num -> real, (∃ N : num, ∀ n : num, n >= N ==> real_le (real_abs (f n)) (g n)) ∧ summable g ==> summable f
  #|thm SER_COMPARA = |- ∀ f g : num -> real, (∃ N : num, ∀ n : num, n >= N ==> real_le (real_abs (f n)) (g n)) ∧ summable g ==> summable (λ k : num, real_abs (f k))
  #|thm SER_LE = |- ∀ f g : num -> real, (∀ n : num, real_le (f n) (g n)) ∧ summable f ∧ summable g ==> real_le (suminf f) (suminf g)
  #|thm SER_LE2 = |- ∀ f g : num -> real, (∀ n : num, real_le (real_abs (f n)) (g n)) ∧ summable g ==> summable f ∧ real_le (suminf f) (suminf g)
  #|thm SER_ACONV = |- ∀ f : num -> real, summable (λ n : num, real_abs (f n)) ==> summable f
  #|thm SER_ABS = |- ∀ f : num -> real, summable (λ n : num, real_abs (f n)) ==> real_le (real_abs (suminf f)) (suminf (λ n : num, real_abs (f n)))
  #|thm GP_FINITE = |- ∀ x : real, ¬(x = real_of_num 1) ==> (∀ n : num, psum (0, n) (λ n : num, real_pow x n) = real_div (real_sub (real_pow x n) (real_of_num 1)) (real_sub x (real_of_num 1)))
  #|thm GP = |- ∀ x : real, real_lt (real_abs x) (real_of_num 1) ==> sums (λ n : num, real_pow x n) (real_inv (real_sub (real_of_num 1) x))
  #|thm ABS_NEG_LEMMA = |- ∀ c x y : real, real_le c (real_of_num 0) ==> real_le (real_abs x) (real_mul c (real_abs y)) ==> x = real_of_num 0
  #|thm SER_RATIO = |- ∀ f : num -> real, ∀ c : real, ∀ N : num, real_lt c (real_of_num 1) ∧ (∀ n : num, n >= N ==> real_le (real_abs (f (SUC n))) (real_mul c (real_abs (f n)))) ==> summable f
  #|thm SEQ_TRUNCATION = |- ∀ f : num -> real, ∀ l : real, ∀ n : num, ∀ b : real, sums f l ∧ (∀ m : num, real_le (real_abs (psum (n, m) f)) b) ==> real_le (real_abs (real_sub l (psum (0, n) f))) b
  #|thm tends_real_real = |- ∀ f : real -> real, ∀ l x0 : real, tends_real_real f l x0 <=> tends f l (mtop mr1, tendsto (mr1, x0))
  #|thm LIM = |- ∀ f : real -> real, ∀ y0 x0 : real, tends_real_real f y0 x0 <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, real_lt (real_of_num 0) (real_abs (real_sub x x0)) ∧ real_lt (real_abs (real_sub x x0)) d ==> real_lt (real_abs (real_sub (f x) y0)) e)))
  #|thm LIM_CONST = |- ∀ k x : real, tends_real_real (λ x : real, k) k x
  #|thm LIM_ADD = [x : real] |- ∀ f g : real -> real, ∀ l m : real, tends_real_real f l x ∧ tends_real_real g m x ==> tends_real_real (λ x : real, real_add (f x) (g x)) (real_add l m) x
  #|thm LIM_MUL = [x : real] |- ∀ f g : real -> real, ∀ l m : real, tends_real_real f l x ∧ tends_real_real g m x ==> tends_real_real (λ x : real, real_mul (f x) (g x)) (real_mul l m) x
  #|thm LIM_NEG = [x : real] |- ∀ f : real -> real, ∀ l : real, tends_real_real f l x <=> tends_real_real (λ x : real, real_neg (f x)) (real_neg l) x
  #|thm LIM_INV = [x : real] |- ∀ f : real -> real, ∀ l : real, tends_real_real f l x ∧ ¬(l = real_of_num 0) ==> tends_real_real (λ x : real, real_inv (f x)) (real_inv l) x
  #|thm LIM_SUB = [x : real] |- ∀ f g : real -> real, ∀ l m : real, tends_real_real f l x ∧ tends_real_real g m x ==> tends_real_real (λ x : real, real_sub (f x) (g x)) (real_sub l m) x
  #|thm LIM_DIV = [x : real] |- ∀ f g : real -> real, ∀ l m : real, tends_real_real f l x ∧ tends_real_real g m x ∧ ¬(m = real_of_num 0) ==> tends_real_real (λ x : real, real_div (f x) (g x)) (real_div l m) x
  #|thm LIM_NULL = |- ∀ f : real -> real, ∀ l x : real, tends_real_real f l x <=> tends_real_real (λ x : real, real_sub (f x) l) (real_of_num 0) x
  #|thm LIM_SUM = |- ∀ f : num -> real -> real, ∀ l : num -> real, ∀ m n : num, ∀ x : real, (∀ r : num, m <= r ∧ r < m + n ==> tends_real_real (f r) (l r) x) ==> tends_real_real (λ x : real, psum (m, n) (λ r : num, f r x)) (psum (m, n) l) x
  #|thm LIM_X = |- ∀ x0 : real, tends_real_real (λ x : real, x) x0 x0
  #|thm LIM_UNIQ = |- ∀ f : real -> real, ∀ l m x : real, tends_real_real f l x ∧ tends_real_real f m x ==> l = m
  #|thm LIM_EQUAL = |- ∀ f g : real -> real, ∀ l x0 : real, (∀ x : real, ¬(x = x0) ==> f x = g x) ==> (tends_real_real f l x0 <=> tends_real_real g l x0)
  #|thm LIM_TRANSFORM = |- ∀ f g : real -> real, ∀ x0 l : real, tends_real_real (λ x : real, real_sub (f x) (g x)) (real_of_num 0) x0 ∧ tends_real_real g l x0 ==> tends_real_real f l x0
  #|thm diffl = |- ∀ f : real -> real, ∀ x l : real, diffl f l x <=> tends_real_real (λ h : real, real_div (real_sub (f (real_add x h)) (f x)) h) l (real_of_num 0)
  #|thm contl = |- ∀ f : real -> real, ∀ x : real, contl f x <=> tends_real_real (λ h : real, f (real_add x h)) (f x) (real_of_num 0)
  #|thm differentiable = |- ∀ f : real -> real, ∀ x : real, differentiable f x <=> (∃ l : real, diffl f l x)
  #|thm DIFF_UNIQ = |- ∀ f : real -> real, ∀ l m x : real, diffl f l x ∧ diffl f m x ==> l = m
  #|thm DIFF_CONT = |- ∀ f : real -> real, ∀ l x : real, diffl f l x ==> contl f x
  #|thm CONTL_LIM = |- ∀ f : real -> real, ∀ x : real, contl f x <=> tends_real_real f (f x) x
  #|thm CONT_X = |- ∀ x : real, contl (λ x : real, x) x
  #|thm CONT_CONST = [k : real] |- ∀ x : real, contl (λ x : real, k) x
  #|thm CONT_ADD = [f : real -> real, g : real -> real] |- ∀ x : real, contl f x ∧ contl g x ==> contl (λ x : real, real_add (f x) (g x)) x
  #|thm CONT_MUL = [f : real -> real, g : real -> real] |- ∀ x : real, contl f x ∧ contl g x ==> contl (λ x : real, real_mul (f x) (g x)) x
  #|thm CONT_NEG = [f : real -> real] |- ∀ x : real, contl f x ==> contl (λ x : real, real_neg (f x)) x
  #|thm CONT_INV = [f : real -> real] |- ∀ x : real, contl f x ∧ ¬(f x = real_of_num 0) ==> contl (λ x : real, real_inv (f x)) x
  #|thm CONT_SUB = [f : real -> real, g : real -> real] |- ∀ x : real, contl f x ∧ contl g x ==> contl (λ x : real, real_sub (f x) (g x)) x
  #|thm CONT_DIV = [f : real -> real, g : real -> real] |- ∀ x : real, contl f x ∧ contl g x ∧ ¬(g x = real_of_num 0) ==> contl (λ x : real, real_div (f x) (g x)) x
  #|thm CONT_ABS = |- ∀ f : real -> real, ∀ x : real, contl f x ==> contl (λ x : real, real_abs (f x)) x
  #|thm CONT_COMPOSE = |- ∀ f g : real -> real, ∀ x : real, contl f x ∧ contl g (f x) ==> contl (λ x : real, g (f x)) x
  #|thm IVT = |- ∀ f : real -> real, ∀ a b y : real, real_le a b ∧ (real_le (f a) y ∧ real_le y (f b)) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ f x = y)
  #|thm IVT2 = |- ∀ f : real -> real, ∀ a b y : real, real_le a b ∧ (real_le (f b) y ∧ real_le y (f a)) ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ x : real, real_le a x ∧ real_le x b ∧ f x = y)
  #|thm DIFF_CONST = |- ∀ k x : real, diffl (λ x : real, k) (real_of_num 0) x
  #|thm DIFF_ADD = |- ∀ f g : real -> real, ∀ l m x : real, diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_add (f x) (g x)) (real_add l m) x
  #|thm DIFF_MUL = |- ∀ f g : real -> real, ∀ l m x : real, diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_mul (f x) (g x)) (real_add (real_mul l (g x)) (real_mul m (f x))) x
  #|thm DIFF_CMUL = |- ∀ f : real -> real, ∀ c l x : real, diffl f l x ==> diffl (λ x : real, real_mul c (f x)) (real_mul c l) x
  #|thm DIFF_NEG = |- ∀ f : real -> real, ∀ l x : real, diffl f l x ==> diffl (λ x : real, real_neg (f x)) (real_neg l) x
  #|thm DIFF_SUB = |- ∀ f g : real -> real, ∀ l m x : real, diffl f l x ∧ diffl g m x ==> diffl (λ x : real, real_sub (f x) (g x)) (real_sub l m) x
  #|thm DIFF_CARAT = |- ∀ f : real -> real, ∀ l x : real, diffl f l x <=> (∃ g : real -> real, (∀ z : real, real_sub (f z) (f x) = real_mul (g z) (real_sub z x)) ∧ contl g x ∧ g x = l)
  #|thm DIFF_CHAIN = |- ∀ f g : real -> real, ∀ l m x : real, diffl f l (g x) ∧ diffl g m x ==> diffl (λ x : real, f (g x)) (real_mul l m) x
  #|thm DIFF_X = |- ∀ x : real, diffl (λ x : real, x) (real_of_num 1) x
  #|thm DIFF_POW = |- ∀ n : num, ∀ x : real, diffl (λ x : real, real_pow x n) (real_mul (real_of_num n) (real_pow x (n - 1))) x
  #|thm DIFF_XM1 = |- ∀ x : real, ¬(x = real_of_num 0) ==> diffl (λ x : real, real_inv x) (real_neg (real_pow (real_inv x) 2)) x
  #|thm DIFF_INV = |- ∀ f : real -> real, ∀ l x : real, diffl f l x ∧ ¬(f x = real_of_num 0) ==> diffl (λ x : real, real_inv (f x)) (real_neg (real_div l (real_pow (f x) 2))) x
  #|thm DIFF_DIV = [x : real] |- ∀ f g : real -> real, ∀ l m : real, diffl f l x ∧ diffl g m x ∧ ¬(g x = real_of_num 0) ==> diffl (λ x : real, real_div (f x) (g x)) (real_div (real_sub (real_mul l (g x)) (real_mul m (f x))) (real_pow (g x) 2)) x
  #|thm DIFF_SUM = |- ∀ f f' : num -> real -> real, ∀ m n : num, ∀ x : real, (∀ r : num, m <= r ∧ r < m + n ==> diffl (λ x : real, f r x) (f' r x) x) ==> diffl (λ x : real, psum (m, n) (λ n : num, f n x)) (psum (m, n) (λ r : num, f' r x)) x
  #|thm CONT_BOUNDED = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ M : real, ∀ x : real, real_le a x ∧ real_le x b ==> real_le (f x) M)
  #|thm CONT_BOUNDED_ABS = |- ∀ f : real -> real, ∀ a b : real, (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ M : real, ∀ x : real, real_le a x ∧ real_le x b ==> real_le (real_abs (f x)) M)
  #|thm CONT_HASSUP = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ M : real, (∀ x : real, real_le a x ∧ real_le x b ==> real_le (f x) M) ∧ (∀ N : real, real_lt N M ==> (∃ x : real, real_le a x ∧ real_le x b ∧ real_lt N (f x))))
  #|thm CONT_ATTAINS = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ M : real, (∀ x : real, real_le a x ∧ real_le x b ==> real_le (f x) M) ∧ (∃ x : real, real_le a x ∧ real_le x b ∧ f x = M))
  #|thm CONT_ATTAINS2 = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ M : real, (∀ x : real, real_le a x ∧ real_le x b ==> real_le M (f x)) ∧ (∃ x : real, real_le a x ∧ real_le x b ∧ f x = M))
  #|thm CONT_ATTAINS_ALL = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∃ L M : real, (∀ x : real, real_le a x ∧ real_le x b ==> real_le L (f x) ∧ real_le (f x) M) ∧ (∀ y : real, real_le L y ∧ real_le y M ==> (∃ x : real, real_le a x ∧ real_le x b ∧ f x = y)))
  #|thm DIFF_LINC = |- ∀ f : real -> real, ∀ x l : real, diffl f l x ∧ real_lt (real_of_num 0) l ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ h : real, real_lt (real_of_num 0) h ∧ real_lt h d ==> real_lt (f x) (f (real_add x h))))
  #|thm DIFF_LDEC = |- ∀ f : real -> real, ∀ x l : real, diffl f l x ∧ real_lt l (real_of_num 0) ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ h : real, real_lt (real_of_num 0) h ∧ real_lt h d ==> real_lt (f x) (f (real_sub x h))))
  #|thm DIFF_LMAX = |- ∀ f : real -> real, ∀ x l : real, diffl f l x ∧ (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ y : real, real_lt (real_abs (real_sub x y)) d ==> real_le (f y) (f x))) ==> l = real_of_num 0
  #|thm DIFF_LMIN = |- ∀ f : real -> real, ∀ x l : real, diffl f l x ∧ (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ y : real, real_lt (real_abs (real_sub x y)) d ==> real_le (f x) (f y))) ==> l = real_of_num 0
  #|thm DIFF_LCONST = |- ∀ f : real -> real, ∀ x l : real, diffl f l x ∧ (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ y : real, real_lt (real_abs (real_sub x y)) d ==> f y = f x)) ==> l = real_of_num 0
  #|thm INTERVAL_LEMMA_LT = |- ∀ a b x : real, real_lt a x ∧ real_lt x b ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ y : real, real_lt (real_abs (real_sub x y)) d ==> real_lt a y ∧ real_lt y b))
  #|thm INTERVAL_LEMMA = |- ∀ a b x : real, real_lt a x ∧ real_lt x b ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ y : real, real_lt (real_abs (real_sub x y)) d ==> real_le a y ∧ real_le y b))
  #|thm ROLLE = |- ∀ f : real -> real, ∀ a b : real, real_lt a b ∧ f a = f b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> differentiable f x) ==> (∃ z : real, real_lt a z ∧ real_lt z b ∧ diffl f (real_of_num 0) z)
  #|thm MVT_LEMMA = |- ∀ f : real -> real, ∀ a b : real, (λ x : real, real_sub (f x) (real_mul (real_div (real_sub (f b) (f a)) (real_sub b a)) x)) a = (λ x : real, real_sub (f x) (real_mul (real_div (real_sub (f b) (f a)) (real_sub b a)) x)) b
  #|thm MVT = |- ∀ f : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> differentiable f x) ==> (∃ l z : real, real_lt a z ∧ real_lt z b ∧ diffl f l z ∧ real_sub (f b) (f a) = real_mul (real_sub b a) l)
  #|thm MVT_ALT = |- ∀ f f' : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ==> (∃ z : real, real_lt a z ∧ real_lt z b ∧ real_sub (f b) (f a) = real_mul (real_sub b a) (f' z))
  #|thm DIFF_ISCONST_END = |- ∀ f : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> diffl f (real_of_num 0) x) ==> f b = f a
  #|thm DIFF_ISCONST = |- ∀ f : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> diffl f (real_of_num 0) x) ==> (∀ x : real, real_le a x ∧ real_le x b ==> f x = f a)
  #|thm DIFF_ISCONST_END_SIMPLE = |- ∀ f : real -> real, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (real_of_num 0) x) ==> f b = f a
  #|thm DIFF_ISCONST_ALL = |- ∀ f : real -> real, ∀ x y : real, (∀ x : real, diffl f (real_of_num 0) x) ==> f x = f y
  #|thm INTERVAL_ABS = |- ∀ x z d : real, real_le (real_sub x d) z ∧ real_le z (real_add x d) <=> real_le (real_abs (real_sub z x)) d
  #|thm CONT_INJ_LEMMA = |- ∀ f g : real -> real, ∀ x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> contl f z) ==> ¬(∀ z : real, real_le (real_abs (real_sub z x)) d ==> real_le (f z) (f x))
  #|thm CONT_INJ_LEMMA2 = |- ∀ f g : real -> real, ∀ x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> contl f z) ==> ¬(∀ z : real, real_le (real_abs (real_sub z x)) d ==> real_le (f x) (f z))
  #|thm CONT_INJ_RANGE = |- ∀ f g : real -> real, ∀ x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> contl f z) ==> (∃ e : real, real_lt (real_of_num 0) e ∧ (∀ y : real, real_le (real_abs (real_sub y (f x))) e ==> (∃ z : real, real_le (real_abs (real_sub z x)) d ∧ f z = y)))
  #|thm CONT_INVERSE = |- ∀ f g : real -> real, ∀ x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> contl f z) ==> contl g (f x)
  #|thm DIFF_INVERSE = |- ∀ f g : real -> real, ∀ l x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_le (real_abs (real_sub z x)) d ==> contl f z) ∧ diffl f l x ∧ ¬(l = real_of_num 0) ==> diffl g (real_inv l) (f x)
  #|thm DIFF_INVERSE_LT = |- ∀ f g : real -> real, ∀ l x d : real, real_lt (real_of_num 0) d ∧ (∀ z : real, real_lt (real_abs (real_sub z x)) d ==> g (f z) = z) ∧ (∀ z : real, real_lt (real_abs (real_sub z x)) d ==> contl f z) ∧ diffl f l x ∧ ¬(l = real_of_num 0) ==> diffl g (real_inv l) (f x)
  #|thm IVT_DERIVATIVE_0 = |- ∀ f f' : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ real_gt (f' a) (real_of_num 0) ∧ real_lt (f' b) (real_of_num 0) ==> (∃ z : real, real_lt a z ∧ real_lt z b ∧ f' z = real_of_num 0)
  #|thm IVT_DERIVATIVE_POS = |- ∀ f f' : real -> real, ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ real_gt (f' a) y ∧ real_lt (f' b) y ==> (∃ z : real, real_lt a z ∧ real_lt z b ∧ f' z = y)
  #|thm IVT_DERIVATIVE_NEG = |- ∀ f f' : real -> real, ∀ a b y : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> diffl f (f' x) x) ∧ real_lt (f' a) y ∧ real_gt (f' b) y ==> (∃ z : real, real_lt a z ∧ real_lt z b ∧ f' z = y)
  #|thm SEQ_CONT_UNIFORM = |- ∀ s : num -> real -> real, ∀ f : real -> real, ∀ x0 : real, (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, ∀ n : num, real_lt (real_abs (real_sub x x0)) d ∧ n >= N ==> real_lt (real_abs (real_sub (s n x) (f x))) e))) ∧ (∃ N : num, ∀ n : num, n >= N ==> contl (s n) x0) ==> contl f x0
  #|thm SER_COMPARA_UNIFORM = |- ∀ s : real -> num -> real, ∀ x0 : real, ∀ g : num -> real, (∃ N : num, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ n : num, ∀ x : real, real_lt (real_abs (real_sub x x0)) d ∧ n >= N ==> real_le (real_abs (s x n)) (g n))) ∧ summable g ==> (∃ f : real -> real, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∀ x : real, ∀ n : num, real_lt (real_abs (real_sub x x0)) d ∧ n >= N ==> real_lt (real_abs (real_sub (psum (0, n) (s x)) (f x))) e)))
  #|thm SER_COMPARA_UNIFORM_WEAK = |- ∀ s : real -> num -> real, ∀ x0 : real, ∀ g : num -> real, (∃ N : num, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ n : num, ∀ x : real, real_lt (real_abs (real_sub x x0)) d ∧ n >= N ==> real_le (real_abs (s x n)) (g n))) ∧ summable g ==> (∃ f : real -> real, ∀ e : real, real_lt (real_of_num 0) e ==> (∃ N : num, ∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, ∀ n : num, real_lt (real_abs (real_sub x x0)) d ∧ n >= N ==> real_lt (real_abs (real_sub (psum (0, n) (s x)) (f x))) e)))
  #|thm CONTL = |- ∀ f : real -> real, ∀ x : real, contl f x <=> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_abs (real_sub x' x)) d ==> real_lt (real_abs (real_sub (f x') (f x))) e)))
  #|thm CONTL_SEQ = |- ∀ f : real -> real, ∀ x : num -> real, ∀ l : real, contl f l ∧ tends_num_real x l ==> tends_num_real (λ n : num, f (x n)) (f l)
  #|thm SUP_INTERVAL = |- ∀ P : real -> bool, ∀ a b : real, (∃ x : real, real_le a x ∧ real_le x b ∧ P x) ==> (∃ s : real, real_le a s ∧ real_le s b ∧ (∀ y : real, real_lt y s <=> (∃ x : real, real_le a x ∧ real_le x b ∧ P x ∧ real_lt y x)))
  #|thm CONT_UNIFORM = |- ∀ f : real -> real, ∀ a b : real, real_le a b ∧ (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x y : real, real_le a x ∧ real_le x b ∧ real_le a y ∧ real_le y b ∧ real_lt (real_abs (real_sub x y)) d ==> real_lt (real_abs (real_sub (f x) (f y))) e)))
  #|thm CONT_UNIFORM_STRONG = |- ∀ f : real -> real, ∀ a b : real, (∀ x : real, real_le a x ∧ real_le x b ==> contl f x) ==> (∀ e : real, real_lt (real_of_num 0) e ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x y : real, (real_le a x ∧ real_le x b ∨ real_le a y ∧ real_le y b) ∧ real_lt (real_abs (real_sub x y)) d ==> real_lt (real_abs (real_sub (f x) (f y))) e)))
  #|
  #|state pair_def (|- psum = `@` (λ sum : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> (num -> real) -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ f : num -> real, ∀ n : num, sum _v1 (n, 0) f = real_of_num 0) ∧ (∀ f : num -> real, ∀ m n : num, sum _v1 (n, SUC m) f = real_add (sum _v1 (n, m) f) (f (n + m)))) (112, 115, 117, 109))
  #|state pair_def re_Union
  #|state pair_def re_union
  #|state pair_def re_intersect
  #|state pair_def re_null
  #|state pair_def re_universe
  #|state pair_def re_subset
  #|state pair_def re_compl
  #|state pair_def istopology
  #|state pair_def neigh
  #|state pair_def closed
  #|state pair_def limpt
  #|state pair_def ismet
  #|state pair_def mtop
  #|state pair_def ball
  #|state pair_def mr1
  #|state pair_def dorder
  #|state pair_def tends
  #|state pair_def bounded
  #|state pair_def tendsto
  #|state pair_def tends_num_real
  #|state pair_def convergent
  #|state pair_def cauchy
  #|state pair_def lim
  #|state pair_def subseq
  #|state pair_def mono
  #|state pair_def sums
  #|state pair_def summable
  #|state pair_def suminf
  #|state pair_def tends_real_real
  #|state pair_def diffl
  #|state pair_def contl
  #|state pair_def differentiable
  #|state spec ["psum"] sum_EXISTS => sum_DEF
  #|state tydef ("topology", "topology", "open") (|- ∃ t : ('A -> bool) -> bool, istopology t) topology_tybij
  #|state tydef ("metric", "metric", "mdist") (|- ∃ m : prod('A, 'A) -> real, ismet m) metric_tybij

///|
fn init {
  @theory.register_interface("Library/analysis", theory_interface)
}
