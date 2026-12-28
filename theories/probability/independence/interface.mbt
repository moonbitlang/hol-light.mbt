// Checked-in human-readable theory interface for Probability/independence.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/probability/independence`.

///|
pub let theory_interface : String =
  #|theory "Probability/independence"
  #|
  #|const indep_events : prob_space('A) -> ('A -> bool) -> ('A -> bool) -> bool
  #|const limsup_events : (num -> 'A -> bool) -> 'A -> bool
  #|const indep_events_seq : prob_space('A) -> (num -> 'A -> bool) -> bool
  #|
  #|def indep_events['A] = (λ _v1 : prob_space('A), λ _v2 _v3 : 'A -> bool, IN _v2 (prob_events _v1) ∧ IN _v3 (prob_events _v1) ∧ prob _v1 (INTER _v2 _v3) = real_mul (prob _v1 _v2) (prob _v1 _v3))
  #|def limsup_events['A] = (λ _v1 : num -> 'A -> bool, INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ m : num, SETSPEC `GEN%PVAR%1` (IN m UNIV[num]) (UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (n >= m) (_v1 n)))))))
  #|def indep_events_seq['A] = (λ _v1 : prob_space('A), λ _v2 : num -> 'A -> bool, (∀ n : num, IN (_v2 n) (prob_events _v1)) ∧ (∀ S : num -> bool, FINITE S ∧ ¬(S = EMPTY[num]) ==> prob _v1 (INTERS (IMAGE _v2 S)) = product S (λ i : num, prob _v1 (_v2 i))))
  #|
  #|thm indep_events = |- ∀ a : 'A -> bool, ∀ p : prob_space('A), ∀ b : 'A -> bool, indep_events p a b <=> IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p (INTER a b) = real_mul (prob p a) (prob p b)
  #|thm INDEP_EVENTS_SYM = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, indep_events p a b <=> indep_events p b a
  #|thm INDEP_EVENTS_EMPTY = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> indep_events p a EMPTY['A]
  #|thm INDEP_EVENTS_SPACE = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> indep_events p a (prob_carrier p)
  #|thm INDEP_EVENTS_COMPL = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, indep_events p a b ==> indep_events p a (DIFF (prob_carrier p) b)
  #|thm INDEP_EVENTS_COMPL_BOTH = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, indep_events p a b ==> indep_events p (DIFF (prob_carrier p) a) (DIFF (prob_carrier p) b)
  #|thm INDEP_EVENTS_PROB_ZERO = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 0 ==> indep_events p a b
  #|thm INDEP_EVENTS_PROB_ONE = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 1 ==> indep_events p a b
  #|thm limsup_events = |- ∀ A : num -> 'A -> bool, limsup_events A = INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ m : num, SETSPEC `GEN%PVAR%1` (IN m UNIV[num]) (UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (n >= m) (A n))))))
  #|thm LIMSUP_EVENTS_ALT = |- ∀ A : num -> 'A -> bool, limsup_events A = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (∀ m : num, ∃ n : num, n >= m ∧ IN x (A n)) x)
  #|thm COND_PROB_SELF = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ∧ real_lt (real_of_num 0) (prob p a) ==> cond_prob p a a = real_of_num 1
  #|thm COND_PROB_INTER = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ ¬(prob p b = real_of_num 0) ==> prob p (INTER a b) = real_mul (cond_prob p a b) (prob p b)
  #|thm INDEP_EVENTS_COND_PROB = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ real_lt (real_of_num 0) (prob p b) ==> (indep_events p a b <=> cond_prob p a b = prob p a)
  #|thm LIMSUP_EVENTS_IN_EVENTS = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ==> IN (limsup_events A) (prob_events p)
  #|thm LIMSUP_SUBSET_TAIL = |- ∀ A : num -> 'A -> bool, ∀ m : num, SUBSET (limsup_events A) (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= m) (A n))))
  #|thm TAIL_UNION_DECREASING = |- ∀ A : num -> 'A -> bool, ∀ m : num, SUBSET (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= SUC m) (A n)))) (UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (n >= m) (A n))))
  #|thm COUNTABLE_GSPEC_NUM = |- ∀ f : num -> 'B, ∀ P : num -> bool, COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'B, ∃ n : num, SETSPEC `GEN%PVAR%1` (P n) (f n)))
  #|thm TAIL_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, (∀ n : num, IN (B n) (prob_events p)) ==> IN (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= m) (B n)))) (prob_events p)
  #|thm UNIONS_IMAGE_NUMSEG_FULL = |- ∀ B : num -> 'A -> bool, UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (UNIONS (IMAGE B (`..` 0 n))))) = UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (B n)))
  #|thm PROB_FINITE_SUBADDITIVE' = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ k : num, (∀ i : num, i <= k ==> IN (B i) (prob_events p)) ==> real_le (prob p (UNIONS (IMAGE B (`..` 0 k)))) (sum (`..` 0 k) (λ i : num, prob p (B i)))
  #|thm PROB_CONTINUITY_FROM_BELOW' = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ∧ (∀ n : num, SUBSET (B n) (B (SUC n))) ==> `--->` (λ n : num, prob p (B n)) (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n))))) sequentially
  #|thm FINITE_UNION_CONVERGENCE = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ==> `--->` (λ n : num, prob p (UNIONS (IMAGE B (`..` 0 n)))) (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n))))) sequentially
  #|thm FINITE_UNION_BOUNDED_BY_INFSUM = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ n : num, (∀ n : num, IN (B n) (prob_events p)) ∧ real_summable (from 0) (λ i : num, prob p (B i)) ==> real_le (prob p (UNIONS (IMAGE B (`..` 0 n)))) (real_infsum (from 0) (λ i : num, prob p (B i)))
  #|thm PROB_COUNTABLE_SUBADDITIVE_INDEXED = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ∧ real_summable (from 0) (λ i : num, prob p (B i)) ==> real_le (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n))))) (real_infsum (from 0) (λ i : num, prob p (B i)))
  #|thm PROB_COUNTABLE_UNION_ZERO = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ∧ (∀ n : num, prob p (B n) = real_of_num 0) ==> prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n)))) = real_of_num 0
  #|thm PROB_COUNTABLE_INTER_ONE = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ∧ (∀ n : num, prob p (B n) = real_of_num 1) ==> prob p (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n)))) = real_of_num 1
  #|thm REAL_LE_SEQUENTIALLY = |- ∀ c : real, ∀ f : num -> real, (∀ n : num, real_le c (f n)) ∧ `--->` f (real_of_num 0) sequentially ==> real_le c (real_of_num 0)
  #|thm UNIONS_GEQ_SHIFT = |- ∀ B : num -> 'A -> bool, ∀ m : num, GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= m) (B n)) = GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (B (n + m)))
  #|thm PROB_TAIL_SUBADDITIVE = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, (∀ n : num, IN (B n) (prob_events p)) ∧ real_summable (from 0) (λ i : num, prob p (B i)) ==> real_le (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= m) (B n))))) (real_infsum (from m) (λ i : num, prob p (B i)))
  #|thm TAIL_INFSUM_TENDS_TO_ZERO = |- ∀ f : num -> real, (∀ i : num, real_le (real_of_num 0) (f i)) ∧ real_summable (from 0) f ==> `--->` (λ n : num, real_infsum (from (SUC n)) f) (real_of_num 0) sequentially
  #|thm FIRST_BOREL_CANTELLI = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, (∀ n : num, IN (B n) (prob_events p)) ∧ real_summable (from 0) (λ i : num, prob p (B i)) ==> prob p (limsup_events B) = real_of_num 0
  #|thm indep_events_seq = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, indep_events_seq p B <=> (∀ n : num, IN (B n) (prob_events p)) ∧ (∀ S : num -> bool, FINITE S ∧ ¬(S = EMPTY[num]) ==> prob p (INTERS (IMAGE B S)) = product S (λ i : num, prob p (B i)))
  #|thm INTERS_IMAGE_NUMSEG_SUC = |- ∀ f : num -> 'A -> bool, ∀ m n : num, m <= SUC n ==> INTERS (IMAGE f (`..` m (SUC n))) = INTER (f (SUC n)) (INTERS (IMAGE f (`..` m n)))
  #|thm INDEP_COMPL_SINGLE_INTER = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, ∀ idx : num -> bool, indep_events_seq p B ∧ FINITE idx ∧ ¬(idx = EMPTY[num]) ∧ ¬IN m idx ==> prob p (INTER (DIFF (prob_carrier p) (B m)) (INTERS (IMAGE B idx))) = real_mul (real_sub (real_of_num 1) (prob p (B m))) (product idx (λ j : num, prob p (B j)))
  #|thm INDEP_COMPL_INTERS_NUMSEG_BOTH = |- ∀ n : num, (∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, indep_events_seq p B ∧ m <= n ==> prob p (INTERS (IMAGE (λ i : num, DIFF (prob_carrier p) (B i)) (`..` m n))) = product (`..` m n) (λ i : num, real_sub (real_of_num 1) (prob p (B i)))) ∧ (∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, ∀ extra : num -> bool, indep_events_seq p B ∧ m <= n ∧ FINITE extra ∧ ¬(extra = EMPTY[num]) ∧ (∀ j : num, IN j extra ==> n < j) ==> prob p (INTER (INTERS (IMAGE (λ i : num, DIFF (prob_carrier p) (B i)) (`..` m n))) (INTERS (IMAGE B extra))) = real_mul (product (`..` m n) (λ i : num, real_sub (real_of_num 1) (prob p (B i)))) (product extra (λ j : num, prob p (B j))))
  #|thm INDEP_COMPL_INTERS_NUMSEG = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m n : num, indep_events_seq p B ∧ m <= n ==> prob p (INTERS (IMAGE (λ i : num, DIFF (prob_carrier p) (B i)) (`..` m n))) = product (`..` m n) (λ i : num, real_sub (real_of_num 1) (prob p (B i)))
  #|thm PRODUCT_ONE_MINUS_LE_EXP_NEG = |- ∀ f : num -> real, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> real_le (real_of_num 0) (f i) ∧ real_le (f i) (real_of_num 1)) ==> real_le (product (`..` m n) (λ i : num, real_sub (real_of_num 1) (f i))) (exp (real_neg (sum (`..` m n) f)))
  #|thm NONNEG_PARTIAL_SUMS_UNBOUNDED = |- ∀ f : num -> real, (∀ i : num, real_le (real_of_num 0) (f i)) ∧ ¬real_summable (from 0) f ==> (∀ M : real, ∃ N : num, real_le M (sum (`..` 0 N) f))
  #|thm PRODUCT_ONE_MINUS_TENDS_TO_ZERO = |- ∀ f : num -> real, ∀ m : num, (∀ i : num, real_le (real_of_num 0) (f i) ∧ real_le (f i) (real_of_num 1)) ∧ ¬real_summable (from 0) f ==> `--->` (λ n : num, product (`..` m n) (λ i : num, real_sub (real_of_num 1) (f i))) (real_of_num 0) sequentially
  #|thm TAIL_UNION_PROB_ONE = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, ∀ m : num, indep_events_seq p B ∧ ¬real_summable (from 0) (λ i : num, prob p (B i)) ==> prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (n >= m) (B n)))) = real_of_num 1
  #|thm SECOND_BOREL_CANTELLI = |- ∀ p : prob_space('A), ∀ B : num -> 'A -> bool, indep_events_seq p B ∧ ¬real_summable (from 0) (λ i : num, prob p (B i)) ==> prob p (limsup_events B) = real_of_num 1
  #|
  #|state pair_def indep_events
  #|state pair_def limsup_events
  #|state pair_def indep_events_seq

///|
fn init {
  @theory.register_interface("Probability/independence", theory_interface)
}
