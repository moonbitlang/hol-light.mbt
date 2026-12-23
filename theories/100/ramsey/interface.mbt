// Checked-in human-readable theory interface for 100/ramsey.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/ramsey`.

///|
pub let theory_interface : String =
  #|theory "100/ramsey"
  #|
  #|thm AND1_THM = |- ∀ t1 t2 : bool, t1 ∧ t2 ==> t1
  #|thm AND2_THM = |- ∀ t1 t2 : bool, t1 ∧ t2 ==> t2
  #|thm AND_IMP_INTRO = |- ∀ t1 t2 t3 : bool, t1 ==> t2 ==> (t3 <=> t1) ∧ t2 ==> t3
  #|thm AND_INTRO_THM = |- ∀ t1 t2 : bool, t1 ==> t2 ==> t1 ∧ t2
  #|thm BOOL_EQ_DISTINCT = |- ¬(T <=> F) ∧ ¬(F <=> T)
  #|thm EQ_EXPAND = |- ∀ t1 t2 : bool, (t1 <=> t2) <=> t1 ∧ t2 ∨ ¬t1 ∧ ¬t2
  #|thm EQ_IMP_THM = |- ∀ t1 t2 : bool, (t1 <=> t2) <=> (t1 ==> t2) ∧ (t2 ==> t1)
  #|thm FALSITY = |- ∀ t : bool, F ==> t
  #|thm F_IMP = |- ∀ t : bool, ¬t ==> t ==> F
  #|thm IMP_DISJ_THM = |- ∀ t1 t2 : bool, t1 ==> t2 <=> ¬t1 ∨ t2
  #|thm IMP_F = |- ∀ t : bool, (t ==> F) ==> ¬t
  #|thm IMP_F_EQ_F = |- ∀ t : bool, t ==> F <=> t <=> F
  #|thm LEFT_AND_OVER_OR = |- ∀ t1 t2 t3 : bool, t1 ∧ (t2 ∨ t3) <=> t1 ∧ t2 ∨ t1 ∧ t3
  #|thm LEFT_OR_OVER_AND = |- ∀ t1 t2 t3 : bool, t1 ∨ t2 ∧ t3 <=> (t1 ∨ t2) ∧ (t1 ∨ t3)
  #|thm NOT_AND = [t : bool] |- ¬(t ∧ ¬t)
  #|thm NOT_F = |- ∀ t : bool, ¬t ==> (t <=> F)
  #|thm OR_ELIM_THM = |- ∀ t t1 t2 : bool, t1 ∨ t2 ==> (t1 ==> t) ==> (t2 ==> t) ==> t
  #|thm OR_IMP_THM = |- ∀ t1 t2 : bool, (t1 <=> t2 ∨ t1) <=> t2 ==> t1
  #|thm OR_INTRO_THM1 = |- ∀ t1 t2 : bool, t1 ==> t1 ∨ t2
  #|thm OR_INTRO_THM2 = |- ∀ t1 t2 : bool, t2 ==> t1 ∨ t2
  #|thm RIGHT_AND_OVER_OR = |- ∀ t1 t2 t3 : bool, (t2 ∨ t3) ∧ t1 <=> t2 ∧ t1 ∨ t3 ∧ t1
  #|thm RIGHT_OR_OVER_AND = |- ∀ t1 t2 t3 : bool, t2 ∧ t3 ∨ t1 <=> (t2 ∨ t1) ∧ (t3 ∨ t1)
  #|thm ZERO_LESS_EQ = |- ∀ n : num, 0 <= n
  #|thm LESS_EQ_MONO = |- ∀ m n : num, SUC m <= SUC n <=> m <= n
  #|thm NOT_LESS = |- ∀ m n : num, ¬(m < n) <=> n <= m
  #|thm LESS_0 = |- ∀ n : num, 0 < SUC n
  #|thm LESS_EQ_REFL = |- ∀ n : num, n <= n
  #|thm LESS_EQUAL_ANTISYM = |- ∀ m n : num, m <= n ∧ n <= m ==> m = n
  #|thm NOT_LESS_0 = |- ∀ m : num, ¬(m < 0)
  #|thm LESS_TRANS = |- ∀ m n p : num, m < n ∧ n < p ==> m < p
  #|thm LESS_LEMMA1 = |- ∀ m n : num, m < SUC n ==> m = n ∨ m < n
  #|thm LESS_SUC_REFL = |- ∀ n : num, n < SUC n
  #|thm FACT_LESS = |- ∀ n : num, 0 < FACT n
  #|thm LESS_EQ_SUC_REFL = |- ∀ n : num, n <= SUC n
  #|thm LESS_EQ_ADD = |- ∀ m n : num, m <= m + n
  #|thm GREATER_EQ = |- ∀ n m : num, m >= n <=> n <= m
  #|thm LESS_EQUAL_ADD = |- ∀ n m : num, m <= n ==> (∃ d : num, n = m + d)
  #|thm LESS_EQ_IMP_LESS_SUC = |- ∀ m n : num, m <= n ==> m < SUC n
  #|thm LESS_IMP_LESS_OR_EQ = |- ∀ m n : num, m < n ==> m <= n
  #|thm LESS_MONO_ADD = |- ∀ m n p : num, m < n ==> m + p < n + p
  #|thm LESS_SUC = |- ∀ m n : num, m < n ==> m < SUC n
  #|thm LESS_CASES = |- ∀ m n : num, m < n ∨ n <= m
  #|thm LESS_EQ = |- ∀ m n : num, m < n <=> SUC m <= n
  #|thm LESS_OR_EQ = |- ∀ m n : num, m <= n <=> m < n ∨ m = n
  #|thm LESS_ADD_1 = |- ∀ n m : num, m < n ==> (∃ d : num, n = m + (d + 1))
  #|thm SUC_SUB1 = |- ∀ m : num, SUC m - 1 = m
  #|thm LESS_MONO_EQ = |- ∀ m n : num, SUC m < SUC n <=> m < n
  #|thm LESS_ADD_SUC = |- ∀ m n : num, m < m + SUC n
  #|thm LESS_REFL = |- ∀ n : num, ¬(n < n)
  #|thm INV_SUC_EQ = |- ∀ m n : num, SUC m = SUC n <=> m = n
  #|thm LESS_EQ_CASES = |- ∀ m n : num, m <= n ∨ n <= m
  #|thm LESS_EQ_TRANS = |- ∀ m n p : num, m <= n ∧ n <= p ==> m <= p
  #|thm LESS_THM = |- ∀ m n : num, m < SUC n <=> m = n ∨ m < n
  #|thm GREATER = |- ∀ n m : num, m > n <=> n < m
  #|thm LESS_EQ_0 = |- ∀ m : num, m <= 0 <=> m = 0
  #|thm OR_LESS = |- ∀ m n : num, SUC m <= n ==> m < n
  #|thm SUB_EQUAL_0 = |- ∀ n : num, n - n = 0
  #|thm SUB_MONO_EQ = |- ∀ m n : num, SUC m - SUC n = m - n
  #|thm NOT_SUC_LESS_EQ = |- ∀ n m : num, ¬(SUC n <= m) <=> m <= n
  #|thm SUC_NOT = |- ∀ n : num, ¬(0 = SUC n)
  #|thm LESS_LESS_CASES = |- ∀ m n : num, m = n ∨ m < n ∨ n < m
  #|thm NOT_LESS_EQUAL = |- ∀ m n : num, ¬(m <= n) <=> n < m
  #|thm LESS_EQ_EXISTS = |- ∀ m n : num, m <= n <=> (∃ d : num, n = m + d)
  #|thm LESS_MONO_ADD_EQ = |- ∀ m n p : num, m + p < n + p <=> m < n
  #|thm LESS_LESS_EQ_TRANS = |- ∀ m n p : num, m < n ∧ n <= p ==> m < p
  #|thm SUB_SUB = |- ∀ b c : num, c <= b ==> (∀ a : num, a - (b - c) = a + c - b)
  #|thm LESS_CASES_IMP = |- ∀ m n : num, ¬(m < n) ∧ ¬(m = n) ==> n < m
  #|thm SUB_LESS_EQ = |- ∀ n m : num, n - m <= n
  #|thm SUB_EQ_EQ_0 = |- ∀ m n : num, m - n = m <=> m = 0 ∨ n = 0
  #|thm SUB_LEFT_LESS_EQ = |- ∀ m n p : num, m <= n - p <=> m + p <= n ∨ m <= 0
  #|thm SUB_LEFT_GREATER_EQ = |- ∀ m n p : num, m >= n - p <=> m + p >= n
  #|thm LESS_EQ_LESS_TRANS = |- ∀ m n p : num, m <= n ∧ n < p ==> m < p
  #|thm LESS_0_CASES = |- ∀ m : num, 0 = m ∨ 0 < m
  #|thm LESS_OR = |- ∀ m n : num, m < n ==> SUC m <= n
  #|thm SUB = |- (∀ m : num, 0 - m = 0) ∧ (∀ m n : num, SUC m - n = COND (m < n) 0 (SUC (m - n)))
  #|thm LESS_MULT_MONO = |- ∀ m i n : num, SUC n * m < SUC n * i <=> m < i
  #|thm LESS_MONO_MULT = |- ∀ m n p : num, m <= n ==> m * p <= n * p
  #|thm LESS_MULT2 = |- ∀ m n : num, 0 < m ∧ 0 < n ==> 0 < m * n
  #|thm SUBSET_FINITE = |- ∀ s : '?1 -> bool, FINITE s ==> (∀ t : '?1 -> bool, SUBSET t s ==> FINITE t)
  #|thm LESS_EQ_SUC = [m : num] |- ∀ n : num, m <= SUC n <=> m = SUC n ∨ m <= n
  #|thm INFINITE_MEMBER = |- ∀ s : 'A -> bool, INFINITE s ==> (∃ x : 'A, IN x s)
  #|thm INFINITE_CHOOSE = |- ∀ s : 'A -> bool, INFINITE s ==> IN (`@` s) s
  #|thm INFINITE_DELETE = |- ∀ t : 'A -> bool, ∀ x : 'A, INFINITE (DELETE t x) <=> INFINITE t
  #|thm INFINITE_INSERT = |- ∀ x : 'A, ∀ t : 'A -> bool, INFINITE (INSERT x t) <=> INFINITE t
  #|thm SIZE_INSERT = [n : num] |- ∀ x : 'A, ∀ t : 'A -> bool, ¬IN x t ∧ HAS_SIZE t n ==> HAS_SIZE (INSERT x t) (SUC n)
  #|thm SIZE_DELETE = [n : num] |- ∀ x : 'A, ∀ t : 'A -> bool, IN x t ∧ HAS_SIZE t (SUC n) ==> HAS_SIZE (DELETE t x) n
  #|thm SIZE_EXISTS = |- ∀ s : 'A -> bool, ∀ N : num, HAS_SIZE s (SUC N) ==> (∃ x : 'A, IN x s)
  #|thm SUBSET_DELETE = |- ∀ s t : 'A -> bool, ∀ x : 'A, SUBSET s t ==> SUBSET (DELETE s x) t
  #|thm INFINITE_FINITE_CHOICE = |- ∀ n : num, ∀ s : 'A -> bool, INFINITE s ==> (∃ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t n)
  #|thm IMAGE_WOP_LEMMA = [f : num -> 'A] |- ∀ N : num, ∀ t : num -> bool, ∀ u : 'A -> bool, SUBSET u (IMAGE f t) ∧ HAS_SIZE u (SUC N) ==> (∃ n : num, ∃ v : 'A -> bool, u = INSERT (f n) v ∧ (∀ y : 'A, IN y v ==> (∃ m : num, y = f m ∧ n < m)))
  #|thm COLOURING_LEMMA = |- ∀ M : num, ∀ col : 'A -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ n : 'A, IN n s ==> col n <= M) ==> (∃ c : num, ∃ t : 'A -> bool, SUBSET t s ∧ INFINITE t ∧ (∀ n : 'A, IN n t ==> col n = c))
  #|thm COLOURING_THM = |- ∀ M : num, ∀ col : num -> num, (∀ n : num, col n <= M) ==> (∃ c : num, ∃ s : num -> bool, INFINITE s ∧ (∀ n : num, IN n s ==> col n = c))
  #|thm RAMSEY_LEMMA1 = [M : num, N : num] |- (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t N ==> C t <= M) ==> (∃ t : 'A -> bool, ∃ c : num, INFINITE t ∧ SUBSET t s ∧ (∀ u : 'A -> bool, SUBSET u t ∧ HAS_SIZE u N ==> C u = c))) ==> (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t (SUC N) ==> C t <= M) ==> (∃ t : 'A -> bool, ∃ c : num, INFINITE t ∧ SUBSET t s ∧ ¬IN (`@` s) t ∧ (∀ u : 'A -> bool, SUBSET u t ∧ HAS_SIZE u N ==> C (INSERT (`@` s) u) = c)))
  #|thm RAMSEY_LEMMA2 = [M : num, N : num] |- (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t (SUC N) ==> C t <= M) ==> (∃ t : 'A -> bool, ∃ c : num, INFINITE t ∧ SUBSET t s ∧ ¬IN (`@` s) t ∧ (∀ u : 'A -> bool, SUBSET u t ∧ HAS_SIZE u N ==> C (INSERT (`@` s) u) = c))) ==> (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t (SUC N) ==> C t <= M) ==> (∃ t : num -> 'A -> bool, ∃ x : num -> 'A, ∃ col : num -> num, (∀ n : num, col n <= M) ∧ (∀ n : num, SUBSET (t n) s) ∧ (∀ n : num, SUBSET (t (SUC n)) (t n)) ∧ (∀ n : num, ¬IN (x n) (t n)) ∧ (∀ n : num, IN (x (SUC n)) (t n)) ∧ (∀ n : num, IN (x n) s) ∧ (∀ n : num, ∀ u : 'A -> bool, SUBSET u (t n) ∧ HAS_SIZE u N ==> C (INSERT (x n) u) = col n)))
  #|thm RAMSEY_LEMMA3 = [M : num, N : num] |- (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t (SUC N) ==> C t <= M) ==> (∃ t : num -> 'A -> bool, ∃ x : num -> 'A, ∃ col : num -> num, (∀ n : num, col n <= M) ∧ (∀ n : num, SUBSET (t n) s) ∧ (∀ n : num, SUBSET (t (SUC n)) (t n)) ∧ (∀ n : num, ¬IN (x n) (t n)) ∧ (∀ n : num, IN (x (SUC n)) (t n)) ∧ (∀ n : num, IN (x n) s) ∧ (∀ n : num, ∀ u : 'A -> bool, SUBSET u (t n) ∧ HAS_SIZE u N ==> C (INSERT (x n) u) = col n))) ==> (∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t (SUC N) ==> C t <= M) ==> (∃ t : 'A -> bool, ∃ c : num, INFINITE t ∧ SUBSET t s ∧ (∀ u : 'A -> bool, SUBSET u t ∧ HAS_SIZE u (SUC N) ==> C u = c)))
  #|thm RAMSEY = |- ∀ M N : num, ∀ C : ('A -> bool) -> num, ∀ s : 'A -> bool, INFINITE s ∧ (∀ t : 'A -> bool, SUBSET t s ∧ HAS_SIZE t N ==> C t <= M) ==> (∃ t : 'A -> bool, ∃ c : num, INFINITE t ∧ SUBSET t s ∧ (∀ u : 'A -> bool, SUBSET u t ∧ HAS_SIZE u N ==> C u = c))

///|
fn init {
  @theory.register_interface("100/ramsey", theory_interface)
}
