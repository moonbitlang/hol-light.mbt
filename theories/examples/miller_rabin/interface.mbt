// Checked-in human-readable theory interface for Examples/miller_rabin.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/miller_rabin`.

///|
pub let theory_interface : String =
  #|theory "Examples/miller_rabin"
  #|
  #|const miller_rabin_composite : num -> num -> bool
  #|const miller_rabin_pseudoprime : num -> num -> bool
  #|
  #|def miller_rabin_composite = (λ _v1 _v2 : num, COND (EVEN _v2) (¬(_v2 = 2)) (LET (λ e : num, LET_END (LET (λ k : num, LET_END (¬`==` (EXP _v1 k) 1 (num_mod _v2) ∧ (∀ i : num, i < e ==> ¬`==` (EXP _v1 (EXP 2 i * k)) (_v2 - 1) (num_mod _v2)))) (DIV (_v2 - 1) (EXP 2 e)))) (index 2 (_v2 - 1))))
  #|def miller_rabin_pseudoprime = (λ _v1 _v2 : num, _v2 = 2 ∨ ODD _v2 ∧ LET (λ e : num, LET_END (LET (λ k : num, LET_END (`==` (EXP _v1 k) 1 (num_mod _v2) ∨ (∃ i : num, i < e ∧ `==` (EXP _v1 (EXP 2 i * k)) (_v2 - 1) (num_mod _v2)))) (DIV (_v2 - 1) (EXP 2 e)))) (index 2 (_v2 - 1)))
  #|
  #|thm miller_rabin_composite = |- ∀ a n : num, miller_rabin_composite a n <=> COND (EVEN n) (¬(n = 2)) (LET (λ e : num, LET_END (LET (λ k : num, LET_END (¬`==` (EXP a k) 1 (num_mod n) ∧ (∀ i : num, i < e ==> ¬`==` (EXP a (EXP 2 i * k)) (n - 1) (num_mod n)))) (DIV (n - 1) (EXP 2 e)))) (index 2 (n - 1)))
  #|thm miller_rabin_pseudoprime = |- ∀ a n : num, miller_rabin_pseudoprime a n <=> n = 2 ∨ ODD n ∧ LET (λ e : num, LET_END (LET (λ k : num, LET_END (`==` (EXP a k) 1 (num_mod n) ∨ (∃ i : num, i < e ∧ `==` (EXP a (EXP 2 i * k)) (n - 1) (num_mod n)))) (DIV (n - 1) (EXP 2 e)))) (index 2 (n - 1))
  #|thm NOT_MILLER_RABIN_COMPOSITE = |- ∀ a n : num, ¬miller_rabin_composite a n <=> miller_rabin_pseudoprime a n
  #|thm NOT_MILLER_RABIN_PSEUDOPRIME = |- ∀ a n : num, ¬miller_rabin_pseudoprime a n <=> miller_rabin_composite a n
  #|thm MILLER_RABIN_IMP_FERMAT_PSEUDOPRIME_EXPLICIT = |- ∀ a q : num, miller_rabin_pseudoprime a q ∧ ¬(q = 2) ==> `==` (EXP a (q - 1)) 1 (num_mod q)
  #|thm MILLER_RABIN_EQ_FERMAT_PSEUDOPRIME_EXPLICIT = |- ∀ a q : num, (∃ p k : num, prime p ∧ ODD p ∧ EXP p k = q) ==> (miller_rabin_pseudoprime a q <=> `==` (EXP a (q - 1)) 1 (num_mod q))
  #|thm PRIME_IMP_MILLER_RABIN_PSEUDOPRIME = |- ∀ a p : num, prime p ∧ num_coprime (a, p) ==> miller_rabin_pseudoprime a p
  #|thm PRIME_IMP_MILLER_RABIN_PSEUDOPRIME_ALT = |- ∀ a p : num, prime p ∧ ¬num_divides p a ==> miller_rabin_pseudoprime a p
  #|thm MILLER_RABIN_COMPOSITE_IMP_COMPOSITE = |- ∀ a p : num, num_coprime (a, p) ∧ miller_rabin_composite a p ==> ¬prime p
  #|thm MILLER_RABIN_COMPOSITE_IMP_COMPOSITE_ALT = |- ∀ a p : num, ¬num_divides p a ∧ miller_rabin_composite a p ==> ¬prime p
  #|thm MILLER_RABIN_PSEUDOPRIME_IMP_COPRIME = |- ∀ a p : num, miller_rabin_pseudoprime a p ==> p = 2 ∨ num_coprime (a, p)
  #|thm MILLER_RABIN_PSEUDOPRIME_CONG = |- ∀ a b p : num, `==` a b (num_mod p) ==> (miller_rabin_pseudoprime a p <=> miller_rabin_pseudoprime b p)
  #|thm MILLER_RABIN_PSEUDOPRIME_1 = |- ∀ p : num, ODD p ==> miller_rabin_pseudoprime 1 p
  #|thm MILLER_RABIN_PSEUDOPRIME_MOD_1 = |- ∀ a : num, miller_rabin_pseudoprime a 1
  #|thm MILLER_RABIN_PSEUDOPRIME_INVERSE_MOD = |- ∀ a p : num, miller_rabin_pseudoprime a p ==> miller_rabin_pseudoprime (inverse_mod p a) p
  #|thm BOUND_POWER_RESIDUES_MODULO_ODD_COPRIME = |- ∀ n a k : num, ODD n ∧ num_coprime (k, n) ∧ num_coprime (n, a) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (EXP x k) a (num_mod n)) x)) <= nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, num_gcd (k, p - 1))
  #|thm MILLER_RABIN_PSEUDOPRIME_BOUND_GEN = |- ∀ n s t v : num, ¬prime n ∧ EXP 2 s * t = n - 1 ∧ ODD t ∧ (∃ p : num, prime p ∧ num_divides p n ∧ ¬num_divides (EXP 2 (v + 2)) (p - 1)) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ miller_rabin_pseudoprime a n) a)) <= 2 * nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, EXP 2 v * num_gcd (t, p - 1))
  #|thm MILLER_RABIN_PSEUDOPRIME_BOUND_PHI = |- ∀ n : num, ODD n ∧ ¬prime n ∧ n > 9 ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ miller_rabin_pseudoprime a n) a)) <= DIV (phi n) 4
  #|thm ABSOLUTE_MILLER_RABIN_PSEUDOPRIME = |- ∀ n : num, (∀ a : num, num_coprime (a, n) ==> miller_rabin_pseudoprime a n) <=> n = 1 ∨ prime n
  #|thm MILLER_RABIN_PSEUDOPRIME_BOUND_LT = |- ∀ n : num, ODD n ∧ ¬prime n ∧ ¬(n = 1) ==> 4 * CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ miller_rabin_pseudoprime a n) a)) < n
  #|thm MILLER_RABIN_PSEUDOPRIME_BOUND = |- ∀ n : num, ODD n ∧ ¬prime n ∧ ¬(n = 1) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ miller_rabin_pseudoprime a n) a)) <= DIV n 4
  #|
  #|state pair_def miller_rabin_composite
  #|state pair_def miller_rabin_pseudoprime

///|
fn init {
  @theory.register_interface("Examples/miller_rabin", theory_interface)
}
