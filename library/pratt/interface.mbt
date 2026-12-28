// Checked-in human-readable theory interface for Library/pratt.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/pratt`.

///|
pub let theory_interface : String =
  #|theory "Library/pratt"
  #|
  #|const phi : num -> num
  #|const primefact : list(num) -> num -> bool
  #|
  #|def phi = (λ _v1 : num, CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m <= _v1 ∧ num_coprime (m, _v1)) m)))
  #|def primefact = (λ _v1 : list(num), λ _v2 : num, ITLIST `*` _v1 1 = _v2 ∧ (∀ p : num, MEM p _v1 ==> prime p))
  #|
  #|thm nat_mod_lemma = |- ∀ x y n : num, `==` x y (num_mod n) ∧ y <= x ==> (∃ q : num, x = y + n * q)
  #|thm nat_mod = |- ∀ x y n : num, num_mod n x y <=> (∃ q1 q2 : num, x + n * q1 = y + n * q2)
  #|thm PRIME = |- ∀ p : num, prime p <=> ¬(p = 0) ∧ ¬(p = 1) ∧ (∀ m : num, 0 < m ∧ m < p ==> num_coprime (p, m))
  #|thm FINITE_NUMBER_SEGMENT = |- ∀ n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m < n) m)) (n - 1)
  #|thm CONG_MOD_0 = |- ∀ x y : num, `==` x y (num_mod 0) <=> x = y
  #|thm CONG_MOD_1 = |- ∀ x y : num, `==` x y (num_mod 1)
  #|thm CONG_0 = |- ∀ x n : num, `==` x 0 (num_mod n) <=> num_divides n x
  #|thm CONG_SUB_CASES = |- ∀ x y n : num, `==` x y (num_mod n) <=> COND (x <= y) (`==` (y - x) 0 (num_mod n)) (`==` (x - y) 0 (num_mod n))
  #|thm CONG_MULT_LCANCEL = |- ∀ a n x y : num, num_coprime (a, n) ∧ `==` (a * x) (a * y) (num_mod n) ==> `==` x y (num_mod n)
  #|thm CONG_REFL = |- ∀ x n : num, `==` x x (num_mod n)
  #|thm CONG_SYM = |- ∀ x y n : num, `==` x y (num_mod n) <=> `==` y x (num_mod n)
  #|thm CONG_TRANS = |- ∀ x y z n : num, `==` x y (num_mod n) ∧ `==` y z (num_mod n) ==> `==` x z (num_mod n)
  #|thm phi = |- ∀ n : num, phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m <= n ∧ num_coprime (m, n)) m))
  #|thm PHI_ALT = [n : num] |- phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (num_coprime (m, n) ∧ m < n) m))
  #|thm PHI_ANOTHER = |- ∀ n : num, ¬(n = 1) ==> phi n = CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (0 < m ∧ m < n ∧ num_coprime (m, n)) m))
  #|thm PHI_LIMIT = |- ∀ n : num, phi n <= n
  #|thm PHI_LIMIT_STRONG = |- ∀ n : num, ¬(n = 1) ==> phi n <= n - 1
  #|thm PHI_0 = |- phi 0 = 0
  #|thm PHI_1 = |- phi 1 = 1
  #|thm PHI_LOWERBOUND_1_STRONG = |- ∀ n : num, 1 <= n ==> 1 <= phi n
  #|thm PHI_LOWERBOUND_1 = |- ∀ n : num, 2 <= n ==> 1 <= phi n
  #|thm PHI_LOWERBOUND_2 = |- ∀ n : num, 3 <= n ==> 2 <= phi n
  #|thm PHI_PRIME_EQ = |- ∀ n : num, phi n = n - 1 ∧ ¬(n = 0) ∧ ¬(n = 1) <=> prime n
  #|thm PHI_PRIME = |- ∀ p : num, prime p ==> phi p = p - 1
  #|thm DIFFERENCE_POS_LEMMA = [a : num, n : num, b : num] |- b <= a ∧ (∃ x1 x2 : num, x1 * n + a = x2 * n + b) ==> (∃ x : num, a = x * n + b)
  #|thm ITSET_MODMULT = [a : num] |- ∀ n : num, ∀ s : num -> bool, FINITE s ∧ ¬(n = 0) ∧ ¬(n = 1) ∧ num_coprime (a, n) ==> (∀ b : num, IN b s ==> b < n) ==> ITSET (λ x y : num, MOD (x * y) n) (IMAGE (λ b : num, MOD (a * b) n) s) 1 = MOD (EXP a (CARD s) * ITSET (λ x y : num, MOD (x * y) n) s 1) n
  #|thm ITSET_MODMULT_COPRIME = |- ∀ n : num, ∀ s : num -> bool, FINITE s ∧ (∀ b : num, IN b s ==> num_coprime (b, n)) ∧ ¬(n = 0) ==> num_coprime (ITSET (λ x y : num, MOD (x * y) n) s 1, n)
  #|thm FERMAT_LITTLE = |- ∀ a n : num, num_coprime (a, n) ==> `==` (EXP a (phi n)) 1 (num_mod n)
  #|thm FERMAT_LITTLE_PRIME = |- ∀ p a : num, prime p ==> `==` (EXP a p) a (num_mod p)
  #|thm LUCAS_COPRIME_LEMMA = |- ∀ m n a : num, ¬(m = 0) ∧ `==` (EXP a m) 1 (num_mod n) ==> num_coprime (a, n)
  #|thm LUCAS_WEAK = |- ∀ a n : num, 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ m : num, 0 < m ∧ m < n - 1 ==> ¬`==` (EXP a m) 1 (num_mod n)) ==> prime n
  #|thm LUCAS = |- ∀ a n : num, 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ (∀ p : num, prime p ∧ num_divides p (n - 1) ==> ¬`==` (EXP a (DIV (n - 1) p)) 1 (num_mod n)) ==> prime n
  #|thm primefact = |- ∀ n : num, ∀ ps : list(num), primefact ps n <=> ITLIST `*` ps 1 = n ∧ (∀ p : num, MEM p ps ==> prime p)
  #|thm PRIMEFACT = |- ∀ n : num, ¬(n = 0) ==> (∃ ps : list(num), primefact ps n)
  #|thm PRIMAFACT_CONTAINS = |- ∀ ps : list(num), ∀ n : num, primefact ps n ==> (∀ p : num, prime p ∧ num_divides p n ==> MEM p ps)
  #|thm PRIMEFACT_VARIANT = |- ∀ ps : list(num), ∀ n : num, primefact ps n <=> ITLIST `*` ps 1 = n ∧ ALL prime ps
  #|thm LUCAS_PRIMEFACT = [a : num, ps : list(num), n : num] |- 2 <= n ∧ `==` (EXP a (n - 1)) 1 (num_mod n) ∧ ITLIST `*` ps 1 = n - 1 ∧ ALL (λ p : num, prime p ∧ ¬`==` (EXP a (DIV (n - 1) p)) 1 (num_mod n)) ps ==> prime n
  #|
  #|state pair_def phi
  #|state pair_def primefact

///|
fn init {
  @theory.register_interface("Library/pratt", theory_interface)
}
