// Checked-in human-readable theory interface for Probability/measure.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/probability/probability_measure`.

///|
pub let theory_interface : String =
  #|theory "Probability/measure"
  #|
  #|type prob_space/1
  #|
  #|const sigma_algebra : (('A -> bool) -> bool) -> bool
  #|const prob_space : prod(('A -> bool) -> bool, ('A -> bool) -> real) -> prob_space('A)
  #|const prob_space_operations : prob_space('A) -> prod(('A -> bool) -> bool, ('A -> bool) -> real)
  #|const prob_events : prob_space('A) -> ('A -> bool) -> bool
  #|const prob : prob_space('A) -> ('A -> bool) -> real
  #|const prob_carrier : prob_space('A) -> 'A -> bool
  #|const cond_prob : prob_space('A) -> ('A -> bool) -> ('A -> bool) -> real
  #|const signed_measure : prob_space('A) -> (('A -> bool) -> real) -> bool
  #|const positive_set : prob_space('A) -> (('A -> bool) -> real) -> ('A -> bool) -> bool
  #|const negative_set : prob_space('A) -> (('A -> bool) -> real) -> ('A -> bool) -> bool
  #|const hahn_pos_set : prob_space('A) -> (('A -> bool) -> real) -> 'A -> bool
  #|const jordan_pos : prob_space('A) -> (('A -> bool) -> real) -> ('A -> bool) -> real
  #|const jordan_neg : prob_space('A) -> (('A -> bool) -> real) -> ('A -> bool) -> real
  #|const absolutely_continuous : prob_space('A) -> (('A -> bool) -> real) -> bool
  #|
  #|def sigma_algebra['A] = (λ _v1 : ('A -> bool) -> bool, IN (UNIONS _v1) _v1 ∧ (∀ a : 'A -> bool, IN a _v1 ==> IN (DIFF (UNIONS _v1) a) _v1) ∧ (∀ s : ('A -> bool) -> bool, SUBSET s _v1 ∧ COUNTABLE s ==> IN (UNIONS s) _v1))
  #|def prob_events['A] = (λ _v1 : prob_space('A), FST (prob_space_operations _v1))
  #|def prob['A] = (λ _v1 : prob_space('A), SND (prob_space_operations _v1))
  #|def prob_carrier['A] = (λ _v1 : prob_space('A), UNIONS (prob_events _v1))
  #|def cond_prob['A] = (λ _v1 : prob_space('A), λ _v2 _v3 : 'A -> bool, real_div (prob _v1 (INTER _v2 _v3)) (prob _v1 _v3))
  #|def signed_measure['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, _v2 EMPTY['A] = real_of_num 0 ∧ (∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events _v1)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, _v2 (A n)) (_v2 (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0)))
  #|def positive_set['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, λ _v3 : 'A -> bool, IN _v3 (prob_events _v1) ∧ (∀ B : 'A -> bool, IN B (prob_events _v1) ∧ SUBSET B _v3 ==> real_le (real_of_num 0) (_v2 B)))
  #|def negative_set['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, λ _v3 : 'A -> bool, IN _v3 (prob_events _v1) ∧ (∀ B : 'A -> bool, IN B (prob_events _v1) ∧ SUBSET B _v3 ==> real_le (_v2 B) (real_of_num 0)))
  #|def hahn_pos_set['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, `@` (λ P : 'A -> bool, positive_set _v1 _v2 P ∧ negative_set _v1 _v2 (DIFF (prob_carrier _v1) P) ∧ SUBSET P (prob_carrier _v1)))
  #|def jordan_pos['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, λ _v3 : 'A -> bool, _v2 (INTER _v3 (hahn_pos_set _v1 _v2)))
  #|def jordan_neg['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, λ _v3 : 'A -> bool, real_neg (_v2 (INTER _v3 (DIFF (prob_carrier _v1) (hahn_pos_set _v1 _v2)))))
  #|def absolutely_continuous['A] = (λ _v1 : prob_space('A), λ _v2 : ('A -> bool) -> real, signed_measure _v1 _v2 ∧ (∀ A : 'A -> bool, IN A (prob_events _v1) ∧ prob _v1 A = real_of_num 0 ==> _v2 A = real_of_num 0))
  #|
  #|thm sigma_algebra = |- ∀ f : ('A -> bool) -> bool, sigma_algebra f <=> IN (UNIONS f) f ∧ (∀ a : 'A -> bool, IN a f ==> IN (DIFF (UNIONS f) a) f) ∧ (∀ s : ('A -> bool) -> bool, SUBSET s f ∧ COUNTABLE s ==> IN (UNIONS s) f)
  #|thm SIGMA_ALGEBRA_SUBSET = |- ∀ f : ('A -> bool) -> bool, ∀ a : 'A -> bool, IN a f ==> SUBSET a (UNIONS f)
  #|thm SIGMA_ALGEBRA_CARRIER = |- ∀ f : ('A -> bool) -> bool, sigma_algebra f ==> IN (UNIONS f) f
  #|thm SIGMA_ALGEBRA_EMPTY = |- ∀ f : ('A -> bool) -> bool, sigma_algebra f ==> IN EMPTY['A] f
  #|thm SIGMA_ALGEBRA_COMPL = |- ∀ f : ('A -> bool) -> bool, ∀ a : 'A -> bool, sigma_algebra f ∧ IN a f ==> IN (DIFF (UNIONS f) a) f
  #|thm SIGMA_ALGEBRA_UNION_COUNTABLE = |- ∀ f s : ('A -> bool) -> bool, sigma_algebra f ∧ SUBSET s f ∧ COUNTABLE s ==> IN (UNIONS s) f
  #|thm SIGMA_ALGEBRA_UNION = |- ∀ f : ('A -> bool) -> bool, ∀ a b : 'A -> bool, sigma_algebra f ∧ IN a f ∧ IN b f ==> IN (UNION a b) f
  #|thm SIGMA_ALGEBRA_INTER = |- ∀ f : ('A -> bool) -> bool, ∀ a b : 'A -> bool, sigma_algebra f ∧ IN a f ∧ IN b f ==> IN (INTER a b) f
  #|thm SIGMA_ALGEBRA_DIFF = |- ∀ f : ('A -> bool) -> bool, ∀ a b : 'A -> bool, sigma_algebra f ∧ IN a f ∧ IN b f ==> IN (DIFF a b) f
  #|thm SIGMA_ALGEBRA_UNIONS_FINITE = |- ∀ f s : ('A -> bool) -> bool, sigma_algebra f ∧ SUBSET s f ∧ FINITE s ==> IN (UNIONS s) f
  #|thm INTERS_COMPL_UNIONS = |- ∀ u : 'A -> bool, ∀ s : ('A -> bool) -> bool, ¬(s = EMPTY['A -> bool]) ∧ (∀ a : 'A -> bool, IN a s ==> SUBSET a u) ==> INTERS s = DIFF u (UNIONS (IMAGE (λ a : 'A -> bool, DIFF u a) s))
  #|thm SIGMA_ALGEBRA_INTERS_FINITE = |- ∀ f s : ('A -> bool) -> bool, sigma_algebra f ∧ SUBSET s f ∧ FINITE s ∧ ¬(s = EMPTY['A -> bool]) ==> IN (INTERS s) f
  #|thm SIGMA_ALGEBRA_INTERS_COUNTABLE = |- ∀ f s : ('A -> bool) -> bool, sigma_algebra f ∧ SUBSET s f ∧ COUNTABLE s ∧ ¬(s = EMPTY['A -> bool]) ==> IN (INTERS s) f
  #|thm SIGMA_ALGEBRA_SYM_DIFF = |- ∀ f : ('A -> bool) -> bool, ∀ a b : 'A -> bool, sigma_algebra f ∧ IN a f ∧ IN b f ==> IN (UNION (DIFF a b) (DIFF b a)) f
  #|thm BOREL_IN_SIGMA_ALGEBRA = |- ∀ top : topology('A), sigma_algebra (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (borel_in top s) s))
  #|thm prob_space_tybij = |- (∀ a : prob_space('A), prob_space (prob_space_operations a) = a) ∧ (∀ r : prod(('A -> bool) -> bool, ('A -> bool) -> real), sigma_algebra (FST r) ∧ (∀ a : 'A -> bool, IN a (FST r) ==> real_le (real_of_num 0) (SND r a)) ∧ SND r (UNIONS (FST r)) = real_of_num 1 ∧ SND r EMPTY['A] = real_of_num 0 ∧ (∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (FST r)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, SND r (A n)) (SND r (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0)) <=> prob_space_operations (prob_space r) = r)
  #|thm prob_events = |- ∀ p : prob_space('A), prob_events p = FST (prob_space_operations p)
  #|thm prob = |- ∀ p : prob_space('A), prob p = SND (prob_space_operations p)
  #|thm prob_carrier = |- ∀ p : prob_space('A), prob_carrier p = UNIONS (prob_events p)
  #|thm PROB_SPACE_EXTRACT = |- ∀ a : prob_space('A), sigma_algebra (FST (prob_space_operations a)) ∧ (∀ a : 'A -> bool, IN a (FST (prob_space_operations var(a : prob_space('A)))) ==> real_le (real_of_num 0) (SND (prob_space_operations var(a : prob_space('A))) a)) ∧ SND (prob_space_operations a) (UNIONS (FST (prob_space_operations a))) = real_of_num 1 ∧ SND (prob_space_operations a) EMPTY['A] = real_of_num 0 ∧ (∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (FST (prob_space_operations a))) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, SND (prob_space_operations a) (A n)) (SND (prob_space_operations a) (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0))
  #|thm PROB_SPACE_SIGMA_ALGEBRA = |- ∀ p : prob_space('A), sigma_algebra (prob_events p)
  #|thm PROB_POSITIVE = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> real_le (real_of_num 0) (prob p a)
  #|thm PROB_SPACE = |- ∀ p : prob_space('A), prob p (prob_carrier p) = real_of_num 1
  #|thm PROB_EMPTY = |- ∀ p : prob_space('A), prob p EMPTY['A] = real_of_num 0
  #|thm PROB_COUNTABLY_ADDITIVE = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, prob p (A n)) (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0)
  #|thm PROB_CARRIER_IN_EVENTS = |- ∀ p : prob_space('A), IN (prob_carrier p) (prob_events p)
  #|thm PROB_EMPTY_IN_EVENTS = |- ∀ p : prob_space('A), IN EMPTY['A] (prob_events p)
  #|thm PROB_COMPL_IN_EVENTS = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> IN (DIFF (prob_carrier p) a) (prob_events p)
  #|thm PROB_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> IN (UNION a b) (prob_events p)
  #|thm PROB_INTER_IN_EVENTS = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> IN (INTER a b) (prob_events p)
  #|thm PROB_DIFF_IN_EVENTS = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> IN (DIFF a b) (prob_events p)
  #|thm PROB_EVENT_SUBSET = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> SUBSET a (prob_carrier p)
  #|thm PROB_ADDITIVE = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ DISJOINT a b ==> prob p (UNION a b) = real_add (prob p a) (prob p b)
  #|thm PROB_COMPL = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> prob p (DIFF (prob_carrier p) a) = real_sub (real_of_num 1) (prob p a)
  #|thm PROB_LE_1 = |- ∀ p : prob_space('A), ∀ a : 'A -> bool, IN a (prob_events p) ==> real_le (prob p a) (real_of_num 1)
  #|thm PROB_MONO = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ SUBSET a b ==> real_le (prob p a) (prob p b)
  #|thm PROB_UNION = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> prob p (UNION a b) = real_add (prob p a) (real_sub (prob p b) (prob p (INTER a b)))
  #|thm PROB_UNION_3 = |- ∀ p : prob_space('A), ∀ a b c : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ IN c (prob_events p) ==> prob p (UNION a (UNION b c)) = real_add (prob p a) (real_add (prob p b) (real_add (real_sub (real_sub (real_sub (prob p c) (prob p (INTER a b))) (prob p (INTER a c))) (prob p (INTER b c))) (prob p (INTER a (INTER b c)))))
  #|thm PROB_SUBADDITIVE = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> real_le (prob p (UNION a b)) (real_add (prob p a) (prob p b))
  #|thm PROB_SUBADDITIVE_3 = |- ∀ p : prob_space('A), ∀ a b c : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ IN c (prob_events p) ==> real_le (prob p (UNION a (UNION b c))) (real_add (prob p a) (real_add (prob p b) (prob p c)))
  #|thm PROB_INCLUSION_EXCLUSION = |- ∀ p : prob_space('A), ∀ A : ('A -> bool) -> bool, FINITE A ∧ SUBSET A (prob_events p) ==> prob p (UNIONS A) = sum (GSPEC (λ `GEN%PVAR%1` : ('A -> bool) -> bool, ∃ B : ('A -> bool) -> bool, SETSPEC `GEN%PVAR%1` (SUBSET B A ∧ ¬(B = EMPTY['A -> bool])) B)) (λ B : ('A -> bool) -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (CARD B + 1)) (prob p (INTERS B)))
  #|thm PROB_SUBADDITIVE_FINITE = |- ∀ p : prob_space('A), ∀ A : ('A -> bool) -> bool, FINITE A ∧ SUBSET A (prob_events p) ==> real_le (prob p (UNIONS A)) (sum A (prob p))
  #|thm PROB_DIFF = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> prob p (DIFF a b) = real_sub (prob p a) (prob p (INTER a b))
  #|thm PROB_DIFF_SUBSET = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ SUBSET a b ==> prob p (DIFF b a) = real_sub (prob p b) (prob p a)
  #|thm PROB_COUNTABLE_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ s : ('A -> bool) -> bool, SUBSET s (prob_events p) ∧ COUNTABLE s ==> IN (UNIONS s) (prob_events p)
  #|thm PROB_FINITE_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ s : ('A -> bool) -> bool, SUBSET s (prob_events p) ∧ FINITE s ==> IN (UNIONS s) (prob_events p)
  #|thm PROB_COUNTABLE_INTERS_IN_EVENTS = |- ∀ p : prob_space('A), ∀ s : ('A -> bool) -> bool, SUBSET s (prob_events p) ∧ COUNTABLE s ∧ ¬(s = EMPTY['A -> bool]) ==> IN (INTERS s) (prob_events p)
  #|thm cond_prob = |- ∀ a : 'A -> bool, ∀ p : prob_space('A), ∀ b : 'A -> bool, cond_prob p a b = real_div (prob p (INTER a b)) (prob p b)
  #|thm BAYES_THEOREM = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ ¬(prob p a = real_of_num 0) ∧ ¬(prob p b = real_of_num 0) ==> real_mul (cond_prob p a b) (prob p b) = real_mul (cond_prob p b a) (prob p a)
  #|thm COND_PROB_BOUNDS = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ real_lt (real_of_num 0) (prob p b) ==> real_le (real_of_num 0) (cond_prob p a b) ∧ real_le (cond_prob p a b) (real_of_num 1)
  #|thm PROB_TOTAL_TWO = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ UNION a b = prob_carrier p ∧ DISJOINT a b ==> (∀ c : 'A -> bool, IN c (prob_events p) ==> prob p c = real_add (prob p (INTER c a)) (prob p (INTER c b)))
  #|thm PROB_ZERO_UNION = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 0 ∧ prob p b = real_of_num 0 ==> prob p (UNION a b) = real_of_num 0
  #|thm PROB_ONE_INTER = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 1 ∧ prob p b = real_of_num 1 ==> prob p (INTER a b) = real_of_num 1
  #|thm PROB_ZERO_INTER = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 0 ==> prob p (INTER a b) = real_of_num 0
  #|thm PROB_ONE_UNION = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ∧ prob p a = real_of_num 1 ==> prob p (UNION a b) = real_of_num 1
  #|thm PROB_INTER_LOWER_BOUND = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> real_le (real_add (prob p a) (real_sub (prob p b) (real_of_num 1))) (prob p (INTER a b))
  #|thm PROB_SYMMETRIC_DIFFERENCE = |- ∀ p : prob_space('A), ∀ a b : 'A -> bool, IN a (prob_events p) ∧ IN b (prob_events p) ==> prob p (UNION (DIFF a b) (DIFF b a)) = real_add (prob p a) (real_sub (prob p b) (real_mul (real_of_num 2) (prob p (INTER a b))))
  #|thm signed_measure = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu <=> mu EMPTY['A] = real_of_num 0 ∧ (∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, mu (A n)) (mu (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0))
  #|thm positive_set = |- ∀ p : prob_space('A), ∀ A : 'A -> bool, ∀ mu : ('A -> bool) -> real, positive_set p mu A <=> IN A (prob_events p) ∧ (∀ B : 'A -> bool, IN B (prob_events p) ∧ SUBSET B A ==> real_le (real_of_num 0) (mu B))
  #|thm negative_set = |- ∀ p : prob_space('A), ∀ A : 'A -> bool, ∀ mu : ('A -> bool) -> real, negative_set p mu A <=> IN A (prob_events p) ∧ (∀ B : 'A -> bool, IN B (prob_events p) ∧ SUBSET B A ==> real_le (mu B) (real_of_num 0))
  #|thm SIGNED_MEASURE_EMPTY = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> mu EMPTY['A] = real_of_num 0
  #|thm SIGNED_MEASURE_FINITELY_ADDITIVE = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ a b : 'A -> bool, signed_measure p mu ∧ IN a (prob_events p) ∧ IN b (prob_events p) ∧ DISJOINT a b ==> mu (UNION a b) = real_add (mu a) (mu b)
  #|thm SIGNED_MEASURE_DIFF = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ a b : 'A -> bool, signed_measure p mu ∧ IN a (prob_events p) ∧ IN b (prob_events p) ∧ SUBSET b a ==> mu (DIFF a b) = real_sub (mu a) (mu b)
  #|thm PROB_IS_SIGNED_MEASURE = |- ∀ p : prob_space('A), signed_measure p (prob p)
  #|thm POSITIVE_SET_EMPTY = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> positive_set p mu EMPTY['A]
  #|thm NEGATIVE_SET_EMPTY = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> negative_set p mu EMPTY['A]
  #|thm POSITIVE_SET_SUBSET = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A B : 'A -> bool, positive_set p mu A ∧ IN B (prob_events p) ∧ SUBSET B A ==> positive_set p mu B
  #|thm NEGATIVE_SET_SUBSET = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A B : 'A -> bool, negative_set p mu A ∧ IN B (prob_events p) ∧ SUBSET B A ==> negative_set p mu B
  #|thm POSITIVE_SET_UNION = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A B : 'A -> bool, signed_measure p mu ∧ positive_set p mu A ∧ positive_set p mu B ==> positive_set p mu (UNION A B)
  #|thm NEGATIVE_SET_UNION = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A B : 'A -> bool, signed_measure p mu ∧ negative_set p mu A ∧ negative_set p mu B ==> negative_set p mu (UNION A B)
  #|thm IMAGE_NUMSEG_IN_EVENTS = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, ∀ n : num, (∀ m : num, IN (A m) (prob_events p)) ==> IN (UNIONS (IMAGE A (`..` 0 n))) (prob_events p)
  #|thm POSITIVE_SET_COUNTABLE_UNION = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : num -> 'A -> bool, signed_measure p mu ∧ (∀ n : num, positive_set p mu (A n)) ==> positive_set p mu (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))
  #|thm POSITIVE_SET_MONOTONE = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A B : 'A -> bool, signed_measure p mu ∧ positive_set p mu A ∧ IN B (prob_events p) ∧ SUBSET B A ==> real_le (real_of_num 0) (mu B) ∧ real_le (mu B) (mu A)
  #|thm NOT_POSITIVE_HAS_NEG_INV = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ S : 'A -> bool, IN S (prob_events p) ∧ ¬positive_set p mu S ==> (∃ k : num, ∃ D : 'A -> bool, IN D (prob_events p) ∧ SUBSET D S ∧ real_le (mu D) (real_neg (real_inv (real_of_num (k + 1)))))
  #|thm EXTRACT_POSITIVE_SUBSET = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, signed_measure p mu ∧ IN A (prob_events p) ∧ real_lt (real_of_num 0) (mu A) ==> (∃ B : 'A -> bool, IN B (prob_events p) ∧ SUBSET B A ∧ positive_set p mu B ∧ real_lt (real_of_num 0) (mu B))
  #|thm SUP_POSITIVE_MEASURE_BOUNDED = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> (∃ B : real, ∀ E : 'A -> bool, positive_set p mu E ==> real_le (mu E) B)
  #|thm HAHN_DECOMPOSITION = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> (∃ P N : 'A -> bool, positive_set p mu P ∧ negative_set p mu N ∧ DISJOINT P N ∧ UNION P N = prob_carrier p)
  #|thm hahn_pos_set = |- ∀ mu : ('A -> bool) -> real, ∀ p : prob_space('A), hahn_pos_set p mu = `@` (λ P : 'A -> bool, positive_set p mu P ∧ negative_set p mu (DIFF (prob_carrier p) P) ∧ SUBSET P (prob_carrier p))
  #|thm HAHN_POS_SET_WORKS = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> positive_set p mu (hahn_pos_set p mu) ∧ negative_set p mu (DIFF (prob_carrier p) (hahn_pos_set p mu)) ∧ SUBSET (hahn_pos_set p mu) (prob_carrier p)
  #|thm jordan_pos = |- ∀ A : 'A -> bool, ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, jordan_pos p mu A = mu (INTER A (hahn_pos_set p mu))
  #|thm jordan_neg = |- ∀ A : 'A -> bool, ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, jordan_neg p mu A = real_neg (mu (INTER A (DIFF (prob_carrier p) (hahn_pos_set p mu))))
  #|thm JORDAN_POS_NONNEG = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, signed_measure p mu ∧ IN A (prob_events p) ==> real_le (real_of_num 0) (jordan_pos p mu A)
  #|thm JORDAN_NEG_NONNEG = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, signed_measure p mu ∧ IN A (prob_events p) ==> real_le (real_of_num 0) (jordan_neg p mu A)
  #|thm JORDAN_DECOMPOSITION = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, signed_measure p mu ∧ IN A (prob_events p) ==> mu A = real_sub (jordan_pos p mu A) (jordan_neg p mu A)
  #|thm absolutely_continuous = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, absolutely_continuous p mu <=> signed_measure p mu ∧ (∀ A : 'A -> bool, IN A (prob_events p) ∧ prob p A = real_of_num 0 ==> mu A = real_of_num 0)
  #|thm ABSOLUTELY_CONTINUOUS_SUBSET = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, absolutely_continuous p mu ∧ IN A (prob_events p) ∧ prob p A = real_of_num 0 ==> (∀ B : 'A -> bool, IN B (prob_events p) ∧ SUBSET B A ==> mu B = real_of_num 0)
  #|thm ABSOLUTELY_CONTINUOUS_JORDAN = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, ∀ A : 'A -> bool, absolutely_continuous p mu ∧ IN A (prob_events p) ∧ prob p A = real_of_num 0 ==> jordan_pos p mu A = real_of_num 0 ∧ jordan_neg p mu A = real_of_num 0
  #|thm JORDAN_POS_SIGNED_MEASURE = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> signed_measure p (jordan_pos p mu)
  #|thm JORDAN_NEG_SIGNED_MEASURE = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, signed_measure p mu ==> signed_measure p (jordan_neg p mu)
  #|thm JORDAN_POS_ABSOLUTELY_CONTINUOUS = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, absolutely_continuous p mu ==> absolutely_continuous p (jordan_pos p mu)
  #|thm JORDAN_NEG_ABSOLUTELY_CONTINUOUS = |- ∀ p : prob_space('A), ∀ mu : ('A -> bool) -> real, absolutely_continuous p mu ==> absolutely_continuous p (jordan_neg p mu)
  #|
  #|state pair_def sigma_algebra
  #|state pair_def prob_events
  #|state pair_def prob
  #|state pair_def prob_carrier
  #|state pair_def cond_prob
  #|state pair_def signed_measure
  #|state pair_def positive_set
  #|state pair_def negative_set
  #|state pair_def hahn_pos_set
  #|state pair_def jordan_pos
  #|state pair_def jordan_neg
  #|state pair_def absolutely_continuous
  #|state tydef ("prob_space", "prob_space", "prob_space_operations") (|- ∃ z : prod(('A -> bool) -> bool, ('A -> bool) -> real), sigma_algebra (FST z) ∧ (∀ a : 'A -> bool, IN a (FST z) ==> real_le (real_of_num 0) (SND z a)) ∧ SND z (UNIONS (FST z)) = real_of_num 1 ∧ SND z EMPTY['A] = real_of_num 0 ∧ (∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (FST z)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (A i) (A j)) ==> real_sums (λ n : num, SND z (A n)) (SND z (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) (from 0))) prob_space_tybij

///|
fn init {
  @theory.register_interface("Probability/measure", theory_interface)
}
