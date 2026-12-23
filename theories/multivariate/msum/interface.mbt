// Checked-in human-readable theory interface for Multivariate/msum.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/msum`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/msum"
  #|
  #|const matrix_norm : cart(cart(real, 'M), 'N) -> real
  #|const msum : ('A -> bool) -> ('A -> cart(cart(real, 'M), 'N)) -> cart(cart(real, 'M), 'N)
  #|
  #|def matrix_norm['M, 'N] = (λ _v1 : cart(cart(real, 'M), 'N), vector_norm (vectorize _v1))
  #|def msum['A, 'M, 'N] = (λ _v1 : 'A -> bool, λ _v2 : 'A -> cart(cart(real, 'M), 'N), lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, sum _v1 (λ x : 'A, `$` (`$` (_v2 x) i) j))))
  #|
  #|thm matrix_norm = |- ∀ m : cart(cart(real, 'M), 'N), matrix_norm m = vector_norm (vectorize m)
  #|thm NEUTRAL_MATRIX_ADD = |- neutral matrix_add['M, 'N] = mat['M, 'N] 0
  #|thm MONOIDAL_MATRIX_ADD = |- monoidal matrix_add['M, 'N]
  #|thm msum = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), msum s f = lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, sum s (λ x : 'A, `$` (`$` (f x) i) j)))
  #|thm MSUM_COMPONENT = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ i j : num, `$` (`$` (msum s f) i) j = sum s (λ x : 'A, `$` (`$` (f x) i) j)
  #|thm MSUM_ROW = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ i : num, `$` (msum s f) i = vsum s (λ x : 'A, `$` (f x) i)
  #|thm MSUM_CLAUSES = |- (∀ f : 'A -> cart(cart(real, 'M), 'N), msum EMPTY['A] f = mat['M, 'N] 0) ∧ (∀ x : 'A, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum (INSERT x s) f = COND (IN x s) (msum s f) (matrix_add (f x) (msum s f)))
  #|thm MSUM = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s f = iterate matrix_add['M, 'N] s f
  #|thm MSUM_EQ_0 = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = mat['M, 'N] 0) ==> msum s f = mat['M, 'N] 0
  #|thm MSUM_0 = [s : 'A -> bool] |- msum s (λ x : 'A, mat['M, 'N] 0) = mat['M, 'N] 0
  #|thm MSUM_LMUL = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ c : real, ∀ s : 'A -> bool, msum s (λ x : 'A, `%%` c (f x)) = `%%` c (msum s f)
  #|thm MSUM_RMUL = |- ∀ c : 'A -> real, ∀ s : 'A -> bool, ∀ v : cart(cart(real, 'M), 'N), msum s (λ x : 'A, `%%` (c x) v) = `%%` (sum s c) v
  #|thm MSUM_ADD = |- ∀ f g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s (λ x : 'A, matrix_add (f x) (g x)) = matrix_add (msum s f) (msum s g)
  #|thm MSUM_SUB = |- ∀ f g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s (λ x : 'A, matrix_sub (f x) (g x)) = matrix_sub (msum s f) (msum s g)
  #|thm MSUM_CONST = |- ∀ c : cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s (λ n : 'A, c) = `%%` (real_of_num (CARD s)) c
  #|thm MSUM_MATRIX_RMUL = |- ∀ f : 'A -> cart(cart(real, 'N), 'M), ∀ A : cart(cart(real, 'P), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s (λ i : 'A, matrix_mul (f i) A) = matrix_mul (msum s f) A
  #|thm MSUM_MATRIX_LMUL = |- ∀ f : 'A -> cart(cart(real, 'P), 'N), ∀ A : cart(cart(real, 'N), 'M), ∀ s : 'A -> bool, FINITE s ==> msum s (λ i : 'A, matrix_mul A (f i)) = matrix_mul A (msum s f)
  #|thm MSUM_IMAGE = |- ∀ f : 'A -> 'B, ∀ g : 'B -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> msum (IMAGE f s) g = msum s (o g f)
  #|thm MSUM_UNION = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s t : 'A -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> msum (UNION s t) f = matrix_add (msum s f) (msum t f)
  #|thm MSUM_DIFF = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s t : 'A -> bool, FINITE s ∧ SUBSET t s ==> msum (DIFF s t) f = matrix_sub (msum s f) (msum t f)
  #|thm MSUM_DELETE = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, ∀ a : 'A, FINITE s ∧ IN a s ==> msum (DELETE s a) f = matrix_sub (msum s f) (f a)
  #|thm MSUM_INCL_EXCL = |- ∀ s t : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), FINITE s ∧ FINITE t ==> matrix_add (msum s f) (msum t f) = matrix_add (msum (UNION s t) f) (msum (INTER s t) f)
  #|thm MSUM_NEG = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, msum s (λ x : 'A, matrix_neg (f x)) = matrix_neg (msum s f)
  #|thm MSUM_EQ = |- ∀ f g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = g x) ==> msum s f = msum s g
  #|thm MSUM_SUPERSET = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = mat['M, 'N] 0) ==> msum v f = msum u f
  #|thm MSUM_SUPPORT_EXPLICIT = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = mat['M, 'N] 0)) x)) f = msum s f
  #|thm MSUM_SUPPORT = |- ∀ f : '?1 -> cart(cart(real, '?2), '?3), ∀ s : '?1 -> bool, msum (support matrix_add['?2, '?3] f s) f = msum s f
  #|thm MSUM_UNIV = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, SUBSET (support matrix_add['M, 'N] f UNIV['A]) s ==> msum s f = msum UNIV['A] f
  #|thm MSUM_EQ_SUPERSET = [g : 'A -> cart(cart(real, 'M), 'N)] |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ x : 'A, IN x t ==> f x = g x) ∧ (∀ x : 'A, IN x s ∧ ¬IN x t ==> f x = mat['M, 'N] 0) ==> msum s f = msum t g
  #|thm MSUM_UNION_RZERO = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ u v : 'A -> bool, (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = mat['M, 'N] 0) ==> msum (UNION u v) f = msum u f
  #|thm MSUM_UNION_LZERO = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ u v : 'A -> bool, (∀ x : 'A, IN x u ∧ ¬IN x v ==> f x = mat['M, 'N] 0) ==> msum (UNION u v) f = msum v f
  #|thm MSUM_RESTRICT = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, msum s (λ x : 'A, COND (IN x s) (f x) (mat['M, 'N] 0)) = msum s f
  #|thm MSUM_RESTRICT_SET = |- ∀ P s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f = msum s (λ x : 'A, COND (P x) (f x) (mat['M, 'N] 0))
  #|thm MSUM_CASES = |- ∀ s P : 'A -> bool, ∀ f g : 'A -> cart(cart(real, 'M), 'N), FINITE s ==> msum s (λ x : 'A, COND (P x) (f x) (g x)) = matrix_add (msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f) (msum (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬P x) x)) g)
  #|thm MSUM_SING = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ x : 'A, msum (INSERT x EMPTY['A]) f = f x
  #|thm VECTORIZE_MSUM = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), vectorize (msum s f) = vsum s (λ x : 'A, vectorize (f x))
  #|thm MSUM_NORM = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), FINITE s ==> real_le (matrix_norm (msum s f)) (sum s (λ x : 'A, matrix_norm (f x)))
  #|thm MSUM_NORM_LE = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ g : 'A -> real, FINITE s ∧ (∀ x : 'A, IN x s ==> real_le (matrix_norm (f x)) (g x)) ==> real_le (matrix_norm (msum s f)) (sum s g)
  #|thm MSUM_NORM_TRIANGLE = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ b : real, FINITE s ∧ real_le (sum s (λ a : 'A, matrix_norm (f a))) b ==> real_le (matrix_norm (msum s f)) b
  #|thm MSUM_NORM_BOUND = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ b : real, FINITE s ∧ (∀ x : 'A, IN x s ==> real_le (matrix_norm (f x)) b) ==> real_le (matrix_norm (msum s f)) (real_mul (real_of_num (CARD s)) b)
  #|thm MSUM_CLAUSES_NUMSEG = [f : num -> cart(cart(real, 'M), 'N)] |- (∀ m : num, msum (`..` m 0) f = COND (m = 0) (f 0) (mat['M, 'N] 0)) ∧ (∀ m n : num, msum (`..` m (SUC n)) f = COND (m <= SUC n) (matrix_add (msum (`..` m n) f) (f (SUC n))) (msum (`..` m n) f))
  #|thm MSUM_CLAUSES_RIGHT = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, 0 < n ∧ m <= n ==> msum (`..` m n) f = matrix_add (msum (`..` m (n - 1)) f) (f n)
  #|thm MSUM_CMUL_NUMSEG = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ c : real, ∀ m n : num, msum (`..` m n) (λ x : num, `%%` c (f x)) = `%%` c (msum (`..` m n) f)
  #|thm MSUM_EQ_NUMSEG = |- ∀ f g : num -> cart(cart(real, 'M), 'N), ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> f x = g x) ==> msum (`..` m n) f = msum (`..` m n) g
  #|thm MSUM_IMAGE_GEN = |- ∀ f : 'A -> 'B, ∀ g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum s g = msum (IMAGE f s) (λ y : 'B, msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g)
  #|thm MSUM_GROUP = |- ∀ f : 'A -> 'B, ∀ g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ SUBSET (IMAGE f s) t ==> msum t (λ y : 'B, msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g) = msum s g
  #|thm MSUM_GROUP_RELATION = |- ∀ R : 'A -> 'B -> bool, ∀ g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> (∃! y : 'B, IN y t ∧ R x y)) ==> msum t (λ y : 'B, msum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ R x y) x)) g) = msum s g
  #|thm MSUM_VMUL = |- ∀ f : 'A -> real, ∀ v : cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, `%%` (sum s f) v = msum s (λ x : 'A, `%%` (f x) v)
  #|thm MSUM_DELTA = [b : cart(cart(real, 'M), 'N)] |- ∀ s : 'A -> bool, ∀ a : 'A, msum s (λ x : 'A, COND (x = a) b (mat['M, 'N] 0)) = COND (IN a s) b (mat['M, 'N] 0)
  #|thm MSUM_ADD_NUMSEG = |- ∀ f g : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) (λ i : num, matrix_add (f i) (g i)) = matrix_add (msum (`..` m n) f) (msum (`..` m n) g)
  #|thm MSUM_SUB_NUMSEG = |- ∀ f g : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) (λ i : num, matrix_sub (f i) (g i)) = matrix_sub (msum (`..` m n) f) (msum (`..` m n) g)
  #|thm MSUM_ADD_SPLIT = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n p : num, m <= n + 1 ==> msum (`..` m (n + p)) f = matrix_add (msum (`..` m n) f) (msum (`..` (n + 1) (n + p)) f)
  #|thm MSUM_MSUM_PRODUCT = |- ∀ s : 'A -> bool, ∀ t : 'A -> 'B -> bool, ∀ x : 'A -> 'B -> cart(cart(real, 'M), 'N), FINITE s ∧ (∀ i : 'A, IN i s ==> FINITE (t i)) ==> msum s (λ i : 'A, msum (t i) (x i)) = msum (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ i : 'A, ∃ j : 'B, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j (t i)) (i, j))) (GABS (λ f : prod('A, 'B) -> cart(cart(real, 'M), 'N), ∀ i : 'A, ∀ j : 'B, GEQ (f (i, j)) (x i j)))
  #|thm MSUM_IMAGE_NONZERO = |- ∀ d : 'B -> cart(cart(real, 'M), 'N), ∀ i : 'A -> 'B, ∀ s : 'A -> bool, FINITE s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ∧ i x = i y ==> d (i x) = mat['M, 'N] 0) ==> msum (IMAGE i s) d = msum s (o d i)
  #|thm MSUM_UNION_NONZERO = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s t : 'A -> bool, FINITE s ∧ FINITE t ∧ (∀ x : 'A, IN x (INTER s t) ==> f x = mat['M, 'N] 0) ==> msum (UNION s t) f = matrix_add (msum s f) (msum t f)
  #|thm MSUM_UNIONS_NONZERO = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : ('A -> bool) -> bool, FINITE s ∧ (∀ t : 'A -> bool, IN t s ==> FINITE t) ∧ (∀ t1 t2 : 'A -> bool, ∀ x : 'A, IN t1 s ∧ IN t2 s ∧ ¬(t1 = t2) ∧ IN x t1 ∧ IN x t2 ==> f x = mat['M, 'N] 0) ==> msum (UNIONS s) f = msum s (λ t : 'A -> bool, msum t f)
  #|thm MSUM_CLAUSES_LEFT = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, m <= n ==> msum (`..` m n) f = matrix_add (f m) (msum (`..` (m + 1) n) f)
  #|thm MSUM_DIFFS = [f : num -> cart(cart(real, 'M), 'N)] |- ∀ m n : num, msum (`..` m n) (λ k : num, matrix_sub (f k) (f (k + 1))) = COND (m <= n) (matrix_sub (f m) (f (n + 1))) (mat['M, 'N] 0)
  #|thm MSUM_DIFFS_ALT = [f : num -> cart(cart(real, 'M), 'N)] |- ∀ m n : num, msum (`..` m n) (λ k : num, matrix_sub (f (k + 1)) (f k)) = COND (m <= n) (matrix_sub (f (n + 1)) (f m)) (mat['M, 'N] 0)
  #|thm MSUM_DELETE_CASES = |- ∀ x : 'A, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE s ==> msum (DELETE s x) f = COND (IN x s) (matrix_sub (msum s f) (f x)) (msum s f)
  #|thm MSUM_EQ_GENERAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ g : 'B -> cart(cart(real, 'M), 'N), ∀ h : 'A -> 'B, (∀ y : 'B, IN y t ==> (∃! x : 'A, IN x s ∧ h x = y)) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ g (h x) = f x) ==> msum s f = msum t g
  #|thm MSUM_EQ_GENERAL_INVERSES = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ g : 'B -> cart(cart(real, 'M), 'N), ∀ h : 'A -> 'B, ∀ k : 'B -> 'A, (∀ y : 'B, IN y t ==> IN (k y) s ∧ h (k y) = y) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ k (h x) = x ∧ g (h x) = f x) ==> msum s f = msum t g
  #|thm MSUM_OFFSET = |- ∀ p : num, ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` (m + p) (n + p)) f = msum (`..` m n) (λ i : num, f (i + p))
  #|thm MSUM_OFFSET_0 = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, m <= n ==> msum (`..` m n) f = msum (`..` 0 (n - m)) (λ i : num, f (i + m))
  #|thm MSUM_TRIV_NUMSEG = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, n < m ==> msum (`..` m n) f = mat['M, 'N] 0
  #|thm MSUM_CONST_NUMSEG = |- ∀ c : cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) (λ n : num, c) = `%%` (real_of_num (n + 1 - m)) c
  #|thm MSUM_SUC = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` (SUC n) (SUC m)) f = msum (`..` n m) (o f SUC)
  #|thm MSUM_BIJECTION = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ p : 'A -> 'A, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ y : 'A, IN y s ==> (∃! x : 'A, IN x s ∧ p x = y)) ==> msum s f = msum s (o f p)
  #|thm MSUM_PARTIAL_SUC = |- ∀ f : num -> real, ∀ g : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) (λ k : num, `%%` (f k) (matrix_sub (g (k + 1)) (g k))) = COND (m <= n) (matrix_sub (matrix_sub (`%%` (f (n + 1)) (g (n + 1))) (`%%` (f m) (g m))) (msum (`..` m n) (λ k : num, `%%` (real_sub (f (k + 1)) (f k)) (g (k + 1))))) (mat['M, 'N] 0)
  #|thm MSUM_PARTIAL_PRE = |- ∀ f : num -> real, ∀ g : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) (λ k : num, `%%` (f k) (matrix_sub (g k) (g (k - 1)))) = COND (m <= n) (matrix_sub (matrix_sub (`%%` (f (n + 1)) (g n)) (`%%` (f m) (g (m - 1)))) (msum (`..` m n) (λ k : num, `%%` (real_sub (f (k + 1)) (f k)) (g k)))) (mat['M, 'N] 0)
  #|thm MSUM_COMBINE_L = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n p : num, 0 < n ∧ m <= n ∧ n <= p + 1 ==> matrix_add (msum (`..` m (n - 1)) f) (msum (`..` n p) f) = msum (`..` m p) f
  #|thm MSUM_COMBINE_R = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n p : num, m <= n + 1 ∧ n <= p ==> matrix_add (msum (`..` m n) f) (msum (`..` (n + 1) p) f) = msum (`..` m p) f
  #|thm MSUM_INJECTION = |- ∀ f : 'A -> cart(cart(real, 'M), 'N), ∀ p : 'A -> 'A, ∀ s : 'A -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> msum s (o f p) = msum s f
  #|thm MSUM_SWAP = |- ∀ f : 'A -> 'B -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> msum s (λ i : 'A, msum t (f i)) = msum t (λ j : 'B, msum s (λ i : 'A, f i j))
  #|thm MSUM_SWAP_NUMSEG = |- ∀ a b c d : num, ∀ f : num -> num -> cart(cart(real, 'M), 'N), msum (`..` a b) (λ i : num, msum (`..` c d) (f i)) = msum (`..` c d) (λ j : num, msum (`..` a b) (λ i : num, f i j))
  #|thm MSUM_ADD_GEN = |- ∀ f g : 'A -> cart(cart(real, 'M), 'N), ∀ s : 'A -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = mat['M, 'N] 0)) x)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬(g x = mat['M, 'N] 0)) x)) ==> msum s (λ x : 'A, matrix_add (f x) (g x)) = matrix_add (msum s f) (msum s g)
  #|thm MSUM_CASES_1 = [y : cart(cart(real, 'M), 'N), f : 'A -> cart(cart(real, 'M), 'N)] |- ∀ s : 'A -> bool, ∀ a : 'A, FINITE s ∧ IN a s ==> msum s (λ x : 'A, COND (x = a) y (f x)) = matrix_add (msum s f) (matrix_sub y (f a))
  #|thm MSUM_SING_NUMSEG = [f : num -> cart(cart(real, 'M), 'N), n : num] |- msum (`..` n n) f = f n
  #|thm MSUM_1 = [f : num -> cart(cart(real, 'M), 'N)] |- msum (`..` 1 1) f = f 1
  #|thm MSUM_2 = |- ∀ t : num -> cart(cart(real, 'M), 'N), msum (`..` 1 2) t = matrix_add (t 1) (t 2)
  #|thm MSUM_3 = |- ∀ t : num -> cart(cart(real, 'M), 'N), msum (`..` 1 3) t = matrix_add (t 1) (matrix_add (t 2) (t 3))
  #|thm MSUM_4 = |- ∀ t : num -> cart(cart(real, 'M), 'N), msum (`..` 1 4) t = matrix_add (t 1) (matrix_add (t 2) (matrix_add (t 3) (t 4)))
  #|thm MSUM_PAIR = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` (2 * m) (2 * n + 1)) f = msum (`..` m n) (λ i : num, matrix_add (f (2 * i)) (f (2 * i + 1)))
  #|thm MSUM_PAIR_0 = |- ∀ f : num -> cart(cart(real, 'M), 'N), ∀ n : num, msum (`..` 0 (2 * n + 1)) f = msum (`..` 0 n) (λ i : num, matrix_add (f (2 * i)) (f (2 * i + 1)))
  #|thm MSUM_REFLECT = |- ∀ x : num -> cart(cart(real, 'M), 'N), ∀ m n : num, msum (`..` m n) x = COND (n < m) (mat['M, 'N] 0) (msum (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|
  #|state pair_def matrix_norm
  #|state pair_def msum

///|
fn init {
  @theory.register_interface("Multivariate/msum", theory_interface)
}
