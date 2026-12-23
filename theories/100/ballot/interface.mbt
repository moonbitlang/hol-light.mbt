// Checked-in human-readable theory interface for 100/ballot.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/ballot`.

///|
pub let theory_interface : String =
  #|theory "100/ballot"
  #|
  #|type vote/0
  #|
  #|const `-->` : ('A -> bool) -> ('B -> bool) -> ('A -> 'B) -> bool
  #|const _mk_vote : recspace(bool) -> vote
  #|const _dest_vote : vote -> recspace(bool)
  #|const _g_100_ballot_1 : vote
  #|const _g_100_ballot_2 : vote
  #|const A : vote
  #|const B : vote
  #|const all_countings : num -> num -> num
  #|const valid_countings : num -> num -> num
  #|
  #|def `-->`['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` ((∀ x : 'A, IN x _v1 ==> IN (f x) _v2) ∧ (∀ x : 'A, ¬IN x _v1 ==> f x = `@` (λ y : 'B, T))) f))
  #|def _g_100_ballot_1 = _mk_vote (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_100_ballot_2 = _mk_vote (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def A = _g_100_ballot_1
  #|def B = _g_100_ballot_2
  #|def all_countings = (λ _v1 _v2 : num, LET (λ n : num, LET_END (CARD (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ f i = A) i)) = _v1 ∧ CARD (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ f i = B) i)) = _v2) f)))) (_v1 + _v2))
  #|def valid_countings = (λ _v1 _v2 : num, LET (λ n : num, LET_END (CARD (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ f i = A) i)) = _v1 ∧ CARD (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ f i = B) i)) = _v2 ∧ (∀ m : num, 1 <= m ∧ m <= n ==> CARD (GSPEC (λ `GEN%PVAR%4` : num, ∃ i : num, SETSPEC `GEN%PVAR%4` (IN i (`..` 1 m) ∧ f i = A) i)) > CARD (GSPEC (λ `GEN%PVAR%5` : num, ∃ i : num, SETSPEC `GEN%PVAR%5` (IN i (`..` 1 m) ∧ f i = B) i)))) f)))) (_v1 + _v2))
  #|
  #|thm funspace = |- ∀ t : 'B -> bool, ∀ s : 'A -> bool, `-->` s t = GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` ((∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ x : 'A, ¬IN x s ==> f x = `@` (λ y : 'B, T))) f)
  #|thm FUNSPACE_EMPTY = [t : '?2 -> bool] |- `-->` EMPTY['?1] t = INSERT (λ x : '?1, `@` (λ y : '?2, T)) EMPTY['?1 -> '?2]
  #|thm HAS_SIZE_FUNSPACE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ m n : num, HAS_SIZE s m ∧ HAS_SIZE t n ==> HAS_SIZE (`-->` s t) (EXP n m)
  #|thm FINITE_FUNSPACE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> FINITE (`-->` s t)
  #|thm vote_INDUCT = |- ∀ P : vote -> bool, P A ∧ P B ==> (∀ x : vote, P x)
  #|thm vote_RECURSION = |- ∀ f0 f1 : 'Z, ∃ fn_ : vote -> 'Z, fn_ A = f0 ∧ fn_ B = f1
  #|thm all_countings = |- ∀ a b : num, all_countings a b = LET (λ n : num, LET_END (CARD (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ f i = A) i)) = a ∧ CARD (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ f i = B) i)) = b) f)))) (a + b)
  #|thm valid_countings = |- ∀ a b : num, valid_countings a b = LET (λ n : num, LET_END (CARD (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ f i = A) i)) = a ∧ CARD (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ f i = B) i)) = b ∧ (∀ m : num, 1 <= m ∧ m <= n ==> CARD (GSPEC (λ `GEN%PVAR%4` : num, ∃ i : num, SETSPEC `GEN%PVAR%4` (IN i (`..` 1 m) ∧ f i = A) i)) > CARD (GSPEC (λ `GEN%PVAR%5` : num, ∃ i : num, SETSPEC `GEN%PVAR%5` (IN i (`..` 1 m) ∧ f i = B) i)))) f)))) (a + b)
  #|thm vote_CASES = |- ∀ x : vote, x = A ∨ x = B
  #|thm vote_DISTINCT = |- ¬(A = B)
  #|thm FINITE_COUNTINGS = [n : num, P : (num -> vote) -> bool] |- FINITE (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ P f) f))
  #|thm UNIV_VOTE = |- UNIV[vote] = INSERT A (INSERT B EMPTY[vote])
  #|thm ADD1_NOT_IN_NUMSEG = |- ∀ m n : num, ¬IN (n + 1) (`..` m n)
  #|thm NUMSEG_1_CLAUSES = |- ∀ n : num, `..` 1 (n + 1) = INSERT (n + 1) (`..` 1 n)
  #|thm NUMSEG_RESTRICT_SUC = [n : num, P : num -> bool] |- GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (n + 1)) ∧ P i) i) = COND (P (n + 1)) (INSERT (n + 1) (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ P i) i))) (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ P i) i))
  #|thm CARD_NUMSEG_RESTRICT_SUC = [n : num, P : num -> bool] |- CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (n + 1)) ∧ P i) i)) = COND (P (n + 1)) (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ P i) i)) + 1) (CARD (GSPEC (λ `GEN%PVAR%3` : num, ∃ i : num, SETSPEC `GEN%PVAR%3` (IN i (`..` 1 n) ∧ P i) i)))
  #|thm FORALL_RANGE_SUC = [n : num, P : num -> bool] |- (∀ i : num, 1 <= i ∧ i <= n + 1 ==> P i) <=> P (n + 1) ∧ (∀ i : num, 1 <= i ∧ i <= n ==> P i)
  #|thm IN_NUMSEG_RESTRICT_FALSE = [n : num, p : num -> bool, m : num, q : num -> bool, i : num] |- m <= n ==> (IN i (`..` 1 m) ∧ COND (i = n + 1) (p i) (q i) <=> IN i (`..` 1 m) ∧ q i)
  #|thm CARD_NUMSEG_RESTRICT_EXTREMA = [n : num, P : num -> bool] |- (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 n) ∧ P i) i)) = n <=> (∀ i : num, 1 <= i ∧ i <= n ==> P i)) ∧ (CARD (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i (`..` 1 n) ∧ P i) i)) = 0 <=> (∀ i : num, 1 <= i ∧ i <= n ==> ¬P i))
  #|thm VOTE_NOT_EQ = |- (∀ x : vote, ¬(x = A) <=> x = B) ∧ (∀ x : vote, ¬(x = B) <=> x = A)
  #|thm FUNSPACE_FIXED = [t : '?2 -> bool, s : '?1 -> bool, a : '?2] |- GSPEC (λ `GEN%PVAR%1` : '?1 -> '?2, ∃ f : '?1 -> '?2, SETSPEC `GEN%PVAR%1` (IN f (`-->` s t) ∧ (∀ i : '?1, IN i s ==> f i = a)) f) = COND (s = EMPTY['?1] ∨ IN a t) (INSERT (λ i : '?1, COND (IN i s) a (`@` (λ x : '?2, T))) EMPTY['?1 -> '?2]) EMPTY['?1 -> '?2]
  #|thm COUNTING_LEMMA = [P : (num -> vote) -> bool, n : num] |- CARD (GSPEC (λ `GEN%PVAR%1` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%1` (IN f (`-->` (`..` 1 (n + 1)) (INSERT A (INSERT B EMPTY[vote]))) ∧ P f) f)) = CARD (GSPEC (λ `GEN%PVAR%2` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%2` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ P (λ i : num, COND (i = n + 1) A (f i))) f)) + CARD (GSPEC (λ `GEN%PVAR%3` : num -> vote, ∃ f : num -> vote, SETSPEC `GEN%PVAR%3` (IN f (`-->` (`..` 1 n) (INSERT A (INSERT B EMPTY[vote]))) ∧ P (λ i : num, COND (i = n + 1) B (f i))) f))
  #|thm ALL_COUNTINGS_0 = |- ∀ a : num, all_countings a 0 = 1 ∧ all_countings 0 a = 1
  #|thm VALID_COUNTINGS_0 = |- valid_countings 0 0 = 1 ∧ (∀ a : num, valid_countings (SUC a) 0 = 1 ∧ valid_countings 0 (SUC a) = 0)
  #|thm ALL_COUNTINGS_SUC = |- ∀ a b : num, all_countings (a + 1) (b + 1) = all_countings a (b + 1) + all_countings (a + 1) b
  #|thm VALID_COUNTINGS_SUC = |- ∀ a b : num, valid_countings (a + 1) (b + 1) = COND (a <= b) 0 (valid_countings a (b + 1) + valid_countings (a + 1) b)
  #|thm ALL_COUNTINGS = |- ∀ a b : num, all_countings a b = binom (a + b, a)
  #|thm VALID_COUNTINGS = |- ∀ a b : num, (a + b) * valid_countings a b = (a - b) * binom (a + b, a)
  #|thm BALLOT = |- ∀ a b : num, real_of_num (valid_countings a b) = COND (a <= b) (COND (b = 0) (real_of_num 1) (real_of_num 0)) (real_mul (real_div (real_sub (real_of_num a) (real_of_num b)) (real_add (real_of_num a) (real_of_num b))) (real_of_num (all_countings a b)))
  #|
  #|state pair_def funspace
  #|state pair_def (|- _g_100_ballot_1 = _mk_vote (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_100_ballot_2 = _mk_vote (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- A = _g_100_ballot_1)
  #|state pair_def (|- B = _g_100_ballot_2)
  #|state pair_def all_countings
  #|state pair_def valid_countings
  #|state ind_store ("vote", 2) vote_INDUCT vote_RECURSION
  #|state ind_type "enum Vote { A; B }" vote_INDUCT vote_RECURSION
  #|state distinct "vote" vote_DISTINCT

///|
fn init {
  @theory.register_interface("100/ballot", theory_interface)
}
