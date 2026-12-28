// Checked-in human-readable theory interface for Formal_ineqs/lib/ssrnat.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/lib/ssrnat`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/lib/ssrnat"
  #|
  #|const maxn : num -> num -> num
  #|const minn : num -> num -> num
  #|const iter : num -> ('A -> 'A) -> 'A -> 'A
  #|const iteri : num -> (num -> 'A -> 'A) -> 'A -> 'A
  #|const odd : num -> bool
  #|const double : num -> num
  #|const HALF : num -> prod(num, num)
  #|const half : num -> num
  #|const uphalf : num -> num
  #|const leqif : num -> num -> bool -> bool
  #|const distn : num -> num -> num
  #|
  #|def maxn = (λ _v1 _v2 : num, COND (_v1 < _v2) _v2 _v1)
  #|def minn = (λ _v1 _v2 : num, COND (_v1 < _v2) _v1 _v2)
  #|def iter['A] = `@` (λ iter : prod(num, prod(num, prod(num, num))) -> num -> ('A -> 'A) -> 'A -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter _v1 (SUC n) f x = f (iter _v1 n f x)) ∧ (∀ f : 'A -> 'A, ∀ x : 'A, iter _v1 0 f x = x)) (105, 116, 101, 114)
  #|def iteri['A] = `@` (λ iteri : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> (num -> 'A -> 'A) -> 'A -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri _v1 (SUC n) f x = f n (iteri _v1 n f x)) ∧ (∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri _v1 0 f x = x)) (105, 116, 101, 114, 105)
  #|def odd = ODD
  #|def double = `@` (λ double : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), double _v1 0 = 0 ∧ (∀ n : num, double _v1 (SUC n) = SUC (SUC (double _v1 n)))) (100, 111, 117, 98, 108, 101)
  #|def HALF = `@` (λ HALF : prod(num, prod(num, prod(num, num))) -> num -> prod(num, num), ∀ _v1 : prod(num, prod(num, prod(num, num))), HALF _v1 0 = (0, 0) ∧ (∀ n : num, HALF _v1 (SUC n) = (SND (HALF _v1 n), SUC (FST (HALF _v1 n))))) (72, 65, 76, 70)
  #|def half = o FST[num, num] HALF
  #|def uphalf = o SND[num, num] HALF
  #|def leqif = (λ _v1 _v2 : num, λ _v3 : bool, _v1 <= _v2 ∧ (_v1 = _v2 <=> _v3))
  #|def distn = (λ _v1 _v2 : num, _v1 - _v2 + (_v2 - _v1))
  #|
  #|thm succnK = |- ∀ n : num, SUC n - 1 = n
  #|thm succn_inj = |- ∀ n m : num, SUC n = SUC m ==> n = m
  #|thm eqSS = |- ∀ m n : num, SUC m = SUC n <=> m = n
  #|thm add0n = |- ∀ n : num, 0 + n = n
  #|thm addSn = |- ∀ m n : num, SUC m + n = SUC (m + n)
  #|thm add1n = |- ∀ n : num, 1 + n = SUC n
  #|thm addn0 = |- ∀ n : num, n + 0 = n
  #|thm addnS = |- ∀ m n : num, m + SUC n = SUC (m + n)
  #|thm addSnnS = |- ∀ m n : num, SUC m + n = m + SUC n
  #|thm addnCA = |- ∀ m n p : num, m + (n + p) = n + (m + p)
  #|thm addnC = |- ∀ m n : num, m + n = n + m
  #|thm addn1 = |- ∀ n : num, n + 1 = SUC n
  #|thm addnA = |- ∀ n m p : num, n + (m + p) = n + m + p
  #|thm addnAC = |- ∀ m n p : num, n + m + p = n + p + m
  #|thm addn_eq0 = |- ∀ m n : num, m + n = 0 <=> m = 0 ∧ n = 0
  #|thm eqn_addl = |- ∀ p m n : num, p + m = p + n <=> m = n
  #|thm eqn_addr = |- ∀ p m n : num, m + p = n + p <=> m = n
  #|thm addnI = |- ∀ m n1 n2 : num, m + n1 = m + n2 ==> n1 = n2
  #|thm addIn = |- ∀ m n1 n2 : num, n1 + m = n2 + m ==> n1 = n2
  #|thm sub0n = |- ∀ n : num, 0 - n = 0
  #|thm subn0 = |- ∀ n : num, n - 0 = n
  #|thm subnn = |- ∀ n : num, n - n = 0
  #|thm subSS = |- ∀ n m : num, SUC m - SUC n = m - n
  #|thm subn_add2l = |- ∀ p m n : num, p + m - (p + n) = m - n
  #|thm subn_add2r = |- ∀ p m n : num, m + p - (n + p) = m - n
  #|thm addKn = |- ∀ n x : num, n + x - n = x
  #|thm addnK = |- ∀ n x : num, x + n - n = x
  #|thm subSnn = |- ∀ n : num, SUC n - n = 1
  #|thm subn_sub = |- ∀ m n p : num, n - m - p = n - (m + p)
  #|thm subnAC = |- ∀ m n p : num, m - n - p = m - p - n
  #|thm predn_sub = |- ∀ m n : num, m - n - 1 = m - SUC n
  #|thm predn_subS = |- ∀ m n : num, SUC m - n - 1 = m - n
  #|thm ltnS = |- ∀ m n : num, m < SUC n <=> m <= n
  #|thm leq0n = |- ∀ n : num, 0 <= n
  #|thm ltn0Sn = |- ∀ n : num, 0 < SUC n
  #|thm ltn0 = |- ∀ n : num, n < 0 <=> F
  #|thm leqnn = |- ∀ n : num, n <= n
  #|thm ltnSn = |- ∀ n : num, n < SUC n
  #|thm eq_leq = |- ∀ m n : num, m = n ==> m <= n
  #|thm leqnSn = |- ∀ n : num, n <= SUC n
  #|thm leq_pred = |- ∀ n : num, n - 1 <= n
  #|thm leqSpred = |- ∀ n : num, n <= SUC (n - 1)
  #|thm ltn_predK = |- ∀ m n : num, m < n ==> SUC (n - 1) = n
  #|thm prednK = |- ∀ n : num, 0 < n ==> SUC (n - 1) = n
  #|thm leqNgt = |- ∀ m n : num, m <= n <=> ¬(n < m)
  #|thm ltnNge = |- ∀ m n : num, m < n <=> ¬(n <= m)
  #|thm ltnn = |- ∀ n : num, n < n <=> F
  #|thm leqn0 = |- ∀ n : num, n <= 0 <=> n = 0
  #|thm lt0n = |- ∀ n : num, 0 < n <=> ¬(n = 0)
  #|thm lt0n_neq0 = |- ∀ n : num, 0 < n ==> ¬(n = 0)
  #|thm eqn0Ngt = |- ∀ n : num, n = 0 <=> ¬(0 < n)
  #|thm neq0_lt0n = |- ∀ n : num, (n = 0 <=> F) ==> 0 < n
  #|thm eqn_leq = |- ∀ m n : num, m = n <=> m <= n ∧ n <= m
  #|thm anti_leq = |- ∀ m n : num, m <= n ∧ n <= m ==> m = n
  #|thm neq_ltn = |- ∀ m n : num, ¬(m = n) <=> m < n ∨ n < m
  #|thm leq_eqVlt = |- ∀ m n : num, m <= n <=> m = n ∨ m < n
  #|thm eq_sym = |- ∀ x y : 'A, x = y <=> y = x
  #|thm ltn_neqAle = |- ∀ m n : num, m < n <=> ¬(m = n) ∧ m <= n
  #|thm leq_trans = |- ∀ n m p : num, m <= n ==> n <= p ==> m <= p
  #|thm ltE = |- ∀ n m : num, n < m <=> SUC n <= m
  #|thm leqSS = |- ∀ n m : num, SUC n <= SUC m <=> n <= m
  #|thm leq_ltn_trans = |- ∀ n m p : num, m <= n ==> n < p ==> m < p
  #|thm ltn_leq_trans = |- ∀ n m p : num, m < n ==> n <= p ==> m < p
  #|thm ltnW = |- ∀ m n : num, m < n ==> m <= n
  #|thm leqW = |- ∀ m n : num, m <= n ==> m <= SUC n
  #|thm ltn_trans = |- ∀ n m p : num, m < n ==> n < p ==> m < p
  #|thm geqE = |- ∀ m n : num, m >= n <=> n <= m
  #|thm gtE = |- ∀ m n : num, m > n <=> n < m
  #|thm leq_total = |- ∀ m n : num, m <= n ∨ n <= m
  #|thm leqP = |- ∀ m n : num, m <= n ∨ n < m
  #|thm ltnP = |- ∀ m n : num, m < n ∨ n <= m
  #|thm posnP = |- ∀ n : num, n = 0 ∨ 0 < n
  #|thm ltngtP = |- ∀ m n : num, m < n ∨ n < m ∨ m = n
  #|thm leq_add2l = |- ∀ p m n : num, p + m <= p + n <=> m <= n
  #|thm ltn_add2l = |- ∀ p m n : num, p + m < p + n <=> m < n
  #|thm leq_add2r = |- ∀ p m n : num, m + p <= n + p <=> m <= n
  #|thm ltn_add2r = |- ∀ p m n : num, m + p < n + p <=> m < n
  #|thm leq_add = |- ∀ m1 m2 n1 n2 : num, m1 <= n1 ==> m2 <= n2 ==> m1 + m2 <= n1 + n2
  #|thm leq_addr = |- ∀ m n : num, n <= n + m
  #|thm leq_addl = |- ∀ m n : num, n <= m + n
  #|thm ltn_addr = |- ∀ m n p : num, m < n ==> m < n + p
  #|thm ltn_addl = |- ∀ m n p : num, m < n ==> m < p + n
  #|thm addn_gt0 = |- ∀ m n : num, 0 < m + n <=> 0 < m ∨ 0 < n
  #|thm subn_gt0 = |- ∀ m n : num, 0 < n - m <=> m < n
  #|thm subn_eq0 = |- ∀ m n : num, m - n = 0 <=> m <= n
  #|thm leqE = |- ∀ m n : num, m <= n <=> m - n = 0
  #|thm leq_sub_add = |- ∀ m n p : num, m - n <= p <=> m <= n + p
  #|thm leq_subr = |- ∀ m n : num, n - m <= n
  #|thm subnKC = |- ∀ m n : num, m <= n ==> m + (n - m) = n
  #|thm subnK = |- ∀ m n : num, m <= n ==> n - m + m = n
  #|thm addn_subA = |- ∀ m n p : num, p <= n ==> m + (n - p) = m + n - p
  #|thm subn_subA = |- ∀ m n p : num, p <= n ==> m - (n - p) = m + p - n
  #|thm subKn = |- ∀ m n : num, m <= n ==> n - (n - m) = m
  #|thm leq_subS = |- ∀ m n : num, m <= n ==> SUC n - m = SUC (n - m)
  #|thm ltn_subS = |- ∀ m n : num, m < n ==> n - m = SUC (n - SUC m)
  #|thm leq_sub2r = |- ∀ p m n : num, m <= n ==> m - p <= n - p
  #|thm leq_sub2l = |- ∀ p m n : num, m <= n ==> p - n <= p - m
  #|thm leq_sub2 = |- ∀ m1 m2 n1 n2 : num, m1 <= m2 ==> n2 <= n1 ==> m1 - n1 <= m2 - n2
  #|thm ltn_sub2r = |- ∀ p m n : num, p < n ==> m < n ==> m - p < n - p
  #|thm ltn_sub2l = |- ∀ p m n : num, m < p ==> m < n ==> p - n < p - m
  #|thm ltn_add_sub = |- ∀ m n p : num, m + n < p <=> n < p - m
  #|thm maxn = |- ∀ n m : num, maxn m n = COND (m < n) n m
  #|thm minn = |- ∀ m n : num, minn m n = COND (m < n) m n
  #|thm max0n = |- ∀ n : num, maxn 0 n = n
  #|thm maxn0 = |- ∀ n : num, maxn n 0 = n
  #|thm maxnC = |- ∀ m n : num, maxn m n = maxn n m
  #|thm maxnl = |- ∀ m n : num, n <= m ==> maxn m n = m
  #|thm maxnr = |- ∀ m n : num, m <= n ==> maxn m n = n
  #|thm add_sub_maxn = |- ∀ m n : num, m + (n - m) = maxn m n
  #|thm maxnAC = |- ∀ m n p : num, maxn (maxn m n) p = maxn (maxn m p) n
  #|thm maxnA = |- ∀ m n p : num, maxn m (maxn n p) = maxn (maxn m n) p
  #|thm maxnCA = |- ∀ m n p : num, maxn m (maxn n p) = maxn n (maxn m p)
  #|thm eqn_maxr = |- ∀ m n : num, maxn m n = n <=> m <= n
  #|thm eqn_maxl = |- ∀ m n : num, maxn m n = m <=> n <= m
  #|thm maxnn = |- ∀ n : num, maxn n n = n
  #|thm leq_maxr = |- ∀ m n1 n2 : num, m <= maxn n1 n2 <=> m <= n1 ∨ m <= n2
  #|thm leq_maxl = |- ∀ m n1 n2 : num, maxn n1 n2 <= m <=> n1 <= m ∧ n2 <= m
  #|thm addn_maxl = |- ∀ m1 m2 n : num, maxn m1 m2 + n = maxn (m1 + n) (m2 + n)
  #|thm addn_maxr = |- ∀ m n1 n2 : num, m + maxn n1 n2 = maxn (m + n1) (m + n2)
  #|thm min0n = |- ∀ n : num, minn 0 n = 0
  #|thm minn0 = |- ∀ n : num, minn n 0 = 0
  #|thm minnC = |- ∀ m n : num, minn m n = minn n m
  #|thm minnr = |- ∀ m n : num, n <= m ==> minn m n = n
  #|thm minnl = |- ∀ m n : num, m <= n ==> minn m n = m
  #|thm addn_min_max = |- ∀ m n : num, minn m n + maxn m n = m + n
  #|thm minn_to_maxn = |- ∀ m n : num, minn m n = m + n - maxn m n
  #|thm sub_sub_minn = |- ∀ m n : num, m - (m - n) = minn m n
  #|thm minnCA = |- ∀ m1 m2 m3 : num, minn m1 (minn m2 m3) = minn m2 (minn m1 m3)
  #|thm minnA = |- ∀ m1 m2 m3 : num, minn m1 (minn m2 m3) = minn (minn m1 m2) m3
  #|thm minnAC = |- ∀ m1 m2 m3 : num, minn (minn m1 m2) m3 = minn (minn m1 m3) m2
  #|thm eqn_minr = |- ∀ m n : num, minn m n = n <=> n <= m
  #|thm eqn_minl = |- ∀ m n : num, minn m n = m <=> m <= n
  #|thm minnn = |- ∀ n : num, minn n n = n
  #|thm leq_minr = |- ∀ m n1 n2 : num, m <= minn n1 n2 <=> m <= n1 ∧ m <= n2
  #|thm leq_minl = |- ∀ m n1 n2 : num, minn n1 n2 <= m <=> n1 <= m ∨ n2 <= m
  #|thm addn_minl = |- ∀ m1 m2 n : num, minn m1 m2 + n = minn (m1 + n) (m2 + n)
  #|thm addn_minr = |- ∀ m n1 n2 : num, m + minn n1 n2 = minn (m + n1) (m + n2)
  #|thm maxnK = |- ∀ m n : num, minn (maxn m n) m = m
  #|thm maxKn = |- ∀ m n : num, minn n (maxn m n) = n
  #|thm minnK = |- ∀ m n : num, maxn (minn m n) m = m
  #|thm minKn = |- ∀ m n : num, maxn n (minn m n) = n
  #|thm maxn_minl = |- ∀ m1 m2 n : num, maxn (minn m1 m2) n = minn (maxn m1 n) (maxn m2 n)
  #|thm maxn_minr = |- ∀ m n1 n2 : num, maxn m (minn n1 n2) = minn (maxn m n1) (maxn m n2)
  #|thm minn_maxl = |- ∀ m1 m2 n : num, minn (maxn m1 m2) n = maxn (minn m1 n) (minn m2 n)
  #|thm minn_maxr = |- ∀ m n1 n2 : num, minn m (maxn n1 n2) = maxn (minn m n1) (minn m n2)
  #|thm iter = [n : num, f : 'A -> 'A, x : 'A] |- iter (SUC n) f x = f (iter n f x) ∧ iter 0 f x = x
  #|thm iteri = [n : num, f : num -> 'A -> 'A, x : 'A] |- iteri (SUC n) f x = f n (iteri n f x) ∧ iteri 0 f x = x
  #|thm iterSr = |- ∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = iter n f (f x)
  #|thm iterS = |- ∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = f (iter n f x)
  #|thm iter_add = |- ∀ n m : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (n + m) f x = iter n f (iter m f x)
  #|thm iteriS = |- ∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri (SUC n) f x = f n (iteri n f x)
  #|thm `iterSr#v1` = |- ∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = iter n f (f x)
  #|thm `iterS#v1` = |- ∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = f (iter n f x)
  #|thm `iter_add#v1` = |- ∀ n m : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (n + m) f x = iter n f (iter m f x)
  #|thm `iteriS#v1` = |- ∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri (SUC n) f x = f n (iteri n f x)
  #|thm mul0n = |- ∀ n : num, 0 * n = 0
  #|thm muln0 = |- ∀ n : num, n * 0 = 0
  #|thm mul1n = |- ∀ n : num, 1 * n = n
  #|thm mulSn = |- ∀ m n : num, SUC m * n = n + m * n
  #|thm mulSnr = |- ∀ m n : num, SUC m * n = m * n + n
  #|thm mulnS = |- ∀ m n : num, m * SUC n = m + m * n
  #|thm mulnSr = |- ∀ m n : num, m * SUC n = m * n + m
  #|thm muln1 = |- ∀ n : num, n * 1 = n
  #|thm mulnC = |- ∀ m n : num, m * n = n * m
  #|thm muln_addl = |- ∀ m1 m2 n : num, (m1 + m2) * n = m1 * n + m2 * n
  #|thm muln_addr = |- ∀ m n1 n2 : num, m * (n1 + n2) = m * n1 + m * n2
  #|thm muln_subl = |- ∀ m n p : num, (m - n) * p = m * p - n * p
  #|thm muln_subr = |- ∀ m n p : num, m * (n - p) = m * n - m * p
  #|thm mulnA = |- ∀ m n p : num, m * (n * p) = m * n * p
  #|thm mulnCA = |- ∀ m n1 n2 : num, m * (n1 * n2) = n1 * (m * n2)
  #|thm mulnAC = |- ∀ m n p : num, n * m * p = n * p * m
  #|thm muln_eq0 = |- ∀ m n : num, m * n = 0 <=> m = 0 ∨ n = 0
  #|thm eqn_mul1 = |- ∀ m n : num, m * n = 1 <=> m = 1 ∧ n = 1
  #|thm muln_gt0 = |- ∀ m n : num, 0 < m * n <=> 0 < m ∧ 0 < n
  #|thm leq_pmull = |- ∀ m n : num, 0 < n ==> m <= n * m
  #|thm leq_pmulr = |- ∀ m n : num, 0 < n ==> m <= m * n
  #|thm leq_mul2l = |- ∀ m n1 n2 : num, m * n1 <= m * n2 <=> m = 0 ∨ n1 <= n2
  #|thm leq_mul2r = |- ∀ m n1 n2 : num, n1 * m <= n2 * m <=> m = 0 ∨ n1 <= n2
  #|thm leq_mul = |- ∀ m1 m2 n1 n2 : num, m1 <= n1 ==> m2 <= n2 ==> m1 * m2 <= n1 * n2
  #|thm eqn_mul2l = |- ∀ m n1 n2 : num, m * n1 = m * n2 <=> m = 0 ∨ n1 = n2
  #|thm eqn_mul2r = |- ∀ m n1 n2 : num, n1 * m = n2 * m <=> m = 0 ∨ n1 = n2
  #|thm leq_pmul2l = |- ∀ m n1 n2 : num, 0 < m ==> (m * n1 <= m * n2 <=> n1 <= n2)
  #|thm leq_pmul2r = |- ∀ m n1 n2 : num, 0 < m ==> (n1 * m <= n2 * m <=> n1 <= n2)
  #|thm eqn_pmul2l = |- ∀ m n1 n2 : num, 0 < m ==> (m * n1 = m * n2 <=> n1 = n2)
  #|thm eqn_pmul2r = |- ∀ m n1 n2 : num, 0 < m ==> (n1 * m = n2 * m <=> n1 = n2)
  #|thm ltn_mul2l = |- ∀ m n1 n2 : num, m * n1 < m * n2 <=> 0 < m ∧ n1 < n2
  #|thm ltn_mul2r = |- ∀ m n1 n2 : num, n1 * m < n2 * m <=> 0 < m ∧ n1 < n2
  #|thm ltn_pmul2l = |- ∀ m n1 n2 : num, 0 < m ==> (m * n1 < m * n2 <=> n1 < n2)
  #|thm ltn_pmul2r = |- ∀ m n1 n2 : num, 0 < m ==> (n1 * m < n2 * m <=> n1 < n2)
  #|thm ltn_Pmull = |- ∀ m n : num, 1 < n ==> 0 < m ==> m < n * m
  #|thm ltn_Pmulr = |- ∀ m n : num, 1 < n ==> 0 < m ==> m < m * n
  #|thm ltn_mul = |- ∀ m1 m2 n1 n2 : num, m1 < n1 ==> m2 < n2 ==> m1 * m2 < n1 * n2
  #|thm maxn_mulr = |- ∀ m n1 n2 : num, m * maxn n1 n2 = maxn (m * n1) (m * n2)
  #|thm maxn_mull = |- ∀ m1 m2 n : num, maxn m1 m2 * n = maxn (m1 * n) (m2 * n)
  #|thm minn_mulr = |- ∀ m n1 n2 : num, m * minn n1 n2 = minn (m * n1) (m * n2)
  #|thm minn_mull = |- ∀ m1 m2 n : num, minn m1 m2 * n = minn (m1 * n) (m2 * n)
  #|thm expn0 = |- ∀ m : num, EXP m 0 = 1
  #|thm expn1 = |- ∀ m : num, EXP m 1 = m
  #|thm expnS = |- ∀ m n : num, EXP m (SUC n) = m * EXP m n
  #|thm expnSr = |- ∀ m n : num, EXP m (SUC n) = EXP m n * m
  #|thm exp0n = |- ∀ n : num, 0 < n ==> EXP 0 n = 0
  #|thm exp1n = |- ∀ n : num, EXP 1 n = 1
  #|thm expn_add = |- ∀ m n1 n2 : num, EXP m (n1 + n2) = EXP m n1 * EXP m n2
  #|thm expn_mull = |- ∀ m1 m2 n : num, EXP (m1 * m2) n = EXP m1 n * EXP m2 n
  #|thm expn_mulr = |- ∀ m n1 n2 : num, EXP m (n1 * n2) = EXP (EXP m n1) n2
  #|thm expn_gt0 = |- ∀ m n : num, 0 < EXP m n <=> 0 < m ∨ n = 0
  #|thm expn_eq0 = |- ∀ m e : num, EXP m e = 0 <=> m = 0 ∧ 0 < e
  #|thm ltn_expl = |- ∀ m n : num, 1 < m ==> n < EXP m n
  #|thm leq_exp2l = |- ∀ m n1 n2 : num, 1 < m ==> (EXP m n1 <= EXP m n2 <=> n1 <= n2)
  #|thm ltn_exp2l = |- ∀ m n1 n2 : num, 1 < m ==> (EXP m n1 < EXP m n2 <=> n1 < n2)
  #|thm eqn_exp2l = |- ∀ m n1 n2 : num, 1 < m ==> (EXP m n1 = EXP m n2 <=> n1 = n2)
  #|thm expnI = |- ∀ m : num, 1 < m ==> (∀ e1 e2 : num, EXP m e1 = EXP m e2 ==> e1 = e2)
  #|thm leq_pexp2l = |- ∀ m n1 n2 : num, 0 < m ==> n1 <= n2 ==> EXP m n1 <= EXP m n2
  #|thm ltn_pexp2l = |- ∀ m n1 n2 : num, 0 < m ==> EXP m n1 < EXP m n2 ==> n1 < n2
  #|thm ltn_exp2r = |- ∀ m n e : num, 0 < e ==> (EXP m e < EXP n e <=> m < n)
  #|thm leq_exp2r = |- ∀ m n e : num, 0 < e ==> (EXP m e <= EXP n e <=> m <= n)
  #|thm eqn_exp2r = |- ∀ m n e : num, 0 < e ==> (EXP m e = EXP n e <=> m = n)
  #|thm expIn = |- ∀ e : num, 0 < e ==> (∀ m n : num, EXP m e = EXP n e ==> m = n)
  #|thm fact0 = |- FACT 0 = 1
  #|thm factS = |- ∀ n : num, FACT (SUC n) = SUC n * FACT n
  #|thm fact_gt0 = |- ∀ n : num, 0 < FACT n
  #|thm odd = |- odd = ODD
  #|thm odd0 = |- odd 0 <=> F
  #|thm oddS = |- ∀ n : num, odd (SUC n) <=> ¬odd n
  #|thm odd1 = |- odd 1 <=> T
  #|thm odd_add = |- ∀ m n : num, odd (m + n) <=> XOR (odd m) (odd n)
  #|thm odd_sub = |- ∀ m n : num, n <= m ==> (odd (m - n) <=> XOR (odd m) (odd n))
  #|thm odd_opp = |- ∀ i m : num, (odd m <=> F) ==> i < m ==> (odd (m - i) <=> odd i)
  #|thm odd_mul = |- ∀ m n : num, odd (m * n) <=> odd m ∧ odd n
  #|thm odd_exp = |- ∀ m n : num, odd (EXP m n) <=> n = 0 ∨ odd m
  #|thm double = |- double 0 = 0 ∧ (∀ n : num, double (SUC n) = SUC (SUC (double n)))
  #|thm double0 = |- double 0 = 0
  #|thm doubleS = |- ∀ n : num, double (SUC n) = SUC (SUC (double n))
  #|thm addnn = |- ∀ n : num, n + n = double n
  #|thm mul2n = |- ∀ m : num, 2 * m = double m
  #|thm muln2 = |- ∀ m : num, m * 2 = double m
  #|thm double_add = |- ∀ m n : num, double (m + n) = double m + double n
  #|thm double_sub = |- ∀ m n : num, double (m - n) = double m - double n
  #|thm leq_double = |- ∀ m n : num, double m <= double n <=> m <= n
  #|thm ltn_double = |- ∀ m n : num, double m < double n <=> m < n
  #|thm ltn_Sdouble = |- ∀ m n : num, SUC (double m) < double n <=> m < n
  #|thm leq_Sdouble = |- ∀ m n : num, double m <= SUC (double n) <=> m <= n
  #|thm odd_double = |- ∀ n : num, odd (double n) <=> F
  #|thm double_gt0 = |- ∀ n : num, 0 < double n <=> 0 < n
  #|thm double_eq0 = |- ∀ n : num, double n = 0 <=> n = 0
  #|thm double_mull = |- ∀ m n : num, double (m * n) = double m * n
  #|thm double_mulr = |- ∀ m n : num, double (m * n) = m * double n
  #|thm half_def = |- HALF 0 = (0, 0) ∧ (∀ n : num, HALF (SUC n) = (SND (HALF n), SUC (FST (HALF n))))
  #|thm half = |- half = o FST[num, num] HALF
  #|thm uphalf = |- uphalf = o SND[num, num] HALF
  #|thm half0 = |- half 0 = 0
  #|thm uphalf0 = |- uphalf 0 = 0
  #|thm halfS = |- ∀ n : num, half (SUC n) = uphalf n
  #|thm uphalfS = |- ∀ n : num, uphalf (SUC n) = SUC (half n)
  #|thm doubleK = |- ∀ x : num, half (double x) = x
  #|thm half_double = |- ∀ x : num, half (double x) = x
  #|thm double_inj = |- ∀ m n : num, double m = double n ==> m = n
  #|thm uphalf_double = |- ∀ n : num, uphalf (double n) = n
  #|thm uphalf_half = |- ∀ n : num, uphalf n = COND (odd n) 1 0 + half n
  #|thm odd_double_half = |- ∀ n : num, COND (odd n) 1 0 + double (half n) = n
  #|thm half_bit_double = |- ∀ n : num, ∀ b : bool, half (COND b 1 0 + double n) = n
  #|thm half_add = |- ∀ m n : num, half (m + n) = COND (odd m ∧ odd n) 1 0 + (half m + half n)
  #|thm half_leq = |- ∀ m n : num, m <= n ==> half m <= half n
  #|thm half_gt0 = |- ∀ n : num, 0 < half n <=> 1 < n
  #|thm mulnn = |- ∀ m : num, m * m = EXP m 2
  #|thm sqrn_add = |- ∀ m n : num, EXP (m + n) 2 = EXP m 2 + EXP n 2 + 2 * (m * n)
  #|thm sqrn_sub = |- ∀ m n : num, n <= m ==> EXP (m - n) 2 = EXP m 2 + EXP n 2 - 2 * (m * n)
  #|thm sqrn_add_sub = |- ∀ m n : num, n <= m ==> EXP (m + n) 2 - 4 * (m * n) = EXP (m - n) 2
  #|thm subn_sqr = |- ∀ m n : num, EXP m 2 - EXP n 2 = (m - n) * (m + n)
  #|thm ltn_sqr = |- ∀ m n : num, EXP m 2 < EXP n 2 <=> m < n
  #|thm leq_sqr = |- ∀ m n : num, EXP m 2 <= EXP n 2 <=> m <= n
  #|thm sqrn_gt0 = |- ∀ n : num, 0 < EXP n 2 <=> 0 < n
  #|thm eqn_sqr = |- ∀ m n : num, EXP m 2 = EXP n 2 <=> m = n
  #|thm sqrn_inj = |- ∀ m n : num, EXP m 2 = EXP n 2 ==> m = n
  #|thm leqif = |- ∀ m n : num, ∀ c : bool, leqif m n c <=> m <= n ∧ (m = n <=> c)
  #|thm leqifP = |- ∀ m n : num, ∀ c : bool, leqif m n c <=> COND c (m = n) (m < n)
  #|thm leqif_imp_le = |- ∀ m n : num, ∀ c : bool, leqif m n c ==> m <= n
  #|thm leqif_imp_eq = |- ∀ m n : num, ∀ c : bool, leqif m n c ==> (m = n <=> c)
  #|thm leqif_refl = |- ∀ m : num, ∀ c : bool, leqif m m c <=> c
  #|thm leqif_trans = |- ∀ m1 m2 m3 : num, ∀ c1 c2 : bool, leqif m1 m2 c1 ==> leqif m2 m3 c2 ==> leqif m1 m3 (c1 ∧ c2)
  #|thm monotone_leqif = |- ∀ f : num -> num, (∀ m n : num, f m <= f n <=> m <= n) ==> (∀ m n : num, ∀ c : bool, leqif (f m) (f n) c <=> leqif m n c)
  #|thm leqif_geq = |- ∀ m n : num, m <= n ==> leqif m n (n <= m)
  #|thm leqif_eq = |- ∀ m n : num, m <= n ==> leqif m n (m = n)
  #|thm geq_leqif = |- ∀ a b : num, ∀ C : bool, leqif a b C ==> (b <= a <=> C)
  #|thm ltn_leqif = |- ∀ a b : num, ∀ C : bool, leqif a b C ==> (a < b <=> ¬C)
  #|thm leqif_add = |- ∀ m1 n1 : num, ∀ c1 : bool, ∀ m2 n2 : num, ∀ c2 : bool, leqif m1 n1 c1 ==> leqif m2 n2 c2 ==> leqif (m1 + m2) (n1 + n2) (c1 ∧ c2)
  #|thm leqif_mul = |- ∀ m1 n1 : num, ∀ c1 : bool, ∀ m2 n2 : num, ∀ c2 : bool, leqif m1 n1 c1 ==> leqif m2 n2 c2 ==> leqif (m1 * m2) (n1 * n2) (n1 * n2 = 0 ∨ c1 ∧ c2)
  #|thm nat_Cauchy = |- ∀ m n : num, leqif (2 * (m * n)) (EXP m 2 + EXP n 2) (m = n)
  #|thm nat_AGM2 = |- ∀ m n : num, leqif (4 * (m * n)) (EXP (m + n) 2) (m = n)
  #|thm distn = |- ∀ m n : num, distn m n = m - n + (n - m)
  #|thm distnC = |- ∀ m n : num, distn m n = distn n m
  #|thm distn_add2l = |- ∀ d m n : num, distn (d + m) (d + n) = distn m n
  #|thm distn_add2r = |- ∀ d m n : num, distn (m + d) (n + d) = distn m n
  #|thm distnEr = |- ∀ m n : num, m <= n ==> distn m n = n - m
  #|thm distnEl = |- ∀ m n : num, n <= m ==> distn m n = m - n
  #|thm dist0n = |- ∀ n : num, distn 0 n = n
  #|thm distn0 = |- ∀ n : num, distn n 0 = n
  #|thm distnn = |- ∀ m : num, distn m m = 0
  #|thm distn_eq0 = |- ∀ m n : num, distn m n = 0 <=> m = n
  #|thm distnS = |- ∀ m : num, distn m (SUC m) = 1
  #|thm distSn = |- ∀ m : num, distn (SUC m) m = 1
  #|thm distn_eq1 = |- ∀ m n : num, distn m n = 1 <=> COND (m < n) (SUC m = n) (m = SUC n)
  #|thm leqif_add_distn = |- ∀ m n p : num, leqif (distn m p) (distn m n + distn n p) (m <= n ∧ n <= p ∨ p <= n ∧ n <= m)
  #|thm leq_add_distn = |- ∀ m n p : num, distn m p <= distn m n + distn n p
  #|thm sqrn_distn = |- ∀ m n : num, EXP (distn m n) 2 + 2 * (m * n) = EXP m 2 + EXP n 2
  #|
  #|state pair_def maxn
  #|state pair_def minn
  #|state pair_def (|- iter['A] = `@` (λ iter : prod(num, prod(num, prod(num, num))) -> num -> ('A -> 'A) -> 'A -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter _v1 (SUC n) f x = f (iter _v1 n f x)) ∧ (∀ f : 'A -> 'A, ∀ x : 'A, iter _v1 0 f x = x)) (105, 116, 101, 114))
  #|state pair_def iter
  #|state pair_def (|- iteri['A] = `@` (λ iteri : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> (num -> 'A -> 'A) -> 'A -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri _v1 (SUC n) f x = f n (iteri _v1 n f x)) ∧ (∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri _v1 0 f x = x)) (105, 116, 101, 114, 105))
  #|state pair_def iteri
  #|state pair_def (|- double = `@` (λ double : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), double _v1 0 = 0 ∧ (∀ n : num, double _v1 (SUC n) = SUC (SUC (double _v1 n)))) (100, 111, 117, 98, 108, 101))
  #|state pair_def double
  #|state pair_def (|- HALF = `@` (λ HALF : prod(num, prod(num, prod(num, num))) -> num -> prod(num, num), ∀ _v1 : prod(num, prod(num, prod(num, num))), HALF _v1 0 = (0, 0) ∧ (∀ n : num, HALF _v1 (SUC n) = (SND (HALF _v1 n), SUC (FST (HALF _v1 n))))) (72, 65, 76, 70))
  #|state pair_def half_def
  #|state pair_def leqif
  #|state pair_def distn
  #|state spec ["iter"] (|- ∃ iter : num -> ('A -> 'A) -> 'A -> 'A, (∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = f (iter n f x)) ∧ (∀ f : 'A -> 'A, ∀ x : 'A, iter 0 f x = x)) => (|- (∀ n : num, ∀ f : 'A -> 'A, ∀ x : 'A, iter (SUC n) f x = f (iter n f x)) ∧ (∀ f : 'A -> 'A, ∀ x : 'A, iter 0 f x = x))
  #|state spec ["iteri"] (|- ∃ iteri : num -> (num -> 'A -> 'A) -> 'A -> 'A, (∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri (SUC n) f x = f n (iteri n f x)) ∧ (∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri 0 f x = x)) => (|- (∀ n : num, ∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri (SUC n) f x = f n (iteri n f x)) ∧ (∀ f : num -> 'A -> 'A, ∀ x : 'A, iteri 0 f x = x))
  #|state spec ["double"] (|- ∃ double : num -> num, double 0 = 0 ∧ (∀ n : num, double (SUC n) = SUC (SUC (double n)))) => double
  #|state spec ["HALF"] (|- ∃ HALF : num -> prod(num, num), HALF 0 = (0, 0) ∧ (∀ n : num, HALF (SUC n) = (SND (HALF n), SUC (FST (HALF n))))) => half_def

///|
fn init {
  @theory.register_interface("Formal_ineqs/lib/ssrnat", theory_interface)
}
