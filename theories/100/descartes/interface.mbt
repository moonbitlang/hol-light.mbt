// Checked-in human-readable theory interface for 100/descartes.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/descartes`.

///|
pub let theory_interface : String =
  #|theory "100/descartes"
  #|
  #|const variation : (num -> bool) -> (num -> real) -> num
  #|const multiplicity : (real -> real) -> real -> num
  #|
  #|def variation = (λ _v1 : num -> bool, λ _v2 : num -> real, CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ p q : num, SETSPEC `GEN%PVAR%1` (IN p _v1 ∧ IN q _v1 ∧ p < q ∧ real_lt (real_mul (_v2 p) (_v2 q)) (real_of_num 0) ∧ (∀ i : num, IN i _v1 ∧ p < i ∧ i < q ==> _v2 i = real_of_num 0)) (p, q))))
  #|def multiplicity = (λ _v1 : real -> real, λ _v2 : real, `@` (λ k : num, ∃ a : num -> real, ∃ n : num, ¬(sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow _v2 i)) = real_of_num 0) ∧ (∀ x : real, _v1 x = real_mul (real_pow (real_sub x _v2) k) (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))))))
  #|
  #|thm OPPOSITE_SIGNS = |- ∀ a b : real, real_lt (real_mul a b) (real_of_num 0) <=> real_lt (real_of_num 0) a ∧ real_lt b (real_of_num 0) ∨ real_lt a (real_of_num 0) ∧ real_lt (real_of_num 0) b
  #|thm VARIATION_SET_FINITE = [s : '?1 -> bool, P : '?1 -> '?1 -> bool] |- FINITE s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : prod('?1, '?1), ∃ p q : '?1, SETSPEC `GEN%PVAR%1` (IN p s ∧ IN q s ∧ P p q) (p, q)))
  #|thm variation = |- ∀ s : num -> bool, ∀ a : num -> real, variation s a = CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ p q : num, SETSPEC `GEN%PVAR%1` (IN p s ∧ IN q s ∧ p < q ∧ real_lt (real_mul (a p) (a q)) (real_of_num 0) ∧ (∀ i : num, IN i s ∧ p < i ∧ i < q ==> a i = real_of_num 0)) (p, q)))
  #|thm VARIATION_EQ = |- ∀ a b : num -> real, ∀ s : num -> bool, (∀ i : num, IN i s ==> a i = b i) ==> variation s a = variation s b
  #|thm VARIATION_SUBSET = |- ∀ a : num -> real, ∀ s t : num -> bool, SUBSET t s ∧ (∀ i : num, IN i (DIFF s t) ==> a i = real_of_num 0) ==> variation s a = variation t a
  #|thm VARIATION_SPLIT = |- ∀ a : num -> real, ∀ s : num -> bool, ∀ n : num, FINITE s ∧ IN n s ∧ ¬(a n = real_of_num 0) ==> variation s a = variation (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ i <= n) i)) a + variation (GSPEC (λ `GEN%PVAR%2` : num, ∃ i : num, SETSPEC `GEN%PVAR%2` (IN i s ∧ n <= i) i)) a
  #|thm VARIATION_SPLIT_NUMSEG = |- ∀ a : num -> real, ∀ m n p : num, IN n (`..` m p) ∧ ¬(a n = real_of_num 0) ==> variation (`..` m p) a = variation (`..` m n) a + variation (`..` n p) a
  #|thm VARIATION_1 = |- ∀ a : num -> real, ∀ n : num, variation (INSERT n EMPTY[num]) a = 0
  #|thm VARIATION_2 = |- ∀ a : num -> real, ∀ m n : num, variation (INSERT m (INSERT n EMPTY[num])) a = COND (real_lt (real_mul (a m) (a n)) (real_of_num 0)) 1 0
  #|thm VARIATION_3 = |- ∀ a : num -> real, ∀ m n p : num, m < n ∧ n < p ==> variation (INSERT m (INSERT n (INSERT p EMPTY[num]))) a = COND (a n = real_of_num 0) (variation (INSERT m (INSERT p EMPTY[num])) a) (variation (INSERT m (INSERT n EMPTY[num])) a + variation (INSERT n (INSERT p EMPTY[num])) a)
  #|thm VARIATION_OFFSET = |- ∀ p m n : num, ∀ a : num -> real, variation (`..` (m + p) (n + p)) a = variation (`..` m n) (λ i : num, a (i + p))
  #|thm ARTHAN_LEMMA = |- ∀ n : num, ∀ a b : num -> real, ¬(a n = real_of_num 0) ∧ b n = real_of_num 0 ∧ (∀ m : num, sum (`..` 0 m) a = b m) ==> (∃ d : num, ODD d ∧ variation (`..` 0 n) a = variation (`..` 0 n) b + d)
  #|thm VARIATION_OPPOSITE_ENDS = |- ∀ a : num -> real, ∀ m n : num, m <= n ∧ ¬(a m = real_of_num 0) ∧ ¬(a n = real_of_num 0) ==> (ODD (variation (`..` m n) a) <=> real_lt (real_mul (a m) (a n)) (real_of_num 0))
  #|thm REAL_POLYFUN_SGN_AT_INFINITY = |- ∀ a : num -> real, ∀ n : num, ¬(a n = real_of_num 0) ==> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x : real, real_le B (real_abs x) ==> real_sgn (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) = real_sgn (real_mul (a n) (real_pow x n))))
  #|thm REAL_POLYFUN_HAS_POSITIVE_ROOT = |- ∀ a : num -> real, ∀ n : num, real_lt (a 0) (real_of_num 0) ∧ real_lt (real_of_num 0) (a n) ==> (∃ x : real, real_lt (real_of_num 0) x ∧ sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_of_num 0)
  #|thm ODD_VARIATION_POSITIVE_ROOT = |- ∀ a : num -> real, ∀ n : num, ODD (variation (`..` 0 n) a) ==> (∃ x : real, real_lt (real_of_num 0) x ∧ sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_of_num 0)
  #|thm multiplicity = |- ∀ f : real -> real, ∀ r : real, multiplicity f r = `@` (λ k : num, ∃ a : num -> real, ∃ n : num, ¬(sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow r i)) = real_of_num 0) ∧ (∀ x : real, f x = real_mul (real_pow (real_sub x r) k) (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)))))
  #|thm MULTIPLICITY_UNIQUE = |- ∀ f : real -> real, ∀ a : '?1, ∀ r : real, ∀ b : num -> real, ∀ m k : num, (∀ x : real, f x = real_mul (real_pow (real_sub x r) k) (sum (`..` 0 m) (λ j : num, real_mul (b j) (real_pow x j)))) ∧ ¬(sum (`..` 0 m) (λ j : num, real_mul (b j) (real_pow r j)) = real_of_num 0) ==> k = multiplicity f r
  #|thm MULTIPLICITY_WORKS = |- ∀ r : real, ∀ n : num, ∀ a : num -> real, (∃ i : num, IN i (`..` 0 n) ∧ ¬(a i = real_of_num 0)) ==> (∃ b : num -> real, ∃ m : num, ¬(sum (`..` 0 m) (λ i : num, real_mul (b i) (real_pow r i)) = real_of_num 0) ∧ (∀ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_mul (real_pow (real_sub x r) (multiplicity (λ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) r)) (sum (`..` 0 m) (λ i : num, real_mul (b i) (real_pow x i)))))
  #|thm MULTIPLICITY_OTHER_ROOT = [m : num] |- ∀ a : num -> real, ∀ n : num, ∀ r s : real, ¬(r = s) ∧ (∃ i : num, IN i (`..` 0 n) ∧ ¬(a i = real_of_num 0)) ==> multiplicity (λ x : real, real_mul (real_pow (real_sub x r) m) (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)))) s = multiplicity (λ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) s
  #|thm VARIATION_POSITIVE_ROOT_FACTOR = |- ∀ a : num -> real, ∀ n : num, ∀ r : real, ¬(a n = real_of_num 0) ∧ real_lt (real_of_num 0) r ∧ sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow r i)) = real_of_num 0 ==> (∃ b : num -> real, ¬(b (n - 1) = real_of_num 0) ∧ (∀ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_mul (real_sub x r) (sum (`..` 0 (n - 1)) (λ i : num, real_mul (b i) (real_pow x i)))) ∧ (∃ d : num, ODD d ∧ variation (`..` 0 n) a = variation (`..` 0 (n - 1)) b + d))
  #|thm VARIATION_POSITIVE_ROOT_MULTIPLE_FACTOR = |- ∀ r : real, ∀ n : num, ∀ a : num -> real, ¬(a n = real_of_num 0) ∧ real_lt (real_of_num 0) r ∧ sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow r i)) = real_of_num 0 ==> (∃ b : num -> real, ∃ k m : num, 0 < k ∧ m < n ∧ ¬(b m = real_of_num 0) ∧ (∀ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_mul (real_pow (real_sub x r) k) (sum (`..` 0 m) (λ i : num, real_mul (b i) (real_pow x i)))) ∧ ¬(sum (`..` 0 m) (λ j : num, real_mul (b j) (real_pow r j)) = real_of_num 0) ∧ (∃ d : num, EVEN d ∧ variation (`..` 0 n) a = variation (`..` 0 m) b + (k + d)))
  #|thm VARIATION_POSITIVE_ROOT_MULTIPLICITY_FACTOR = |- ∀ r : real, ∀ n : num, ∀ a : num -> real, ¬(a n = real_of_num 0) ∧ real_lt (real_of_num 0) r ∧ sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow r i)) = real_of_num 0 ==> (∃ b : num -> real, ∃ m : num, m < n ∧ ¬(b m = real_of_num 0) ∧ (∀ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i)) = real_mul (real_pow (real_sub x r) (multiplicity (λ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) r)) (sum (`..` 0 m) (λ i : num, real_mul (b i) (real_pow x i)))) ∧ ¬(sum (`..` 0 m) (λ j : num, real_mul (b j) (real_pow r j)) = real_of_num 0) ∧ (∃ d : num, EVEN d ∧ variation (`..` 0 n) a = variation (`..` 0 m) b + (multiplicity (λ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) r + d)))
  #|thm DESCARTES_RULE_OF_SIGNS = |- ∀ f : real -> real, ∀ a : num -> real, ∀ n : num, f = (λ x : real, sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) ∧ (∃ i : num, IN i (`..` 0 n) ∧ ¬(a i = real_of_num 0)) ==> (∃ d : num, EVEN d ∧ variation (`..` 0 n) a = nsum (GSPEC (λ `GEN%PVAR%1` : real, ∃ r : real, SETSPEC `GEN%PVAR%1` (real_lt (real_of_num 0) r ∧ f r = real_of_num 0) r)) (λ r : real, multiplicity f r) + d)
  #|
  #|state pair_def variation
  #|state pair_def multiplicity

///|
fn init {
  @theory.register_interface("100/descartes", theory_interface)
}
