// Checked-in human-readable theory interface for 100/cayley_hamilton.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/cayley_hamilton`.

///|
pub let theory_interface : String =
  #|theory "100/cayley_hamilton"
  #|
  #|const mpow : cart(cart(real, 'N), 'N) -> num -> cart(cart(real, 'N), 'N)
  #|const char_poly : cart(cart(real, 'N), 'N) -> num -> real
  #|
  #|def mpow['N] = `@` (λ mpow : prod(num, prod(num, prod(num, num))) -> cart(cart(real, 'N), 'N) -> num -> cart(cart(real, 'N), 'N), ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ A : cart(cart(real, 'N), 'N), mpow _v1 A 0 = mat['N, 'N] 1) ∧ (∀ A : cart(cart(real, 'N), 'N), ∀ n : num, mpow _v1 A (SUC n) = matrix_mul A (mpow _v1 A n))) (109, 112, 111, 119)
  #|def char_poly['N] = `@` (λ c : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> cart(cart(real, 'N), 'N) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ A : cart(cart(real, 'N), 'N), ∀ x : real, det (matrix_sub A (`%%` x (mat['N, 'N] 1))) = sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (c _v1 A i) (real_pow x i))) (99, 104, 97, 114, 95, 112, 111, 108, 121)
  #|
  #|thm mpow = |- (∀ A : cart(cart(real, 'N), 'N), mpow A 0 = mat['N, 'N] 1) ∧ (∀ A : cart(cart(real, 'N), 'N), ∀ n : num, mpow A (SUC n) = matrix_mul A (mpow A n))
  #|thm MPOW_ADD = |- ∀ A : cart(cart(real, 'N), 'N), ∀ m n : num, mpow A (m + n) = matrix_mul (mpow A m) (mpow A n)
  #|thm MPOW_1 = |- ∀ A : cart(cart(real, 'N), 'N), mpow A 1 = A
  #|thm MPOW_SUC = |- ∀ A : cart(cart(real, 'N), 'N), ∀ n : num, mpow A (SUC n) = matrix_mul (mpow A n) A
  #|thm MATRIC_POLYFUN_EQ_0 = |- ∀ n : num, ∀ A : num -> cart(cart(real, 'N), 'M), (∀ x : real, msum (`..` 0 n) (λ i : num, `%%` (real_pow x i) (A i)) = mat['N, 'M] 0) <=> (∀ i : num, IN i (`..` 0 n) ==> A i = mat['N, 'M] 0)
  #|thm MATRIC_POLY_LEMMA = |- ∀ A : cart(cart(real, 'N), 'N), ∀ B : num -> cart(cart(real, 'N), 'N), ∀ C : cart(cart(real, 'N), 'N), ∀ n : num, (∀ x : real, matrix_mul (msum (`..` 0 n) (λ i : num, `%%` (real_pow x i) (B i))) (matrix_sub A (`%%` x (mat['N, 'N] 1))) = C) ==> C = mat['N, 'N] 0
  #|thm POLYFUN_N_CONST = |- ∀ c : real, ∀ n : num, ∃ b : num -> real, ∀ x : real, c = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i))
  #|thm POLYFUN_N_ADD = [n : num] |- ∀ f g : real -> real, (∃ b : num -> real, ∀ x : real, f x = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i))) ∧ (∃ c : num -> real, ∀ x : real, g x = sum (`..` 0 n) (λ i : num, real_mul (c i) (real_pow x i))) ==> (∃ d : num -> real, ∀ x : real, real_add (f x) (g x) = sum (`..` 0 n) (λ i : num, real_mul (d i) (real_pow x i)))
  #|thm POLYFUN_N_CMUL = [n : num] |- ∀ f : real -> real, ∀ c : real, (∃ b : num -> real, ∀ x : real, f x = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i))) ==> (∃ b : num -> real, ∀ x : real, real_mul c (f x) = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i)))
  #|thm POLYFUN_N_SUM = [n : num] |- ∀ f : real -> '?1 -> real, ∀ s : '?1 -> bool, FINITE s ∧ (∀ a : '?1, IN a s ==> (∃ b : num -> real, ∀ x : real, f x a = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i)))) ==> (∃ b : num -> real, ∀ x : real, sum s (f x) = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i)))
  #|thm POLYFUN_N_PRODUCT = |- ∀ f : real -> 'A -> real, ∀ s : 'A -> bool, ∀ n : num, FINITE s ∧ (∀ a : 'A, IN a s ==> (∃ c d : real, ∀ x : real, f x a = real_add c (real_mul d x))) ∧ CARD s <= n ==> (∃ b : num -> real, ∀ x : real, product s (f x) = sum (`..` 0 n) (λ i : num, real_mul (b i) (real_pow x i)))
  #|thm COFACTOR_ENTRY_AS_POLYFUN = |- ∀ A : cart(cart(real, 'N), 'N), ∀ x : '?1, ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> (∃ c : num -> real, ∀ x : real, `$` (`$` (cofactor (matrix_sub A (`%%` x (mat['N, 'N] 1)))) i) j = sum (`..` 0 (dimindex UNIV['N] - 1)) (λ i : num, real_mul (c i) (real_pow x i)))
  #|thm DETERMINANT_AS_POLYFUN = |- ∀ A : cart(cart(real, 'N), 'N), ∃ c : num -> real, ∀ x : real, det (matrix_sub A (`%%` x (mat['N, 'N] 1))) = sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (c i) (real_pow x i))
  #|thm char_poly = |- ∀ A : cart(cart(real, 'N), 'N), ∀ x : real, det (matrix_sub A (`%%` x (mat['N, 'N] 1))) = sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (char_poly A i) (real_pow x i))
  #|thm COFACTOR_AS_MATRIC_POLYNOMIAL = |- ∀ A : cart(cart(real, 'N), 'N), ∃ C : num -> cart(cart(real, 'N), 'N), ∀ x : real, cofactor (matrix_sub A (`%%` x (mat['N, 'N] 1))) = msum (`..` 0 (dimindex UNIV['N] - 1)) (λ i : num, `%%` (real_pow x i) (C i))
  #|thm MATRIC_POWER_DIFFERENCE = |- ∀ A : cart(cart(real, 'N), 'N), ∀ x : real, ∀ n : num, matrix_sub (mpow A (SUC n)) (`%%` (real_pow x (SUC n)) (mat['N, 'N] 1)) = matrix_mul (msum (`..` 0 n) (λ i : num, `%%` (real_pow x i) (mpow A (n - i)))) (matrix_sub A (`%%` x (mat['N, 'N] 1)))
  #|thm MATRIC_CHARPOLY_DIFFERENCE = |- ∀ A : cart(cart(real, 'N), 'N), ∃ B : num -> cart(cart(real, 'N), 'N), ∀ x : real, matrix_sub (msum (`..` 0 (dimindex UNIV['N])) (λ i : num, `%%` (char_poly A i) (mpow A i))) (`%%` (sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (char_poly A i) (real_pow x i))) (mat['N, 'N] 1)) = matrix_mul (msum (`..` 0 (dimindex UNIV['N] - 1)) (λ i : num, `%%` (real_pow x i) (B i))) (matrix_sub A (`%%` x (mat['N, 'N] 1)))
  #|thm CAYLEY_HAMILTON = |- ∀ A : cart(cart(real, 'N), 'N), msum (`..` 0 (dimindex UNIV['N])) (λ i : num, `%%` (char_poly A i) (mpow A i)) = mat['N, 'N] 0
  #|
  #|state pair_def (|- mpow['N] = `@` (λ mpow : prod(num, prod(num, prod(num, num))) -> cart(cart(real, 'N), 'N) -> num -> cart(cart(real, 'N), 'N), ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ A : cart(cart(real, 'N), 'N), mpow _v1 A 0 = mat['N, 'N] 1) ∧ (∀ A : cart(cart(real, 'N), 'N), ∀ n : num, mpow _v1 A (SUC n) = matrix_mul A (mpow _v1 A n))) (109, 112, 111, 119))
  #|state pair_def mpow
  #|state pair_def (|- char_poly['N] = `@` (λ c : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> cart(cart(real, 'N), 'N) -> num -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ A : cart(cart(real, 'N), 'N), ∀ x : real, det (matrix_sub A (`%%` x (mat['N, 'N] 1))) = sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (c _v1 A i) (real_pow x i))) (99, 104, 97, 114, 95, 112, 111, 108, 121))
  #|state spec ["mpow"] (|- ∃ mpow : cart(cart(real, 'N), 'N) -> num -> cart(cart(real, 'N), 'N), (∀ A : cart(cart(real, 'N), 'N), mpow A 0 = mat['N, 'N] 1) ∧ (∀ A : cart(cart(real, 'N), 'N), ∀ n : num, mpow A (SUC n) = matrix_mul A (mpow A n))) => mpow
  #|state spec ["char_poly"] (|- ∃ c : cart(cart(real, 'N), 'N) -> num -> real, ∀ A : cart(cart(real, 'N), 'N), ∀ x : real, det (matrix_sub A (`%%` x (mat['N, 'N] 1))) = sum (`..` 0 (dimindex UNIV['N])) (λ i : num, real_mul (c A i) (real_pow x i))) => char_poly

///|
fn init {
  @theory.register_interface("100/cayley_hamilton", theory_interface)
}
