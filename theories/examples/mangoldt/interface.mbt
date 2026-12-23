// Checked-in human-readable theory interface for Examples/mangoldt.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/mangoldt`.

///|
pub let theory_interface : String =
  #|theory "Examples/mangoldt"
  #|
  #|const mangoldt : num -> real
  #|
  #|def mangoldt = (λ _v1 : num, COND (∃ p k : num, 1 <= k ∧ prime p ∧ _v1 = EXP p k) (log (real_of_num (`@` (λ p : num, prime p ∧ num_divides p _v1)))) (real_of_num 0))
  #|
  #|thm LOG_FACT = |- ∀ n : num, log (real_of_num (FACT n)) = sum (`..` 1 n) (λ d : num, log (real_of_num d))
  #|thm SUM_DIVISORS_FLOOR_LEMMA = |- ∀ n d : num, ¬(d = 0) ==> sum (`..` 1 n) (λ m : num, COND (num_divides d m) (real_of_num 1) (real_of_num 0)) = floor (real_div (real_of_num n) (real_of_num d))
  #|thm LOG_2_BOUNDS = |- real_le (real_div (real_of_num 1) (real_of_num 2)) (log (real_of_num 2)) ∧ real_le (log (real_of_num 2)) (real_of_num 1)
  #|thm LOG_LE_REFL = |- ∀ n : num, ¬(n = 0) ==> real_le (log (real_of_num n)) (real_of_num n)
  #|thm LOG_FACT_BOUNDS = |- ∀ n : num, ¬(n = 0) ==> real_le (real_abs (real_sub (log (real_of_num (FACT n))) (real_add (real_sub (real_mul (real_of_num n) (log (real_of_num n))) (real_of_num n)) (real_of_num 1)))) (real_mul (real_of_num 2) (log (real_of_num n)))
  #|thm mangoldt = |- ∀ n : num, mangoldt n = COND (∃ p k : num, 1 <= k ∧ prime p ∧ n = EXP p k) (log (real_of_num (`@` (λ p : num, prime p ∧ num_divides p n)))) (real_of_num 0)
  #|thm MANGOLDT_1 = |- mangoldt 1 = real_of_num 0
  #|thm MANGOLDT_PRIMEPOW = |- ∀ p k : num, prime p ==> mangoldt (EXP p k) = COND (1 <= k) (log (real_of_num p)) (real_of_num 0)
  #|thm MANGOLDT_POS_LE = |- ∀ n : num, real_le (real_of_num 0) (mangoldt n)
  #|thm LOG_MANGOLDT_SUM = |- ∀ n : num, ¬(n = 0) ==> log (real_of_num n) = sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (num_divides d n) d)) (λ d : num, mangoldt d)
  #|thm MANGOLDT = |- ∀ n : num, log (real_of_num (FACT n)) = sum (`..` 1 n) (λ d : num, real_mul (mangoldt d) (floor (real_div (real_of_num n) (real_of_num d))))
  #|thm PSI_BOUND_INDUCT = |- ∀ n : num, ¬(n = 0) ==> real_le (real_sub (sum (`..` 1 (2 * n)) (λ d : num, mangoldt d)) (sum (`..` 1 n) (λ d : num, mangoldt d))) (real_mul (real_of_num 9) (real_of_num n))
  #|thm PSI_BOUND_EXP = |- ∀ n : num, real_le (sum (`..` 1 (EXP 2 n)) (λ d : num, mangoldt d)) (real_mul (real_of_num 9) (real_of_num (EXP 2 n)))
  #|thm PSI_BOUND = |- ∀ n : num, real_le (sum (`..` 1 n) (λ d : num, mangoldt d)) (real_mul (real_of_num 18) (real_of_num n))
  #|thm MERTENS_LEMMA = |- ∀ n : num, ¬(n = 0) ==> real_le (real_abs (real_sub (sum (`..` 1 n) (λ d : num, real_div (mangoldt d) (real_of_num d))) (log (real_of_num n)))) (real_of_num 21)
  #|thm MERTENS_MANGOLDT_VERSUS_LOG = |- ∀ n : num, ∀ s : num -> bool, SUBSET s (`..` 1 n) ==> real_le (real_abs (real_sub (sum s (λ d : num, real_div (mangoldt d) (real_of_num d))) (sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ IN p s) p)) (λ p : num, real_div (log (real_of_num p)) (real_of_num p))))) (real_of_num 3)
  #|thm MERTENS = |- ∀ n : num, ¬(n = 0) ==> real_le (real_abs (real_sub (sum (GSPEC (λ `GEN%PVAR%1` : num, ∃ p : num, SETSPEC `GEN%PVAR%1` (prime p ∧ p <= n) p)) (λ p : num, real_div (log (real_of_num p)) (real_of_num p))) (log (real_of_num n)))) (real_of_num 24)
  #|
  #|state pair_def mangoldt

///|
fn init {
  @theory.register_interface("Examples/mangoldt", theory_interface)
}
