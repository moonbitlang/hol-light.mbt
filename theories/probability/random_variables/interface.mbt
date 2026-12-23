// Checked-in human-readable theory interface for Probability/random_variables.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/probability/random_variables`.

///|
pub let theory_interface : String =
  #|theory "Probability/random_variables"
  #|
  #|const random_variable : prob_space('A) -> ('A -> real) -> bool
  #|const indicator_fn : ('A -> bool) -> 'A -> real
  #|const distribution : prob_space('A) -> ('A -> real) -> (real -> bool) -> real
  #|const joint_distribution_fn : prob_space('A) -> ('A -> real) -> ('A -> real) -> real -> real -> real
  #|
  #|def random_variable['A] = (λ _v1 : prob_space('A), λ _v2 : 'A -> real, ∀ a : real, IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier _v1) ∧ real_le (_v2 x) a) x)) (prob_events _v1))
  #|def indicator_fn['A] = (λ _v1 : 'A -> bool, λ _v2 : 'A, COND (IN _v2 _v1) (real_of_num 1) (real_of_num 0))
  #|def distribution['A] = (λ _v1 : prob_space('A), λ _v2 : 'A -> real, λ _v3 : real -> bool, prob _v1 (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier _v1) ∧ IN (_v2 x) _v3) x)))
  #|def joint_distribution_fn['A] = (λ _v1 : prob_space('A), λ _v2 _v3 : 'A -> real, λ _v4 _v5 : real, prob _v1 (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ w : 'A, SETSPEC `GEN%PVAR%1` (IN w (prob_carrier _v1) ∧ real_le (_v2 w) _v4 ∧ real_le (_v3 w) _v5) w)))
  #|
  #|thm random_variable = |- ∀ X : 'A -> real, ∀ p : prob_space('A), random_variable p X <=> (∀ a : real, IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_le (X x) a) x)) (prob_events p))
  #|thm RANDOM_VARIABLE_CONST = |- ∀ p : prob_space('A), ∀ c : real, random_variable p (λ x : 'A, c)
  #|thm indicator_fn = |- ∀ x : 'A, ∀ a : 'A -> bool, indicator_fn a x = COND (IN x a) (real_of_num 1) (real_of_num 0)
  #|thm RV_PREIMAGE_LT_EQ_UNIONS = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_lt (X x) a) x) = UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (IN x (prob_carrier p) ∧ real_le (X x) (real_sub a (real_inv (real_add (real_of_num n) (real_of_num 1))))) x))))
  #|thm RV_PREIMAGE_LE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, random_variable p X ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_le (X x) a) x)) (prob_events p)
  #|thm RV_PREIMAGE_LT = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, random_variable p X ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_lt (X x) a) x)) (prob_events p)
  #|thm RV_PREIMAGE_GE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, random_variable p X ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_ge (X x) a) x)) (prob_events p)
  #|thm RV_PREIMAGE_GT = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, random_variable p X ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_gt (X x) a) x)) (prob_events p)
  #|thm RV_PREIMAGE_REAL_INTERVAL = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a b : real, random_variable p X ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ IN (X x) (open_real_interval (a, b))) x)) (prob_events p)
  #|thm REAL_OPEN_COUNTABLE_UNION_REAL_INTERVAL = |- ∀ s : real -> bool, real_open s ==> (∃ D : (real -> bool) -> bool, COUNTABLE D ∧ (∀ i : real -> bool, IN i D ==> SUBSET i s ∧ (∃ a b : real, i = open_real_interval (a, b))) ∧ UNIONS D = s)
  #|thm RV_PREIMAGE_REAL_OPEN = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ t : real -> bool, random_variable p X ∧ real_open t ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ IN (X x) t) x)) (prob_events p)
  #|thm RANDOM_VARIABLE_PREIMAGE_BOREL_IN = |- ∀ p : prob_space('A), ∀ X : 'A -> real, random_variable p X <=> (∀ b : real -> bool, borel_in euclideanreal b ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ IN (X x) b) x)) (prob_events p))
  #|thm RANDOM_VARIABLE_BOREL_MEASURABLE_COMPOSE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ g : real -> real, random_variable p X ∧ borel_measurable_map (euclideanreal, euclideanreal) g ==> random_variable p (λ x : 'A, g (X x))
  #|thm RANDOM_VARIABLE_CONTINUOUS_MAP_COMPOSE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ g : real -> real, random_variable p X ∧ continuous_map (euclideanreal, euclideanreal) g ==> random_variable p (λ x : 'A, g (X x))
  #|thm RANDOM_VARIABLE_GT_SUFFICIENT = |- ∀ p : prob_space('A), ∀ X : 'A -> real, (∀ a : real, IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_gt (X x) a) x)) (prob_events p)) ==> random_variable p X
  #|thm RV_LIMIT_GT_EQ = |- ∀ p : prob_space('A), ∀ X : num -> 'A -> real, ∀ L : 'A -> real, ∀ a : real, (∀ x : 'A, IN x (prob_carrier p) ==> `--->` (λ n : num, X n x) (L x) sequentially) ==> GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ real_gt (L x) a) x) = UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ j N : num, SETSPEC `GEN%PVAR%2` T (INTERS (GSPEC (λ `GEN%PVAR%3` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%3` (IN n (from N)) (GSPEC (λ `GEN%PVAR%4` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%4` (IN x (prob_carrier p) ∧ real_ge (X n x) (real_add a (real_inv (real_add (real_of_num j) (real_of_num 1))))) x)))))))
  #|thm RANDOM_VARIABLE_LIMIT = |- ∀ p : prob_space('A), ∀ X : num -> 'A -> real, ∀ L : 'A -> real, (∀ n : num, random_variable p (X n)) ∧ (∀ x : 'A, IN x (prob_carrier p) ==> `--->` (λ n : num, X n x) (L x) sequentially) ==> random_variable p L
  #|thm RANDOM_VARIABLE_NEG = |- ∀ p : prob_space('A), ∀ X : 'A -> real, random_variable p X ==> random_variable p (λ x : 'A, real_neg (X x))
  #|thm RANDOM_VARIABLE_SCALE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ c : real, random_variable p X ∧ real_lt (real_of_num 0) c ==> random_variable p (λ x : 'A, real_mul c (X x))
  #|thm PROB_INDEXED_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ==> IN (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n)))) (prob_events p)
  #|thm PROB_INDEXED_INTER_IN_EVENTS = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ==> IN (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n)))) (prob_events p)
  #|thm PROB_FINITE_INDEXED_UNION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, ∀ n : num, (∀ i : num, i <= n ==> IN (A i) (prob_events p)) ==> IN (UNIONS (IMAGE A (`..` 0 n))) (prob_events p)
  #|thm PROB_FINITE_SUBADDITIVE = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, ∀ n : num, (∀ i : num, i <= n ==> IN (A i) (prob_events p)) ==> real_le (prob p (UNIONS (IMAGE A (`..` 0 n)))) (sum (`..` 0 n) (λ i : num, prob p (A i)))
  #|thm INCREASING_MONO = |- ∀ A : num -> 'A -> bool, ∀ m n : num, (∀ k : num, SUBSET (A k) (A (SUC k))) ∧ m <= n ==> SUBSET (A m) (A n)
  #|thm INCREASING_UNION_DECOMP = |- ∀ A : num -> 'A -> bool, (∀ n : num, SUBSET (A n) (A (SUC n))) ==> UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))) = UNION (A 0) (UNIONS (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%2` (IN n UNIV[num]) (DIFF (A (SUC n)) (A n)))))
  #|thm INCREASING_A0_DISJOINT_DIFFS = |- ∀ A : num -> 'A -> bool, (∀ n : num, SUBSET (A n) (A (SUC n))) ==> DISJOINT (A 0) (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (DIFF (A (SUC n)) (A n)))))
  #|thm PROB_CONTINUITY_FROM_BELOW = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ∧ (∀ n : num, SUBSET (A n) (A (SUC n))) ==> `--->` (λ n : num, prob p (A n)) (prob p (UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) sequentially
  #|thm PROB_CONTINUITY_FROM_ABOVE = |- ∀ p : prob_space('A), ∀ A : num -> 'A -> bool, (∀ n : num, IN (A n) (prob_events p)) ∧ (∀ n : num, SUBSET (A (SUC n)) (A n)) ==> `--->` (λ n : num, prob p (A n)) (prob p (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (A n))))) sequentially
  #|thm distribution = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ b : real -> bool, distribution p X b = prob p (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ IN (X x) b) x))
  #|thm DISTRIBUTION_IN_EVENTS = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ b : real -> bool, random_variable p X ∧ borel_in euclideanreal b ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (prob_carrier p) ∧ IN (X x) b) x)) (prob_events p)
  #|thm DISTRIBUTION_POS = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ b : real -> bool, random_variable p X ∧ borel_in euclideanreal b ==> real_le (real_of_num 0) (distribution p X b)
  #|thm DISTRIBUTION_LE_1 = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ b : real -> bool, random_variable p X ∧ borel_in euclideanreal b ==> real_le (distribution p X b) (real_of_num 1)
  #|thm DISTRIBUTION_UNIV = |- ∀ p : prob_space('A), ∀ X : 'A -> real, distribution p X UNIV[real] = real_of_num 1
  #|thm DISTRIBUTION_EMPTY = |- ∀ p : prob_space('A), ∀ X : 'A -> real, distribution p X EMPTY[real] = real_of_num 0
  #|thm DISTRIBUTION_MONO = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ b c : real -> bool, random_variable p X ∧ borel_in euclideanreal b ∧ borel_in euclideanreal c ∧ SUBSET b c ==> real_le (distribution p X b) (distribution p X c)
  #|thm DISTRIBUTION_COUNTABLY_ADDITIVE = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ B : num -> real -> bool, random_variable p X ∧ (∀ n : num, borel_in euclideanreal (B n)) ∧ (∀ i j : num, ¬(i = j) ==> DISJOINT (B i) (B j)) ==> real_sums (λ n : num, distribution p X (B n)) (distribution p X (UNIONS (GSPEC (λ `GEN%PVAR%1` : real -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (B n))))) (from 0)
  #|thm JOINT_RECTANGLE_IN_EVENTS = |- ∀ p : prob_space('A), ∀ X Y : 'A -> real, ∀ a b : real, random_variable p X ∧ random_variable p Y ==> IN (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ w : 'A, SETSPEC `GEN%PVAR%1` (IN w (prob_carrier p) ∧ real_le (X w) a ∧ real_le (Y w) b) w)) (prob_events p)
  #|thm joint_distribution_fn = |- ∀ p : prob_space('A), ∀ X : 'A -> real, ∀ a : real, ∀ Y : 'A -> real, ∀ b : real, joint_distribution_fn p X Y a b = prob p (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ w : 'A, SETSPEC `GEN%PVAR%1` (IN w (prob_carrier p) ∧ real_le (X w) a ∧ real_le (Y w) b) w))
  #|thm JOINT_DISTRIBUTION_SYM = |- ∀ p : prob_space('A), ∀ X Y : 'A -> real, ∀ a b : real, joint_distribution_fn p X Y a b = joint_distribution_fn p Y X b a
  #|
  #|state pair_def random_variable
  #|state pair_def indicator_fn
  #|state pair_def distribution
  #|state pair_def joint_distribution_fn

///|
fn init {
  @theory.register_interface("Probability/random_variables", theory_interface)
}
