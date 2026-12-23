// Checked-in human-readable theory interface for Library/bitsize.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/bitsize`.

///|
pub let theory_interface : String =
  #|theory "Library/bitsize"
  #|
  #|const bitsize : num -> num
  #|
  #|def bitsize = (λ _v1 : num, minimal (λ i : num, _v1 < EXP 2 i))
  #|
  #|thm bitsize = |- ∀ n : num, bitsize n = minimal (λ i : num, n < EXP 2 i)
  #|thm BITSIZE_0 = |- bitsize 0 = 0
  #|thm BITSIZE_POW2 = |- ∀ k : num, bitsize (EXP 2 k) = k + 1
  #|thm BITSIZE_1 = |- bitsize 1 = 1
  #|thm BITSIZE_2 = |- bitsize 2 = 2
  #|thm BITSIZE_LE = |- ∀ n k : num, bitsize n <= k <=> n < EXP 2 k
  #|thm BITSIZE = |- ∀ n : num, n < EXP 2 (bitsize n)
  #|thm BITSIZE_UNIQUE = |- ∀ n k : num, bitsize n = k <=> n < EXP 2 k ∧ (∀ j : num, j < k ==> EXP 2 j <= n)
  #|thm BITSIZE_UNIQUE_ALT = |- ∀ n k : num, bitsize n = k <=> (∀ j : num, n < EXP 2 j <=> k <= j)
  #|thm BITSIZE_EQ_0 = |- ∀ n : num, bitsize n = 0 <=> n = 0
  #|thm BITSIZE_MONO = |- ∀ m n : num, m <= n ==> bitsize m <= bitsize n
  #|thm BITSIZE_MAX = |- ∀ m n : num, bitsize (MAX m n) = MAX (bitsize m) (bitsize n)
  #|thm BITSIZE_MIN = |- ∀ m n : num, bitsize (MIN m n) = MIN (bitsize m) (bitsize n)
  #|thm BITSIZE_MULT_LE = |- ∀ m n : num, bitsize (m * n) <= bitsize m + bitsize n
  #|thm BITSIZE_REV_EQ = |- ∀ n : num, EXP 2 (bitsize n - 1) <= n <=> ¬(n = 0)
  #|thm BITSIZE_REV = |- ∀ n : num, ¬(n = 0) ==> EXP 2 (bitsize n - 1) <= n
  #|thm BITSIZE_REV_EQ_ALT = |- ∀ n : num, EXP 2 (bitsize n) <= 2 * n <=> ¬(n = 0)
  #|thm BITSIZE_REV_ALT = |- ∀ n : num, ¬(n = 0) ==> EXP 2 (bitsize n) <= 2 * n
  #|thm LE_BITSIZE = |- ∀ n k : num, k <= bitsize n <=> ¬(k = 0) ==> EXP 2 (k - 1) <= n
  #|thm LE_BITSIZE_ALT = |- ∀ n k : num, k <= bitsize n <=> ¬(k = 0) ==> EXP 2 k <= 2 * n
  #|thm BITSIZE_UNIQUE_EQ = |- ∀ n k : num, bitsize n = k <=> n < EXP 2 k ∧ (¬(k = 0) ==> EXP 2 k <= 2 * n)
  #|thm BITSIZE_MULT = |- (∀ k n : num, bitsize (EXP 2 k * n) = COND (n = 0) 0 (k + bitsize n)) ∧ (∀ k n : num, bitsize (n * EXP 2 k) = COND (n = 0) 0 (bitsize n + k))
  #|thm BITSIZE_MULT_ADD = |- (∀ k m n : num, ¬(m = 0) ∧ n < EXP 2 k ==> bitsize (EXP 2 k * m + n) = k + bitsize m) ∧ (∀ k m n : num, ¬(m = 0) ∧ n < EXP 2 k ==> bitsize (m * EXP 2 k + n) = k + bitsize m) ∧ (∀ k m n : num, ¬(m = 0) ∧ n < EXP 2 k ==> bitsize (n + EXP 2 k * m) = k + bitsize m) ∧ (∀ k m n : num, ¬(m = 0) ∧ n < EXP 2 k ==> bitsize (n + m * EXP 2 k) = k + bitsize m)
  #|thm BITSIZE_DIV = |- ∀ n k : num, bitsize (DIV n (EXP 2 k)) = bitsize n - k
  #|
  #|state pair_def bitsize

///|
fn init {
  @theory.register_interface("Library/bitsize", theory_interface)
}
