// Checked-in human-readable theory interface for Examples/hol88.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/hol88`.

///|
pub let theory_interface : String =
  #|theory "Examples/hol88"
  #|
  #|thm AND1_THM = |- ∀ t1 t2 : bool, t1 ∧ t2 ==> t1
  #|thm AND2_THM = |- ∀ t1 t2 : bool, t1 ∧ t2 ==> t2
  #|thm AND_IMP_INTRO = |- ∀ t1 t2 t3 : bool, t1 ==> t2 ==> t3 <=> t1 ∧ t2 ==> t3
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
  #|thm SUB_EQ_EQ_0 = |- ∀ m n : num, (m - n = m <=> m = 0) ∨ n = 0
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

///|
fn init {
  @theory.register_interface("Examples/hol88", theory_interface)
}
