// Checked-in human-readable theory interface for Library/binary.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/binary`.

///|
pub let theory_interface : String =
  #|theory "Library/binary"
  #|
  #|const bitset : num -> num -> bool
  #|const binarysum : (num -> bool) -> num
  #|
  #|def bitset = (λ _v1 : num, GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (ODD (DIV _v1 (EXP 2 i))) i))
  #|def binarysum = (λ _v1 : num -> bool, nsum _v1 (λ i : num, EXP 2 i))
  #|
  #|thm BOUNDED_FINITE = [n : num] |- ∀ s : num -> bool, (∀ x : num, IN x s ==> x <= n) ==> FINITE s
  #|thm EVEN_NSUM = [f : '?1 -> num] |- ∀ s : '?1 -> bool, FINITE s ∧ (∀ i : '?1, IN i s ==> EVEN (f i)) ==> EVEN (nsum s f)
  #|thm bitset = |- ∀ n : num, bitset n = GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (ODD (DIV n (EXP 2 i))) i)
  #|thm binarysum = |- ∀ s : num -> bool, binarysum s = nsum s (λ i : num, EXP 2 i)
  #|thm BITSET_BOUND_LEMMA = |- ∀ n i : num, IN i (bitset n) ==> EXP 2 i <= n
  #|thm BITSET_BOUND_WEAK = |- ∀ n i : num, IN i (bitset n) ==> i < n
  #|thm FINITE_BITSET = |- ∀ n : num, FINITE (bitset n)
  #|thm BITSET_0 = |- bitset 0 = EMPTY[num]
  #|thm BITSET_STEP = |- (∀ n : num, bitset (2 * n) = IMAGE SUC (bitset n)) ∧ (∀ n : num, bitset (2 * n + 1) = INSERT 0 (IMAGE SUC (bitset n)))
  #|thm BINARYSUM_BITSET = |- ∀ n : num, binarysum (bitset n) = n
  #|thm BITSET_EQ = |- ∀ m n : num, bitset m = bitset n <=> m = n
  #|thm BITSET_EQ_EMPTY = |- ∀ n : num, bitset n = EMPTY[num] <=> n = 0
  #|thm BINARYSUM_BOUND_LEMMA = |- ∀ k : num, ∀ s : num -> bool, (∀ i : num, IN i s ==> i < k) ==> nsum s (λ i : num, EXP 2 i) < EXP 2 k
  #|thm BINARYSUM_DIV_DIVISIBLE = |- ∀ s : num -> bool, ∀ k : num, FINITE s ∧ (∀ i : num, IN i s ==> k <= i) ==> nsum s (λ i : num, EXP 2 i) = EXP 2 k * nsum s (λ i : num, EXP 2 (i - k))
  #|thm BINARYSUM_DIV = |- ∀ k : num, ∀ s : num -> bool, FINITE s ==> DIV (nsum s (λ j : num, EXP 2 j)) (EXP 2 k) = nsum s (λ j : num, COND (j < k) 0 (EXP 2 (j - k)))
  #|thm BITSET_BINARYSUM = |- ∀ s : num -> bool, FINITE s ==> bitset (binarysum s) = s
  #|thm BINARYSUM_BOUND = |- ∀ k : num, ∀ s : num -> bool, (∀ i : num, IN i s ==> i < k) ==> binarysum s < EXP 2 k
  #|thm BITSET_BOUND = |- ∀ n i k : num, n < EXP 2 k ∧ IN i (bitset n) ==> i < k
  #|thm BITSET_BOUND_EQ = |- ∀ n k : num, n < EXP 2 k <=> (∀ i : num, IN i (bitset n) ==> i < k)
  #|thm BINARYSUM_BOUND_EQ = |- ∀ s : num -> bool, ∀ k : num, FINITE s ==> (binarysum s < EXP 2 k <=> (∀ i : num, IN i s ==> i < k))
  #|
  #|state pair_def bitset
  #|state pair_def binarysum

///|
fn init {
  @theory.register_interface("Library/binary", theory_interface)
}
