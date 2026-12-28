// Checked-in human-readable theory interface for Tutorial/Number_theory.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Number_theory`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Number_theory"
  #|
  #|thm CONG_TRIVIAL = [n : num] |- ∀ x y : num, num_divides n x ∧ num_divides n y ==> `==` x y (num_mod n)
  #|thm DIVIDES_FACT_PRIME = |- ∀ p : num, prime p ==> (∀ n : num, num_divides p (FACT n) <=> p <= n)
  #|thm DIVIDES_BINOM_PRIME = |- ∀ n p : num, prime p ∧ 0 < n ∧ n < p ==> num_divides p (binom (p, n))
  #|thm DIVIDES_NSUM = [p : num, f : num -> num] |- ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> num_divides p (f i)) ==> num_divides p (nsum (`..` m n) f)
  #|thm FLT_LEMMA = |- ∀ p a b : num, prime p ==> `==` (EXP (a + b) p) (EXP a p + EXP b p) (num_mod p)
  #|thm FERMAT_LITTLE = |- ∀ p a : num, prime p ==> `==` (EXP a p) a (num_mod p)
  #|thm FERMAT_LITTLE_COPRIME = |- ∀ p a : num, prime p ∧ num_coprime (a, p) ==> `==` (EXP a (p - 1)) 1 (num_mod p)
  #|thm FERMAT_LITTLE_VARIANT = [m : num] |- ∀ p a : num, prime p ==> `==` (EXP a (1 + m * (p - 1))) a (num_mod p)
  #|thm RSA = [e : num, plaintext : num, ciphertext : num, d : num, p : num, q : num] |- prime p ∧ prime q ∧ ¬(p = q) ∧ `==` (d * e) 1 (num_mod ((p - 1) * (q - 1))) ∧ plaintext < p * q ∧ ciphertext = MOD (EXP plaintext e) (p * q) ==> plaintext = MOD (EXP ciphertext d) (p * q)

///|
fn init {
  @theory.register_interface("Tutorial/Number_theory", theory_interface)
}
