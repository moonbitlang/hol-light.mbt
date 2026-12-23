// Checked-in human-readable theory interface for 100/liouville.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/liouville`.

///|
pub let theory_interface : String =
  #|theory "100/liouville"
  #|
  #|const algebraic : real -> bool
  #|const transcendental : real -> bool
  #|const liouville : real
  #|
  #|def algebraic = (λ _v1 : real, ∃ p : list(real), ALL integer p ∧ ¬(poly p = poly NIL[real]) ∧ poly p _v1 = real_of_num 0)
  #|def transcendental = (λ _v1 : real, ¬algebraic _v1)
  #|def liouville = suminf (λ n : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT n)))
  #|
  #|thm algebraic = |- ∀ x : real, algebraic x <=> (∃ p : list(real), ALL integer p ∧ ¬(poly p = poly NIL[real]) ∧ poly p x = real_of_num 0)
  #|thm transcendental = |- ∀ x : real, transcendental x <=> ¬algebraic x
  #|thm REAL_INTEGER_EQ_0 = |- ∀ x : real, integer x ∧ real_lt (real_abs x) (real_of_num 1) ==> x = real_of_num 0
  #|thm FACT_LE_REFL = |- ∀ n : num, n <= FACT n
  #|thm EXP_LE_REFL = |- ∀ a : num, 1 < a ==> (∀ n : num, n <= EXP a n)
  #|thm MVT_INEQ = |- ∀ f f' : real -> real, ∀ a d M : real, real_lt (real_of_num 0) M ∧ real_lt (real_of_num 0) d ∧ (∀ x : real, real_le (real_abs (real_sub x a)) d ==> diffl f (f' x) x ∧ real_lt (real_abs (f' x)) M) ==> (∀ x : real, real_le (real_abs (real_sub x a)) d ==> real_lt (real_abs (real_sub (f x) (f a))) (real_mul M d))
  #|thm POLY_MULTIPLE_INTEGER = |- ∀ p q : num, ∀ l : list(real), ALL integer l ==> integer (real_mul (real_pow (real_of_num q) (LENGTH l)) (poly l (real_div (real_of_num p) (real_of_num q))))
  #|thm SEPARATE_FINITE_SET = |- ∀ a : real, ∀ s : real -> bool, FINITE s ==> ¬IN a s ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x : real, IN x s ==> real_le d (real_abs (real_sub x a))))
  #|thm POLY_ROOT_SEPARATE_LE = |- ∀ p : list(real), ∀ x : real, poly p x = real_of_num 0 ∧ ¬(poly p = poly NIL[real]) ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_of_num 0) (real_abs (real_sub x' x)) ∧ real_lt (real_abs (real_sub x' x)) d ==> ¬(poly p x' = real_of_num 0)))
  #|thm POLY_ROOT_SEPARATE_LT = |- ∀ p : list(real), ∀ x : real, poly p x = real_of_num 0 ∧ ¬(poly p = poly NIL[real]) ==> (∃ d : real, real_lt (real_of_num 0) d ∧ (∀ x' : real, real_lt (real_of_num 0) (real_abs (real_sub x' x)) ∧ real_le (real_abs (real_sub x' x)) d ==> ¬(poly p x' = real_of_num 0)))
  #|thm POLY_BOUND_INTERVAL = |- ∀ p : list(real), ∀ d x : real, ∃ M : real, real_lt (real_of_num 0) M ∧ (∀ x' : real, real_le (real_abs (real_sub x' x)) d ==> real_lt (real_abs (poly p x')) M)
  #|thm LIOUVILLE_INTERVAL = |- ∀ p : list(real), ∀ x : real, poly p x = real_of_num 0 ∧ ¬(poly p = poly NIL[real]) ==> (∃ c : real, real_lt (real_of_num 0) c ∧ (∀ x' : real, real_le (real_abs (real_sub x' x)) c ==> real_lt (real_abs (poly (poly_diff p) x')) (real_div (real_of_num 1) c)) ∧ (∀ x' : real, real_lt (real_of_num 0) (real_abs (real_sub x' x)) ∧ real_le (real_abs (real_sub x' x)) c ==> ¬(poly p x' = real_of_num 0)))
  #|thm LIOUVILLE = |- ∀ x : real, algebraic x ==> (∃ n : num, ∃ c : real, real_gt c (real_of_num 0) ∧ (∀ p q : num, ¬(q = 0) ==> real_div (real_of_num p) (real_of_num q) = x ∨ real_gt (real_abs (real_sub x (real_div (real_of_num p) (real_of_num q)))) (real_div c (real_pow (real_of_num q) n))))
  #|thm LIOUVILLE_IRRATIONAL = |- ∀ x : real, algebraic x ∧ ¬rational x ==> (∃ n : num, ∃ c : real, real_gt c (real_of_num 0) ∧ (∀ p q : num, ¬(q = 0) ==> real_gt (real_abs (real_sub x (real_div (real_of_num p) (real_of_num q)))) (real_div c (real_pow (real_of_num q) n))))
  #|thm liouville = |- liouville = suminf (λ n : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT n)))
  #|thm LIOUVILLE_SUM_BOUND = |- ∀ d n : num, ¬(n = 0) ==> real_le (sum (`..` n (n + d)) (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k)))) (real_div (real_of_num 2) (real_pow (real_of_num 10) (FACT n)))
  #|thm LIOUVILLE_PSUM_BOUND = |- ∀ n d : num, ¬(n = 0) ==> real_le (psum (n, d) (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k)))) (real_div (real_of_num 2) (real_pow (real_of_num 10) (FACT n)))
  #|thm LIOUVILLE_SUMS = |- sums (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k))) liouville
  #|thm LIOUVILLE_PSUM_LE = |- ∀ n : num, real_le (psum (0, n) (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k)))) liouville
  #|thm LIOUVILLE_PSUM_LT = |- ∀ n : num, real_lt (psum (0, n) (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k)))) liouville
  #|thm LIOVILLE_PSUM_DIFF = |- ∀ n : num, ¬(n = 0) ==> real_le liouville (real_add (psum (0, n) (λ k : num, real_div (real_of_num 1) (real_pow (real_of_num 10) (FACT k)))) (real_div (real_of_num 2) (real_pow (real_of_num 10) (FACT n))))
  #|thm TRANSCENDENTAL_LIOUVILLE = |- transcendental liouville
  #|
  #|state pair_def algebraic
  #|state pair_def transcendental
  #|state pair_def liouville

///|
fn init {
  @theory.register_interface("100/liouville", theory_interface)
}
