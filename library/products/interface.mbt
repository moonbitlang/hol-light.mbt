// Checked-in human-readable theory interface for Library/products.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/products`.

///|
pub let theory_interface : String =
  #|theory "Library/products"
  #|
  #|thm NPRODUCT_SUPPORT = |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, nproduct (support `*` f s) f = nproduct s f
  #|thm NPRODUCT_UNION = |- ∀ f : '?1 -> num, ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> nproduct (UNION s t) f = nproduct s f * nproduct t f
  #|thm NPRODUCT_IMAGE = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> num, ∀ s : '?1 -> bool, (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> nproduct (IMAGE f s) g = nproduct s (o g f)
  #|thm NPRODUCT_INJECTION = |- ∀ f : '?1 -> num, ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> IN (p x) s) ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> nproduct s (o f p) = nproduct s f
  #|thm NPRODUCT_ADD_SPLIT = |- ∀ f : num -> num, ∀ m n p : num, m <= n + 1 ==> nproduct (`..` m (n + p)) f = nproduct (`..` m n) f * nproduct (`..` (n + 1) (n + p)) f
  #|thm NPRODUCT_POS_LT = |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> 0 < f x) ==> 0 < nproduct s f
  #|thm NPRODUCT_POS_LT_NUMSEG = |- ∀ f : num -> num, ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> 0 < f x) ==> 0 < nproduct (`..` m n) f
  #|thm NPRODUCT_OFFSET = [n : num] |- ∀ f : num -> num, ∀ m p : num, nproduct (`..` (m + p) (n + p)) f = nproduct (`..` m n) (λ i : num, f (i + p))
  #|thm NPRODUCT_SING = |- ∀ f : '?1 -> num, ∀ x : '?1, nproduct (INSERT x EMPTY['?1]) f = f x
  #|thm NPRODUCT_SING_NUMSEG = |- ∀ f : num -> num, ∀ n : num, nproduct (`..` n n) f = f n
  #|thm NPRODUCT_CLAUSES_NUMSEG = [f : num -> num] |- (∀ m : num, nproduct (`..` m 0) f = COND (m = 0) (f 0) 1) ∧ (∀ m n : num, nproduct (`..` m (SUC n)) f = COND (m <= SUC n) (nproduct (`..` m n) f * f (SUC n)) (nproduct (`..` m n) f))
  #|thm NPRODUCT_EQ = |- ∀ f g : '?1 -> num, ∀ s : '?1 -> bool, (∀ x : '?1, IN x s ==> f x = g x) ==> nproduct s f = nproduct s g
  #|thm NPRODUCT_EQ_NUMSEG = |- ∀ f g : num -> num, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = g i) ==> nproduct (`..` m n) f = nproduct (`..` m n) g
  #|thm NPRODUCT_EQ_0 = |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ==> (nproduct s f = 0 <=> (∃ x : '?1, IN x s ∧ f x = 0))
  #|thm NPRODUCT_EQ_0_NUMSEG = |- ∀ f : num -> num, ∀ m n : num, nproduct (`..` m n) f = 0 <=> (∃ x : num, m <= x ∧ x <= n ∧ f x = 0)
  #|thm NPRODUCT_RESTRICT = |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ==> nproduct s (λ i : '?1, COND (IN i s) (f i) 1) = nproduct s f
  #|thm NPRODUCT_RESTRICT_SET = |- ∀ P s : 'A -> bool, ∀ f : 'A -> num, nproduct (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (IN i s ∧ P i) i)) f = nproduct s (λ i : 'A, COND (P i) (f i) 1)
  #|thm NPRODUCT_LE = [g : '?1 -> num] |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> f x <= g x) ==> nproduct s f <= nproduct s g
  #|thm NPRODUCT_LE_NUMSEG = [g : num -> num] |- ∀ f : num -> num, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i <= g i) ==> nproduct (`..` m n) f <= nproduct (`..` m n) g
  #|thm NPRODUCT_EQ_1 = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = 1) ==> nproduct s f = 1
  #|thm NPRODUCT_EQ_1_NUMSEG = |- ∀ f : num -> num, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = 1) ==> nproduct (`..` m n) f = 1
  #|thm NPRODUCT_MUL_GEN = |- ∀ f g : '?1 -> num, ∀ s : '?1 -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = 1)) x)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬(g x = 1)) x)) ==> nproduct s (λ x : '?1, f x * g x) = nproduct s f * nproduct s g
  #|thm NPRODUCT_MUL = |- ∀ f g : '?1 -> num, ∀ s : '?1 -> bool, FINITE s ==> nproduct s (λ x : '?1, f x * g x) = nproduct s f * nproduct s g
  #|thm NPRODUCT_MUL_NUMSEG = |- ∀ f g : num -> num, ∀ m n : num, nproduct (`..` m n) (λ x : num, f x * g x) = nproduct (`..` m n) f * nproduct (`..` m n) g
  #|thm NPRODUCT_CONST = |- ∀ c : num, ∀ s : '?1 -> bool, FINITE s ==> nproduct s (λ x : '?1, c) = EXP c (CARD s)
  #|thm NPRODUCT_CONST_NUMSEG = |- ∀ c m n : num, nproduct (`..` m n) (λ x : num, c) = EXP c (n + 1 - m)
  #|thm NPRODUCT_CONST_NUMSEG_1 = |- ∀ c n : num, nproduct (`..` 1 n) (λ x : num, c) = EXP c n
  #|thm NPRODUCT_ONE = |- ∀ s : '?1 -> bool, nproduct s (λ n : '?1, 1) = 1
  #|thm NPRODUCT_CLOSED = |- ∀ P : num -> bool, ∀ f : 'A -> num, ∀ s : 'A -> bool, P 1 ∧ (∀ x y : num, P x ∧ P y ==> P (x * y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (nproduct s f)
  #|thm NPRODUCT_RELATED = |- ∀ R : num -> num -> bool, ∀ f g : 'A -> num, ∀ s : 'A -> bool, R 1 1 ∧ (∀ m n m' n' : num, R m n ∧ R m' n' ==> R (m * m') (n * n')) ∧ FINITE s ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (nproduct s f) (nproduct s g)
  #|thm NPRODUCT_CLOSED_NONEMPTY = |- ∀ P : num -> bool, ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x y : num, P x ∧ P y ==> P (x * y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (nproduct s f)
  #|thm NPRODUCT_RELATED_NONEMPTY = |- ∀ R : num -> num -> bool, ∀ f g : 'A -> num, ∀ s : 'A -> bool, (∀ m n m' n' : num, R m n ∧ R m' n' ==> R (m * m') (n * n')) ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (nproduct s f) (nproduct s g)
  #|thm CONG_NPRODUCT = |- ∀ n : num, ∀ f g : 'A -> num, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> `==` (f x) (g x) (num_mod n)) ==> `==` (nproduct s f) (nproduct s g) (num_mod n)
  #|thm NPRODUCT_CLAUSES_LEFT = |- ∀ f : num -> num, ∀ m n : num, m <= n ==> nproduct (`..` m n) f = f m * nproduct (`..` (m + 1) n) f
  #|thm NPRODUCT_CLAUSES_RIGHT = |- ∀ f : num -> num, ∀ m n : num, 0 < n ∧ m <= n ==> nproduct (`..` m n) f = nproduct (`..` m (n - 1)) f * f n
  #|thm NPRODUCT_SUPERSET = |- ∀ f : 'A -> num, ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = 1) ==> nproduct v f = nproduct u f
  #|thm NPRODUCT_UNIV = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, SUBSET (support `*` f UNIV['A]) s ==> nproduct s f = nproduct UNIV['A] f
  #|thm NPRODUCT_PAIR = |- ∀ f : num -> num, ∀ m n : num, nproduct (`..` (2 * m) (2 * n + 1)) f = nproduct (`..` m n) (λ i : num, f (2 * i) * f (2 * i + 1))
  #|thm NPRODUCT_REFLECT = |- ∀ x : num -> num, ∀ m n : num, nproduct (`..` m n) x = COND (n < m) 1 (nproduct (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm NPRODUCT_DELETE = |- ∀ f : '?1 -> num, ∀ s : '?1 -> bool, ∀ a : '?1, FINITE s ∧ IN a s ==> f a * nproduct (DELETE s a) f = nproduct s f
  #|thm NPRODUCT_FACT = |- ∀ n : num, nproduct (`..` 1 n) (λ m : num, m) = FACT n
  #|thm NPRODUCT_DELTA = [b : num] |- ∀ s : '?1 -> bool, ∀ a : '?1, nproduct s (λ x : '?1, COND (x = a) b 1) = COND (IN a s) b 1
  #|thm EXP_NSUM = |- ∀ m : num, ∀ n : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> EXP m (nsum s n) = nproduct s (λ i : 'A, EXP m (n i))
  #|thm HAS_SIZE_CART = |- ∀ P : num -> 'A -> bool, ∀ m : num -> num, (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (P i x) x)) (m i)) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%2` : cart('A, 'N), ∃ v : cart('A, 'N), SETSPEC `GEN%PVAR%2` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> P i (`$` v i)) v)) (nproduct (`..` 1 (dimindex UNIV['N])) m)
  #|thm CARD_CART = |- ∀ P : num -> 'A -> bool, (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (P i x) x))) ==> CARD (GSPEC (λ `GEN%PVAR%2` : cart('A, 'N), ∃ v : cart('A, 'N), SETSPEC `GEN%PVAR%2` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> P i (`$` v i)) v)) = nproduct (`..` 1 (dimindex UNIV['N])) (λ i : num, CARD (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (P i x) x)))
  #|thm IPRODUCT_SUPPORT = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, iproduct (support int_mul f s) f = iproduct s f
  #|thm IPRODUCT_UNION = |- ∀ f : '?1 -> int, ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> iproduct (UNION s t) f = int_mul (iproduct s f) (iproduct t f)
  #|thm IPRODUCT_IMAGE = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> int, ∀ s : '?1 -> bool, (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> iproduct (IMAGE f s) g = iproduct s (o g f)
  #|thm IPRODUCT_INJECTION = |- ∀ f : '?1 -> int, ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> IN (p x) s) ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> iproduct s (o f p) = iproduct s f
  #|thm IPRODUCT_ADD_SPLIT = |- ∀ f : num -> int, ∀ m n p : num, m <= n + 1 ==> iproduct (`..` m (n + p)) f = int_mul (iproduct (`..` m n) f) (iproduct (`..` (n + 1) (n + p)) f)
  #|thm IPRODUCT_POS_LE = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> int_le (int_of_num 0) (f x)) ==> int_le (int_of_num 0) (iproduct s f)
  #|thm IPRODUCT_POS_LE_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> int_le (int_of_num 0) (f x)) ==> int_le (int_of_num 0) (iproduct (`..` m n) f)
  #|thm IPRODUCT_POS_LT = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> int_lt (int_of_num 0) (f x)) ==> int_lt (int_of_num 0) (iproduct s f)
  #|thm IPRODUCT_POS_LT_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> int_lt (int_of_num 0) (f x)) ==> int_lt (int_of_num 0) (iproduct (`..` m n) f)
  #|thm IPRODUCT_OFFSET = [n : num] |- ∀ f : num -> int, ∀ m p : num, iproduct (`..` (m + p) (n + p)) f = iproduct (`..` m n) (λ i : num, f (i + p))
  #|thm IPRODUCT_SING = |- ∀ f : '?1 -> int, ∀ x : '?1, iproduct (INSERT x EMPTY['?1]) f = f x
  #|thm IPRODUCT_SING_NUMSEG = |- ∀ f : num -> int, ∀ n : num, iproduct (`..` n n) f = f n
  #|thm IPRODUCT_CLAUSES_NUMSEG = [f : num -> int] |- (∀ m : num, iproduct (`..` m 0) f = COND (m = 0) (f 0) (int_of_num 1)) ∧ (∀ m n : num, iproduct (`..` m (SUC n)) f = COND (m <= SUC n) (int_mul (iproduct (`..` m n) f) (f (SUC n))) (iproduct (`..` m n) f))
  #|thm IPRODUCT_EQ = |- ∀ f g : '?1 -> int, ∀ s : '?1 -> bool, (∀ x : '?1, IN x s ==> f x = g x) ==> iproduct s f = iproduct s g
  #|thm IPRODUCT_EQ_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = g i) ==> iproduct (`..` m n) f = iproduct (`..` m n) g
  #|thm IPRODUCT_EQ_0 = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ==> (iproduct s f = int_of_num 0 <=> (∃ x : '?1, IN x s ∧ f x = int_of_num 0))
  #|thm IPRODUCT_EQ_0_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, iproduct (`..` m n) f = int_of_num 0 <=> (∃ x : num, m <= x ∧ x <= n ∧ f x = int_of_num 0)
  #|thm IPRODUCT_RESTRICT = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ==> iproduct s (λ i : '?1, COND (IN i s) (f i) (int_of_num 1)) = iproduct s f
  #|thm IPRODUCT_RESTRICT_SET = |- ∀ P s : 'A -> bool, ∀ f : 'A -> int, iproduct (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (IN i s ∧ P i) i)) f = iproduct s (λ i : 'A, COND (P i) (f i) (int_of_num 1))
  #|thm IPRODUCT_LE = [g : '?1 -> int] |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> int_le (int_of_num 0) (f x) ∧ int_le (f x) (g x)) ==> int_le (iproduct s f) (iproduct s g)
  #|thm IPRODUCT_LE_NUMSEG = [g : num -> int] |- ∀ f : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> int_le (int_of_num 0) (f i) ∧ int_le (f i) (g i)) ==> int_le (iproduct (`..` m n) f) (iproduct (`..` m n) g)
  #|thm IPRODUCT_EQ_1 = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = int_of_num 1) ==> iproduct s f = int_of_num 1
  #|thm IPRODUCT_EQ_1_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = int_of_num 1) ==> iproduct (`..` m n) f = int_of_num 1
  #|thm IPRODUCT_MUL_GEN = |- ∀ f g : '?1 -> int, ∀ s : '?1 -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = int_of_num 1)) x)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬(g x = int_of_num 1)) x)) ==> iproduct s (λ x : '?1, int_mul (f x) (g x)) = int_mul (iproduct s f) (iproduct s g)
  #|thm IPRODUCT_MUL = |- ∀ f g : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ==> iproduct s (λ x : '?1, int_mul (f x) (g x)) = int_mul (iproduct s f) (iproduct s g)
  #|thm IPRODUCT_MUL_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, iproduct (`..` m n) (λ x : num, int_mul (f x) (g x)) = int_mul (iproduct (`..` m n) f) (iproduct (`..` m n) g)
  #|thm IPRODUCT_CONST = |- ∀ c : int, ∀ s : '?1 -> bool, FINITE s ==> iproduct s (λ x : '?1, c) = int_pow c (CARD s)
  #|thm IPRODUCT_CONST_NUMSEG = |- ∀ c : int, ∀ m n : num, iproduct (`..` m n) (λ x : num, c) = int_pow c (n + 1 - m)
  #|thm IPRODUCT_CONST_NUMSEG_1 = |- ∀ c : int, ∀ n : num, iproduct (`..` 1 n) (λ x : num, c) = int_pow c n
  #|thm IPRODUCT_NEG = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> iproduct s (λ i : 'A, int_neg (f i)) = int_mul (int_pow (int_neg (int_of_num 1)) (CARD s)) (iproduct s f)
  #|thm IPRODUCT_NEG_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, iproduct (`..` m n) (λ i : num, int_neg (f i)) = int_mul (int_pow (int_neg (int_of_num 1)) (n + 1 - m)) (iproduct (`..` m n) f)
  #|thm IPRODUCT_NEG_NUMSEG_1 = |- ∀ f : num -> int, ∀ n : num, iproduct (`..` 1 n) (λ i : num, int_neg (f i)) = int_mul (int_pow (int_neg (int_of_num 1)) n) (iproduct (`..` 1 n) f)
  #|thm IPRODUCT_ONE = |- ∀ s : '?1 -> bool, iproduct s (λ n : '?1, int_of_num 1) = int_of_num 1
  #|thm IPRODUCT_LE_1 = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> int_le (int_of_num 0) (f x) ∧ int_le (f x) (int_of_num 1)) ==> int_le (iproduct s f) (int_of_num 1)
  #|thm IPRODUCT_ABS = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, FINITE s ==> iproduct s (λ x : '?1, int_abs (f x)) = int_abs (iproduct s f)
  #|thm IPRODUCT_CLOSED = |- ∀ P : int -> bool, ∀ f : 'A -> int, ∀ s : 'A -> bool, P (int_of_num 1) ∧ (∀ x y : int, P x ∧ P y ==> P (int_mul x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (iproduct s f)
  #|thm IPRODUCT_RELATED = |- ∀ R : int -> int -> bool, ∀ f g : 'A -> int, ∀ s : 'A -> bool, R (int_of_num 1) (int_of_num 1) ∧ (∀ m n m' n' : int, R m n ∧ R m' n' ==> R (int_mul m m') (int_mul n n')) ∧ FINITE s ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (iproduct s f) (iproduct s g)
  #|thm IPRODUCT_CLOSED_NONEMPTY = |- ∀ P : int -> bool, ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x y : int, P x ∧ P y ==> P (int_mul x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (iproduct s f)
  #|thm IPRODUCT_RELATED_NONEMPTY = |- ∀ R : int -> int -> bool, ∀ f g : 'A -> int, ∀ s : 'A -> bool, (∀ m n m' n' : int, R m n ∧ R m' n' ==> R (int_mul m m') (int_mul n n')) ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (iproduct s f) (iproduct s g)
  #|thm IPRODUCT_CLAUSES_LEFT = |- ∀ f : num -> int, ∀ m n : num, m <= n ==> iproduct (`..` m n) f = int_mul (f m) (iproduct (`..` (m + 1) n) f)
  #|thm IPRODUCT_CLAUSES_RIGHT = |- ∀ f : num -> int, ∀ m n : num, 0 < n ∧ m <= n ==> iproduct (`..` m n) f = int_mul (iproduct (`..` m (n - 1)) f) (f n)
  #|thm INT_OF_NUM_NPRODUCT = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> int_of_num (nproduct s f) = iproduct s (λ x : 'A, int_of_num (f x))
  #|thm IPRODUCT_SUPERSET = |- ∀ f : 'A -> int, ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = int_of_num 1) ==> iproduct v f = iproduct u f
  #|thm IPRODUCT_UNIV = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, SUBSET (support int_mul f UNIV['A]) s ==> iproduct s f = iproduct UNIV['A] f
  #|thm IPRODUCT_PAIR = |- ∀ f : num -> int, ∀ m n : num, iproduct (`..` (2 * m) (2 * n + 1)) f = iproduct (`..` m n) (λ i : num, int_mul (f (2 * i)) (f (2 * i + 1)))
  #|thm IPRODUCT_REFLECT = |- ∀ x : num -> int, ∀ m n : num, iproduct (`..` m n) x = COND (n < m) (int_of_num 1) (iproduct (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm IPRODUCT_DELETE = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, ∀ a : '?1, FINITE s ∧ IN a s ==> int_mul (f a) (iproduct (DELETE s a) f) = iproduct s f
  #|thm IPRODUCT_DELTA = [b : int] |- ∀ s : '?1 -> bool, ∀ a : '?1, iproduct s (λ x : '?1, COND (x = a) b (int_of_num 1)) = COND (IN a s) b (int_of_num 1)
  #|thm INT_POW_NSUM = |- ∀ x : int, ∀ n : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> int_pow x (nsum s n) = iproduct s (λ i : 'A, int_pow x (n i))
  #|thm PRODUCT_SUPPORT = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, product (support real_mul f s) f = product s f
  #|thm PRODUCT_UNION = |- ∀ f : '?1 -> real, ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> product (UNION s t) f = real_mul (product s f) (product t f)
  #|thm PRODUCT_IMAGE = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> real, ∀ s : '?1 -> bool, (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> product (IMAGE f s) g = product s (o g f)
  #|thm PRODUCT_INJECTION = |- ∀ f : '?1 -> real, ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> IN (p x) s) ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> product s (o f p) = product s f
  #|thm PRODUCT_ADD_SPLIT = |- ∀ f : num -> real, ∀ m n p : num, m <= n + 1 ==> product (`..` m (n + p)) f = real_mul (product (`..` m n) f) (product (`..` (n + 1) (n + p)) f)
  #|thm PRODUCT_POS_LE = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> real_le (real_of_num 0) (f x)) ==> real_le (real_of_num 0) (product s f)
  #|thm PRODUCT_POS_LE_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> real_le (real_of_num 0) (f x)) ==> real_le (real_of_num 0) (product (`..` m n) f)
  #|thm PRODUCT_POS_LT = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> real_lt (real_of_num 0) (f x)) ==> real_lt (real_of_num 0) (product s f)
  #|thm PRODUCT_POS_LT_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> real_lt (real_of_num 0) (f x)) ==> real_lt (real_of_num 0) (product (`..` m n) f)
  #|thm PRODUCT_OFFSET = [n : num] |- ∀ f : num -> real, ∀ m p : num, product (`..` (m + p) (n + p)) f = product (`..` m n) (λ i : num, f (i + p))
  #|thm PRODUCT_SING = |- ∀ f : '?1 -> real, ∀ x : '?1, product (INSERT x EMPTY['?1]) f = f x
  #|thm PRODUCT_SING_NUMSEG = |- ∀ f : num -> real, ∀ n : num, product (`..` n n) f = f n
  #|thm PRODUCT_CLAUSES_NUMSEG = [f : num -> real] |- (∀ m : num, product (`..` m 0) f = COND (m = 0) (f 0) (real_of_num 1)) ∧ (∀ m n : num, product (`..` m (SUC n)) f = COND (m <= SUC n) (real_mul (product (`..` m n) f) (f (SUC n))) (product (`..` m n) f))
  #|thm PRODUCT_EQ = |- ∀ f g : '?1 -> real, ∀ s : '?1 -> bool, (∀ x : '?1, IN x s ==> f x = g x) ==> product s f = product s g
  #|thm PRODUCT_EQ_NUMSEG = |- ∀ f g : num -> real, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = g i) ==> product (`..` m n) f = product (`..` m n) g
  #|thm PRODUCT_EQ_0 = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> (product s f = real_of_num 0 <=> (∃ x : '?1, IN x s ∧ f x = real_of_num 0))
  #|thm PRODUCT_EQ_0_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, product (`..` m n) f = real_of_num 0 <=> (∃ x : num, m <= x ∧ x <= n ∧ f x = real_of_num 0)
  #|thm PRODUCT_RESTRICT = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ i : '?1, COND (IN i s) (f i) (real_of_num 1)) = product s f
  #|thm PRODUCT_RESTRICT_SET = |- ∀ P s : 'A -> bool, ∀ f : 'A -> real, product (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (IN i s ∧ P i) i)) f = product s (λ i : 'A, COND (P i) (f i) (real_of_num 1))
  #|thm PRODUCT_LE = [g : '?1 -> real] |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> real_le (real_of_num 0) (f x) ∧ real_le (f x) (g x)) ==> real_le (product s f) (product s g)
  #|thm PRODUCT_LE_NUMSEG = [g : num -> real] |- ∀ f : num -> real, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> real_le (real_of_num 0) (f i) ∧ real_le (f i) (g i)) ==> real_le (product (`..` m n) f) (product (`..` m n) g)
  #|thm PRODUCT_EQ_1 = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = real_of_num 1) ==> product s f = real_of_num 1
  #|thm PRODUCT_EQ_1_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = real_of_num 1) ==> product (`..` m n) f = real_of_num 1
  #|thm PRODUCT_MUL_GEN = |- ∀ f g : '?1 -> real, ∀ s : '?1 -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = real_of_num 1)) x)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬(g x = real_of_num 1)) x)) ==> product s (λ x : '?1, real_mul (f x) (g x)) = real_mul (product s f) (product s g)
  #|thm PRODUCT_MUL = |- ∀ f g : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ x : '?1, real_mul (f x) (g x)) = real_mul (product s f) (product s g)
  #|thm PRODUCT_MUL_NUMSEG = |- ∀ f g : num -> real, ∀ m n : num, product (`..` m n) (λ x : num, real_mul (f x) (g x)) = real_mul (product (`..` m n) f) (product (`..` m n) g)
  #|thm PRODUCT_CONST = |- ∀ c : real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ x : '?1, c) = real_pow c (CARD s)
  #|thm PRODUCT_CONST_NUMSEG = |- ∀ c : real, ∀ m n : num, product (`..` m n) (λ x : num, c) = real_pow c (n + 1 - m)
  #|thm PRODUCT_CONST_NUMSEG_1 = |- ∀ c : real, ∀ n : num, product (`..` 1 n) (λ x : num, c) = real_pow c n
  #|thm PRODUCT_NEG = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ==> product s (λ i : 'A, real_neg (f i)) = real_mul (real_pow (real_neg (real_of_num 1)) (CARD s)) (product s f)
  #|thm PRODUCT_NEG_NUMSEG = |- ∀ f : num -> real, ∀ m n : num, product (`..` m n) (λ i : num, real_neg (f i)) = real_mul (real_pow (real_neg (real_of_num 1)) (n + 1 - m)) (product (`..` m n) f)
  #|thm PRODUCT_NEG_NUMSEG_1 = |- ∀ f : num -> real, ∀ n : num, product (`..` 1 n) (λ i : num, real_neg (f i)) = real_mul (real_pow (real_neg (real_of_num 1)) n) (product (`..` 1 n) f)
  #|thm PRODUCT_INV = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ x : '?1, real_inv (f x)) = real_inv (product s f)
  #|thm PRODUCT_DIV = |- ∀ f g : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ x : '?1, real_div (f x) (g x)) = real_div (product s f) (product s g)
  #|thm PRODUCT_DIV_NUMSEG = |- ∀ f g : num -> real, ∀ m n : num, product (`..` m n) (λ x : num, real_div (f x) (g x)) = real_div (product (`..` m n) f) (product (`..` m n) g)
  #|thm PRODUCT_ONE = |- ∀ s : '?1 -> bool, product s (λ n : '?1, real_of_num 1) = real_of_num 1
  #|thm PRODUCT_LE_1 = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> real_le (real_of_num 0) (f x) ∧ real_le (f x) (real_of_num 1)) ==> real_le (product s f) (real_of_num 1)
  #|thm PRODUCT_ABS = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, FINITE s ==> product s (λ x : '?1, real_abs (f x)) = real_abs (product s f)
  #|thm PRODUCT_CLOSED = |- ∀ P : real -> bool, ∀ f : 'A -> real, ∀ s : 'A -> bool, P (real_of_num 1) ∧ (∀ x y : real, P x ∧ P y ==> P (real_mul x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (product s f)
  #|thm PRODUCT_RELATED = |- ∀ R : real -> real -> bool, ∀ f g : 'A -> real, ∀ s : 'A -> bool, R (real_of_num 1) (real_of_num 1) ∧ (∀ m n m' n' : real, R m n ∧ R m' n' ==> R (real_mul m m') (real_mul n n')) ∧ FINITE s ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (product s f) (product s g)
  #|thm PRODUCT_CLOSED_NONEMPTY = |- ∀ P : real -> bool, ∀ f : 'A -> real, ∀ s : 'A -> bool, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x y : real, P x ∧ P y ==> P (real_mul x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (product s f)
  #|thm PRODUCT_RELATED_NONEMPTY = |- ∀ R : real -> real -> bool, ∀ f g : 'A -> real, ∀ s : 'A -> bool, (∀ m n m' n' : real, R m n ∧ R m' n' ==> R (real_mul m m') (real_mul n n')) ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ i : 'A, IN i s ==> R (f i) (g i)) ==> R (product s f) (product s g)
  #|thm PRODUCT_CLAUSES_LEFT = |- ∀ f : num -> real, ∀ m n : num, m <= n ==> product (`..` m n) f = real_mul (f m) (product (`..` (m + 1) n) f)
  #|thm PRODUCT_CLAUSES_RIGHT = |- ∀ f : num -> real, ∀ m n : num, 0 < n ∧ m <= n ==> product (`..` m n) f = real_mul (product (`..` m (n - 1)) f) (f n)
  #|thm REAL_OF_NUM_NPRODUCT = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> real_of_num (nproduct s f) = product s (λ x : 'A, real_of_num (f x))
  #|thm PRODUCT_SUPERSET = |- ∀ f : 'A -> real, ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = real_of_num 1) ==> product v f = product u f
  #|thm PRODUCT_UNIV = |- ∀ f : 'A -> real, ∀ s : 'A -> bool, SUBSET (support real_mul f UNIV['A]) s ==> product s f = product UNIV['A] f
  #|thm PRODUCT_PAIR = |- ∀ f : num -> real, ∀ m n : num, product (`..` (2 * m) (2 * n + 1)) f = product (`..` m n) (λ i : num, real_mul (f (2 * i)) (f (2 * i + 1)))
  #|thm PRODUCT_REFLECT = |- ∀ x : num -> real, ∀ m n : num, product (`..` m n) x = COND (n < m) (real_of_num 1) (product (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm PRODUCT_DELETE = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, ∀ a : '?1, FINITE s ∧ IN a s ==> real_mul (f a) (product (DELETE s a) f) = product s f
  #|thm PRODUCT_DELTA = [b : real] |- ∀ s : '?1 -> bool, ∀ a : '?1, product s (λ x : '?1, COND (x = a) b (real_of_num 1)) = COND (IN a s) b (real_of_num 1)
  #|thm REAL_POW_NSUM = |- ∀ x : real, ∀ n : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> real_pow x (nsum s n) = product s (λ i : 'A, real_pow x (n i))
  #|thm POLYNOMIAL_FUNCTION_PRODUCT = |- ∀ s : 'A -> bool, ∀ p : real -> 'A -> real, FINITE s ∧ (∀ i : 'A, IN i s ==> polynomial_function (λ x : real, p x i)) ==> polynomial_function (λ x : real, product s (p x))

///|
fn init {
  @theory.register_interface("Library/products", theory_interface)
}
