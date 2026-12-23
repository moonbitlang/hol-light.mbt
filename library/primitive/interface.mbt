// Checked-in human-readable theory interface for Library/primitive.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/primitive`.

///|
pub let theory_interface : String =
  #|theory "Library/primitive"
  #|
  #|thm INT_PRIME = |- ∀ p : num, int_prime (int_of_num p) <=> prime p
  #|thm REAL_POLY_DIFF_EXPLICIT = |- ∀ n : num, ∀ a : num -> real, ∀ x y : real, real_sub (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow x i))) (sum (`..` 0 n) (λ i : num, real_mul (a i) (real_pow y i))) = real_mul (real_sub x y) (sum (`..` 0 (n - 1)) (λ i : num, real_mul (sum (`..` (i + 1) n) (λ j : num, real_mul (a j) (real_pow y (j - 1 - i)))) (real_pow x i)))
  #|thm INT_POLY_DIFF_EXPLICIT = |- ∀ n : num, ∀ a : num -> int, ∀ x y : int, int_sub (isum (`..` 0 n) (λ i : num, int_mul (a i) (int_pow x i))) (isum (`..` 0 n) (λ i : num, int_mul (a i) (int_pow y i))) = int_mul (int_sub x y) (isum (`..` 0 (n - 1)) (λ i : num, int_mul (isum (`..` (i + 1) n) (λ j : num, int_mul (a j) (int_pow y (j - 1 - i)))) (int_pow x i)))
  #|thm FINITE_INTSEG_RESTRICT = |- ∀ P : int -> bool, ∀ a b : int, FINITE (GSPEC (λ `GEN%PVAR%1` : int, ∃ x : int, SETSPEC `GEN%PVAR%1` (int_le a x ∧ int_le x b ∧ P x) x))
  #|thm INT_POLY_LAGRANGE = |- ∀ p l r : int, int_prime p ∧ int_lt (int_sub r l) p ==> (∀ n : num, ∀ a : num -> int, ¬(∀ i : num, i <= n ==> `==` (a i) (int_of_num 0) (int_mod p)) ==> CARD (GSPEC (λ `GEN%PVAR%1` : int, ∃ x : int, SETSPEC `GEN%PVAR%1` (int_le l x ∧ int_le x r ∧ `==` (isum (`..` 0 n) (λ i : num, int_mul (a i) (int_pow x i))) (int_of_num 0) (int_mod p)) x)) <= n)
  #|thm NUM_LAGRANGE_LEMMA = |- ∀ p d : num, prime p ∧ 1 <= d ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 (p - 1)) ∧ `==` (EXP x d) 1 (num_mod p)) x)) <= d
  #|thm COUNT_ORDERS_MODULO_PRIME = |- ∀ p d : num, prime p ∧ num_divides d (p - 1) ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 (p - 1)) ∧ order p x = d) x)) = phi d
  #|thm PRIMITIVE_ROOTS_MODULO_PRIME = |- ∀ p : num, prime p ==> CARD (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (IN x (`..` 1 (p - 1)) ∧ order p x = p - 1) x)) = phi (p - 1)
  #|thm PRIMITIVE_ROOT_MODULO_PRIME = |- ∀ p : num, prime p ==> (∃ x : num, IN x (`..` 1 (p - 1)) ∧ order p x = p - 1)
  #|thm COPRIME_1_PLUS_POWER_STEP = |- ∀ p z k : num, prime p ∧ num_coprime (z, p) ∧ 3 <= p ∧ 1 <= k ==> (∃ w : num, num_coprime (w, p) ∧ EXP (1 + z * EXP p k) p = 1 + w * EXP p (k + 1))
  #|thm COPRIME_1_PLUS_POWER = |- ∀ p z k : num, prime p ∧ num_coprime (z, p) ∧ 3 <= p ==> (∃ w : num, num_coprime (w, p) ∧ EXP (1 + z * p) (EXP p k) = 1 + w * EXP p (k + 1))
  #|thm PRIMITIVE_ROOT_MODULO_PRIMEPOWS = |- ∀ p : num, prime p ∧ 3 <= p ==> (∃ g : num, ∀ j : num, 1 <= j ==> order (EXP p j) g = phi (EXP p j))
  #|thm PRIMITIVE_ROOT_MODULO_PRIMEPOW = |- ∀ p k : num, prime p ∧ 3 <= p ∧ 1 <= k ==> (∃ x : num, IN x (`..` 1 (EXP p k - 1)) ∧ order (EXP p k) x = phi (EXP p k))
  #|thm PRIME_DIVISOR_ORDER_EXISTS = |- ∀ n p : num, ¬(n = 0) ∧ prime p ∧ num_divides p (phi n) ==> (∃ x : num, order n x = p)
  #|thm INJECTIVE_EXP_MODULO_EQ = |- ∀ n k : num, ¬(n = 0) ==> ((∀ a b : num, num_coprime (n, a) ∧ num_coprime (n, b) ∧ `==` (EXP a k) (EXP b k) (num_mod n) ==> `==` a b (num_mod n)) <=> num_coprime (k, phi n))
  #|thm POWER_RESIDUE_MODULO_EQ_ALT = |- ∀ n k : num, ¬(n = 0) ==> ((∀ a : num, num_coprime (n, a) ==> (∃ x : num, num_coprime (n, x) ∧ `==` (EXP x k) a (num_mod n))) <=> num_coprime (k, phi n))
  #|thm POWER_RESIDUE_MODULO_EQ = |- ∀ n k : num, ¬(n = 0) ==> ((∀ a : num, num_coprime (n, a) ==> (∃ x : num, `==` (EXP x k) a (num_mod n))) <=> num_coprime (k, phi n))
  #|thm PRIMITIVE_ROOT_MODULO_2 = |- ∃ x : num, IN x (`..` 1 1) ∧ order 2 x = phi 2
  #|thm PRIMITIVE_ROOT_MODULO_4 = |- ∃ x : num, IN x (`..` 1 3) ∧ order 4 x = phi 4
  #|thm PRIMITIVE_ROOT_DOUBLE_LEMMA = |- ∀ n a : num, ODD n ∧ ODD a ∧ order n a = phi n ==> order (2 * n) a = phi (2 * n)
  #|thm PRIMITIVE_ROOT_MODULO_DOUBLE_PRIMEPOW = |- ∀ p k : num, prime p ∧ 3 <= p ∧ 1 <= k ==> (∃ x : num, IN x (`..` 1 (2 * EXP p k - 1)) ∧ order (2 * EXP p k) x = phi (2 * EXP p k))
  #|thm PRIMITIVE_ROOT_MODULO_0 = |- ∃ x : num, order 0 x = phi 0
  #|thm PRIMITIVE_ROOT_MODULO_1 = |- ∃ x : num, order 1 x = phi 1
  #|thm CONG_TO_1_POW2 = |- ∀ k x : num, ODD x ∧ 1 <= k ==> `==` (EXP x (EXP 2 k)) 1 (num_mod (EXP 2 (k + 2)))
  #|thm NO_PRIMITIVE_ROOT_MODULO_POW2 = |- ∀ k : num, 3 <= k ==> ¬(∃ x : num, order (EXP 2 k) x = phi (EXP 2 k))
  #|thm NO_PRIMITIVE_ROOT_MODULO_COMPOSITE = |- ∀ a b : num, 3 <= a ∧ 3 <= b ∧ num_coprime (a, b) ==> ¬(∃ x : num, order (a * b) x = phi (a * b))
  #|thm PRIMITIVE_ROOT_EXISTS = |- ∀ n : num, (∃ x : num, order n x = phi n) <=> n = 0 ∨ n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ (n = EXP p k ∨ n = 2 * EXP p k))
  #|thm PRIMITIVE_ROOT_EXISTS_NONTRIVIAL = |- ∀ n : num, (∃ x : num, IN x (`..` 1 (n - 1)) ∧ order n x = phi n) <=> n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ 1 <= k ∧ (n = EXP p k ∨ n = 2 * EXP p k))
  #|thm COUNT_PRIMITIVE_ROOTS_ALT = |- ∀ n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ num_coprime (n, a) ∧ order n a = phi n) a)) (COND (n = 0 ∨ n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ (n = EXP p k ∨ n = 2 * EXP p k))) (phi (phi n)) 0)
  #|thm COUNT_PRIMITIVE_ROOTS = |- ∀ n : num, HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ order n x = phi n) x)) (COND (n = 0 ∨ n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ (n = EXP p k ∨ n = 2 * EXP p k))) (phi (phi n)) 0)
  #|thm COUNT_ROOTS_MODULO_PRIMITIVE_GEN_ALT = |- ∀ n a k : num, ¬(n = 0) ∧ (∃ x : num, order n x = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ num_coprime (n, x) ∧ `==` (EXP x k) a (num_mod n)) x)) (COND (`==` (EXP a (DIV (phi n) (num_gcd (k, phi n)))) 1 (num_mod n)) (num_gcd (k, phi n)) 0)
  #|thm COUNT_ROOTS_MODULO_PRIMITIVE_GEN = |- ∀ n a k : num, ¬(n = 0) ∧ ¬(k = 0) ∧ num_coprime (n, a) ∧ (∃ x : num, order n x = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (EXP x k) a (num_mod n)) x)) (COND (`==` (EXP a (DIV (phi n) (num_gcd (k, phi n)))) 1 (num_mod n)) (num_gcd (k, phi n)) 0)
  #|thm POWER_RESIDUE_MODULO_PRIMITIVE = |- ∀ n a k : num, num_coprime (n, a) ∧ (∃ x : num, order n x = phi n) ==> ((∃ x : num, `==` (EXP x k) a (num_mod n)) <=> `==` (EXP a (DIV (phi n) (num_gcd (k, phi n)))) 1 (num_mod n))
  #|thm POWER_RESIDUE_MODULO_PRIME_EQ = |- ∀ p a k : num, prime p ∧ ¬num_divides p a ==> ((∃ x : num, `==` (EXP x k) a (num_mod p)) <=> `==` (EXP a (DIV (p - 1) (num_gcd (k, p - 1)))) 1 (num_mod p))
  #|thm POWER_RESIDUE_MODULO_PRIMITIVE_ORDER_ALT = |- ∀ n a k : num, num_coprime (n, a) ∧ (∃ x : num, order n x = phi n) ==> ((∃ x : num, `==` (EXP x k) a (num_mod n)) <=> num_divides (order n a) (DIV (phi n) (num_gcd (k, phi n))))
  #|thm POWER_RESIDUE_MODULO_PRIMITIVE_ORDER = |- ∀ n a k : num, num_coprime (n, a) ∧ (∃ x : num, order n x = phi n) ==> ((∃ x : num, `==` (EXP x k) a (num_mod n)) <=> num_divides (num_gcd (k, phi n)) (DIV (phi n) (order n a)))
  #|thm QUADRATIC_RESIDUE_MODULO_PRIMITIVE_ORDER = |- ∀ n a : num, num_coprime (n, a) ∧ 3 <= n ∧ (∃ x : num, order n x = phi n) ==> ((∃ x : num, `==` (EXP x 2) a (num_mod n)) <=> EVEN (DIV (phi n) (order n a)))
  #|thm POWER_RESIDUE_MODULO_PRIMITIVE_POWER = |- ∀ n g m k : num, num_coprime (n, g) ∧ order n g = phi n ==> ((∃ x : num, `==` (EXP x k) (EXP g m) (num_mod n)) <=> num_divides (num_gcd (k, phi n)) m)
  #|thm QUADRATIC_RESIDUE_MODULO_PRIMITIVE_POWER = |- ∀ n g m : num, num_coprime (n, g) ∧ order n g = phi n ==> ((∃ x : num, `==` (EXP x 2) (EXP g m) (num_mod n)) <=> 3 <= n ==> EVEN m)
  #|thm COUNT_POWER_RESIDUES_MODULO_PRIMITIVE = |- ∀ n k : num, ¬(n = 0) ∧ (∃ g : num, order n g = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ num_coprime (n, a) ∧ (∃ x : num, `==` (EXP x k) a (num_mod n))) a)) (DIV (phi n) (num_gcd (k, phi n)))
  #|thm COUNT_QUADRATIC_RESIDUES_MODULO_PRIMITIVE = |- ∀ n : num, 3 <= n ∧ (∃ g : num, order n g = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ a : num, SETSPEC `GEN%PVAR%1` (a < n ∧ num_coprime (n, a) ∧ (∃ x : num, `==` (EXP x 2) a (num_mod n))) a)) (DIV (phi n) 2)
  #|thm INT_OF_NUM_POWER_RESIDUE = |- ∀ n k a : num, (∃ x : num, `==` (EXP x k) a (num_mod n)) <=> (∃ x : int, `==` (int_pow x k) (int_of_num a) (int_mod (int_of_num n)))
  #|thm QUADRATIC_RESIDUE_MODULO_ODD_POWER = |- ∀ n a k : num, ODD n ∧ num_coprime (n, a) ==> ((∃ x : num, `==` (EXP x 2) a (num_mod (EXP n k))) <=> k = 0 ∨ (∃ x : num, `==` (EXP x 2) a (num_mod n)))
  #|thm QUADRATIC_RESIDUE_MODULO_POWER_2_STABLE = |- ∀ a k : num, ODD a ∧ 3 <= k ==> ((∃ x : num, `==` (EXP x 2) a (num_mod (EXP 2 k))) <=> (∃ x : num, `==` (EXP x 2) a (num_mod 8)))
  #|thm QUADRATIC_RESIDUE_MODULO_POWER_2 = |- ∀ a k : num, ODD a ∧ 3 <= k ==> ((∃ x : num, `==` (EXP x 2) a (num_mod (EXP 2 k))) <=> `==` a 1 (num_mod 8))
  #|thm GENERALIZED_EULER_CRITERION = |- ∀ n a k : num, (n = 0 ∨ n = 1 ∨ n = 2 ∨ n = 4 ∨ (∃ p k : num, prime p ∧ 3 <= p ∧ (n = EXP p k ∨ n = 2 * EXP p k))) ∧ num_coprime (n, a) ==> ((∃ x : num, `==` (EXP x k) a (num_mod n)) <=> `==` (EXP a (DIV (phi n) (num_gcd (k, phi n)))) 1 (num_mod n))
  #|thm GENERALIZED_EULER_CRITERION_PRIME = |- ∀ p a k : num, prime p ==> ((∃ x : num, `==` (EXP x k) a (num_mod p)) <=> COND (num_divides p a) (¬(k = 0)) (`==` (EXP a (DIV (p - 1) (num_gcd (k, p - 1)))) 1 (num_mod p)))
  #|thm EULER_CRITERION = |- ∀ p a : num, prime p ==> ((∃ x : num, `==` (EXP x 2) a (num_mod p)) <=> num_divides p a ∨ `==` (EXP a (DIV (p - 1) 2)) 1 (num_mod p))
  #|thm COUNT_ROOTS_MODULO_ODD_GEN = |- ∀ n a k : num, ODD n ∧ num_coprime (n, a) ∧ ¬(k = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (EXP x k) a (num_mod n)) x)) (COND (∀ p : num, prime p ∧ num_divides p n ==> `==` (EXP a (DIV (EXP p (index p n - 1) * (p - 1)) (num_gcd (k, EXP p (index p n - 1) * (p - 1))))) 1 (num_mod (EXP p (index p n)))) (nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, num_gcd (k, EXP p (index p n - 1) * (p - 1)))) 0)
  #|thm COUNT_ROOTS_MODULO_ODD_ALT_GEN = |- ∀ n a k : num, ODD n ∧ ¬(k = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ num_coprime (n, x) ∧ `==` (EXP x k) a (num_mod n)) x)) (COND (∀ p : num, prime p ∧ num_divides p n ==> `==` (EXP a (DIV (EXP p (index p n - 1) * (p - 1)) (num_gcd (k, EXP p (index p n - 1) * (p - 1))))) 1 (num_mod (EXP p (index p n)))) (nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, num_gcd (k, EXP p (index p n - 1) * (p - 1)))) 0)
  #|thm POWER_RESIDUE_MODULO_ODD = |- ∀ n a k : num, ODD n ∧ ¬(k = 0) ∧ num_coprime (n, a) ==> ((∃ x : num, `==` (EXP x k) a (num_mod n)) <=> (∀ p : num, prime p ∧ num_divides p n ==> `==` (EXP a (DIV (EXP p (index p n - 1) * (p - 1)) (num_gcd (k, EXP p (index p n - 1) * (p - 1))))) 1 (num_mod (EXP p (index p n)))))
  #|thm COUNT_ROOTS_MODULO_PRIMITIVE_ALT = |- ∀ n k : num, ¬(n = 0) ∧ (∃ x : num, order n x = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ num_coprime (n, x) ∧ `==` (EXP x k) 1 (num_mod n)) x)) (num_gcd (k, phi n))
  #|thm COUNT_ROOTS_MODULO_PRIMITIVE = |- ∀ n k : num, ¬(n = 0) ∧ ¬(k = 0) ∧ (∃ x : num, order n x = phi n) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (EXP x k) 1 (num_mod n)) x)) (num_gcd (k, phi n))
  #|thm COUNT_ROOTS_MODULO_ODD_ALT = |- ∀ n k : num, ODD n ∧ ¬(k = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ num_coprime (n, x) ∧ `==` (EXP x k) 1 (num_mod n)) x)) (nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, num_gcd (k, EXP p (index p n - 1) * (p - 1))))
  #|thm COUNT_ROOTS_MODULO_ODD = |- ∀ n k : num, ODD n ∧ ¬(k = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : num, ∃ x : num, SETSPEC `GEN%PVAR%1` (x < n ∧ `==` (EXP x k) 1 (num_mod n)) x)) (nproduct (GSPEC (λ `GEN%PVAR%2` : num, ∃ p : num, SETSPEC `GEN%PVAR%2` (prime p ∧ num_divides p n) p)) (λ p : num, num_gcd (k, EXP p (index p n - 1) * (p - 1))))
  #|thm POWER_RESIDUE_EXISTS = |- ∀ n k : num, ¬(n = 0) ==> (∃ a : num, a < n ∧ num_coprime (n, a) ∧ (∃ x : num, `==` (EXP x k) a (num_mod n)))
  #|thm QUADRATIC_NONRESIDUE_EXISTS = |- ∀ n : num, (∃ a : num, a < n ∧ num_coprime (n, a) ∧ ¬(∃ x : num, `==` (EXP x 2) a (num_mod n))) <=> 3 <= n

///|
fn init {
  @theory.register_interface("Library/primitive", theory_interface)
}
