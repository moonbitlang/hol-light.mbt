// Checked-in human-readable theory interface for Multivariate/cvectors.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/cvectors`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/cvectors"
  #|
  #|const real_of_complex : cart(real, tybit0(`1`)) -> real
  #|const vector_const : 'A -> cart('A, 'N)
  #|const vector_map : ('A -> 'B) -> cart('A, 'N) -> cart('B, 'N)
  #|const vector_map2 : ('A -> 'B -> 'C) -> cart('A, 'N) -> cart('B, 'N) -> cart('C, 'N)
  #|const vector_map3 : ('A -> 'B -> 'C -> 'D) -> cart('A, 'N) -> cart('B, 'N) -> cart('C, 'N) -> cart('D, 'N)
  #|const vector_zip : cart('A, 'N) -> cart('B, 'N) -> cart(prod('A, 'B), 'N)
  #|const vector_unzip : cart(prod('A, 'B), 'N) -> prod(cart('A, 'N), cart('B, 'N))
  #|const cvector_zero : cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_neg : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_add : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_sub : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_mul : cart(real, tybit0(`1`)) -> cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const clinear : (cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N)) -> bool
  #|const cvector_re : cart(cart(real, tybit0(`1`)), 'N) -> cart(real, 'N)
  #|const cvector_im : cart(cart(real, tybit0(`1`)), 'N) -> cart(real, 'N)
  #|const vector_to_cvector : cart(real, 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_flatten : cart(cart(real, tybit0(`1`)), 'N) -> cart(real, finite_sum('N, 'N))
  #|const complex_vector : prod(cart(real, 'N), cart(real, 'N)) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_unflatten : cart(real, finite_sum('N, 'N)) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const cvector_cnj : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const ccross : cart(cart(real, tybit0(`1`)), tybit1(`1`)) -> cart(cart(real, tybit0(`1`)), tybit1(`1`)) -> cart(cart(real, tybit0(`1`)), tybit1(`1`))
  #|const cdot : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N) -> cart(real, tybit0(`1`))
  #|const cnorm2 : cart(cart(real, tybit0(`1`)), 'N) -> real
  #|const cnorm : cart(cart(real, tybit0(`1`)), 'N) -> real
  #|const cunit : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const collinear_cvectors : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N) -> bool
  #|const corthogonal : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'N) -> bool
  #|const cvsum : ('A -> bool) -> ('A -> cart(cart(real, tybit0(`1`)), 'N)) -> cart(cart(real, tybit0(`1`)), 'N)
  #|const csummable : (num -> bool) -> (num -> cart(cart(real, tybit0(`1`)), 'N)) -> bool
  #|const cinfsum : (num -> bool) -> (num -> cart(cart(real, tybit0(`1`)), 'N)) -> cart(cart(real, tybit0(`1`)), 'N)
  #|
  #|def real_of_complex = (λ _v1 : cart(real, tybit0(`1`)), `@` (λ r : real, _v1 = Cx r))
  #|def vector_const['A, 'N] = (λ _v1 : 'A, lambda['A, 'N] (λ i : num, _v1))
  #|def vector_map['A, 'B, 'N] = (λ _v1 : 'A -> 'B, λ _v2 : cart('A, 'N), lambda['B, 'N] (λ i : num, _v1 (`$` _v2 i)))
  #|def vector_map2['A, 'B, 'C, 'N] = (λ _v1 : 'A -> 'B -> 'C, λ _v2 : cart('A, 'N), λ _v3 : cart('B, 'N), lambda['C, 'N] (λ i : num, _v1 (`$` _v2 i) (`$` _v3 i)))
  #|def vector_map3['A, 'B, 'C, 'D, 'N] = (λ _v1 : 'A -> 'B -> 'C -> 'D, λ _v2 : cart('A, 'N), λ _v3 : cart('B, 'N), λ _v4 : cart('C, 'N), lambda['D, 'N] (λ i : num, _v1 (`$` _v2 i) (`$` _v3 i) (`$` _v4 i)))
  #|def vector_zip['A, 'N, 'B] = (λ _v1 : cart('A, 'N), λ _v2 : cart('B, 'N), lambda[prod('A, 'B), 'N] (λ i : num, (`$` _v1 i, `$` _v2 i)))
  #|def vector_unzip['A, 'B, 'N] = (λ _v1 : cart(prod('A, 'B), 'N), (vector_map FST['A, 'B] _v1, vector_map SND['A, 'B] _v1))
  #|def cvector_zero['N] = vector_const[cart(real, tybit0(`1`)), 'N] (Cx (real_of_num 0))
  #|def cvector_neg['N] = vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_neg[tybit0(`1`)]
  #|def cvector_add['N] = vector_map2[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_add[tybit0(`1`)]
  #|def cvector_sub['N] = vector_map2[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_sub[tybit0(`1`)]
  #|def cvector_mul['N] = (λ _v1 : cart(real, tybit0(`1`)), vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] (complex_mul _v1))
  #|def clinear['M, 'N] = (λ _v1 : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), (∀ x y : cart(cart(real, tybit0(`1`)), 'M), _v1 (cvector_add x y) = cvector_add (_v1 x) (_v1 y)) ∧ (∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'M), _v1 (cvector_mul c x) = cvector_mul c (_v1 x)))
  #|def cvector_re['N] = vector_map[cart(real, tybit0(`1`)), real, 'N] Re
  #|def cvector_im['N] = vector_map[cart(real, tybit0(`1`)), real, 'N] Im
  #|def vector_to_cvector['N] = vector_map[real, cart(real, tybit0(`1`)), 'N] Cx
  #|def cvector_flatten['N] = (λ _v1 : cart(cart(real, tybit0(`1`)), 'N), pastecart (cvector_re _v1) (cvector_im _v1))
  #|def complex_vector['N] = (λ _v1 : prod(cart(real, 'N), cart(real, 'N)), vector_map2 (λ x y : real, vector_add (Cx x) (complex_mul ii (Cx y))) (FST _v1) (SND _v1))
  #|def cvector_unflatten['N] = (λ _v1 : cart(real, finite_sum('N, 'N)), complex_vector (fstcart _v1, sndcart _v1))
  #|def cvector_cnj['N] = vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] cnj
  #|def ccross = (λ _v1 _v2 : cart(cart(real, tybit0(`1`)), tybit1(`1`)), vector[cart(real, tybit0(`1`)), tybit1(`1`)] (CONS (vector_sub (complex_mul (`$` _v1 2) (`$` _v2 3)) (complex_mul (`$` _v1 3) (`$` _v2 2))) (CONS (vector_sub (complex_mul (`$` _v1 3) (`$` _v2 1)) (complex_mul (`$` _v1 1) (`$` _v2 3))) (CONS (vector_sub (complex_mul (`$` _v1 1) (`$` _v2 2)) (complex_mul (`$` _v1 2) (`$` _v2 1))) NIL[cart(real, tybit0(`1`))]))))
  #|def cdot['N] = (λ _v1 _v2 : cart(cart(real, tybit0(`1`)), 'N), vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, complex_mul (`$` _v1 i) (cnj (`$` _v2 i))))
  #|def cnorm2['N] = (λ _v1 : cart(cart(real, tybit0(`1`)), 'N), real_of_complex (cdot _v1 _v1))
  #|def cnorm['N] = o sqrt cnorm2['N]
  #|def cunit['N] = (λ _v1 : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (complex_inv (Cx (cnorm _v1))) _v1)
  #|def collinear_cvectors['N] = (λ _v1 _v2 : cart(cart(real, tybit0(`1`)), 'N), ∃ a : cart(real, tybit0(`1`)), _v2 = cvector_mul a _v1 ∨ _v1 = cvector_mul a _v2)
  #|def corthogonal['N] = (λ _v1 _v2 : cart(cart(real, tybit0(`1`)), 'N), cdot _v1 _v2 = Cx (real_of_num 0))
  #|def cvsum['A, 'N] = (λ _v1 : 'A -> bool, λ _v2 : 'A -> cart(cart(real, tybit0(`1`)), 'N), lambda[cart(real, tybit0(`1`)), 'N] (λ i : num, vsum _v1 (λ x : 'A, `$` (_v2 x) i)))
  #|def csummable['N] = (λ _v1 : num -> bool, λ _v2 : num -> cart(cart(real, tybit0(`1`)), 'N), summable _v1 (o cvector_re['N] _v2) ∧ summable _v1 (o cvector_im['N] _v2))
  #|def cinfsum['N] = (λ _v1 : num -> bool, λ _v2 : num -> cart(cart(real, tybit0(`1`)), 'N), cvector_add (vector_to_cvector (infsum _v1 (λ x : num, cvector_re (_v2 x)))) (cvector_mul ii (vector_to_cvector (infsum _v1 (λ x : num, cvector_im (_v2 x))))))
  #|
  #|thm COMPONENT_LE_NORM_ALT = |- ∀ x : cart(real, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` x i) (vector_norm x)
  #|thm RE_IM_NORM = |- ∀ x : cart(real, tybit0(`1`)), real_le (Re x) (vector_norm x) ∧ real_le (Im x) (vector_norm x) ∧ real_le (real_abs (Re x)) (vector_norm x) ∧ real_le (real_abs (Im x)) (vector_norm x)
  #|thm RE_NORM = |- ∀ x : cart(real, tybit0(`1`)), real_le (Re x) (vector_norm x)
  #|thm IM_NORM = |- ∀ x : cart(real, tybit0(`1`)), real_le (Im x) (vector_norm x)
  #|thm ABS_RE_NORM = |- ∀ x : cart(real, tybit0(`1`)), real_le (real_abs (Re x)) (vector_norm x)
  #|thm ABS_IM_NORM = |- ∀ x : cart(real, tybit0(`1`)), real_le (real_abs (Im x)) (vector_norm x)
  #|thm NORM_RE = |- ∀ x : cart(real, tybit0(`1`)), real_le (real_of_num 0) (real_add (vector_norm x) (Re x)) ∧ real_le (real_of_num 0) (real_sub (vector_norm x) (Re x))
  #|thm NORM_RE_ADD = |- ∀ x : cart(real, tybit0(`1`)), real_le (real_of_num 0) (real_add (vector_norm x) (Re x))
  #|thm NORM_RE_SUB = |- ∀ x : cart(real, tybit0(`1`)), real_le (real_of_num 0) (real_sub (vector_norm x) (Re x))
  #|thm NORM2_ADD_REAL = |- ∀ x y : cart(real, tybit0(`1`)), real x ∧ real y ==> real_pow (vector_norm (vector_add x (complex_mul ii y))) 2 = real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2)
  #|thm COMPLEX_EQ_RCANCEL_IMP = |- ∀ x y z : cart(real, tybit0(`1`)), complex_mul x z = complex_mul y z ∧ ¬(x = y) ==> z = Cx (real_of_num 0)
  #|thm COMPLEX_BALANCE_DIV_MUL = |- ∀ x y z t : cart(real, tybit0(`1`)), ¬(z = Cx (real_of_num 0)) ==> (x = complex_mul (complex_div y z) t <=> complex_mul x z = complex_mul y t)
  #|thm CSQRT_MUL_LCX_LT = |- ∀ x : real, ∀ y : cart(real, tybit0(`1`)), real_lt (real_of_num 0) x ==> csqrt (complex_mul (Cx x) y) = complex_mul (Cx (sqrt x)) (csqrt y)
  #|thm CSQRT_MUL_LCX = |- ∀ x : real, ∀ y : cart(real, tybit0(`1`)), real_le (real_of_num 0) x ==> csqrt (complex_mul (Cx x) y) = complex_mul (Cx (sqrt x)) (csqrt y)
  #|thm REAL_ADD_POW_2 = |- ∀ x y : real, real_pow (real_add x y) 2 = real_add (real_pow x 2) (real_add (real_pow y 2) (real_mul (real_of_num 2) (real_mul x y)))
  #|thm COMPLEX_ADD_POW_2 = |- ∀ x y : cart(real, tybit0(`1`)), complex_pow (vector_add x y) 2 = vector_add (complex_pow x 2) (vector_add (complex_pow y 2) (complex_mul (Cx (real_of_num 2)) (complex_mul x y)))
  #|thm FINITE_INTER_ENUM = |- ∀ s : num -> bool, ∀ n : num, FINITE (INTER s (`..` 0 n))
  #|thm NORM_PASTECART_GE1 = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_le (vector_norm x) (vector_norm (pastecart x y))
  #|thm NORM_PASTECART_GE2 = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_le (vector_norm y) (vector_norm (pastecart x y))
  #|thm SUMS_PASTECART = |- ∀ s : num -> bool, ∀ f1 : num -> cart(real, 'N), ∀ f2 : num -> cart(real, 'M), ∀ l1 : cart(real, 'N), ∀ l2 : cart(real, 'M), sums f1 l1 s ∧ sums f2 l2 s <=> sums (λ x : num, pastecart (f1 x) (f2 x)) (pastecart l1 l2) s
  #|thm LINEAR_SUMS = |- ∀ s : num -> bool, ∀ f : num -> cart(real, '?1), ∀ l : cart(real, '?1), ∀ g : cart(real, '?1) -> cart(real, '?2), linear g ==> sums f l s ==> sums (o g f) (g l) s
  #|thm real_of_complex = |- ∀ c : cart(real, tybit0(`1`)), real_of_complex c = `@` (λ r : real, c = Cx r)
  #|thm REAL_OF_COMPLEX = |- ∀ c : cart(real, tybit0(`1`)), real c ==> Cx (real_of_complex c) = c
  #|thm REAL_OF_COMPLEX_RE = |- ∀ c : cart(real, tybit0(`1`)), real c ==> real_of_complex c = Re c
  #|thm REAL_OF_COMPLEX_CX = |- ∀ r : real, real_of_complex (Cx r) = r
  #|thm REAL_OF_COMPLEX_NORM = |- ∀ c : cart(real, tybit0(`1`)), real c ==> vector_norm c = real_abs (real_of_complex c)
  #|thm REAL_OF_COMPLEX_ADD = |- ∀ x y : cart(real, tybit0(`1`)), real x ∧ real y ==> real_of_complex (vector_add x y) = real_add (real_of_complex x) (real_of_complex y)
  #|thm REAL_MUL = |- ∀ x y : cart(real, tybit0(`1`)), real x ∧ real y ==> real (complex_mul x y)
  #|thm REAL_OF_COMPLEX_MUL = |- ∀ x y : cart(real, tybit0(`1`)), real x ∧ real y ==> real_of_complex (complex_mul x y) = real_mul (real_of_complex x) (real_of_complex y)
  #|thm REAL_OF_COMPLEX_0 = |- ∀ x : cart(real, tybit0(`1`)), real x ==> (real_of_complex x = real_of_num 0 <=> x = Cx (real_of_num 0))
  #|thm REAL_COMPLEX_ADD_CNJ = |- ∀ x : cart(real, tybit0(`1`)), real (vector_add (cnj x) x) ∧ real (vector_add x (cnj x))
  #|thm vector_const = |- ∀ k : 'A, vector_const['A, 'N] k = lambda['A, 'N] (λ i : num, k)
  #|thm vector_map = |- ∀ f : 'A -> 'B, ∀ v : cart('A, 'N), vector_map f v = lambda['B, 'N] (λ i : num, f (`$` v i))
  #|thm vector_map2 = |- ∀ f : 'A -> 'B -> 'C, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), vector_map2 f v1 v2 = lambda['C, 'N] (λ i : num, f (`$` v1 i) (`$` v2 i))
  #|thm vector_map3 = |- ∀ f : 'A -> 'B -> 'C -> 'D, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), ∀ v3 : cart('C, 'N), vector_map3 f v1 v2 v3 = lambda['D, 'N] (λ i : num, f (`$` v1 i) (`$` v2 i) (`$` v3 i))
  #|thm FINITE_INDEX_INRANGE_2 = |- ∀ i : num, ∃ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ∧ (∀ x : cart('A, 'N), `$` x i = `$` x k) ∧ (∀ x : cart('B, 'N), `$` x i = `$` x k) ∧ (∀ x : cart('C, 'N), `$` x i = `$` x k) ∧ (∀ x : cart('D, 'N), `$` x i = `$` x k)
  #|thm VECTOR_CONST_COMPONENT = |- ∀ i : num, ∀ k : 'A, `$` (vector_const['A, 'N] k) i = k
  #|thm VECTOR_MAP_COMPONENT = |- ∀ i : num, ∀ f : 'A -> 'B, ∀ v : cart('A, 'N), `$` (vector_map f v) i = f (`$` v i)
  #|thm VECTOR_MAP2_COMPONENT = |- ∀ i : num, ∀ f : 'A -> 'B -> 'C, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), `$` (vector_map2 f v1 v2) i = f (`$` v1 i) (`$` v2 i)
  #|thm VECTOR_MAP3_COMPONENT = |- ∀ i : num, ∀ f : 'A -> 'B -> 'C -> 'D, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), ∀ v3 : cart('C, 'N), `$` (vector_map3 f v1 v2 v3) i = f (`$` v1 i) (`$` v2 i) (`$` v3 i)
  #|thm VECTOR_MAP_VECTOR_CONST = |- ∀ f : 'A -> 'B, ∀ k : 'A, vector_map f (vector_const['A, 'N] k) = vector_const['B, 'N] (f k)
  #|thm VECTOR_MAP_VECTOR_MAP = |- ∀ f : 'A -> 'B, ∀ g : 'C -> 'A, ∀ v : cart('C, 'N), vector_map f (vector_map g v) = vector_map (o f g) v
  #|thm VECTOR_MAP_VECTOR_MAP2 = |- ∀ f : 'A -> 'B, ∀ g : 'C -> 'D -> 'A, ∀ u : cart('C, 'N), ∀ v : cart('D, 'N), vector_map f (vector_map2 g u v) = vector_map2 (λ x : 'C, λ y : 'D, f (g x y)) u v
  #|thm VECTOR_MAP2_LVECTOR_CONST = |- ∀ f : 'A -> 'B -> 'C, ∀ k : 'A, ∀ v : cart('B, 'N), vector_map2 f (vector_const['A, 'N] k) v = vector_map (f k) v
  #|thm VECTOR_MAP2_RVECTOR_CONST = |- ∀ f : 'A -> 'B -> 'C, ∀ k : 'B, ∀ v : cart('A, 'N), vector_map2 f v (vector_const['B, 'N] k) = vector_map (λ x : 'A, f x k) v
  #|thm VECTOR_MAP2_LVECTOR_MAP = |- ∀ f : 'A -> 'B -> 'C, ∀ g : 'D -> 'A, ∀ v1 : cart('D, 'N), ∀ v2 : cart('B, 'N), vector_map2 f (vector_map g v1) v2 = vector_map2 (o f g) v1 v2
  #|thm VECTOR_MAP2_RVECTOR_MAP = |- ∀ f : 'A -> 'B -> 'C, ∀ g : 'D -> 'B, ∀ v1 : cart('A, 'N), ∀ v2 : cart('D, 'N), vector_map2 f v1 (vector_map g v2) = vector_map2 (λ x : 'A, λ y : 'D, f x (g y)) v1 v2
  #|thm VECTOR_MAP2_LVECTOR_MAP2 = |- ∀ f : 'A -> 'B -> 'C, ∀ g : 'D -> 'E -> 'A, ∀ v1 : cart('D, 'N), ∀ v2 : cart('E, 'N), ∀ v3 : cart('B, 'N), vector_map2 f (vector_map2 g v1 v2) v3 = vector_map3 (λ x : 'D, λ y : 'E, f (g x y)) v1 v2 v3
  #|thm VECTOR_MAP2_RVECTOR_MAP2 = |- ∀ f : 'A -> 'B -> 'C, ∀ g : 'D -> 'E -> 'B, ∀ v1 : cart('A, 'N), ∀ v2 : cart('D, 'N), ∀ v3 : cart('E, 'N), vector_map2 f v1 (vector_map2 g v2 v3) = vector_map3 (λ x : 'A, λ y : 'D, λ z : 'E, f x (g y z)) v1 v2 v3
  #|thm COMPLEX_VECTOR_MAP = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ g : real -> real, f = vector_map[real, real, tybit0(`1`)] g <=> (∀ z : cart(real, tybit0(`1`)), f z = complex (g (Re z), g (Im z)))
  #|thm COMPLEX_NEG_IS_A_MAP = |- vector_neg[tybit0(`1`)] = vector_map[real, real, tybit0(`1`)] real_neg
  #|thm VECTOR_NEG_IS_A_MAP = |- vector_neg['N] = vector_map[real, real, 'N] real_neg
  #|thm VECTOR_MAP_VECTOR_MAP_ALT = |- ∀ f : cart('A, 'N) -> cart('B, 'N), ∀ g : cart('C, 'N) -> cart('A, 'N), ∀ f' : 'A -> 'B, ∀ g' : 'C -> 'A, f = vector_map['A, 'B, 'N] f' ∧ g = vector_map['C, 'A, 'N] g' ==> o f g = vector_map['C, 'B, 'N] (o f' g')
  #|thm COMPLEX_VECTOR_MAP2 = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ g : real -> real -> real, f = vector_map2[real, real, real, tybit0(`1`)] g <=> (∀ z1 z2 : cart(real, tybit0(`1`)), f z1 z2 = complex (g (Re z1) (Re z2), g (Im z1) (Im z2)))
  #|thm VECTOR_MAP2_RVECTOR_MAP_ALT = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ g : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ f' : real -> real -> real, ∀ g' : real -> real, f = vector_map2[real, real, real, tybit0(`1`)] f' ∧ g = vector_map[real, real, tybit0(`1`)] g' ==> (λ x y : cart(real, tybit0(`1`)), f x (g y)) = vector_map2[real, real, real, tybit0(`1`)] (λ x y : real, f' x (g' y))
  #|thm COMPLEX_ADD_IS_A_MAP = |- vector_add[tybit0(`1`)] = vector_map2[real, real, real, tybit0(`1`)] real_add
  #|thm VECTOR_ADD_IS_A_MAP = |- vector_add['N] = vector_map2[real, real, real, 'N] real_add
  #|thm COMPLEX_SUB_IS_A_MAP = |- vector_sub[tybit0(`1`)] = vector_map2[real, real, real, tybit0(`1`)] real_sub
  #|thm VECTOR_SUB_IS_A_MAP = |- vector_sub['N] = vector_map2[real, real, real, 'N] real_sub
  #|thm PASTECART_VECTOR_MAP = |- ∀ f : 'A -> 'B, ∀ x : cart('A, 'N), ∀ y : cart('A, 'M), pastecart (vector_map f x) (vector_map f y) = vector_map f (pastecart x y)
  #|thm PASTECART_VECTOR_MAP2 = |- ∀ f : 'A -> 'B -> 'C, ∀ x1 : cart('A, 'N), ∀ x2 : cart('B, 'N), ∀ y1 : cart('A, 'M), ∀ y2 : cart('B, 'M), pastecart (vector_map2 f x1 x2) (vector_map2 f y1 y2) = vector_map2 f (pastecart x1 y1) (pastecart x2 y2)
  #|thm vector_zip = |- ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), vector_zip v1 v2 = lambda[prod('A, 'B), 'N] (λ i : num, (`$` v1 i, `$` v2 i))
  #|thm VECTOR_ZIP_COMPONENT = |- ∀ i : num, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), `$` (vector_zip v1 v2) i = (`$` v1 i, `$` v2 i)
  #|thm vector_unzip = |- ∀ v : cart(prod('A, 'B), 'N), vector_unzip v = (vector_map FST['A, 'B] v, vector_map SND['A, 'B] v)
  #|thm VECTOR_UNZIP_COMPONENT = |- ∀ i : num, ∀ v : cart(prod('A, 'B), 'N), `$` (FST (vector_unzip v)) i = FST (`$` v i) ∧ `$` (SND (vector_unzip v)) i = SND (`$` v i)
  #|thm VECTOR_MAP2_AS_VECTOR_MAP = |- ∀ f : 'A -> 'B -> 'C, ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), vector_map2 f v1 v2 = vector_map (UNCURRY f) (vector_zip v1 v2)
  #|thm cvector_zero = |- cvector_zero['N] = vector_const[cart(real, tybit0(`1`)), 'N] (Cx (real_of_num 0))
  #|thm cvector_neg = |- cvector_neg['N] = vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_neg[tybit0(`1`)]
  #|thm cvector_add = |- cvector_add['N] = vector_map2[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_add[tybit0(`1`)]
  #|thm cvector_sub = |- cvector_sub['N] = vector_map2[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] vector_sub[tybit0(`1`)]
  #|thm cvector_mul = |- ∀ a : cart(real, tybit0(`1`)), cvector_mul['N] a = vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] (complex_mul a)
  #|thm CVECTOR_ZERO_COMPONENT = |- ∀ i : num, `$` cvector_zero['N] i = Cx (real_of_num 0)
  #|thm CVECTOR_NON_ZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ¬(x = cvector_zero['N]) <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ ¬(`$` x i = Cx (real_of_num 0)))
  #|thm CVECTOR_ADD_COMPONENT = |- ∀ X Y : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_add X Y) i = vector_add (`$` X i) (`$` Y i)
  #|thm CVECTOR_SUB_COMPONENT = |- ∀ X Y : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_sub X Y) i = vector_sub (`$` X i) (`$` Y i)
  #|thm CVECTOR_NEG_COMPONENT = |- ∀ X : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_neg X) i = vector_neg (`$` X i)
  #|thm CVECTOR_MUL_COMPONENT = |- ∀ c : cart(real, tybit0(`1`)), ∀ X : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_mul c X) i = complex_mul c (`$` X i)
  #|thm CVECTOR_ADD_SYM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_add x y = cvector_add y x
  #|thm CVECTOR_ADD_ASSOC = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cvector_add x (cvector_add y z) = cvector_add (cvector_add x y) z
  #|thm CVECTOR_ADD_ID = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_add x cvector_zero['N] = x ∧ cvector_add cvector_zero['N] x = x
  #|thm CVECTOR_ADD_RID = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_add x cvector_zero['N] = x
  #|thm CVECTOR_ADD_LID = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_add cvector_zero['N] x = x
  #|thm CVECTOR_ADD_INV = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_add x (cvector_neg x) = cvector_zero['N] ∧ cvector_add (cvector_neg x) x = cvector_zero['N]
  #|thm CVECTOR_MUL_ASSOC = |- ∀ a b : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul a (cvector_mul b x) = cvector_mul (complex_mul a b) x
  #|thm CVECTOR_SUB_LDISTRIB = |- ∀ c : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_mul c (cvector_sub x y) = cvector_sub (cvector_mul c x) (cvector_mul c y)
  #|thm CVECTOR_SCALAR_RDIST = |- ∀ a b : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (vector_add a b) x = cvector_add (cvector_mul a x) (cvector_mul b x)
  #|thm CVECTOR_MUL_ID = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (Cx (real_of_num 1)) x = x
  #|thm CVECTOR_SUB_REFL = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x x = cvector_zero['N]
  #|thm CVECTOR_SUB_RADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x (cvector_add x y) = cvector_neg y
  #|thm CVECTOR_NEG_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_neg (cvector_sub x y) = cvector_sub y x
  #|thm CVECTOR_SUB_EQ = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x y = cvector_zero['N] <=> x = y
  #|thm `CVECTOR_MUL_LZERO#v1` = |- ∀ x : cart(cart(real, tybit0(`1`)), '?1), cvector_mul (Cx (real_of_num 0)) x = cvector_zero['?1]
  #|thm CVECTOR_SUB_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_add (cvector_sub x y) y = x
  #|thm CVECTOR_SUB_ADD2 = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_add y (cvector_sub x y) = x
  #|thm CVECTOR_ADD_LDISTRIB = |- ∀ c : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_mul c (cvector_add x y) = cvector_add (cvector_mul c x) (cvector_mul c y)
  #|thm CVECTOR_ADD_RDISTRIB = |- ∀ a b : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (vector_add a b) x = cvector_add (cvector_mul a x) (cvector_mul b x)
  #|thm CVECTOR_SUB_RDISTRIB = |- ∀ a b : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (vector_sub a b) x = cvector_sub (cvector_mul a x) (cvector_mul b x)
  #|thm CVECTOR_ADD_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_sub (cvector_add x y) x = y
  #|thm CVECTOR_EQ_ADDR = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_add x y = x <=> y = cvector_zero['N]
  #|thm CVECTOR_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x y = cvector_add x (cvector_neg y)
  #|thm CVECTOR_SUB_RZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x cvector_zero['N] = x
  #|thm CVECTOR_MUL_RZERO = |- ∀ c : cart(real, tybit0(`1`)), cvector_mul c cvector_zero['?1] = cvector_zero['?1]
  #|thm CVECTOR_MUL_LZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (Cx (real_of_num 0)) x = cvector_zero['N]
  #|thm CVECTOR_MUL_EQ_0 = |- ∀ a : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul a x = cvector_zero['N] <=> a = Cx (real_of_num 0) ∨ x = cvector_zero['N]
  #|thm CVECTOR_NEG_MINUS1 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_neg x = cvector_mul (vector_neg (Cx (real_of_num 1))) x
  #|thm CVECTOR_SUB_LZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_sub cvector_zero['N] x = cvector_neg x
  #|thm CVECTOR_NEG_NEG = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_neg (cvector_neg x) = x
  #|thm CVECTOR_MUL_LNEG = |- ∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (vector_neg c) x = cvector_neg (cvector_mul c x)
  #|thm CVECTOR_MUL_RNEG = |- ∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul c (cvector_neg x) = cvector_neg (cvector_mul c x)
  #|thm CVECTOR_NEG_0 = |- cvector_neg cvector_zero['?1] = cvector_zero['?1]
  #|thm CVECTOR_NEG_EQ_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_neg x = cvector_zero['N] <=> x = cvector_zero['N]
  #|thm CVECTOR_ADD_AC = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cvector_add x y = cvector_add y x ∧ cvector_add (cvector_add x y) z = cvector_add x (cvector_add y z) ∧ cvector_add x (cvector_add y z) = cvector_add y (cvector_add x z)
  #|thm CVECTOR_MUL_LCANCEL = |- ∀ a : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_mul a x = cvector_mul a y <=> a = Cx (real_of_num 0) ∨ x = y
  #|thm CVECTOR_MUL_RCANCEL = |- ∀ a b : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul a x = cvector_mul b x <=> a = b ∨ x = cvector_zero['N]
  #|thm clinear = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f <=> (∀ x y : cart(cart(real, tybit0(`1`)), 'M), f (cvector_add x y) = cvector_add (f x) (f y)) ∧ (∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'M), f (cvector_mul c x) = cvector_mul c (f x))
  #|thm CLINEAR_COMPOSE_CMUL = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ c : cart(real, tybit0(`1`)), clinear f ==> clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_mul c (f x))
  #|thm CLINEAR_COMPOSE_NEG = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f ==> clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_neg (f x))
  #|thm CLINEAR_COMPOSE_ADD = |- ∀ f g : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f ∧ clinear g ==> clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_add (f x) (g x))
  #|thm CLINEAR_COMPOSE_SUB = |- ∀ f g : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f ∧ clinear g ==> clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_sub (f x) (g x))
  #|thm CLINEAR_COMPOSE = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ g : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), '?1), clinear f ∧ clinear g ==> clinear (o g f)
  #|thm CLINEAR_ID = |- clinear (λ x : cart(cart(real, tybit0(`1`)), 'N), x)
  #|thm CLINEAR_I = |- clinear I[cart(cart(real, tybit0(`1`)), 'N)]
  #|thm CLINEAR_ZERO = |- clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_zero['N])
  #|thm CLINEAR_NEGATION = |- clinear cvector_neg['N]
  #|thm CLINEAR_VMUL_COMPONENT = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ v : cart(cart(real, tybit0(`1`)), 'P), ∀ k : num, clinear f ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> clinear (λ x : cart(cart(real, tybit0(`1`)), 'M), cvector_mul (`$` (f x) k) v)
  #|thm CLINEAR_0 = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f ==> f cvector_zero['M] = cvector_zero['N]
  #|thm CLINEAR_CMUL = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'M), clinear f ==> f (cvector_mul c x) = cvector_mul c (f x)
  #|thm CLINEAR_NEG = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ x : cart(cart(real, tybit0(`1`)), 'M), clinear f ==> f (cvector_neg x) = cvector_neg (f x)
  #|thm CLINEAR_ADD = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ x y : cart(cart(real, tybit0(`1`)), 'M), clinear f ==> f (cvector_add x y) = cvector_add (f x) (f y)
  #|thm CLINEAR_SUB = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ x y : cart(cart(real, tybit0(`1`)), 'M), clinear f ==> f (cvector_sub x y) = cvector_sub (f x) (f y)
  #|thm CLINEAR_INJECTIVE_0 = |- ∀ f : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), clinear f ==> ((∀ x y : cart(cart(real, tybit0(`1`)), 'M), f x = f y ==> x = y) <=> (∀ x : cart(cart(real, tybit0(`1`)), 'M), f x = cvector_zero['N] ==> x = cvector_zero['M]))
  #|thm CLINEAR_FSTCART_SNDCART = |- clinear fstcart[cart(real, tybit0(`1`)), '?1, '?2] ∧ clinear sndcart[cart(real, tybit0(`1`)), '?3, '?4]
  #|thm FSTCART_CLINEAR = |- clinear fstcart[cart(real, tybit0(`1`)), '?1, '?2]
  #|thm SNDCART_CLINEAR = |- clinear sndcart[cart(real, tybit0(`1`)), '?1, '?2]
  #|thm FSTCART_SNDCART_CVECTOR_ZERO = |- fstcart cvector_zero[finite_sum('?1, '?2)] = cvector_zero['?1] ∧ sndcart cvector_zero[finite_sum('?4, '?3)] = cvector_zero['?3]
  #|thm FSTCART_CVECTOR_ZERO = |- fstcart cvector_zero[finite_sum('?1, '?2)] = cvector_zero['?1]
  #|thm SNDCART_CVECTOR_ZERO = |- sndcart cvector_zero[finite_sum('?2, '?1)] = cvector_zero['?1]
  #|thm FSTCART_SNDCART_CVECTOR_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), finite_sum('M, 'N)), fstcart (cvector_add x y) = cvector_add (fstcart x) (fstcart y) ∧ sndcart (cvector_add x y) = cvector_add (sndcart x) (sndcart y)
  #|thm FSTCART_SNDCART_CVECTOR_MUL = |- ∀ x : cart(cart(real, tybit0(`1`)), finite_sum('M, 'N)), ∀ c : cart(real, tybit0(`1`)), fstcart (cvector_mul c x) = cvector_mul c (fstcart x) ∧ sndcart (cvector_mul c x) = cvector_mul c (sndcart x)
  #|thm PASTECART_CVECTOR_ZERO = |- pastecart cvector_zero['N] cvector_zero['M] = cvector_zero[finite_sum('N, 'M)]
  #|thm PASTECART_EQ_CVECTOR_ZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ y : cart(cart(real, tybit0(`1`)), 'M), pastecart x y = cvector_zero[finite_sum('N, 'M)] <=> x = cvector_zero['N] ∧ y = cvector_zero['M]
  #|thm PASTECART_CVECTOR_ADD = [y1 : cart(cart(real, tybit0(`1`)), 'M)] |- ∀ x1 : cart(cart(real, tybit0(`1`)), 'N), ∀ y2 : '?1, ∀ x2 : cart(cart(real, tybit0(`1`)), 'N), ∀ y2 : cart(cart(real, tybit0(`1`)), 'M), cvector_add (pastecart x1 y1) (pastecart x2 y2) = pastecart (cvector_add x1 x2) (cvector_add y1 y2)
  #|thm PASTECART_CVECTOR_MUL = [y1 : cart(cart(real, tybit0(`1`)), '?3)] |- ∀ x1 : cart(cart(real, tybit0(`1`)), '?1), ∀ x2 : '?2, ∀ c : cart(real, tybit0(`1`)), pastecart (cvector_mul c x1) (cvector_mul c y1) = cvector_mul c (pastecart x1 y1)
  #|thm cvector_re = |- cvector_re['N] = vector_map[cart(real, tybit0(`1`)), real, 'N] Re
  #|thm cvector_im = |- cvector_im['N] = vector_map[cart(real, tybit0(`1`)), real, 'N] Im
  #|thm vector_to_cvector = |- vector_to_cvector['N] = vector_map[real, cart(real, tybit0(`1`)), 'N] Cx
  #|thm CVECTOR_RE_COMPONENT = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_re x) i = Re (`$` x i)
  #|thm CVECTOR_IM_COMPONENT = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, `$` (cvector_im x) i = Im (`$` x i)
  #|thm VECTOR_TO_CVECTOR_COMPONENT = |- ∀ x : cart(real, 'N), ∀ i : num, `$` (vector_to_cvector x) i = Cx (`$` x i)
  #|thm VECTOR_TO_CVECTOR_ZERO = |- vector_to_cvector (vec['N] 0) = cvector_zero['N]
  #|thm VECTOR_TO_CVECTOR_ZERO_EQ = |- ∀ x : cart(real, 'N), vector_to_cvector x = cvector_zero['N] <=> x = vec['N] 0
  #|thm CVECTOR_ZERO_VEC0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), x = cvector_zero['N] <=> cvector_re x = vec['N] 0 ∧ cvector_im x = vec['N] 0
  #|thm VECTOR_TO_CVECTOR_MUL = |- ∀ a : real, ∀ x : cart(real, 'N), vector_to_cvector (`%` a x) = cvector_mul (Cx a) (vector_to_cvector x)
  #|thm CVECTOR_EQ = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ y z : cart(real, 'N), x = cvector_add (vector_to_cvector y) (cvector_mul ii (vector_to_cvector z)) <=> cvector_re x = y ∧ cvector_im x = z
  #|thm CVECTOR_RE_VECTOR_TO_CVECTOR = |- ∀ x : cart(real, 'N), cvector_re (vector_to_cvector x) = x
  #|thm CVECTOR_IM_VECTOR_TO_CVECTOR = |- ∀ x : cart(real, 'N), cvector_im (vector_to_cvector x) = vec['N] 0
  #|thm CVECTOR_IM_VECTOR_TO_CVECTOR_IM = |- ∀ x : cart(real, 'N), cvector_im (cvector_mul ii (vector_to_cvector x)) = x
  #|thm VECTOR_TO_CVECTOR_CVECTOR_RE_IM = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_add (vector_to_cvector (cvector_re x)) (cvector_mul ii (vector_to_cvector (cvector_im x))) = x
  #|thm CVECTOR_IM_VECTOR_TO_CVECTOR_RE_IM = |- ∀ x y : cart(real, 'N), cvector_im (cvector_add (vector_to_cvector x) (cvector_mul ii (vector_to_cvector y))) = y
  #|thm CVECTOR_RE_VECTOR_TO_CVECTOR_RE_IM = |- ∀ x y : cart(real, 'N), cvector_re (cvector_add (vector_to_cvector x) (cvector_mul ii (vector_to_cvector y))) = x
  #|thm CVECTOR_RE_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_re (cvector_add x y) = vector_add (cvector_re x) (cvector_re y)
  #|thm CVECTOR_IM_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_im (cvector_add x y) = vector_add (cvector_im x) (cvector_im y)
  #|thm CVECTOR_RE_MUL = |- ∀ a : real, ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_re (cvector_mul (Cx a) x) = `%` a (cvector_re x)
  #|thm CVECTOR_IM_MUL = |- ∀ a : real, ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_im (cvector_mul (Cx a) x) = `%` a (cvector_im x)
  #|thm CVECTOR_RE_VECTOR_MAP = |- ∀ f : 'A -> cart(real, tybit0(`1`)), ∀ v : cart('A, 'N), cvector_re (vector_map f v) = vector_map (o Re f) v
  #|thm CVECTOR_IM_VECTOR_MAP = |- ∀ f : 'A -> cart(real, tybit0(`1`)), ∀ v : cart('A, 'N), cvector_im (vector_map f v) = vector_map (o Im f) v
  #|thm VECTOR_MAP_CVECTOR_RE = |- ∀ f : real -> 'A, ∀ v : cart(cart(real, tybit0(`1`)), 'N), vector_map f (cvector_re v) = vector_map (o f Re) v
  #|thm VECTOR_MAP_CVECTOR_IM = |- ∀ f : real -> 'A, ∀ v : cart(cart(real, tybit0(`1`)), 'N), vector_map f (cvector_im v) = vector_map (o f Im) v
  #|thm CVECTOR_RE_VECTOR_MAP2 = |- ∀ f : 'A -> 'B -> cart(real, tybit0(`1`)), ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), cvector_re (vector_map2 f v1 v2) = vector_map2 (λ x : 'A, λ y : 'B, Re (f x y)) v1 v2
  #|thm CVECTOR_IM_VECTOR_MAP2 = |- ∀ f : 'A -> 'B -> cart(real, tybit0(`1`)), ∀ v1 : cart('A, 'N), ∀ v2 : cart('B, 'N), cvector_im (vector_map2 f v1 v2) = vector_map2 (λ x : 'A, λ y : 'B, Im (f x y)) v1 v2
  #|thm cvector_flatten = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten v = pastecart (cvector_re v) (cvector_im v)
  #|thm FLATTEN_RE_IM_COMPONENT = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), ∀ i : num, 1 <= i ∧ i <= 2 * dimindex UNIV['N] ==> `$` (cvector_flatten v) i = COND (i <= dimindex UNIV['N]) (`$` (cvector_re v) i) (`$` (cvector_im v) (i - dimindex UNIV['N]))
  #|thm complex_vector = |- ∀ v1 v2 : cart(real, 'N), complex_vector (v1, v2) = vector_map2 (λ x y : real, vector_add (Cx x) (complex_mul ii (Cx y))) v1 v2
  #|thm COMPLEX_VECTOR_TRANSPOSE = |- ∀ v1 v2 : cart(real, 'N), complex_vector (v1, v2) = cvector_add (vector_to_cvector v1) (cvector_mul ii (vector_to_cvector v2))
  #|thm cvector_unflatten = |- ∀ v : cart(real, finite_sum('N, 'N)), cvector_unflatten v = complex_vector (fstcart v, sndcart v)
  #|thm UNFLATTEN_FLATTEN = |- o cvector_unflatten['N] cvector_flatten['N] = I[cart(cart(real, tybit0(`1`)), 'N)]
  #|thm FLATTEN_UNFLATTEN = |- o cvector_flatten['N] cvector_unflatten['N] = I[cart(real, finite_sum('N, 'N))]
  #|thm FLATTEN_CLINEAR = |- ∀ f : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'M), clinear f ==> linear (o cvector_flatten['M] (o f cvector_unflatten['N]))
  #|thm FLATTEN_MAP = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ g : real -> real, f = vector_map[real, real, tybit0(`1`)] g ==> (∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten (vector_map f x) = vector_map g (cvector_flatten x))
  #|thm FLATTEN_NEG = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten (cvector_neg x) = vector_neg (cvector_flatten x)
  #|thm CVECTOR_NEG_ALT = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_neg x = cvector_unflatten (vector_neg (cvector_flatten x))
  #|thm FLATTEN_MAP2 = |- ∀ f : cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)) -> cart(real, tybit0(`1`)), ∀ g : real -> real -> real, f = vector_map2[real, real, real, tybit0(`1`)] g ==> (∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten (vector_map2 f x y) = vector_map2 g (cvector_flatten x) (cvector_flatten y))
  #|thm FLATTEN_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten (cvector_add x y) = vector_add (cvector_flatten x) (cvector_flatten y)
  #|thm CVECTOR_ADD_ALT = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_add x y = cvector_unflatten (vector_add (cvector_flatten x) (cvector_flatten y))
  #|thm FLATTEN_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_flatten (cvector_sub x y) = vector_sub (cvector_flatten x) (cvector_flatten y)
  #|thm CVECTOR_SUB_ALT = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_sub x y = cvector_unflatten (vector_sub (cvector_flatten x) (cvector_flatten y))
  #|thm cvector_cnj = |- cvector_cnj['N] = vector_map[cart(real, tybit0(`1`)), cart(real, tybit0(`1`)), 'N] cnj
  #|thm CVECTOR_CNJ_ADD = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_cnj (cvector_add x y) = cvector_add (cvector_cnj x) (cvector_cnj y)
  #|thm CVECTOR_CNJ_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cvector_cnj (cvector_sub x y) = cvector_sub (cvector_cnj x) (cvector_cnj y)
  #|thm CVECTOR_CNJ_NEG = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_cnj (cvector_neg x) = cvector_neg (cvector_cnj x)
  #|thm CVECTOR_RE_CNJ = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_re (cvector_cnj x) = cvector_re x
  #|thm CVECTOR_IM_CNJ = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_im (cvector_cnj x) = vector_neg (cvector_im x)
  #|thm CVECTOR_CNJ_CNJ = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_cnj (cvector_cnj x) = x
  #|thm ccross = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x y = vector[cart(real, tybit0(`1`)), tybit1(`1`)] (CONS (vector_sub (complex_mul (`$` x 2) (`$` y 3)) (complex_mul (`$` x 3) (`$` y 2))) (CONS (vector_sub (complex_mul (`$` x 3) (`$` y 1)) (complex_mul (`$` x 1) (`$` y 3))) (CONS (vector_sub (complex_mul (`$` x 1) (`$` y 2)) (complex_mul (`$` x 2) (`$` y 1))) NIL[cart(real, tybit0(`1`))])))
  #|thm CCROSS_COMPONENT = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), `$` (ccross x y) 1 = vector_sub (complex_mul (`$` x 2) (`$` y 3)) (complex_mul (`$` x 3) (`$` y 2)) ∧ `$` (ccross x y) 2 = vector_sub (complex_mul (`$` x 3) (`$` y 1)) (complex_mul (`$` x 1) (`$` y 3)) ∧ `$` (ccross x y) 3 = vector_sub (complex_mul (`$` x 1) (`$` y 2)) (complex_mul (`$` x 2) (`$` y 1))
  #|thm CART_EQ3 = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), x = y <=> `$` x 1 = `$` y 1 ∧ `$` x 2 = `$` y 2 ∧ `$` x 3 = `$` y 3
  #|thm CCROSS_LZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross cvector_zero[tybit1(`1`)] x = cvector_zero[tybit1(`1`)]
  #|thm CCROSS_RZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x cvector_zero[tybit1(`1`)] = cvector_zero[tybit1(`1`)]
  #|thm CCROSS_SKEW = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x y = cvector_neg (ccross y x)
  #|thm CCROSS_REFL = |- ∀ x : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x x = cvector_zero[tybit1(`1`)]
  #|thm CCROSS_LADD = |- ∀ x y z : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross (cvector_add x y) z = cvector_add (ccross x z) (ccross y z)
  #|thm CCROSS_RADD = |- ∀ x y z : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x (cvector_add y z) = cvector_add (ccross x y) (ccross x z)
  #|thm CCROSS_LMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross (cvector_mul c x) y = cvector_mul c (ccross x y)
  #|thm CCROSS_RMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x (cvector_mul c y) = cvector_mul c (ccross x y)
  #|thm CCROSS_LNEG = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross (cvector_neg x) y = cvector_neg (ccross x y)
  #|thm CCROSS_RNEG = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x (cvector_neg y) = cvector_neg (ccross x y)
  #|thm CCROSS_JACOBI = |- ∀ x y z : cart(cart(real, tybit0(`1`)), tybit1(`1`)), cvector_add (ccross x (ccross y z)) (cvector_add (ccross y (ccross z x)) (ccross z (ccross x y))) = cvector_zero[tybit1(`1`)]
  #|thm cdot = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cdot x y = vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, complex_mul (`$` x i) (cnj (`$` y i)))
  #|thm CDOT_SYM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cdot x y = cnj (cdot y x)
  #|thm REAL_CDOT_SELF = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), real (cdot x x)
  #|thm CDOT_LADD = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cdot (cvector_add x y) z = vector_add (cdot x z) (cdot y z)
  #|thm CDOT_RADD = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cdot x (cvector_add y z) = vector_add (cdot x y) (cdot x z)
  #|thm CDOT_LSUB = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cdot (cvector_sub x y) z = vector_sub (cdot x z) (cdot y z)
  #|thm CDOT_RSUB = |- ∀ x y z : cart(cart(real, tybit0(`1`)), 'N), cdot x (cvector_sub y z) = vector_sub (cdot x y) (cdot x z)
  #|thm CDOT_LMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cdot (cvector_mul c x) y = complex_mul c (cdot x y)
  #|thm CDOT_RMUL = |- ∀ c : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ x y : cart(cart(real, tybit0(`1`)), '?1), cdot x (cvector_mul c y) = complex_mul (cnj c) (cdot x y)
  #|thm CDOT_LNEG = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cdot (cvector_neg x) y = vector_neg (cdot x y)
  #|thm CDOT_RNEG = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cdot x (cvector_neg y) = vector_neg (cdot x y)
  #|thm CDOT_LZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cdot cvector_zero['N] x = Cx (real_of_num 0)
  #|thm CNJ_ZERO = |- cnj (Cx (real_of_num 0)) = Cx (real_of_num 0)
  #|thm CDOT_RZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cdot x cvector_zero['N] = Cx (real_of_num 0)
  #|thm CDOT3 = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), cdot x y = vector_add (complex_mul (`$` x 1) (cnj (`$` y 1))) (vector_add (complex_mul (`$` x 2) (cnj (`$` y 2))) (complex_mul (`$` x 3) (cnj (`$` y 3))))
  #|thm ADD_CDOT_SYM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), vector_add (cdot x y) (cdot y x) = Cx (real_mul (real_of_num 2) (Re (cdot x y)))
  #|thm CCROSS_LREAL = |- ∀ r : cart(real, tybit1(`1`)), ∀ c : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross (vector_to_cvector r) c = cvector_add (vector_to_cvector (cross r (cvector_re c))) (cvector_mul ii (vector_to_cvector (cross r (cvector_im c))))
  #|thm CCROSS_RREAL = |- ∀ r : cart(real, tybit1(`1`)), ∀ c : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross c (vector_to_cvector r) = cvector_add (vector_to_cvector (cross (cvector_re c) r)) (cvector_mul ii (vector_to_cvector (cross (cvector_im c) r)))
  #|thm CDOT_LREAL = |- ∀ r : cart(real, '?1), ∀ c : cart(cart(real, tybit0(`1`)), '?1), cdot (vector_to_cvector r) c = vector_sub (Cx (dot r (cvector_re c))) (complex_mul ii (Cx (dot r (cvector_im c))))
  #|thm CDOT_RREAL = |- ∀ r : cart(real, '?1), ∀ c : cart(cart(real, tybit0(`1`)), '?1), cdot c (vector_to_cvector r) = vector_add (Cx (dot (cvector_re c) r)) (complex_mul ii (Cx (dot (cvector_im c) r)))
  #|thm cnorm2 = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), cnorm2 v = real_of_complex (cdot v v)
  #|thm CX_CNORM2 = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), Cx (cnorm2 v) = cdot v v
  #|thm CNORM2_CVECTOR_ZERO = |- cnorm2 cvector_zero['N] = real_of_num 0
  #|thm CNORM2_MODULUS = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm2 x = dot (vector_map vector_norm[tybit0(`1`)] x) (vector_map vector_norm[tybit0(`1`)] x)
  #|thm CNORM2_EQ_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm2 x = real_of_num 0 <=> x = cvector_zero['N]
  #|thm CDOT_EQ_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cdot x x = Cx (real_of_num 0) <=> x = cvector_zero['N]
  #|thm CNORM2_POS = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), real_le (real_of_num 0) (cnorm2 x)
  #|thm CDOT_SELF_POS = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), real_le (real_of_num 0) (real_of_complex (cdot x x))
  #|thm CNORM2_MUL = |- ∀ a : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm2 (cvector_mul a x) = real_mul (real_pow (vector_norm a) 2) (cnorm2 x)
  #|thm CNORM2_NORM2_2 = |- ∀ x y : cart(real, 'N), cnorm2 (cvector_add (vector_to_cvector x) (cvector_mul ii (vector_to_cvector y))) = real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2)
  #|thm CNORM2_NORM2 = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), cnorm2 v = real_add (real_pow (vector_norm (cvector_re v)) 2) (real_pow (vector_norm (cvector_im v)) 2)
  #|thm CNORM2_ALT = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm2 x = vector_norm (cdot x x)
  #|thm CNORM2_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cnorm2 (cvector_sub x y) = cnorm2 (cvector_sub y x)
  #|thm CNORM2_VECTOR_TO_CVECTOR = |- ∀ x : cart(real, 'N), cnorm2 (vector_to_cvector x) = real_pow (vector_norm x) 2
  #|thm cnorm = |- cnorm['N] = o sqrt cnorm2['N]
  #|thm CNORM_CVECTOR_ZERO = |- cnorm cvector_zero['N] = real_of_num 0
  #|thm CNORM_POW_2 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), real_pow (cnorm x) 2 = cnorm2 x
  #|thm CNORM_NORM_2 = |- ∀ x y : cart(real, 'N), cnorm (cvector_add (vector_to_cvector x) (cvector_mul ii (vector_to_cvector y))) = sqrt (real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2))
  #|thm CNORM_NORM = |- ∀ v : cart(cart(real, tybit0(`1`)), 'N), cnorm v = sqrt (real_add (real_pow (vector_norm (cvector_re v)) 2) (real_pow (vector_norm (cvector_im v)) 2))
  #|thm CNORM_MUL = |- ∀ a : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm (cvector_mul a x) = real_mul (vector_norm a) (cnorm x)
  #|thm CNORM_EQ_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cnorm x = real_of_num 0 <=> x = cvector_zero['N]
  #|thm CNORM_POS = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), real_le (real_of_num 0) (cnorm x)
  #|thm CNORM_SUB = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), cnorm (cvector_sub x y) = cnorm (cvector_sub y x)
  #|thm CNORM_VECTOR_TO_CVECTOR = |- ∀ x : cart(real, 'N), cnorm (vector_to_cvector x) = vector_norm x
  #|thm CNORM_BASIS = |- ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ==> cnorm (vector_to_cvector (basis['N] k)) = real_of_num 1
  #|thm CNORM_BASIS_1 = |- vector_norm (basis['N] 1) = real_of_num 1
  #|thm CVECTOR_CHOOSE_SIZE = |- ∀ c : real, real_le (real_of_num 0) c ==> (∃ x : cart(cart(real, tybit0(`1`)), 'N), cnorm x = c)
  #|thm cunit = |- ∀ X : cart(cart(real, tybit0(`1`)), 'N), cunit X = cvector_mul (complex_inv (Cx (cnorm X))) X
  #|thm CUNIT_CVECTOR_ZERO = |- cunit cvector_zero['N] = cvector_zero['N]
  #|thm CDOT_CUNIT_MUL_CUNIT = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), cvector_mul (cdot (cunit x) x) (cunit x) = x
  #|thm collinear_cvectors = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y <=> (∃ a : cart(real, tybit0(`1`)), y = cvector_mul a x ∨ x = cvector_mul a y)
  #|thm COLLINEAR_CVECTORS_SYM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y <=> collinear_cvectors y x
  #|thm COLLINEAR_CVECTORS_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x cvector_zero['N]
  #|thm NON_NULL_COLLINEARS = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y ∧ ¬(x = cvector_zero['N]) ∧ ¬(y = cvector_zero['N]) ==> (∃ a : cart(real, tybit0(`1`)), ¬(a = Cx (real_of_num 0)) ∧ y = cvector_mul a x)
  #|thm COLLINEAR_LNONNULL = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y ∧ ¬(x = cvector_zero['N]) ==> (∃ a : cart(real, tybit0(`1`)), y = cvector_mul a x)
  #|thm COLLINEAR_RNONNULL = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y ∧ ¬(y = cvector_zero['N]) ==> (∃ a : cart(real, tybit0(`1`)), x = cvector_mul a y)
  #|thm COLLINEAR_RUNITREAL = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), ∀ y : cart(real, 'N), collinear_cvectors x (vector_to_cvector y) ∧ vector_norm y = real_of_num 1 ==> x = cvector_mul (cdot x (vector_to_cvector y)) (vector_to_cvector y)
  #|thm CCROSS_COLLINEAR_CVECTORS = |- ∀ x y : cart(cart(real, tybit0(`1`)), tybit1(`1`)), ccross x y = cvector_zero[tybit1(`1`)] <=> collinear_cvectors x y
  #|thm CVECTOR_MUL_INV = |- ∀ a : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), ¬(a = Cx (real_of_num 0)) ∧ x = cvector_mul a y ==> y = cvector_mul (complex_inv a) x
  #|thm CVECTOR_MUL_INV2 = |- ∀ a : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), 'N), ¬(x = cvector_zero['N]) ∧ x = cvector_mul a y ==> y = cvector_mul (complex_inv a) x
  #|thm COLLINEAR_CVECTORS_VECTOR_TO_CVECTOR = |- ∀ x y : cart(real, 'N), collinear_cvectors (vector_to_cvector x) (vector_to_cvector y) <=> collinear (INSERT (vec['N] 0) (INSERT x (INSERT y EMPTY[cart(real, 'N)])))
  #|thm corthogonal = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal x y <=> cdot x y = Cx (real_of_num 0)
  #|thm CORTHOGONAL_SYM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal x y <=> corthogonal y x
  #|thm CORTHOGONAL_0 = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), corthogonal cvector_zero['N] x ∧ corthogonal x cvector_zero['N]
  #|thm CORTHOGONAL_LZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), corthogonal cvector_zero['N] x
  #|thm CORTHOGONAL_RZERO = |- ∀ x : cart(cart(real, tybit0(`1`)), 'N), corthogonal x cvector_zero['N]
  #|thm CORTHOGONAL_COLLINEAR_CVECTORS = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), collinear_cvectors x y ∧ ¬(x = cvector_zero['N]) ∧ ¬(y = cvector_zero['N]) ==> ¬corthogonal x y
  #|thm CORTHOGONAL_MUL_CLAUSES = |- ∀ x y : cart(cart(real, tybit0(`1`)), '?1), ∀ a : cart(real, tybit0(`1`)), (corthogonal x y ==> corthogonal x (cvector_mul a y)) ∧ (corthogonal x y ∨ a = Cx (real_of_num 0) <=> corthogonal x (cvector_mul a y)) ∧ (corthogonal x y ==> corthogonal (cvector_mul a x) y) ∧ (corthogonal x y ∨ a = Cx (real_of_num 0) <=> corthogonal (cvector_mul a x) y)
  #|thm CORTHOGONAL_RMUL = |- ∀ x : cart(cart(real, tybit0(`1`)), '?1), ∀ a : cart(real, tybit0(`1`)), ∀ y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ==> corthogonal x (cvector_mul a y)
  #|thm CORTHOGONAL_RMUL_EQ = |- ∀ x : cart(cart(real, tybit0(`1`)), '?1), ∀ a : cart(real, tybit0(`1`)), ∀ y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ∨ a = Cx (real_of_num 0) <=> corthogonal x (cvector_mul a y)
  #|thm CORTHOGONAL_LMUL = |- ∀ a : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ==> corthogonal (cvector_mul a x) y
  #|thm CORTHOGONAL_LMUL_EQ = |- ∀ a : cart(real, tybit0(`1`)), ∀ x y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ∨ a = Cx (real_of_num 0) <=> corthogonal (cvector_mul a x) y
  #|thm CORTHOGONAL_LRMUL_CLAUSES = |- ∀ x y : cart(cart(real, tybit0(`1`)), '?1), ∀ a b : cart(real, tybit0(`1`)), (corthogonal x y ==> corthogonal (cvector_mul a x) (cvector_mul b y)) ∧ (corthogonal x y ∨ a = Cx (real_of_num 0) ∨ b = Cx (real_of_num 0) <=> corthogonal (cvector_mul a x) (cvector_mul b y))
  #|thm CORTHOGONAL_LRMUL = |- ∀ a : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), '?1), ∀ b : cart(real, tybit0(`1`)), ∀ y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ==> corthogonal (cvector_mul a x) (cvector_mul b y)
  #|thm CORTHOGONAL_LRMUL_EQ = |- ∀ a : cart(real, tybit0(`1`)), ∀ x : cart(cart(real, tybit0(`1`)), '?1), ∀ b : cart(real, tybit0(`1`)), ∀ y : cart(cart(real, tybit0(`1`)), '?1), corthogonal x y ∨ a = Cx (real_of_num 0) ∨ b = Cx (real_of_num 0) <=> corthogonal (cvector_mul a x) (cvector_mul b y)
  #|thm CORTHOGONAL_REAL_CLAUSES = |- ∀ r : cart(real, '?1), ∀ c : cart(cart(real, tybit0(`1`)), '?1), (corthogonal c (vector_to_cvector r) <=> orthogonal (cvector_re c) r ∧ orthogonal (cvector_im c) r) ∧ (corthogonal (vector_to_cvector r) c <=> orthogonal r (cvector_re c) ∧ orthogonal r (cvector_im c))
  #|thm CORTHOGONAL_RREAL = |- ∀ c : cart(cart(real, tybit0(`1`)), '?1), ∀ r : cart(real, '?1), corthogonal c (vector_to_cvector r) <=> orthogonal (cvector_re c) r ∧ orthogonal (cvector_im c) r
  #|thm CORTHOGONAL_LREAL = |- ∀ r : cart(real, '?1), ∀ c : cart(cart(real, tybit0(`1`)), '?1), corthogonal (vector_to_cvector r) c <=> orthogonal r (cvector_re c) ∧ orthogonal r (cvector_im c)
  #|thm CORTHOGONAL_UNIT = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), (corthogonal x (cunit y) <=> corthogonal x y) ∧ (corthogonal (cunit x) y <=> corthogonal x y)
  #|thm CORTHOGONAL_RUNIT = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal x (cunit y) <=> corthogonal x y
  #|thm CORTHOGONAL_LUNIT = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal (cunit x) y <=> corthogonal x y
  #|thm CORTHOGONAL_PROJECTION = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal (cvector_sub x (cvector_mul (cdot x (cunit y)) (cunit y))) y
  #|thm CDOT_PYTHAGOREAN = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), corthogonal x y ==> cnorm2 (cvector_add x y) = real_add (cnorm2 x) (cnorm2 y)
  #|thm CDOT_CAUCHY_SCHWARZ_POW_2 = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), real_le (real_pow (vector_norm (cdot x y)) 2) (real_mul (cnorm2 x) (cnorm2 y))
  #|thm CDOT_CAUCHY_SCHWARZ = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), real_le (vector_norm (cdot x y)) (real_mul (cnorm x) (cnorm y))
  #|thm CDOT_CAUCHY_SCHWARZ_POW_2_EQUAL = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), real_pow (vector_norm (cdot x y)) 2 = real_mul (cnorm2 x) (cnorm2 y) <=> collinear_cvectors x y
  #|thm CDOT_CAUCHY_SCHWARZ_EQUAL = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), vector_norm (cdot x y) = real_mul (cnorm x) (cnorm y) <=> collinear_cvectors x y
  #|thm CNORM_TRIANGLE = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), real_le (cnorm (cvector_add x y)) (real_add (cnorm x) (cnorm y))
  #|thm REAL_ABS_SUB_CNORM = |- ∀ x y : cart(cart(real, tybit0(`1`)), 'N), real_le (real_abs (real_sub (cnorm x) (cnorm y))) (cnorm (cvector_sub x y))
  #|thm cvsum = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(cart(real, tybit0(`1`)), 'N), cvsum s f = lambda[cart(real, tybit0(`1`)), 'N] (λ i : num, vsum s (λ x : 'A, `$` (f x) i))
  #|thm csummable = |- ∀ s : num -> bool, ∀ f : num -> cart(cart(real, tybit0(`1`)), 'N), csummable s f <=> summable s (o cvector_re['N] f) ∧ summable s (o cvector_im['N] f)
  #|thm cinfsum = |- ∀ s : num -> bool, ∀ f : num -> cart(cart(real, tybit0(`1`)), 'N), cinfsum s f = cvector_add (vector_to_cvector (infsum s (λ x : num, cvector_re (f x)))) (cvector_mul ii (vector_to_cvector (infsum s (λ x : num, cvector_im (f x)))))
  #|thm CSUMMABLE_FLATTEN_CVECTOR = |- ∀ s : num -> bool, ∀ f : num -> cart(cart(real, tybit0(`1`)), 'N), csummable s f <=> summable s (o cvector_flatten['N] f)
  #|thm FLATTEN_CINFSUM = |- ∀ s : num -> bool, ∀ f : num -> cart(cart(real, tybit0(`1`)), 'N), csummable s f ==> cinfsum s f = cvector_unflatten (infsum s (o cvector_flatten['N] f))
  #|thm CSUMMABLE_LINEAR = |- ∀ f : num -> cart(cart(real, tybit0(`1`)), 'N), ∀ h : cart(cart(real, tybit0(`1`)), 'N) -> cart(cart(real, tybit0(`1`)), 'M), ∀ s : num -> bool, csummable s f ∧ clinear h ==> csummable s (o h f)
  #|thm CINFSUM_LINEAR = |- ∀ f : num -> cart(cart(real, tybit0(`1`)), 'M), ∀ h : cart(cart(real, tybit0(`1`)), 'M) -> cart(cart(real, tybit0(`1`)), 'N), ∀ s : num -> bool, csummable s f ∧ clinear h ==> cinfsum s (o h f) = h (cinfsum s f)
  #|
  #|state pair_def real_of_complex
  #|state pair_def vector_const
  #|state pair_def vector_map
  #|state pair_def vector_map2
  #|state pair_def vector_map3
  #|state pair_def vector_zip
  #|state pair_def vector_unzip
  #|state pair_def cvector_zero
  #|state pair_def cvector_neg
  #|state pair_def cvector_add
  #|state pair_def cvector_sub
  #|state pair_def cvector_mul
  #|state pair_def clinear
  #|state pair_def cvector_re
  #|state pair_def cvector_im
  #|state pair_def vector_to_cvector
  #|state pair_def cvector_flatten
  #|state pair_def complex_vector
  #|state pair_def cvector_unflatten
  #|state pair_def cvector_cnj
  #|state pair_def ccross
  #|state pair_def cdot
  #|state pair_def cnorm2
  #|state pair_def cnorm
  #|state pair_def cunit
  #|state pair_def collinear_cvectors
  #|state pair_def corthogonal
  #|state pair_def cvsum
  #|state pair_def csummable
  #|state pair_def cinfsum

///|
fn init {
  @theory.register_interface("Multivariate/cvectors", theory_interface)
}
