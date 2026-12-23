// Checked-in human-readable theory interface for Examples/schnirelmann.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/schnirelmann`.

///|
pub let theory_interface : String =
  #|theory "Examples/schnirelmann"
  #|
  #|const count : (num -> bool) -> num -> num
  #|const schnirelmann : (num -> bool) -> real
  #|const `+++` : (num -> bool) -> (num -> bool) -> num -> bool
  #|
  #|def count = (λ _v1 : num -> bool, λ _v2 : num, CARD (INTER _v1 (`..` 1 _v2)))
  #|def schnirelmann = (λ _v1 : num -> bool, inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ n : num, SETSPEC `GEN%PVAR%1` (1 <= n) (real_div (real_of_num (count _v1 n)) (real_of_num n)))))
  #|def `+++` = (λ _v1 _v2 : num -> bool, GSPEC (λ `GEN%PVAR%1` : num, ∃ x y : num, SETSPEC `GEN%PVAR%1` (IN x _v1 ∧ IN y _v2) (x + y)))
  #|
  #|thm count = |- ∀ s : num -> bool, ∀ n : num, count s n = CARD (INTER s (`..` 1 n))
  #|thm schnirelmann = |- ∀ s : num -> bool, schnirelmann s = inf (GSPEC (λ `GEN%PVAR%1` : real, ∃ n : num, SETSPEC `GEN%PVAR%1` (1 <= n) (real_div (real_of_num (count s n)) (real_of_num n))))
  #|thm COUNT_BOUND = [n : num] |- ∀ s : num -> bool, count s n <= n
  #|thm COUNT_UNIV = |- ∀ n : num, count UNIV[num] n = n
  #|thm COUNT_MONO = |- ∀ s t : num -> bool, ∀ n : num, SUBSET s t ==> count s n <= count t n
  #|thm COUNT_INSENSITIVE = |- ∀ s t : num -> bool, ∀ n : num, (∀ m : num, 1 <= m ==> (IN m s <=> IN m t)) ==> count s n = count t n
  #|thm SCHNIRELMANN_UBOUND = [s : num -> bool] |- ∀ n : num, 1 <= n ==> real_le (schnirelmann s) (real_div (real_of_num (count s n)) (real_of_num n))
  #|thm SCHNIRELMANN_LBOUND = [s : num -> bool] |- ∀ b : real, (∀ n : num, 1 <= n ==> real_le b (real_div (real_of_num (count s n)) (real_of_num n))) ==> real_le b (schnirelmann s)
  #|thm SCHNIRELMANN_UBOUND_MUL = |- ∀ n : num, ∀ s : num -> bool, real_le (real_mul (schnirelmann s) (real_of_num n)) (real_of_num (count s n))
  #|thm SCHNIRELMANN_BOUNDS = |- ∀ s : num -> bool, real_le (real_of_num 0) (schnirelmann s) ∧ real_le (schnirelmann s) (real_of_num 1)
  #|thm SCHNIRELMANN_MONO = |- ∀ s t : num -> bool, SUBSET s t ==> real_le (schnirelmann s) (schnirelmann t)
  #|thm SCHNIRELMANN_INSENSITIVE = |- ∀ s t : num -> bool, (∀ n : num, 1 <= n ==> (IN n s <=> IN n t)) ==> schnirelmann s = schnirelmann t
  #|thm SCHNIRELMANN_SENSITIVE = |- ∀ s : num -> bool, ∀ k : num, 1 <= k ∧ ¬IN k s ==> real_le (schnirelmann s) (real_sub (real_of_num 1) (real_div (real_of_num 1) (real_of_num k)))
  #|thm SCHNIRELMANN_SENSITIVE_1 = |- ∀ s : num -> bool, ¬IN 1 s ==> schnirelmann s = real_of_num 0
  #|thm SCHNIRELMANN_UNIV = |- schnirelmann UNIV[num] = real_of_num 1
  #|thm SCHNIRELMANN_EQ_1 = |- ∀ s : num -> bool, schnirelmann s = real_of_num 1 <=> (∀ n : num, 1 <= n ==> IN n s)
  #|thm sumset = |- ∀ s t : num -> bool, `+++` s t = GSPEC (λ `GEN%PVAR%1` : num, ∃ x y : num, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (x + y))
  #|thm SUMSET_0 = |- ∀ s t : num -> bool, IN 0 s ∧ IN 0 t ==> IN 0 (`+++` s t)
  #|thm SUMSET_SUPERSET_LZERO = |- ∀ s t : num -> bool, IN 0 s ==> SUBSET t (`+++` s t)
  #|thm SUMSET_SUPERSET_RZERO = |- ∀ s t : num -> bool, IN 0 t ==> SUBSET s (`+++` s t)
  #|thm SUMSET_SYM = |- ∀ s t : num -> bool, `+++` s t = `+++` t s
  #|thm SUMSET_ASSOC = |- ∀ s t u : num -> bool, `+++` s (`+++` t u) = `+++` (`+++` s t) u
  #|thm NEUTRAL_SUMSET = |- neutral `+++` = INSERT 0 EMPTY[num]
  #|thm MONOIDAL_SUMSET = |- monoidal `+++`
  #|thm SUMSET_0_ITER = |- ∀ a : '?1 -> num -> bool, ∀ s : '?1 -> bool, FINITE s ∧ (∀ k : '?1, IN k s ==> IN 0 (a k)) ==> IN 0 (iterate `+++` s a)
  #|thm SCHNIRELMAN_LEMMA = |- ∀ s t : num -> bool, ∀ n : num, IN 0 (INTER s t) ∧ count s n + count t n >= n ==> IN n (`+++` s t)
  #|thm SCHNIRELMANN_THEOREM = |- ∀ s t : num -> bool, IN 0 (INTER s t) ∧ real_ge (real_add (schnirelmann s) (schnirelmann t)) (real_of_num 1) ==> `+++` s t = UNIV[num]
  #|thm SCHNIRELMANN_THEOREM_2 = |- ∀ s : num -> bool, IN 0 s ∧ real_ge (schnirelmann s) (real_div (real_of_num 1) (real_of_num 2)) ==> `+++` s s = UNIV[num]
  #|thm ENUMERATION_LEMMA = |- ∀ n : num, ∀ s : num -> bool, ∀ p : num, HAS_SIZE s n ∧ (∀ k : num, IN k s ==> 1 <= k ∧ k <= p) ==> (∃ a : num -> num, a 0 = 0 ∧ a (n + 1) = p + 1 ∧ s = IMAGE a (`..` 1 n) ∧ (∀ j k : num, j <= n ∧ k <= n + 1 ∧ j < k ==> a j < a k) ∧ (∀ j k : num, j <= n ∧ k <= n + 1 ∧ j <= k ==> a j <= a k))
  #|thm CARD_INTER_0_1 = |- ∀ n : num, ∀ s : num -> bool, IN 0 s ==> CARD (INTER s (`..` 0 n)) = SUC (CARD (INTER s (`..` 1 n)))
  #|thm SCHNIRELMANN_SUMSET = |- ∀ s t : num -> bool, IN 0 (INTER s t) ==> real_ge (schnirelmann (`+++` s t)) (real_sub (real_add (schnirelmann s) (schnirelmann t)) (real_mul (schnirelmann s) (schnirelmann t)))
  #|thm SCHNIRELMANN_SUMSET_GEN = |- ∀ a : 'A -> num -> bool, ∀ s : 'A -> bool, FINITE s ∧ (∀ i : 'A, IN i s ==> IN 0 (a i)) ==> real_ge (schnirelmann (iterate `+++` s a)) (real_sub (real_of_num 1) (product s (λ i : 'A, real_sub (real_of_num 1) (schnirelmann (a i)))))
  #|thm SCHNIRELMANN_SUMSET_POW = |- ∀ i : 'A -> bool, ∀ s : num -> bool, FINITE i ∧ IN 0 s ==> real_ge (schnirelmann (iterate `+++` i (λ k : 'A, s))) (real_sub (real_of_num 1) (real_pow (real_sub (real_of_num 1) (schnirelmann s)) (CARD i)))
  #|thm SCHNIRELMANN = |- ∀ s : num -> bool, IN 0 s ∧ real_gt (schnirelmann s) (real_of_num 0) ==> (∃ k : num, ∀ i : 'A -> bool, HAS_SIZE i k ==> iterate `+++` i (λ a : 'A, s) = UNIV[num])
  #|thm SCHNIRELMANN_DIRECT = |- ∀ s : num -> bool, real_gt (schnirelmann s) (real_of_num 0) ==> (∃ k : num, ∀ n : num, ∃ m : num, ∃ f : num -> num, m <= k ∧ (∀ i : num, IN i (`..` 1 m) ==> IN (f i) s) ∧ n = nsum (`..` 1 m) f)
  #|
  #|state pair_def count
  #|state pair_def schnirelmann
  #|state pair_def sumset

///|
fn init {
  @theory.register_interface("Examples/schnirelmann", theory_interface)
}
