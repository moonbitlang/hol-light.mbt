// Checked-in human-readable theory interface for 100/wilson.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/wilson`.

///|
pub let theory_interface : String =
  #|theory "100/wilson"
  #|
  #|thm FACT_NPRODUCT = |- ∀ n : num, FACT n = nproduct (`..` 1 n) (λ i : num, i)
  #|thm FACT_NPRODUCT_ALT = |- ∀ n : num, FACT n = nproduct (`..` 2 n) (λ i : num, i)
  #|thm NPRODUCT_PAIRUP_INDUCT = |- ∀ f : 'A -> num, ∀ r n : num, ∀ s : 'A -> bool, FINITE s ∧ CARD s = n ∧ (∀ x : 'A, IN x s ==> (∃! y : 'A, IN y s ∧ ¬(y = x) ∧ `==` (f x * f y) 1 (num_mod r))) ==> `==` (nproduct s f) 1 (num_mod r)
  #|thm NPRODUCT_PAIRUP = |- ∀ f : 'A -> num, ∀ r : num, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> (∃! y : 'A, IN y s ∧ ¬(y = x) ∧ `==` (f x * f y) 1 (num_mod r))) ==> `==` (nproduct s f) 1 (num_mod r)
  #|thm WILSON = |- ∀ p : num, prime p ==> `==` (FACT (p - 1)) (p - 1) (num_mod p)
  #|thm WILSON_EQ = |- ∀ p : num, ¬(p = 1) ==> (prime p <=> `==` (FACT (p - 1)) (p - 1) (num_mod p))

///|
fn init {
  @theory.register_interface("100/wilson", theory_interface)
}
