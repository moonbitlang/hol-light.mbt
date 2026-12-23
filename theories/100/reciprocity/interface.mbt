// Checked-in human-readable theory interface for 100/reciprocity.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/reciprocity`.

///|
pub let theory_interface : String =
  #|theory "100/reciprocity"
  #|
  #|const is_quadratic_residue : num -> (num -> num -> bool) -> bool
  #|const legendre : prod(num, num) -> int
  #|
  #|def is_quadratic_residue = (λ _v1 : num, λ _v2 : num -> num -> bool, ∃ x : num, `==` (EXP x 2) _v1 _v2)
  #|def legendre = (λ _v1 : prod(num, num), COND (¬num_coprime (FST _v1, SND _v1)) (int_of_num 0) (COND (is_quadratic_residue (FST _v1) (num_mod (SND _v1))) (int_of_num 1) (int_neg (int_of_num 1))))
  #|
  #|thm IN_NUMSEG_1 = |- ∀ p i : num, IN i (`..` 1 (p - 1)) <=> 0 < i ∧ i < p
  #|thm EVEN_DIV = |- ∀ n : num, EVEN n <=> n = 2 * DIV n 2
  #|thm CONG_MINUS1_SQUARE = [p : num] |- 2 <= p ==> `==` ((p - 1) * (p - 1)) 1 (num_mod p)
  #|thm CONG_EXP_MINUS1 = |- ∀ p n : num, 2 <= p ==> `==` (EXP (p - 1) n) (COND (EVEN n) 1 (p - 1)) (num_mod p)
  #|thm NOT_CONG_MINUS1 = |- ∀ p : num, 3 <= p ==> ¬`==` (p - 1) 1 (num_mod p)
  #|thm CONG_COND_LEMMA = |- ∀ p : num, ∀ x y : bool, 3 <= p ∧ `==` (COND x 1 (p - 1)) (COND y 1 (p - 1)) (num_mod p) ==> (x <=> y)
  #|thm FINITE_SUBCROSS = [P : 'A -> 'B -> bool] |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> FINITE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ x : 'A, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t ∧ P x y) (x, y)))
  #|thm CARD_SUBCROSS_DETERMINATE = [t : 'B -> bool, f : 'A -> 'B, s : 'A -> bool, p : 'A -> bool] |- FINITE s ∧ FINITE t ∧ (∀ x : 'A, IN x s ∧ p x ==> IN (f x) t) ==> CARD (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ x : 'A, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t ∧ y = f x ∧ p x) (x, y))) = CARD (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ p x) x))
  #|thm CARD_SUBCROSS_SWAP = [n : num, m : num, P : num -> num -> bool] |- CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ y x : num, SETSPEC `GEN%PVAR%1` (IN y (`..` 1 m) ∧ IN x (`..` 1 n) ∧ P x y) (y, x))) = CARD (GSPEC (λ `GEN%PVAR%2` : prod(num, num), ∃ x y : num, SETSPEC `GEN%PVAR%2` (IN x (`..` 1 n) ∧ IN y (`..` 1 m) ∧ P x y) (x, y)))
  #|thm is_quadratic_residue = |- ∀ y : num, ∀ rel : num -> num -> bool, is_quadratic_residue y rel <=> (∃ x : num, `==` (EXP x 2) y rel)
  #|thm IS_QUADRATIC_RESIDUE = |- ∀ a p : num, ¬(p = 0) ∧ ¬num_divides p a ==> (is_quadratic_residue a (num_mod p) <=> (∃ x : num, 0 < x ∧ x < p ∧ `==` (EXP x 2) a (num_mod p)))
  #|thm IS_QUADRATIC_RESIDUE_COMMON = |- ∀ a p : num, prime p ∧ num_coprime (a, p) ==> (is_quadratic_residue a (num_mod p) <=> (∃ x : num, 0 < x ∧ x < p ∧ `==` (EXP x 2) a (num_mod p)))
  #|thm QUADRATIC_RESIDUE_PAIR_ADD = |- ∀ p x y : num, prime p ==> (`==` (EXP (x + y) 2) (EXP x 2) (num_mod p) <=> num_divides p y ∨ num_divides p (2 * x + y))
  #|thm QUADRATIC_RESIDUE_PAIR = |- ∀ p x y : num, prime p ==> (`==` (EXP x 2) (EXP y 2) (num_mod p) <=> num_divides p (x + y) ∨ num_divides p (dist (x, y)))
  #|thm IS_QUADRATIC_RESIDUE_PAIR = |- ∀ a p : num, prime p ∧ num_coprime (a, p) ==> (is_quadratic_residue a (num_mod p) <=> (∃ x y : num, 0 < x ∧ x < p ∧ 0 < y ∧ y < p ∧ x + y = p ∧ `==` (EXP x 2) a (num_mod p) ∧ `==` (EXP y 2) a (num_mod p) ∧ (∀ z : num, 0 < z ∧ z < p ∧ `==` (EXP z 2) a (num_mod p) ==> z = x ∨ z = y)))
  #|thm QUADRATIC_RESIDUE_PAIR_PRODUCT = [a : num] |- ∀ p x : num, 0 < x ∧ x < p ∧ `==` (EXP x 2) a (num_mod p) ==> `==` (x * (p - x)) ((p - 1) * a) (num_mod p)
  #|thm legendre = |- ∀ a p : num, legendre (a, p) = COND (¬num_coprime (a, p)) (int_of_num 0) (COND (is_quadratic_residue a (num_mod p)) (int_of_num 1) (int_neg (int_of_num 1)))
  #|thm nproduct = |- nproduct['?1] = iterate[num, '?1] `*`
  #|thm CONG_NPRODUCT = [n : num] |- ∀ f g : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> `==` (f x) (g x) (num_mod n)) ==> `==` (nproduct s f) (nproduct s g) (num_mod n)
  #|thm NPRODUCT_DELTA_CONST = [p : '?1 -> bool] |- ∀ c : num, ∀ s : '?1 -> bool, FINITE s ==> nproduct s (λ x : '?1, COND (p x) c 1) = EXP c (CARD (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ p x) x)))
  #|thm COPRIME_NPRODUCT = |- ∀ f : '?1 -> num, ∀ p : num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> num_coprime (p, f x)) ==> num_coprime (p, nproduct s f)
  #|thm FACT_NPRODUCT = |- ∀ n : num, FACT n = nproduct (`..` 1 n) (λ i : num, i)
  #|thm NPRODUCT_PAIRUP_INDUCT = |- ∀ f : 'A -> num, ∀ r n : num, ∀ s : 'A -> bool, ∀ k : num, HAS_SIZE s (2 * n) ∧ (∀ x : 'A, IN x s ==> (∃! y : 'A, IN y s ∧ ¬(y = x) ∧ `==` (f x * f y) k (num_mod r))) ==> `==` (nproduct s f) (EXP k n) (num_mod r)
  #|thm QUADRATIC_NONRESIDUE_FACT = |- ∀ a p : num, prime p ∧ ODD p ∧ num_coprime (a, p) ∧ ¬is_quadratic_residue a (num_mod p) ==> `==` (EXP a (DIV (p - 1) 2)) (FACT (p - 1)) (num_mod p)
  #|thm QUADRATIC_RESIDUE_FACT = |- ∀ a p : num, prime p ∧ ODD p ∧ num_coprime (a, p) ∧ is_quadratic_residue a (num_mod p) ==> `==` (EXP a (DIV (p - 1) 2)) (FACT (p - 2)) (num_mod p)
  #|thm WILSON_LEMMA = |- ∀ p : num, prime p ==> `==` (FACT (p - 2)) 1 (num_mod p)
  #|thm WILSON_IMP = |- ∀ p : num, prime p ==> `==` (FACT (p - 1)) (p - 1) (num_mod p)
  #|thm WILSON = |- ∀ p : num, ¬(p = 1) ==> (prime p <=> `==` (FACT (p - 1)) (p - 1) (num_mod p))
  #|thm EULER_CRITERION = |- ∀ a p : num, prime p ∧ num_coprime (a, p) ==> `==` (EXP a (DIV (p - 1) 2)) (COND (is_quadratic_residue a (num_mod p)) 1 (p - 1)) (num_mod p)
  #|thm GAUSS_LEMMA_1 = [a : num, p : num, r : num] |- prime p ∧ num_coprime (a, p) ∧ 2 * r + 1 = p ==> nproduct (`..` 1 r) (λ x : num, LET (λ b : num, LET_END (COND (b <= r) b (p - b))) (MOD (a * x) p)) = nproduct (`..` 1 r) (λ x : num, x)
  #|thm GAUSS_LEMMA_2 = [a : num, r : num, p : num] |- prime p ∧ num_coprime (a, p) ∧ 2 * r + 1 = p ==> `==` (nproduct (`..` 1 r) (λ x : num, LET (λ b : num, LET_END (COND (b <= r) b (p - b))) (MOD (a * x) p))) (EXP (p - 1) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ r < MOD (a * x) p) x))) * (EXP a r * nproduct (`..` 1 r) (λ x : num, x))) (num_mod p)
  #|thm GAUSS_LEMMA_3 = [r : num, a : num, p : num] |- prime p ∧ num_coprime (a, p) ∧ 2 * r + 1 = p ==> `==` (EXP (p - 1) (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ r < MOD (a * x) p) x))) * COND (is_quadratic_residue a (num_mod p)) 1 (p - 1)) 1 (num_mod p)
  #|thm GAUSS_LEMMA_4 = [r : num, a : num, p : num] |- prime p ∧ num_coprime (a, p) ∧ 2 * r + 1 = p ==> `==` (COND (EVEN (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ r < MOD (a * x) p) x)))) 1 (p - 1) * COND (is_quadratic_residue a (num_mod p)) 1 (p - 1)) 1 (num_mod p)
  #|thm GAUSS_LEMMA = |- ∀ a p r : num, prime p ∧ num_coprime (a, p) ∧ 2 * r + 1 = p ==> (is_quadratic_residue a (num_mod p) <=> EVEN (CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ r < MOD (a * x) p) x))))
  #|thm GAUSS_LEMMA_SYM = |- ∀ p q r s : num, prime p ∧ prime q ∧ num_coprime (p, q) ∧ 2 * r + 1 = p ∧ 2 * s + 1 = q ==> (is_quadratic_residue q (num_mod p) <=> EVEN (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ x y : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ IN y (`..` 1 s) ∧ q * x < p * y ∧ p * y <= q * x + r) (x, y)))))
  #|thm GAUSS_LEMMA_SYM' = |- ∀ p q r s : num, prime p ∧ prime q ∧ num_coprime (p, q) ∧ 2 * r + 1 = p ∧ 2 * s + 1 = q ==> (is_quadratic_residue p (num_mod q) <=> EVEN (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ x y : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 r) ∧ IN y (`..` 1 s) ∧ p * y < q * x ∧ q * x <= p * y + s) (x, y)))))
  #|thm RECIPROCITY_SET_LEMMA = |- ∀ a b c d : prod(num, num) -> bool, ∀ r s : num, UNION a (UNION b (UNION c d)) = CROSS (`..` 1 r) (`..` 1 s) ∧ PAIRWISE DISJOINT[prod(num, num)] (CONS a (CONS b (CONS c (CONS d NIL[prod(num, num) -> bool])))) ∧ CARD b = CARD c ==> ((EVEN (CARD a) <=> EVEN (CARD d)) <=> ¬(ODD r ∧ ODD s))
  #|thm RECIPROCITY_SIMPLE = |- ∀ p q r s : num, prime p ∧ prime q ∧ num_coprime (p, q) ∧ 2 * r + 1 = p ∧ 2 * s + 1 = q ==> ((is_quadratic_residue q (num_mod p) <=> is_quadratic_residue p (num_mod q)) <=> ¬(ODD r ∧ ODD s))
  #|thm RECIPROCITY_LEGENDRE = |- ∀ p q : num, prime p ∧ prime q ∧ ODD p ∧ ODD q ∧ ¬(p = q) ==> int_mul (legendre (p, q)) (legendre (q, p)) = int_pow (int_neg (int_of_num 1)) (DIV (p - 1) 2 * DIV (q - 1) 2)
  #|
  #|state pair_def is_quadratic_residue
  #|state pair_def legendre

///|
fn init {
  @theory.register_interface("100/reciprocity", theory_interface)
}
