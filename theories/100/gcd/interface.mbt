// Checked-in human-readable theory interface for 100/gcd.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/gcd`.

///|
pub let theory_interface : String =
  #|theory "100/gcd"
  #|
  #|const egcd : prod(num, num) -> num
  #|
  #|def egcd = `@` (λ egcd : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ m n : num, egcd _v1 (m, n) = COND (m = 0) n (COND (n = 0) m (COND (m <= n) (egcd _v1 (m, n - m)) (egcd _v1 (m - n, n))))) (101, 103, 99, 100)
  #|
  #|thm egcd = [m : num, n : num] |- egcd (m, n) = COND (m = 0) n (COND (n = 0) m (COND (m <= n) (egcd (m, n - m)) (egcd (m - n, n))))
  #|thm EGCD_INVARIANT = |- ∀ m n d : num, num_divides d (egcd (m, n)) <=> num_divides d m ∧ num_divides d n
  #|thm EGCD_GCD = |- ∀ m n : num, egcd (m, n) = num_gcd (m, n)
  #|thm EGCD = |- ∀ a b : num, (num_divides (egcd (a, b)) a ∧ num_divides (egcd (a, b)) b) ∧ (∀ e : num, num_divides e a ∧ num_divides e b ==> num_divides e (egcd (a, b)))
  #|
  #|state pair_def (|- egcd = `@` (λ egcd : prod(num, prod(num, prod(num, num))) -> prod(num, num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), ∀ m n : num, egcd _v1 (m, n) = COND (m = 0) n (COND (n = 0) m (COND (m <= n) (egcd _v1 (m, n - m)) (egcd _v1 (m - n, n))))) (101, 103, 99, 100))
  #|state pair_def egcd
  #|state spec ["egcd"] (|- ∃ egcd : prod(num, num) -> num, ∀ m n : num, egcd (m, n) = COND (m = 0) n (COND (n = 0) m (COND (m <= n) (egcd (m, n - m)) (egcd (m - n, n))))) => (|- ∀ m n : num, egcd (m, n) = COND (m = 0) n (COND (n = 0) m (COND (m <= n) (egcd (m, n - m)) (egcd (m - n, n)))))

///|
fn init {
  @theory.register_interface("100/gcd", theory_interface)
}
