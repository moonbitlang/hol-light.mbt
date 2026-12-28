// Checked-in human-readable theory interface for Tutorial/Recursive_definitions.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Recursive_definitions`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Recursive_definitions"
  #|
  #|const fib : num -> num
  #|const fib2 : num -> num
  #|const halve : num -> num
  #|const unknown : num -> '?1
  #|const collatz : num -> num
  #|const fusc : num -> num
  #|const binom : prod(num, num) -> num
  #|
  #|def fib = `@` (λ fib : prod(num, prod(num, num)) -> num -> num, ∀ _v1 : prod(num, prod(num, num)), ∀ n : num, fib _v1 n = COND (n = 0 ∨ n = 1) 1 (fib _v1 (n - 1) + fib _v1 (n - 2))) (102, 105, 98)
  #|def fib2 = `@` (λ fib2 : prod(num, prod(num, prod(num, num))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), fib2 _v1 0 = 1 ∧ fib2 _v1 1 = 1 ∧ (∀ n : num, fib2 _v1 (n + 2) = fib2 _v1 n + fib2 _v1 (n + 1))) (102, 105, 98, 50)
  #|def halve = `@` (λ halve : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ n : num, halve _v1 (2 * n) = n) (104, 97, 108, 118, 101)
  #|def unknown['?1] = `@` (λ unknown : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, unknown _v1 n = unknown _v1 (n + 1)) (117, 110, 107, 110, 111, 119, 110)
  #|def collatz = `@` (λ collatz : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, collatz _v1 n = COND (n <= 1) n (COND (EVEN n) (collatz _v1 (DIV n 2)) (collatz _v1 (3 * n + 1)))) (99, 111, 108, 108, 97, 116, 122)
  #|def fusc = `@` (λ fusc : prod(num, prod(num, prod(num, num))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ n : num, fusc _v1 (2 * n) = COND (n = 0) 0 (fusc _v1 n)) ∧ (∀ n : num, fusc _v1 (2 * n + 1) = COND (n = 0) 1 (fusc _v1 n + fusc _v1 (n + 1)))) (102, 117, 115, 99)
  #|def binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109)
  #|
  #|thm fib = [n : num] |- fib n = COND (n = 0 ∨ n = 1) 1 (fib (n - 1) + fib (n - 2))
  #|thm fib2 = [n : num] |- fib2 0 = 1 ∧ fib2 1 = 1 ∧ fib2 (n + 2) = fib2 n + fib2 (n + 1)
  #|thm halve = [n : num] |- halve (2 * n) = n
  #|thm unknown = [n : num] |- unknown['?1] n = unknown['?1] (n + 1)
  #|thm fusc_def = [n : num] |- fusc (2 * n) = COND (n = 0) 0 (fusc n) ∧ fusc (2 * n + 1) = COND (n = 0) 1 (fusc n + fusc (n + 1))
  #|thm fusc = [n : num] |- fusc 0 = 0 ∧ fusc 1 = 1 ∧ fusc (2 * n) = fusc n ∧ fusc (2 * n + 1) = fusc n + fusc (n + 1)
  #|thm binom = |- (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))
  #|thm BINOM_LT = |- ∀ n k : num, n < k ==> binom (n, k) = 0
  #|thm BINOM_REFL = |- ∀ n : num, binom (n, n) = 1
  #|thm BINOM_FACT = |- ∀ n k : num, FACT n * (FACT k * binom (n + k, k)) = FACT (n + k)
  #|thm BINOMIAL_THEOREM = [x : num, y : num] |- ∀ n : num, EXP (x + y) n = nsum (`..` 0 n) (λ k : num, binom (n, k) * (EXP x k * EXP y (n - k)))
  #|
  #|state pair_def (|- fib = `@` (λ fib : prod(num, prod(num, num)) -> num -> num, ∀ _v1 : prod(num, prod(num, num)), ∀ n : num, fib _v1 n = COND (n = 0 ∨ n = 1) 1 (fib _v1 (n - 1) + fib _v1 (n - 2))) (102, 105, 98))
  #|state pair_def fib
  #|state pair_def (|- fib2 = `@` (λ fib2 : prod(num, prod(num, prod(num, num))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), fib2 _v1 0 = 1 ∧ fib2 _v1 1 = 1 ∧ (∀ n : num, fib2 _v1 (n + 2) = fib2 _v1 n + fib2 _v1 (n + 1))) (102, 105, 98, 50))
  #|state pair_def fib2
  #|state pair_def (|- halve = `@` (λ halve : prod(num, prod(num, prod(num, prod(num, num)))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ n : num, halve _v1 (2 * n) = n) (104, 97, 108, 118, 101))
  #|state pair_def halve
  #|state pair_def (|- unknown['?1] = `@` (λ unknown : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, unknown _v1 n = unknown _v1 (n + 1)) (117, 110, 107, 110, 111, 119, 110))
  #|state pair_def unknown
  #|state pair_def (|- collatz = `@` (λ collatz : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ n : num, collatz _v1 n = COND (n <= 1) n (COND (EVEN n) (collatz _v1 (DIV n 2)) (collatz _v1 (3 * n + 1)))) (99, 111, 108, 108, 97, 116, 122))
  #|state pair_def (|- ∀ n : num, collatz n = COND (n <= 1) n (COND (EVEN n) (collatz (DIV n 2)) (collatz (3 * n + 1))))
  #|state pair_def (|- fusc = `@` (λ fusc : prod(num, prod(num, prod(num, num))) -> num -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ n : num, fusc _v1 (2 * n) = COND (n = 0) 0 (fusc _v1 n)) ∧ (∀ n : num, fusc _v1 (2 * n + 1) = COND (n = 0) 1 (fusc _v1 n + fusc _v1 (n + 1)))) (102, 117, 115, 99))
  #|state pair_def fusc_def
  #|state pair_def (|- binom = `@` (λ binom : prod(num, prod(num, prod(num, prod(num, num)))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, binom _v1 (n, 0) = 1) ∧ (∀ k : num, binom _v1 (0, SUC k) = 0) ∧ (∀ n k : num, binom _v1 (SUC n, SUC k) = binom _v1 (n, SUC k) + binom _v1 (n, k))) (98, 105, 110, 111, 109))
  #|state pair_def binom
  #|state spec ["fib"] (|- ∃ fib : num -> num, ∀ n : num, fib n = COND (n = 0 ∨ n = 1) 1 (fib (n - 1) + fib (n - 2))) => (|- ∀ n : num, fib n = COND (n = 0 ∨ n = 1) 1 (fib (n - 1) + fib (n - 2)))
  #|state spec ["fib2"] (|- ∃ fib2 : num -> num, fib2 0 = 1 ∧ fib2 1 = 1 ∧ (∀ n : num, fib2 (n + 2) = fib2 n + fib2 (n + 1))) => (|- fib2 0 = 1 ∧ fib2 1 = 1 ∧ (∀ n : num, fib2 (n + 2) = fib2 n + fib2 (n + 1)))
  #|state spec ["halve"] (|- ∃ halve : num -> num, ∀ n : num, halve (2 * n) = n) => (|- ∀ n : num, halve (2 * n) = n)
  #|state spec ["unknown"] (|- ∃ unknown : num -> '?1, ∀ n : num, unknown n = unknown (n + 1)) => (|- ∀ n : num, unknown['?1] n = unknown['?1] (n + 1))
  #|state spec ["collatz"] (|- ∃ collatz : num -> num, ∀ n : num, collatz n = COND (n <= 1) n (COND (EVEN n) (collatz (DIV n 2)) (collatz (3 * n + 1)))) => (|- ∀ n : num, collatz n = COND (n <= 1) n (COND (EVEN n) (collatz (DIV n 2)) (collatz (3 * n + 1))))
  #|state spec ["fusc"] (|- ∃ fusc : num -> num, (∀ n : num, fusc (2 * n) = COND (n = 0) 0 (fusc n)) ∧ (∀ n : num, fusc (2 * n + 1) = COND (n = 0) 1 (fusc n + fusc (n + 1)))) => (|- (∀ n : num, fusc (2 * n) = COND (n = 0) 0 (fusc n)) ∧ (∀ n : num, fusc (2 * n + 1) = COND (n = 0) 1 (fusc n + fusc (n + 1))))
  #|state spec ["binom"] (|- ∃ binom : prod(num, num) -> num, (∀ n : num, binom (n, 0) = 1) ∧ (∀ k : num, binom (0, SUC k) = 0) ∧ (∀ n k : num, binom (SUC n, SUC k) = binom (n, SUC k) + binom (n, k))) => binom

///|
fn init {
  @theory.register_interface("Tutorial/Recursive_definitions", theory_interface)
}
