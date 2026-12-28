// Checked-in human-readable theory interface for Library/isum.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/isum`.

///|
pub let theory_interface : String =
  #|theory "Library/isum"
  #|
  #|thm ISUM_SUPPORT = |- ∀ f : '?1 -> int, ∀ s : '?1 -> bool, isum (support int_add f s) f = isum s f
  #|thm int_isum = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, real_of_int (isum s f) = sum s (λ x : 'A, real_of_int (f x))
  #|thm CARD_EQ_ISUM = |- ∀ s : 'A -> bool, FINITE s ==> int_of_num (CARD s) = isum s (λ x : 'A, int_of_num 1)
  #|thm INT_SUB_POW = |- ∀ x y : int, ∀ n : num, 1 <= n ==> int_sub (int_pow x n) (int_pow y n) = int_mul (int_sub x y) (isum (`..` 0 (n - 1)) (λ i : num, int_mul (int_pow x i) (int_pow y (n - 1 - i))))
  #|thm ISUM_0 = |- ∀ s : 'A -> bool, isum s (λ n : 'A, int_of_num 0) = int_of_num 0
  #|thm ISUM_ABS = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> int_le (int_abs (isum s f)) (isum s (λ x : 'A, int_abs (f x)))
  #|thm ISUM_ABS_BOUND = |- ∀ s : 'A -> bool, ∀ f : 'A -> int, ∀ b : int, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (int_abs (f x)) b) ==> int_le (int_abs (isum s f)) (int_mul (int_of_num (CARD s)) b)
  #|thm ISUM_ABS_LE = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (int_abs (f x)) (g x)) ==> int_le (int_abs (isum s f)) (isum s g)
  #|thm ISUM_ABS_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, int_le (int_abs (isum (`..` m n) f)) (isum (`..` m n) (λ i : num, int_abs (f i)))
  #|thm ISUM_ADD = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> isum s (λ x : 'A, int_add (f x) (g x)) = int_add (isum s f) (isum s g)
  #|thm ISUM_ADD_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, isum (`..` m n) (λ i : num, int_add (f i) (g i)) = int_add (isum (`..` m n) f) (isum (`..` m n) g)
  #|thm ISUM_ADD_SPLIT = |- ∀ f : num -> int, ∀ m n p : num, m <= n + 1 ==> isum (`..` m (n + p)) f = int_add (isum (`..` m n) f) (isum (`..` (n + 1) (n + p)) f)
  #|thm ISUM_BIJECTION = |- ∀ f : 'A -> int, ∀ p : 'A -> 'A, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ y : 'A, IN y s ==> (∃! x : 'A, IN x s ∧ p x = y)) ==> isum s f = isum s (o f p)
  #|thm ISUM_BOUND = |- ∀ s : 'A -> bool, ∀ f : 'A -> int, ∀ b : int, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (f x) b) ==> int_le (isum s f) (int_mul (int_of_num (CARD s)) b)
  #|thm ISUM_BOUND_LT = |- ∀ s : 'A -> bool, ∀ f : 'A -> int, ∀ b : int, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (f x) b) ∧ (∃ x : 'A, IN x s ∧ int_lt (f x) b) ==> int_lt (isum s f) (int_mul (int_of_num (CARD s)) b)
  #|thm ISUM_BOUND_LT_ALL = |- ∀ s : 'A -> bool, ∀ f : 'A -> int, ∀ b : int, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x : 'A, IN x s ==> int_lt (f x) b) ==> int_lt (isum s f) (int_mul (int_of_num (CARD s)) b)
  #|thm ISUM_CASES = |- ∀ s P : 'A -> bool, ∀ f g : 'A -> int, FINITE s ==> isum s (λ x : 'A, COND (P x) (f x) (g x)) = int_add (isum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f) (isum (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬P x) x)) g)
  #|thm ISUM_CLAUSES_LEFT = |- ∀ f : num -> int, ∀ m n : num, m <= n ==> isum (`..` m n) f = int_add (f m) (isum (`..` (m + 1) n) f)
  #|thm ISUM_CLAUSES_NUMSEG = [f : num -> int] |- (∀ m : num, isum (`..` m 0) f = COND (m = 0) (f 0) (int_of_num 0)) ∧ (∀ m n : num, isum (`..` m (SUC n)) f = COND (m <= SUC n) (int_add (isum (`..` m n) f) (f (SUC n))) (isum (`..` m n) f))
  #|thm ISUM_CLAUSES_RIGHT = |- ∀ f : num -> int, ∀ m n : num, 0 < n ∧ m <= n ==> isum (`..` m n) f = int_add (isum (`..` m (n - 1)) f) (f n)
  #|thm ISUM_COMBINE_L = |- ∀ f : num -> int, ∀ m n p : num, 0 < n ∧ m <= n ∧ n <= p + 1 ==> int_add (isum (`..` m (n - 1)) f) (isum (`..` n p) f) = isum (`..` m p) f
  #|thm ISUM_COMBINE_R = |- ∀ f : num -> int, ∀ m n p : num, m <= n + 1 ∧ n <= p ==> int_add (isum (`..` m n) f) (isum (`..` (n + 1) p) f) = isum (`..` m p) f
  #|thm ISUM_CONST = |- ∀ c : int, ∀ s : 'A -> bool, FINITE s ==> isum s (λ n : 'A, c) = int_mul (int_of_num (CARD s)) c
  #|thm ISUM_CONST_NUMSEG = |- ∀ c : int, ∀ m n : num, isum (`..` m n) (λ n : num, c) = int_mul (int_of_num (n + 1 - m)) c
  #|thm ISUM_DELETE = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, ∀ a : 'A, FINITE s ∧ IN a s ==> isum (DELETE s a) f = int_sub (isum s f) (f a)
  #|thm ISUM_DELETE_CASES = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, ∀ a : 'A, FINITE s ==> isum (DELETE s a) f = COND (IN a s) (int_sub (isum s f) (f a)) (isum s f)
  #|thm ISUM_DELTA = [b : int] |- ∀ s : 'A -> bool, ∀ a : 'A, isum s (λ x : 'A, COND (x = a) b (int_of_num 0)) = COND (IN a s) b (int_of_num 0)
  #|thm ISUM_DIFF = |- ∀ f : 'A -> int, ∀ s t : 'A -> bool, FINITE s ∧ SUBSET t s ==> isum (DIFF s t) f = int_sub (isum s f) (isum t f)
  #|thm ISUM_DIFFS = [f : num -> int] |- ∀ m n : num, isum (`..` m n) (λ k : num, int_sub (f k) (f (k + 1))) = COND (m <= n) (int_sub (f m) (f (n + 1))) (int_of_num 0)
  #|thm ISUM_EQ = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = g x) ==> isum s f = isum s g
  #|thm ISUM_EQ_0 = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = int_of_num 0) ==> isum s f = int_of_num 0
  #|thm ISUM_EQ_0_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = int_of_num 0) ==> isum (`..` m n) f = int_of_num 0
  #|thm ISUM_EQ_GENERAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> int, ∀ g : 'B -> int, ∀ h : 'A -> 'B, (∀ y : 'B, IN y t ==> (∃! x : 'A, IN x s ∧ h x = y)) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ g (h x) = f x) ==> isum s f = isum t g
  #|thm ISUM_EQ_GENERAL_INVERSES = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> int, ∀ g : 'B -> int, ∀ h : 'A -> 'B, ∀ k : 'B -> 'A, (∀ y : 'B, IN y t ==> IN (k y) s ∧ h (k y) = y) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ k (h x) = x ∧ g (h x) = f x) ==> isum s f = isum t g
  #|thm ISUM_EQ_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> f i = g i) ==> isum (`..` m n) f = isum (`..` m n) g
  #|thm ISUM_EQ_SUPERSET = [g : 'A -> int] |- ∀ f : 'A -> int, ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ x : 'A, IN x t ==> f x = g x) ∧ (∀ x : 'A, IN x s ∧ ¬IN x t ==> f x = int_of_num 0) ==> isum s f = isum t g
  #|thm ISUM_GROUP = |- ∀ f : 'A -> 'B, ∀ g : 'A -> int, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ SUBSET (IMAGE f s) t ==> isum t (λ y : 'B, isum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g) = isum s g
  #|thm ISUM_IMAGE = |- ∀ f : 'A -> 'B, ∀ g : 'B -> int, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> isum (IMAGE f s) g = isum s (o g f)
  #|thm ISUM_IMAGE_GEN = |- ∀ f : 'A -> 'B, ∀ g : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> isum s g = isum (IMAGE f s) (λ y : 'B, isum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g)
  #|thm ISUM_IMAGE_LE = |- ∀ f : 'A -> 'B, ∀ g : 'B -> int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (int_of_num 0) (g (f x))) ==> int_le (isum (IMAGE f s) g) (isum s (o g f))
  #|thm ISUM_IMAGE_NONZERO = |- ∀ d : 'B -> int, ∀ i : 'A -> 'B, ∀ s : 'A -> bool, FINITE s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ∧ i x = i y ==> d (i x) = int_of_num 0) ==> isum (IMAGE i s) d = isum s (o d i)
  #|thm ISUM_INCL_EXCL = |- ∀ s t : 'A -> bool, ∀ f : 'A -> int, FINITE s ∧ FINITE t ==> int_add (isum s f) (isum t f) = int_add (isum (UNION s t) f) (isum (INTER s t) f)
  #|thm ISUM_INJECTION = |- ∀ f : 'A -> int, ∀ p : 'A -> 'A, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> isum s (o f p) = isum s f
  #|thm ISUM_LE = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (f x) (g x)) ==> int_le (isum s f) (isum s g)
  #|thm ISUM_LE_INCLUDED = |- ∀ f : 'A -> int, ∀ g : 'B -> int, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ i : 'B -> 'A, FINITE s ∧ FINITE t ∧ (∀ y : 'B, IN y t ==> int_le (int_of_num 0) (g y)) ∧ (∀ x : 'A, IN x s ==> (∃ y : 'B, IN y t ∧ i y = x ∧ int_le (f x) (g y))) ==> int_le (isum s f) (isum t g)
  #|thm ISUM_LE_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> int_le (f i) (g i)) ==> int_le (isum (`..` m n) f) (isum (`..` m n) g)
  #|thm ISUM_LMUL = |- ∀ f : 'A -> int, ∀ c : int, ∀ s : 'A -> bool, isum s (λ x : 'A, int_mul c (f x)) = int_mul c (isum s f)
  #|thm ISUM_LT = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (f x) (g x)) ∧ (∃ x : 'A, IN x s ∧ int_lt (f x) (g x)) ==> int_lt (isum s f) (isum s g)
  #|thm ISUM_LT_ALL = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x : 'A, IN x s ==> int_lt (f x) (g x)) ==> int_lt (isum s f) (isum s g)
  #|thm ISUM_MULTICOUNT = |- ∀ R : 'A -> 'B -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : num, FINITE s ∧ FINITE t ∧ (∀ j : 'B, IN j t ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (IN i s ∧ R i j) i)) = k) ==> isum s (λ i : 'A, int_of_num (CARD (GSPEC (λ `GEN%PVAR%2` : 'B, ∃ j : 'B, SETSPEC `GEN%PVAR%2` (IN j t ∧ R i j) j)))) = int_of_num (k * CARD t)
  #|thm ISUM_MULTICOUNT_GEN = |- ∀ R : 'A -> 'B -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'B -> num, FINITE s ∧ FINITE t ∧ (∀ j : 'B, IN j t ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ i : 'A, SETSPEC `GEN%PVAR%1` (IN i s ∧ R i j) i)) = k j) ==> isum s (λ i : 'A, int_of_num (CARD (GSPEC (λ `GEN%PVAR%2` : 'B, ∃ j : 'B, SETSPEC `GEN%PVAR%2` (IN j t ∧ R i j) j)))) = isum t (λ i : 'B, int_of_num (k i))
  #|thm ISUM_NEG = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, isum s (λ x : 'A, int_neg (f x)) = int_neg (isum s f)
  #|thm ISUM_OFFSET = |- ∀ p : num, ∀ f : num -> int, ∀ m n : num, isum (`..` (m + p) (n + p)) f = isum (`..` m n) (λ i : num, f (i + p))
  #|thm ISUM_OFFSET_0 = |- ∀ f : num -> int, ∀ m n : num, m <= n ==> isum (`..` m n) f = isum (`..` 0 (n - m)) (λ i : num, f (i + m))
  #|thm ISUM_PARTIAL_PRE = |- ∀ f g : num -> int, ∀ m n : num, isum (`..` m n) (λ k : num, int_mul (f k) (int_sub (g k) (g (k - 1)))) = COND (m <= n) (int_sub (int_sub (int_mul (f (n + 1)) (g n)) (int_mul (f m) (g (m - 1)))) (isum (`..` m n) (λ k : num, int_mul (g k) (int_sub (f (k + 1)) (f k))))) (int_of_num 0)
  #|thm ISUM_PARTIAL_SUC = |- ∀ f g : num -> int, ∀ m n : num, isum (`..` m n) (λ k : num, int_mul (f k) (int_sub (g (k + 1)) (g k))) = COND (m <= n) (int_sub (int_sub (int_mul (f (n + 1)) (g (n + 1))) (int_mul (f m) (g m))) (isum (`..` m n) (λ k : num, int_mul (g (k + 1)) (int_sub (f (k + 1)) (f k))))) (int_of_num 0)
  #|thm ISUM_POS_BOUND = |- ∀ f : 'A -> int, ∀ b : int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (int_of_num 0) (f x)) ∧ int_le (isum s f) b ==> (∀ x : 'A, IN x s ==> int_le (f x) b)
  #|thm ISUM_POS_EQ_0 = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> int_le (int_of_num 0) (f x)) ∧ isum s f = int_of_num 0 ==> (∀ x : 'A, IN x s ==> f x = int_of_num 0)
  #|thm ISUM_POS_EQ_0_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, (∀ p : num, m <= p ∧ p <= n ==> int_le (int_of_num 0) (f p)) ∧ isum (`..` m n) f = int_of_num 0 ==> (∀ p : num, m <= p ∧ p <= n ==> f p = int_of_num 0)
  #|thm ISUM_POS_LE = [f : 'A -> int] |- ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> int_le (int_of_num 0) (f x)) ==> int_le (int_of_num 0) (isum s f)
  #|thm ISUM_POS_LE_NUMSEG = |- ∀ m n : num, ∀ f : num -> int, (∀ p : num, m <= p ∧ p <= n ==> int_le (int_of_num 0) (f p)) ==> int_le (int_of_num 0) (isum (`..` m n) f)
  #|thm ISUM_RESTRICT = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> isum s (λ x : 'A, COND (IN x s) (f x) (int_of_num 0)) = isum s f
  #|thm ISUM_RESTRICT_SET = |- ∀ P s : 'A -> bool, ∀ f : 'A -> int, isum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f = isum s (λ x : 'A, COND (P x) (f x) (int_of_num 0))
  #|thm ISUM_RMUL = |- ∀ f : 'A -> int, ∀ c : int, ∀ s : 'A -> bool, isum s (λ x : 'A, int_mul (f x) c) = int_mul (isum s f) c
  #|thm ISUM_SING = |- ∀ f : 'A -> int, ∀ x : 'A, isum (INSERT x EMPTY['A]) f = f x
  #|thm ISUM_SING_NUMSEG = |- ∀ f : num -> int, ∀ n : num, isum (`..` n n) f = f n
  #|thm ISUM_SUB = |- ∀ f g : 'A -> int, ∀ s : 'A -> bool, FINITE s ==> isum s (λ x : 'A, int_sub (f x) (g x)) = int_sub (isum s f) (isum s g)
  #|thm ISUM_SUBSET = |- ∀ u v : 'A -> bool, ∀ f : 'A -> int, FINITE u ∧ FINITE v ∧ (∀ x : 'A, IN x (DIFF u v) ==> int_le (f x) (int_of_num 0)) ∧ (∀ x : 'A, IN x (DIFF v u) ==> int_le (int_of_num 0) (f x)) ==> int_le (isum u f) (isum v f)
  #|thm ISUM_SUBSET_SIMPLE = |- ∀ u v : 'A -> bool, ∀ f : 'A -> int, FINITE v ∧ SUBSET u v ∧ (∀ x : 'A, IN x (DIFF v u) ==> int_le (int_of_num 0) (f x)) ==> int_le (isum u f) (isum v f)
  #|thm ISUM_SUB_NUMSEG = |- ∀ f g : num -> int, ∀ m n : num, isum (`..` m n) (λ i : num, int_sub (f i) (g i)) = int_sub (isum (`..` m n) f) (isum (`..` m n) g)
  #|thm ISUM_ISUM_RESTRICT = |- ∀ R : 'A -> 'B -> bool, ∀ f : 'A -> 'B -> int, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> isum s (λ x : 'A, isum (GSPEC (λ `GEN%PVAR%1` : 'B, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (IN y t ∧ R x y) y)) (f x)) = isum t (λ y : 'B, isum (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ R x y) x)) (λ x : 'A, f x y))
  #|thm ISUM_SUPERSET = |- ∀ f : 'A -> int, ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = int_of_num 0) ==> isum v f = isum u f
  #|thm ISUM_SWAP = |- ∀ f : 'A -> 'B -> int, ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> isum s (λ i : 'A, isum t (f i)) = isum t (λ j : 'B, isum s (λ i : 'A, f i j))
  #|thm ISUM_SWAP_NUMSEG = |- ∀ a b c d : num, ∀ f : num -> num -> int, isum (`..` a b) (λ i : num, isum (`..` c d) (f i)) = isum (`..` c d) (λ j : num, isum (`..` a b) (λ i : num, f i j))
  #|thm ISUM_TRIV_NUMSEG = |- ∀ f : num -> int, ∀ m n : num, n < m ==> isum (`..` m n) f = int_of_num 0
  #|thm ISUM_UNION = |- ∀ f : 'A -> int, ∀ s t : 'A -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> isum (UNION s t) f = int_add (isum s f) (isum t f)
  #|thm ISUM_UNIONS_NONZERO = |- ∀ f : 'A -> int, ∀ s : ('A -> bool) -> bool, FINITE s ∧ (∀ t : 'A -> bool, IN t s ==> FINITE t) ∧ (∀ t1 t2 : 'A -> bool, ∀ x : 'A, IN t1 s ∧ IN t2 s ∧ ¬(t1 = t2) ∧ IN x t1 ∧ IN x t2 ==> f x = int_of_num 0) ==> isum (UNIONS s) f = isum s (λ t : 'A -> bool, isum t f)
  #|thm ISUM_UNION_EQ = [f : 'A -> int] |- ∀ s t u : 'A -> bool, FINITE u ∧ INTER s t = EMPTY['A] ∧ UNION s t = u ==> int_add (isum s f) (isum t f) = isum u f
  #|thm ISUM_UNION_LZERO = |- ∀ f : 'A -> int, ∀ u v : 'A -> bool, FINITE v ∧ (∀ x : 'A, IN x u ∧ ¬IN x v ==> f x = int_of_num 0) ==> isum (UNION u v) f = isum v f
  #|thm ISUM_UNION_NONZERO = |- ∀ f : 'A -> int, ∀ s t : 'A -> bool, FINITE s ∧ FINITE t ∧ (∀ x : 'A, IN x (INTER s t) ==> f x = int_of_num 0) ==> isum (UNION s t) f = int_add (isum s f) (isum t f)
  #|thm ISUM_UNION_RZERO = |- ∀ f : 'A -> int, ∀ u v : 'A -> bool, FINITE u ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = int_of_num 0) ==> isum (UNION u v) f = isum u f
  #|thm ISUM_ZERO_EXISTS = |- ∀ u : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ isum s u = int_of_num 0 ==> (∀ i : 'A, IN i s ==> u i = int_of_num 0) ∨ (∃ j k : 'A, IN j s ∧ int_lt (u j) (int_of_num 0) ∧ IN k s ∧ int_gt (u k) (int_of_num 0))
  #|thm REAL_OF_NUM_ISUM = |- ∀ f : 'A -> num, ∀ s : 'A -> bool, FINITE s ==> int_of_num (nsum s f) = isum s (λ x : 'A, int_of_num (f x))
  #|thm REAL_OF_NUM_ISUM_NUMSEG = |- ∀ f : num -> num, ∀ m n : num, int_of_num (nsum (`..` m n) f) = isum (`..` m n) (λ i : num, int_of_num (f i))
  #|thm ISUM_ISUM_PRODUCT = |- ∀ s : 'A -> bool, ∀ t : 'A -> 'B -> bool, ∀ x : 'A -> 'B -> int, FINITE s ∧ (∀ i : 'A, IN i s ==> FINITE (t i)) ==> isum s (λ i : 'A, isum (t i) (x i)) = isum (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ i : 'A, ∃ j : 'B, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j (t i)) (i, j))) (GABS (λ f : prod('A, 'B) -> int, ∀ i : 'A, ∀ j : 'B, GEQ (f (i, j)) (x i j)))
  #|thm ADMISSIBLE_ISUM = |- ∀ `<<` : 'B -> 'A -> bool, ∀ p : ('B -> 'C) -> 'P -> bool, ∀ s : 'P -> 'A, ∀ h : ('B -> 'C) -> 'P -> num -> int, ∀ a b : 'P -> num, admissible `<<` (λ f : 'B -> 'C, GABS (λ f : prod(num, 'P) -> bool, ∀ k : num, ∀ x : 'P, GEQ (f (k, x)) (a x <= k ∧ k <= b x ∧ p var(f : 'B -> 'C) x))) (GABS (λ f : prod(num, 'P) -> 'A, ∀ k : num, ∀ x : 'P, GEQ (f (k, x)) (s x))) (λ f : 'B -> 'C, GABS (λ f : prod(num, 'P) -> int, ∀ k : num, ∀ x : 'P, GEQ (f (k, x)) (h var(f : 'B -> 'C) x k))) ==> admissible `<<` p s (λ f : 'B -> 'C, λ x : 'P, isum (`..` (a x) (b x)) (h f x))
  #|thm INT_SUB_POW_L1 = |- ∀ x : int, ∀ n : num, 1 <= n ==> int_sub (int_of_num 1) (int_pow x n) = int_mul (int_sub (int_of_num 1) x) (isum (`..` 0 (n - 1)) (λ i : num, int_pow x i))
  #|thm INT_SUB_POW_R1 = |- ∀ x : int, ∀ n : num, 1 <= n ==> int_sub (int_pow x n) (int_of_num 1) = int_mul (int_sub x (int_of_num 1)) (isum (`..` 0 (n - 1)) (λ i : num, int_pow x i))
  #|thm ISUM_UNIV = |- ∀ f : 'A -> int, ∀ s : 'A -> bool, SUBSET (support int_add f UNIV['A]) s ==> isum s f = isum UNIV['A] f
  #|thm ISUM_CLOSED = |- ∀ P : int -> bool, ∀ f : 'A -> int, ∀ s : 'A -> bool, P (int_of_num 0) ∧ (∀ x y : int, P x ∧ P y ==> P (int_add x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (isum s f)
  #|thm ISUM_RELATED = |- ∀ R : int -> int -> bool, ∀ f g : 'A -> int, ∀ s : 'A -> bool, R (int_of_num 0) (int_of_num 0) ∧ (∀ m n m' n' : int, R m n ∧ R m' n' ==> R (int_add m m') (int_add n n')) ∧ FINITE s ∧ (∀ x : 'A, IN x s ==> R (f x) (g x)) ==> R (isum s f) (isum s g)
  #|thm ISUM_CLOSED_NONEMPTY = |- ∀ P : int -> bool, ∀ f : 'A -> int, ∀ s : 'A -> bool, FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x y : int, P x ∧ P y ==> P (int_add x y)) ∧ (∀ a : 'A, IN a s ==> P (f a)) ==> P (isum s f)
  #|thm ISUM_RELATED_NONEMPTY = |- ∀ R : int -> int -> bool, ∀ f g : 'A -> int, ∀ s : 'A -> bool, (∀ m n m' n' : int, R m n ∧ R m' n' ==> R (int_add m m') (int_add n n')) ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ (∀ x : 'A, IN x s ==> R (f x) (g x)) ==> R (isum s f) (isum s g)

///|
fn init {
  @theory.register_interface("Library/isum", theory_interface)
}
