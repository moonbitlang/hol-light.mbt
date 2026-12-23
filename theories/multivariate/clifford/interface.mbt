// Checked-in human-readable theory interface for Multivariate/clifford.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/clifford`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/clifford"
  #|
  #|type multivector/1
  #|
  #|const mk_multivector : (num -> bool) -> multivector('N)
  #|const dest_multivector : multivector('N) -> num -> bool
  #|const setcode : (num -> bool) -> num
  #|const codeset : num -> num -> bool
  #|const `$$` : cart(real, multivector('N)) -> (num -> bool) -> real
  #|const lambdas : ((num -> bool) -> real) -> cart(real, multivector('N))
  #|const mbasis : (num -> bool) -> cart(real, multivector('?1))
  #|const multivec : cart(real, 'N) -> cart(real, multivector('N))
  #|const multivector : num -> cart(real, multivector('N)) -> bool
  #|const grade : num -> cart(real, multivector('N)) -> cart(real, multivector('N))
  #|const Product : ((num -> bool) -> (num -> bool) -> real) -> ((num -> bool) -> (num -> bool) -> num -> bool) -> cart(real, multivector('N)) -> cart(real, multivector('N)) -> cart(real, multivector('N))
  #|const geom_mul : cart(real, multivector('N)) -> cart(real, multivector('N)) -> cart(real, multivector('N))
  #|const outer : cart(real, multivector('N)) -> cart(real, multivector('N)) -> cart(real, multivector('N))
  #|const inner : cart(real, multivector('N)) -> cart(real, multivector('N)) -> cart(real, multivector('N))
  #|const seqiterate : ('?1 -> '?1 -> '?1) -> (num -> bool) -> (num -> '?1) -> '?1
  #|const outermorphism : (cart(real, 'N) -> cart(real, 'P)) -> cart(real, multivector('N)) -> cart(real, multivector('P))
  #|const reversion : cart(real, multivector('N)) -> cart(real, multivector('N))
  #|
  #|def setcode = (λ _v1 : num -> bool, 1 + binarysum (IMAGE PRE _v1))
  #|def codeset = (λ _v1 : num, IMAGE SUC (bitset (_v1 - 1)))
  #|def `$$`['N] = (λ _v1 : cart(real, multivector('N)), λ _v2 : num -> bool, `$` _v1 (setcode _v2))
  #|def lambdas['N] = (λ _v1 : (num -> bool) -> real, lambda[real, multivector('N)] (λ i : num, _v1 (codeset i)))
  #|def mbasis['?1] = (λ _v1 : num -> bool, lambdas['?1] (λ s : num -> bool, COND (_v1 = s) (real_of_num 1) (real_of_num 0)))
  #|def multivec['N] = (λ _v1 : cart(real, 'N), vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (`$` _v1 i) (mbasis['N] (INSERT i EMPTY[num]))))
  #|def multivector['N] = (λ _v1 : num, λ _v2 : cart(real, multivector('N)), ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ ¬(`$$` _v2 s = real_of_num 0) ==> HAS_SIZE s _v1)
  #|def grade['N] = (λ _v1 : num, λ _v2 : cart(real, multivector('N)), lambdas['N] (λ s : num -> bool, COND (HAS_SIZE s _v1) (`$$` _v2 s) (real_of_num 0)))
  #|def Product['N] = (λ _v1 : (num -> bool) -> (num -> bool) -> real, λ _v2 : (num -> bool) -> (num -> bool) -> num -> bool, λ _v3 _v4 : cart(real, multivector('N)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ s : num -> bool, vsum (GSPEC (λ `GEN%PVAR%2` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ t : num -> bool, `%` (real_mul (`$$` _v3 s) (real_mul (`$$` _v4 t) (_v1 s t))) (mbasis['N] (_v2 s t)))))
  #|def geom_mul['N] = (λ _v1 _v2 : cart(real, multivector('N)), Product (λ s t : num -> bool, real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) _v1 _v2)
  #|def outer['N] = (λ _v1 _v2 : cart(real, multivector('N)), Product (λ s t : num -> bool, COND (¬(INTER s t = EMPTY[num])) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) _v1 _v2)
  #|def inner['N] = (λ _v1 _v2 : cart(real, multivector('N)), Product (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬(DIFF s t = EMPTY[num] ∧ ¬(DIFF t s = EMPTY[num]))) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) _v1 _v2)
  #|def seqiterate['?1] = `@` (λ h : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ('?1 -> '?1 -> '?1) -> (num -> bool) -> (num -> '?1) -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ s : num -> bool, h _v1 op s f = COND (INFINITE s ∨ s = EMPTY[num]) (neutral op) (LET (λ i : num, LET_END (COND (s = INSERT i EMPTY[num]) (f i) (op (f i) (h _v1 op (DELETE s i) f)))) (minimal (λ x : num, IN x s)))) (115, 101, 113, 105, 116, 101, 114, 97, 116, 101)
  #|def outermorphism['N, 'P] = (λ _v1 : cart(real, 'N) -> cart(real, 'P), λ _v2 : cart(real, multivector('N)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ s : num -> bool, `%` (`$$` _v2 s) (seqiterate outer['P] s (o multivec['P] (o _v1 basis['N])))))
  #|def reversion['N] = (λ _v1 : cart(real, multivector('N)), lambdas['N] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (`$$` _v1 s)))
  #|
  #|thm CARD_UNION_LEMMA = [s : '?1 -> bool, t : '?1 -> bool, u : '?1 -> bool, v : '?1 -> bool] |- FINITE s ∧ FINITE t ∧ FINITE u ∧ FINITE v ∧ INTER s t = EMPTY['?1] ∧ INTER u v = EMPTY['?1] ∧ UNION s t = UNION u v ==> CARD s + CARD t = CARD u + CARD v
  #|thm CARD_DIFF_INTER = |- ∀ s t : '?1 -> bool, FINITE s ==> CARD s = CARD (DIFF s t) + CARD (INTER s t)
  #|thm CARD_ADD_SYMDIFF_INTER = |- ∀ s t : 'A -> bool, FINITE s ∧ FINITE t ==> CARD s + CARD t = CARD (UNION (DIFF s t) (DIFF t s)) + 2 * CARD (INTER s t)
  #|thm SYMDIFF_PARITY_LEMMA = |- ∀ s t u : '?1 -> bool, FINITE s ∧ FINITE t ∧ UNION (DIFF s t) (DIFF t s) = u ==> (EVEN (CARD u) <=> EVEN (CARD s) <=> EVEN (CARD t))
  #|thm FINITE_CART_SUBSET_LEMMA = |- ∀ P : num -> num -> bool, ∀ m n : num, FINITE (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 m) ∧ IN j (`..` 1 n) ∧ P i j) (i, j)))
  #|thm multivector_tybij_th = |- ∃ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N]))
  #|thm multivector_tybij = |- (∀ a : multivector('N), mk_multivector['N] (dest_multivector a) = a) ∧ (∀ r : num -> bool, SUBSET r (`..` 1 (dimindex UNIV['N])) <=> dest_multivector (mk_multivector['N] r) = r)
  #|thm MULTIVECTOR_IMAGE = |- UNIV[multivector('N)] = IMAGE mk_multivector['N] (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s))
  #|thm HAS_SIZE_MULTIVECTOR = |- HAS_SIZE UNIV[multivector('N)] (EXP 2 (dimindex UNIV['N]))
  #|thm FINITE_MULTIVECTOR = |- FINITE UNIV[multivector('N)]
  #|thm DIMINDEX_MULTIVECTOR = |- dimindex UNIV[multivector('N)] = EXP 2 (dimindex UNIV['N])
  #|thm DEST_MK_MULTIVECTOR = |- ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> dest_multivector (mk_multivector['N] s) = s
  #|thm FORALL_MULTIVECTOR = [P : multivector('N) -> bool] |- (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> P (mk_multivector['N] s)) <=> (∀ m : multivector('N), P m)
  #|thm setcode = |- ∀ s : num -> bool, setcode s = 1 + binarysum (IMAGE PRE s)
  #|thm codeset = |- ∀ n : num, codeset n = IMAGE SUC (bitset (n - 1))
  #|thm CODESET_SETCODE_BIJECTIONS = [n : num] |- (∀ i : num, IN i (`..` 1 (EXP 2 n)) ==> SUBSET (codeset i) (`..` 1 n) ∧ setcode (codeset i) = i) ∧ (∀ s : num -> bool, SUBSET s (`..` 1 n) ==> IN (setcode s) (`..` 1 (EXP 2 n)) ∧ codeset (setcode s) = s)
  #|thm FORALL_SETCODE = [n : num, P : num -> bool] |- (∀ s : num -> bool, SUBSET s (`..` 1 n) ==> P (setcode s)) <=> (∀ i : num, IN i (`..` 1 (EXP 2 n)) ==> P i)
  #|thm SETCODE_BOUNDS = |- ∀ s : num -> bool, ∀ n : num, SUBSET s (`..` 1 n) ==> IN (setcode s) (`..` 1 (EXP 2 n))
  #|thm sindex = |- ∀ x : cart(real, multivector('N)), ∀ s : num -> bool, `$$` x s = `$` x (setcode s)
  #|thm lambdas = |- ∀ g : (num -> bool) -> real, lambdas['N] g = lambda[real, multivector('N)] (λ i : num, g (codeset i))
  #|thm MULTIVECTOR_EQ = |- ∀ x y : cart(real, multivector('N)), x = y <=> (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` x s = `$$` y s)
  #|thm MULTIVECTOR_BETA = [g : (num -> bool) -> real] |- ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (lambdas['N] g) s = g s
  #|thm MULTIVECTOR_UNIQUE = |- ∀ m : cart(real, multivector('N)), ∀ g : (num -> bool) -> real, (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` m s = g s) ==> lambdas['N] g = m
  #|thm MULTIVECTOR_ETA = [m : cart(real, multivector('?1))] |- lambdas['?1] (λ s : num -> bool, `$$` m s) = m
  #|thm MULTIVECTOR_ADD_COMPONENT = |- ∀ x y : cart(real, multivector('N)), ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (vector_add x y) s = real_add (`$$` x s) (`$$` y s)
  #|thm MULTIVECTOR_MUL_COMPONENT = |- ∀ c : real, ∀ x : cart(real, multivector('N)), ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (`%` c x) s = real_mul c (`$$` x s)
  #|thm MULTIVECTOR_VEC_COMPONENT = |- ∀ k : num, ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (vec[multivector('N)] k) s = real_of_num k
  #|thm MULTIVECTOR_VSUM_COMPONENT = |- ∀ f : 'A -> cart(real, multivector('N)), ∀ t : 'A -> bool, ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (vsum t f) s = sum t (λ x : 'A, `$$` (f x) s)
  #|thm MULTIVECTOR_VSUM = |- ∀ t : '?1 -> bool, ∀ f : '?1 -> cart(real, multivector('?2)), vsum t f = lambdas['?2] (λ s : num -> bool, sum t (λ x : '?1, `$$` (f x) s))
  #|thm mbasis = |- ∀ i : num -> bool, mbasis['?1] i = lambdas['?1] (λ s : num -> bool, COND (i = s) (real_of_num 1) (real_of_num 0))
  #|thm MBASIS_COMPONENT = |- ∀ s t : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> `$$` (mbasis['N] t) s = COND (s = t) (real_of_num 1) (real_of_num 0)
  #|thm MBASIS_EQ_0 = |- ∀ s : num -> bool, mbasis['N] s = vec[multivector('N)] 0 <=> ¬SUBSET s (`..` 1 (dimindex UNIV['N]))
  #|thm MBASIS_NONZERO = |- ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> ¬(mbasis['N] s = vec[multivector('N)] 0)
  #|thm MBASIS_EXPANSION = |- ∀ x : cart(real, multivector('N)), vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ s : num -> bool, `%` (`$$` x s) (mbasis['N] s)) = x
  #|thm SPAN_MBASIS = |- span (GSPEC (λ `GEN%PVAR%1` : cart(real, multivector('N)), ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) (mbasis['N] s))) = UNIV[cart(real, multivector('N))]
  #|thm LINEAR_EQ_MBASIS = |- ∀ f g : cart(real, multivector('M)) -> cart(real, 'N), ∀ s : '?1, linear f ∧ linear g ∧ (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['M])) ==> f (mbasis['M] s) = g (mbasis['M] s)) ==> f = g
  #|thm BILINEAR_EQ_MBASIS = |- ∀ f g : cart(real, multivector('M)) -> cart(real, multivector('N)) -> cart(real, 'P), ∀ s : '?1, bilinear f ∧ bilinear g ∧ (∀ s t : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['M])) ∧ SUBSET t (`..` 1 (dimindex UNIV['N])) ==> f (mbasis['M] s) (mbasis['N] t) = g (mbasis['M] s) (mbasis['N] t)) ==> f = g
  #|thm LINEAR_PROPERTY = |- ∀ P : cart(real, '?1) -> bool, P (vec['?1] 0) ∧ (∀ x y : cart(real, '?1), P x ∧ P y ==> P (vector_add x y)) ==> (∀ f : '?2 -> cart(real, '?1), ∀ s : '?2 -> bool, FINITE s ∧ (∀ i : '?2, IN i s ==> P (f i)) ==> P (vsum s f))
  #|thm MBASIS_EXTENSION = |- ∀ P : cart(real, multivector('N)) -> bool, (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ==> P (mbasis['N] s)) ∧ (∀ c : real, ∀ x : cart(real, multivector('N)), P x ==> P (`%` c x)) ∧ (∀ x y : cart(real, multivector('N)), P x ∧ P y ==> P (vector_add x y)) ==> (∀ x : cart(real, multivector('N)), P x)
  #|thm multivec = |- ∀ x : cart(real, 'N), multivec x = vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (`$` x i) (mbasis['N] (INSERT i EMPTY[num])))
  #|thm multivector = |- ∀ p : cart(real, multivector('N)), ∀ k : num, multivector k p <=> (∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ ¬(`$$` p s = real_of_num 0) ==> HAS_SIZE s k)
  #|thm grade = |- ∀ k : num, ∀ p : cart(real, multivector('N)), grade k p = lambdas['N] (λ s : num -> bool, COND (HAS_SIZE s k) (`$$` p s) (real_of_num 0))
  #|thm MULTIVECTOR_GRADE = |- ∀ k : num, ∀ x : cart(real, multivector('?1)), multivector k (grade k x)
  #|thm GRADE_ADD = |- ∀ x y : cart(real, multivector('?1)), ∀ k : num, grade k (vector_add x y) = vector_add (grade k x) (grade k y)
  #|thm GRADE_CMUL = |- ∀ c : real, ∀ x : cart(real, multivector('?1)), ∀ k : num, grade k (`%` c x) = `%` c (grade k x)
  #|thm Product_DEF = |- ∀ x y : cart(real, multivector('N)), ∀ mult : (num -> bool) -> (num -> bool) -> real, ∀ op : (num -> bool) -> (num -> bool) -> num -> bool, Product mult op x y = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ s : num -> bool, vsum (GSPEC (λ `GEN%PVAR%2` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%2` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ t : num -> bool, `%` (real_mul (`$$` x s) (real_mul (`$$` y t) (mult s t))) (mbasis['N] (op s t))))
  #|thm BILINEAR_PRODUCT = |- ∀ mult : (num -> bool) -> (num -> bool) -> real, ∀ op : (num -> bool) -> (num -> bool) -> num -> bool, bilinear (Product['?1] mult op)
  #|thm PRODUCT_LADD = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x y z : cart(real, multivector('?1)), Product mult op (vector_add x y) z = vector_add (Product mult op x z) (Product mult op y z)
  #|thm PRODUCT_RADD = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x y z : cart(real, multivector('?1)), Product mult op x (vector_add y z) = vector_add (Product mult op x y) (Product mult op x z)
  #|thm PRODUCT_LMUL = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), Product mult op (`%` c x) y = `%` c (Product mult op x y)
  #|thm PRODUCT_RMUL = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), Product mult op x (`%` c y) = `%` c (Product mult op x y)
  #|thm PRODUCT_LNEG = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x y : cart(real, multivector('?1)), Product mult op (vector_neg x) y = vector_neg (Product mult op x y)
  #|thm PRODUCT_RNEG = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x y : cart(real, multivector('?1)), Product mult op x (vector_neg y) = vector_neg (Product mult op x y)
  #|thm PRODUCT_LZERO = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x : cart(real, multivector('?1)), Product mult op (vec[multivector('?1)] 0) x = vec[multivector('?1)] 0
  #|thm PRODUCT_RZERO = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ x : cart(real, multivector('?1)), Product mult op x (vec[multivector('?1)] 0) = vec[multivector('?1)] 0
  #|thm PRODUCT_ASSOCIATIVE = |- ∀ op : (num -> bool) -> (num -> bool) -> num -> bool, ∀ mult : (num -> bool) -> (num -> bool) -> real, (∀ s t : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ SUBSET t (`..` 1 (dimindex UNIV['N])) ==> SUBSET (op s t) (`..` 1 (dimindex UNIV['N]))) ∧ (∀ s t u : num -> bool, op s (op t u) = op (op s t) u) ∧ (∀ s t u : num -> bool, real_mul (mult t u) (mult s (op t u)) = real_mul (mult s t) (mult (op s t) u)) ==> (∀ x y z : cart(real, multivector('N)), Product mult op x (Product mult op y z) = Product mult op (Product mult op x y) z)
  #|thm geom_mul = |- ∀ x y : cart(real, multivector('N)), geom_mul x y = Product (λ s t : num -> bool, real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) x y
  #|thm BILINEAR_GEOM = |- bilinear geom_mul['?1]
  #|thm GEOM_LADD = |- ∀ x y z : cart(real, multivector('?1)), geom_mul (vector_add x y) z = vector_add (geom_mul x z) (geom_mul y z)
  #|thm GEOM_RADD = |- ∀ x y z : cart(real, multivector('?1)), geom_mul x (vector_add y z) = vector_add (geom_mul x y) (geom_mul x z)
  #|thm GEOM_LMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), geom_mul (`%` c x) y = `%` c (geom_mul x y)
  #|thm GEOM_RMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), geom_mul x (`%` c y) = `%` c (geom_mul x y)
  #|thm GEOM_LNEG = |- ∀ x y : cart(real, multivector('?1)), geom_mul (vector_neg x) y = vector_neg (geom_mul x y)
  #|thm GEOM_RNEG = |- ∀ x y : cart(real, multivector('?1)), geom_mul x (vector_neg y) = vector_neg (geom_mul x y)
  #|thm GEOM_LZERO = |- ∀ x : cart(real, multivector('?1)), geom_mul (vec[multivector('?1)] 0) x = vec[multivector('?1)] 0
  #|thm GEOM_RZERO = |- ∀ x : cart(real, multivector('?1)), geom_mul x (vec[multivector('?1)] 0) = vec[multivector('?1)] 0
  #|thm GEOM_ASSOC = |- ∀ x y z : cart(real, multivector('N)), geom_mul x (geom_mul y z) = geom_mul (geom_mul x y) z
  #|thm outer = |- ∀ x y : cart(real, multivector('N)), outer x y = Product (λ s t : num -> bool, COND (¬(INTER s t = EMPTY[num])) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) x y
  #|thm OUTER = |- ∀ x y : cart(real, multivector('N)), outer x y = Product (λ s t : num -> bool, COND (¬(INTER s t = EMPTY[num])) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) UNION[num] x y
  #|thm BILINEAR_OUTER = |- bilinear outer['?1]
  #|thm OUTER_LADD = |- ∀ x y z : cart(real, multivector('?1)), outer (vector_add x y) z = vector_add (outer x z) (outer y z)
  #|thm OUTER_RADD = |- ∀ x y z : cart(real, multivector('?1)), outer x (vector_add y z) = vector_add (outer x y) (outer x z)
  #|thm OUTER_LMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), outer (`%` c x) y = `%` c (outer x y)
  #|thm OUTER_RMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), outer x (`%` c y) = `%` c (outer x y)
  #|thm OUTER_LNEG = |- ∀ x y : cart(real, multivector('?1)), outer (vector_neg x) y = vector_neg (outer x y)
  #|thm OUTER_RNEG = |- ∀ x y : cart(real, multivector('?1)), outer x (vector_neg y) = vector_neg (outer x y)
  #|thm OUTER_LZERO = |- ∀ x : cart(real, multivector('?1)), outer (vec[multivector('?1)] 0) x = vec[multivector('?1)] 0
  #|thm OUTER_RZERO = |- ∀ x : cart(real, multivector('?1)), outer x (vec[multivector('?1)] 0) = vec[multivector('?1)] 0
  #|thm OUTER_ASSOC = |- ∀ x y z : cart(real, multivector('N)), outer x (outer y z) = outer (outer x y) z
  #|thm inner = |- ∀ x y : cart(real, multivector('N)), inner x y = Product (λ s t : num -> bool, COND (s = EMPTY[num] ∨ t = EMPTY[num] ∨ ¬(DIFF s t = EMPTY[num] ∧ ¬(DIFF t s = EMPTY[num]))) (real_of_num 0) (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ IN i s ∧ IN j t ∧ i > j) (i, j)))))) (λ s t : num -> bool, UNION (DIFF s t) (DIFF t s)) x y
  #|thm BILINEAR_INNER = |- bilinear inner['?1]
  #|thm INNER_LADD = |- ∀ x y z : cart(real, multivector('?1)), inner (vector_add x y) z = vector_add (inner x z) (inner y z)
  #|thm INNER_RADD = |- ∀ x y z : cart(real, multivector('?1)), inner x (vector_add y z) = vector_add (inner x y) (inner x z)
  #|thm INNER_LMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), inner (`%` c x) y = `%` c (inner x y)
  #|thm INNER_RMUL = |- ∀ c : real, ∀ x y : cart(real, multivector('?1)), inner x (`%` c y) = `%` c (inner x y)
  #|thm INNER_LNEG = |- ∀ x y : cart(real, multivector('?1)), inner (vector_neg x) y = vector_neg (inner x y)
  #|thm INNER_RNEG = |- ∀ x y : cart(real, multivector('?1)), inner x (vector_neg y) = vector_neg (inner x y)
  #|thm INNER_LZERO = |- ∀ x : cart(real, multivector('?1)), inner (vec[multivector('?1)] 0) x = vec[multivector('?1)] 0
  #|thm INNER_RZERO = |- ∀ x : cart(real, multivector('?1)), inner x (vec[multivector('?1)] 0) = vec[multivector('?1)] 0
  #|thm PRODUCT_MBASIS = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ s t : num -> bool, Product mult op (mbasis['N] s) (mbasis['N] t) = COND (SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ SUBSET t (`..` 1 (dimindex UNIV['N]))) (`%` (mult s t) (mbasis['N] (op s t))) (vec[multivector('N)] 0)
  #|thm PRODUCT_MBASIS_SING = [mult : (num -> bool) -> (num -> bool) -> real, op : (num -> bool) -> (num -> bool) -> num -> bool] |- ∀ i j : num, Product mult op (mbasis['N] (INSERT i EMPTY[num])) (mbasis['N] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N]))) (`%` (mult (INSERT i EMPTY[num]) (INSERT j EMPTY[num])) (mbasis['N] (op (INSERT i EMPTY[num]) (INSERT j EMPTY[num])))) (vec[multivector('N)] 0)
  #|thm GEOM_MBASIS = |- ∀ s t : num -> bool, geom_mul (mbasis['N] s) (mbasis['N] t) = COND (SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ SUBSET t (`..` 1 (dimindex UNIV['N]))) (`%` (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j t ∧ i > j) (i, j))))) (mbasis['N] (UNION (DIFF s t) (DIFF t s)))) (vec[multivector('N)] 0)
  #|thm GEOM_MBASIS_SING = |- ∀ i j : num, geom_mul (mbasis['N] (INSERT i EMPTY[num])) (mbasis['N] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N]))) (COND (i = j) (mbasis['N] EMPTY[num]) (COND (i < j) (mbasis['N] (INSERT i (INSERT j EMPTY[num]))) (vector_neg (mbasis['N] (INSERT i (INSERT j EMPTY[num])))))) (vec[multivector('N)] 0)
  #|thm OUTER_MBASIS = |- ∀ s t : num -> bool, outer (mbasis['N] s) (mbasis['N] t) = COND (SUBSET s (`..` 1 (dimindex UNIV['N])) ∧ SUBSET t (`..` 1 (dimindex UNIV['N])) ∧ INTER s t = EMPTY[num]) (`%` (real_pow (real_neg (real_of_num 1)) (CARD (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j t ∧ i > j) (i, j))))) (mbasis['N] (UNION s t))) (vec[multivector('N)] 0)
  #|thm OUTER_MBASIS_SING = |- ∀ i j : num, outer (mbasis['N] (INSERT i EMPTY[num])) (mbasis['N] (INSERT j EMPTY[num])) = COND (IN i (`..` 1 (dimindex UNIV['N])) ∧ IN j (`..` 1 (dimindex UNIV['N])) ∧ ¬(i = j)) (COND (i < j) (mbasis['N] (INSERT i (INSERT j EMPTY[num]))) (vector_neg (mbasis['N] (INSERT i (INSERT j EMPTY[num]))))) (vec[multivector('N)] 0)
  #|thm OUTER_MBASIS_SKEWSYM = |- ∀ i j : num, outer (mbasis['?1] (INSERT i EMPTY[num])) (mbasis['?1] (INSERT j EMPTY[num])) = vector_neg (outer (mbasis['?1] (INSERT j EMPTY[num])) (mbasis['?1] (INSERT i EMPTY[num])))
  #|thm OUTER_MBASIS_REFL = |- ∀ i : num, outer (mbasis['?1] (INSERT i EMPTY[num])) (mbasis['?1] (INSERT i EMPTY[num])) = vec[multivector('?1)] 0
  #|thm OUTER_MBASIS_LSCALAR = |- ∀ x : cart(real, multivector('?1)), outer (mbasis['?1] EMPTY[num]) x = x
  #|thm OUTER_MBASIS_RSCALAR = |- ∀ x : cart(real, multivector('?1)), outer x (mbasis['?1] EMPTY[num]) = x
  #|thm MBASIS_SPLIT = |- ∀ a : num, ∀ s : num -> bool, (∀ x : num, IN x s ==> a < x) ==> mbasis['?1] (INSERT a s) = outer (mbasis['?1] (INSERT a EMPTY[num])) (mbasis['?1] s)
  #|thm OUTER_ACI = |- (∀ x y z : cart(real, multivector('?1)), outer (outer x y) z = outer x (outer y z)) ∧ (∀ i j : num, i > j ==> outer (mbasis['?2] (INSERT i EMPTY[num])) (mbasis['?2] (INSERT j EMPTY[num])) = `%` (real_neg (real_of_num 1)) (outer (mbasis['?2] (INSERT j EMPTY[num])) (mbasis['?2] (INSERT i EMPTY[num])))) ∧ (∀ i j : num, ∀ x : cart(real, multivector('?3)), i > j ==> outer (mbasis['?3] (INSERT i EMPTY[num])) (outer (mbasis['?3] (INSERT j EMPTY[num])) x) = `%` (real_neg (real_of_num 1)) (outer (mbasis['?3] (INSERT j EMPTY[num])) (outer (mbasis['?3] (INSERT i EMPTY[num])) x))) ∧ (∀ i : num, outer (mbasis['?4] (INSERT i EMPTY[num])) (mbasis['?4] (INSERT i EMPTY[num])) = vec[multivector('?4)] 0) ∧ (∀ i : num, ∀ x : cart(real, multivector('?5)), outer (mbasis['?5] (INSERT i EMPTY[num])) (outer (mbasis['?5] (INSERT i EMPTY[num])) x) = vec[multivector('?5)] 0) ∧ (∀ x : cart(real, multivector('?6)), outer (mbasis['?6] EMPTY[num]) x = x) ∧ (∀ x : cart(real, multivector('?7)), outer x (mbasis['?7] EMPTY[num]) = x)
  #|thm seqiterate_EXISTS = |- ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∃ h : (num -> bool) -> '?1, ∀ s : num -> bool, h s = COND (INFINITE s ∨ s = EMPTY[num]) (neutral op) (LET (λ i : num, LET_END (COND (s = INSERT i EMPTY[num]) (f i) (op (f i) (h (DELETE s i))))) (minimal (λ x : num, IN x s)))
  #|thm EXISTS_SWAP = |- ∀ P : ('B -> 'A -> 'C) -> bool, (∃ f : 'B -> 'A -> 'C, P f) <=> (∃ f : 'A -> 'B -> 'C, P (λ b : 'B, λ a : 'A, f a b))
  #|thm seqiterate = |- ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ s : num -> bool, seqiterate op s f = COND (INFINITE s ∨ s = EMPTY[num]) (neutral op) (LET (λ i : num, LET_END (COND (s = INSERT i EMPTY[num]) (f i) (op (f i) (seqiterate op (DELETE s i) f)))) (minimal (λ x : num, IN x s)))
  #|thm MINIMAL_IN_INSERT = |- ∀ s : num -> bool, ∀ i : num, (∀ j : num, IN j s ==> i < j) ==> minimal (λ j : num, IN j (INSERT i s)) = i
  #|thm SEQITERATE_CLAUSES = |- (∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, seqiterate op EMPTY[num] f = neutral op) ∧ (∀ op : '?2 -> '?2 -> '?2, ∀ f : num -> '?2, ∀ i : num, seqiterate op (INSERT i EMPTY[num]) f = f i) ∧ (∀ op : '?3 -> '?3 -> '?3, ∀ f : num -> '?3, ∀ i : num, ∀ s : num -> bool, FINITE s ∧ ¬(s = EMPTY[num]) ∧ (∀ j : num, IN j s ==> i < j) ==> seqiterate op (INSERT i s) f = op (f i) (seqiterate op s f))
  #|thm SEQITERATE_ITERATE = |- ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ s : num -> bool, monoidal op ∧ FINITE s ==> seqiterate op s f = iterate op s f
  #|thm outermorphism = |- ∀ x : cart(real, multivector('N)), ∀ f : cart(real, 'N) -> cart(real, 'P), outermorphism f x = vsum (GSPEC (λ `GEN%PVAR%1` : num -> bool, ∃ s : num -> bool, SETSPEC `GEN%PVAR%1` (SUBSET s (`..` 1 (dimindex UNIV['N]))) s)) (λ s : num -> bool, `%` (`$$` x s) (seqiterate outer['P] s (o multivec['P] (o f basis['N]))))
  #|thm NEUTRAL_OUTER = |- neutral outer['?1] = mbasis['?1] EMPTY[num]
  #|thm OUTERMORPHISM_MBASIS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : num -> bool, SUBSET s (`..` 1 (dimindex UNIV['M])) ==> outermorphism f (mbasis['M] s) = seqiterate outer['N] s (o multivec['N] (o f basis['M]))
  #|thm OUTERMORPHISM_MBASIS_EMPTY = |- ∀ f : cart(real, '?1) -> cart(real, '?2), outermorphism f (mbasis['?1] EMPTY[num]) = mbasis['?2] EMPTY[num]
  #|thm reversion = |- ∀ x : cart(real, multivector('N)), reversion x = lambdas['N] (λ s : num -> bool, real_mul (real_pow (real_neg (real_of_num 1)) (DIV (CARD s * (CARD s - 1)) 2)) (`$$` x s))
  #|
  #|state pair_def setcode
  #|state pair_def codeset
  #|state pair_def sindex
  #|state pair_def lambdas
  #|state pair_def mbasis
  #|state pair_def multivec
  #|state pair_def multivector
  #|state pair_def grade
  #|state pair_def Product_DEF
  #|state pair_def geom_mul
  #|state pair_def outer
  #|state pair_def inner
  #|state pair_def (|- seqiterate['?1] = `@` (λ h : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ('?1 -> '?1 -> '?1) -> (num -> bool) -> (num -> '?1) -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ s : num -> bool, h _v1 op s f = COND (INFINITE s ∨ s = EMPTY[num]) (neutral op) (LET (λ i : num, LET_END (COND (s = INSERT i EMPTY[num]) (f i) (op (f i) (h _v1 op (DELETE s i) f)))) (minimal (λ x : num, IN x s)))) (115, 101, 113, 105, 116, 101, 114, 97, 116, 101))
  #|state pair_def outermorphism
  #|state pair_def reversion
  #|state spec ["seqiterate"] (|- ∃ h : ('?1 -> '?1 -> '?1) -> (num -> bool) -> (num -> '?1) -> '?1, ∀ op : '?1 -> '?1 -> '?1, ∀ f : num -> '?1, ∀ s : num -> bool, h op s f = COND (INFINITE s ∨ s = EMPTY[num]) (neutral op) (LET (λ i : num, LET_END (COND (s = INSERT i EMPTY[num]) (f i) (op (f i) (h op (DELETE s i) f)))) (minimal (λ x : num, IN x s)))) => seqiterate
  #|state tydef ("multivector", "mk_multivector", "dest_multivector") multivector_tybij_th multivector_tybij

///|
fn init {
  @theory.register_interface("Multivariate/clifford", theory_interface)
}
