// Checked-in human-readable theory interface for Multivariate/vectors.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/multivariate/vectors`.

///|
pub let theory_interface : String =
  #|theory "Multivariate/vectors"
  #|
  #|const vector_add : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N)
  #|const vector_sub : cart(real, 'N) -> cart(real, 'N) -> cart(real, 'N)
  #|const vector_neg : cart(real, 'N) -> cart(real, 'N)
  #|const `%` : real -> cart(real, 'N) -> cart(real, 'N)
  #|const vec : num -> cart(real, 'N)
  #|const dot : cart(real, 'N) -> cart(real, 'N) -> real
  #|const vector_norm : cart(real, '?1) -> real
  #|const distance : prod(cart(real, '?1), cart(real, '?1)) -> real
  #|const vsum : ('A -> bool) -> ('A -> cart(real, 'N)) -> cart(real, 'N)
  #|const basis : num -> cart(real, '?1)
  #|const orthogonal : cart(real, '?1) -> cart(real, '?1) -> bool
  #|const linear : (cart(real, 'M) -> cart(real, 'N)) -> bool
  #|const bilinear : (cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3)) -> bool
  #|const adjoint : (cart(real, 'M) -> cart(real, 'N)) -> cart(real, 'N) -> cart(real, 'M)
  #|const `%%` : real -> cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M)
  #|const matrix_neg : cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M)
  #|const matrix_add : cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M)
  #|const matrix_sub : cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M) -> cart(cart(real, 'N), 'M)
  #|const matrix_mul : cart(cart(real, 'N), 'M) -> cart(cart(real, 'P), 'N) -> cart(cart(real, 'P), 'M)
  #|const matrix_vector_mul : cart(cart(real, 'N), 'M) -> cart(real, 'N) -> cart(real, 'M)
  #|const vector_matrix_mul : cart(real, 'M) -> cart(cart(real, 'N), 'M) -> cart(real, 'N)
  #|const mat : num -> cart(cart(real, 'N), 'M)
  #|const transp : cart(cart(real, 'N), 'M) -> cart(cart(real, 'M), 'N)
  #|const row : num -> cart(cart(real, 'N), 'M) -> cart(real, 'N)
  #|const column : num -> cart(cart(real, 'N), 'M) -> cart(real, 'M)
  #|const rows : cart(cart(real, 'N), 'M) -> cart(real, 'N) -> bool
  #|const columns : cart(cart(real, 'N), 'M) -> cart(real, 'M) -> bool
  #|const symmetric_matrix : cart(cart(real, 'N), 'N) -> bool
  #|const normal_matrix : cart(cart(real, 'N), 'N) -> bool
  #|const invertible : cart(cart(real, 'N), 'M) -> bool
  #|const matrix : (cart(real, 'M) -> cart(real, 'N)) -> cart(cart(real, 'M), 'N)
  #|const onorm : (cart(real, 'M) -> cart(real, 'N)) -> real
  #|const lift : real -> cart(real, `1`)
  #|const drop : cart(real, `1`) -> real
  #|const indicator : (cart(real, 'M) -> bool) -> cart(real, 'M) -> cart(real, `1`)
  #|const dropout : num -> cart(real, 'M) -> cart(real, 'N)
  #|const pushin : num -> '?1 -> cart('?1, '?2) -> cart('?1, '?3)
  #|const subspace : (cart(real, '?1) -> bool) -> bool
  #|const span : (cart(real, '?1) -> bool) -> cart(real, '?1) -> bool
  #|const dependent : (cart(real, '?1) -> bool) -> bool
  #|const independent : (cart(real, '?1) -> bool) -> bool
  #|const dim : (cart(real, 'N) -> bool) -> num
  #|const euclidean_matroid : matroid(cart(real, 'N))
  #|const rowvector : cart(real, 'N) -> cart(cart(real, 'N), `1`)
  #|const columnvector : cart(real, 'N) -> cart(cart(real, `1`), 'N)
  #|const rank : cart(cart(real, 'M), 'N) -> num
  #|const matrix_inv : cart(cart(real, 'M), 'N) -> cart(cart(real, 'N), 'M)
  #|const infnorm : cart(real, 'N) -> real
  #|const collinear : (cart(real, '?1) -> bool) -> bool
  #|const between : cart(real, '?1) -> prod(cart(real, '?1), cart(real, '?1)) -> bool
  #|const midpoint : prod(cart(real, '?1), cart(real, '?1)) -> cart(real, '?1)
  #|const open_interval : prod(cart(real, 'N), cart(real, 'N)) -> cart(real, 'N) -> bool
  #|const closed_interval : list(prod(cart(real, 'N), cart(real, 'N))) -> cart(real, 'N) -> bool
  #|
  #|def vector_add['N] = (λ _v1 _v2 : cart(real, 'N), lambda[real, 'N] (λ i : num, real_add (`$` _v1 i) (`$` _v2 i)))
  #|def vector_sub['N] = (λ _v1 _v2 : cart(real, 'N), lambda[real, 'N] (λ i : num, real_sub (`$` _v1 i) (`$` _v2 i)))
  #|def vector_neg['N] = (λ _v1 : cart(real, 'N), lambda[real, 'N] (λ i : num, real_neg (`$` _v1 i)))
  #|def `%`['N] = (λ _v1 : real, λ _v2 : cart(real, 'N), lambda[real, 'N] (λ i : num, real_mul _v1 (`$` _v2 i)))
  #|def vec['N] = (λ _v1 : num, lambda[real, 'N] (λ i : num, real_of_num _v1))
  #|def dot['N] = (λ _v1 _v2 : cart(real, 'N), sum (`..` 1 (dimindex UNIV['N])) (λ i : num, real_mul (`$` _v1 i) (`$` _v2 i)))
  #|def vector_norm['?1] = (λ _v1 : cart(real, '?1), sqrt (dot _v1 _v1))
  #|def distance['?1] = (λ _v1 : prod(cart(real, '?1), cart(real, '?1)), vector_norm (vector_sub (FST _v1) (SND _v1)))
  #|def vsum['A, 'N] = (λ _v1 : 'A -> bool, λ _v2 : 'A -> cart(real, 'N), lambda[real, 'N] (λ i : num, sum _v1 (λ x : 'A, `$` (_v2 x) i)))
  #|def basis['?1] = (λ _v1 : num, lambda[real, '?1] (λ i : num, COND (i = _v1) (real_of_num 1) (real_of_num 0)))
  #|def orthogonal['?1] = (λ _v1 _v2 : cart(real, '?1), dot _v1 _v2 = real_of_num 0)
  #|def linear['M, 'N] = (λ _v1 : cart(real, 'M) -> cart(real, 'N), (∀ x y : cart(real, 'M), _v1 (vector_add x y) = vector_add (_v1 x) (_v1 y)) ∧ (∀ c : real, ∀ x : cart(real, 'M), _v1 (`%` c x) = `%` c (_v1 x)))
  #|def bilinear['?1, '?2, '?3] = (λ _v1 : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), (∀ x : cart(real, '?1), linear (λ y : cart(real, '?2), _v1 x y)) ∧ (∀ y : cart(real, '?2), linear (λ x : cart(real, '?1), _v1 x y)))
  #|def adjoint['M, 'N] = (λ _v1 : cart(real, 'M) -> cart(real, 'N), `@` (λ f' : cart(real, 'N) -> cart(real, 'M), ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot (_v1 x) y = dot x (f' y)))
  #|def `%%`['N, 'M] = (λ _v1 : real, λ _v2 : cart(cart(real, 'N), 'M), lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_mul _v1 (`$` (`$` _v2 i) j))))
  #|def matrix_neg['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_neg (`$` (`$` _v1 i) j))))
  #|def matrix_add['N, 'M] = (λ _v1 _v2 : cart(cart(real, 'N), 'M), lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_add (`$` (`$` _v1 i) j) (`$` (`$` _v2 i) j))))
  #|def matrix_sub['N, 'M] = (λ _v1 _v2 : cart(cart(real, 'N), 'M), lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_sub (`$` (`$` _v1 i) j) (`$` (`$` _v2 i) j))))
  #|def matrix_mul['N, 'M, 'P] = (λ _v1 : cart(cart(real, 'N), 'M), λ _v2 : cart(cart(real, 'P), 'N), lambda[cart(real, 'P), 'M] (λ i : num, lambda[real, 'P] (λ j : num, sum (`..` 1 (dimindex UNIV['N])) (λ k : num, real_mul (`$` (`$` _v1 i) k) (`$` (`$` _v2 k) j)))))
  #|def matrix_vector_mul['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), λ _v2 : cart(real, 'N), lambda[real, 'M] (λ i : num, sum (`..` 1 (dimindex UNIV['N])) (λ j : num, real_mul (`$` (`$` _v1 i) j) (`$` _v2 j))))
  #|def vector_matrix_mul['M, 'N] = (λ _v1 : cart(real, 'M), λ _v2 : cart(cart(real, 'N), 'M), lambda[real, 'N] (λ j : num, sum (`..` 1 (dimindex UNIV['M])) (λ i : num, real_mul (`$` (`$` _v2 i) j) (`$` _v1 i))))
  #|def mat['N, 'M] = (λ _v1 : num, lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, COND (i = j) (real_of_num _v1) (real_of_num 0))))
  #|def transp['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, `$` (`$` _v1 j) i)))
  #|def row['N, 'M] = (λ _v1 : num, λ _v2 : cart(cart(real, 'N), 'M), lambda[real, 'N] (λ j : num, `$` (`$` _v2 _v1) j))
  #|def column['N, 'M] = (λ _v1 : num, λ _v2 : cart(cart(real, 'N), 'M), lambda[real, 'M] (λ i : num, `$` (`$` _v2 i) _v1))
  #|def rows['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['M]) (row i _v1)))
  #|def columns['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (column i _v1)))
  #|def symmetric_matrix['N] = (λ _v1 : cart(cart(real, 'N), 'N), transp _v1 = _v1)
  #|def normal_matrix['N] = (λ _v1 : cart(cart(real, 'N), 'N), matrix_mul (transp _v1) _v1 = matrix_mul _v1 (transp _v1))
  #|def invertible['N, 'M] = (λ _v1 : cart(cart(real, 'N), 'M), ∃ A' : cart(cart(real, 'M), 'N), matrix_mul _v1 A' = mat['M, 'M] 1 ∧ matrix_mul A' _v1 = mat['N, 'N] 1)
  #|def matrix['M, 'N] = (λ _v1 : cart(real, 'M) -> cart(real, 'N), lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, `$` (_v1 (basis['M] j)) i)))
  #|def onorm['M, 'N] = (λ _v1 : cart(real, 'M) -> cart(real, 'N), sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (vector_norm x = real_of_num 1) (vector_norm (_v1 x)))))
  #|def lift = (λ _v1 : real, lambda[real, `1`] (λ i : num, _v1))
  #|def drop = (λ _v1 : cart(real, `1`), `$` _v1 1)
  #|def indicator['M] = (λ _v1 : cart(real, 'M) -> bool, λ x : cart(real, 'M), COND (IN x _v1) (vec[`1`] 1) (vec[`1`] 0))
  #|def dropout['M, 'N] = (λ _v1 : num, λ _v2 : cart(real, 'M), lambda[real, 'N] (λ i : num, COND (i < _v1 ∧ i <= dimindex UNIV['M]) (`$` _v2 i) (COND (i + 1 <= dimindex UNIV['M]) (`$` _v2 (i + 1)) (real_of_num 0))))
  #|def pushin['?1, '?2, '?3] = (λ _v1 : num, λ _v2 : '?1, λ _v3 : cart('?1, '?2), lambda['?1, '?3] (λ i : num, COND (i < _v1) (`$` _v3 i) (COND (i = _v1) _v2 (`$` _v3 (i - 1)))))
  #|def subspace['?1] = (λ _v1 : cart(real, '?1) -> bool, IN (vec['?1] 0) _v1 ∧ (∀ x y : cart(real, '?1), IN x _v1 ∧ IN y _v1 ==> IN (vector_add x y) _v1) ∧ (∀ c : real, ∀ x : cart(real, '?1), IN x _v1 ==> IN (`%` c x) _v1))
  #|def span['?1] = (λ _v1 : cart(real, '?1) -> bool, hull subspace['?1] _v1)
  #|def dependent['?1] = (λ _v1 : cart(real, '?1) -> bool, ∃ a : cart(real, '?1), IN a _v1 ∧ IN a (span (DELETE _v1 a)))
  #|def independent['?1] = (λ _v1 : cart(real, '?1) -> bool, ¬dependent _v1)
  #|def dim['N] = (λ _v1 : cart(real, 'N) -> bool, `@` (λ n : num, ∃ b : cart(real, 'N) -> bool, SUBSET b _v1 ∧ independent b ∧ SUBSET _v1 (span b) ∧ HAS_SIZE b n))
  #|def euclidean_matroid['N] = matroid (UNIV[cart(real, 'N)], span['N])
  #|def rowvector['N] = (λ _v1 : cart(real, 'N), lambda[cart(real, 'N), `1`] (λ i : num, lambda[real, 'N] (λ j : num, `$` _v1 j)))
  #|def columnvector['N] = (λ _v1 : cart(real, 'N), lambda[cart(real, `1`), 'N] (λ i : num, lambda[real, `1`] (λ j : num, `$` _v1 i)))
  #|def rank['M, 'N] = (λ _v1 : cart(cart(real, 'M), 'N), dim (columns _v1))
  #|def matrix_inv['M, 'N] = (λ _v1 : cart(cart(real, 'M), 'N), matrix (λ y : cart(real, 'N), `@` (λ x : cart(real, 'M), (∀ w : cart(real, 'M), matrix_vector_mul _v1 w = vec['N] 0 ==> orthogonal x w) ∧ (∀ z : cart(real, 'M), orthogonal (vector_sub y (matrix_vector_mul _v1 x)) (matrix_vector_mul _v1 z)))))
  #|def infnorm['N] = `@` (λ infnorm : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> cart(real, 'N) -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ x : cart(real, 'N), infnorm _v1 x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))))) (105, 110, 102, 110, 111, 114, 109)
  #|def collinear['?1] = (λ _v1 : cart(real, '?1) -> bool, ∃ u : cart(real, '?1), ∀ x y : cart(real, '?1), IN x _v1 ∧ IN y _v1 ==> (∃ c : real, vector_sub x y = `%` c u))
  #|def between['?1] = (λ _v1 : cart(real, '?1), λ _v2 : prod(cart(real, '?1), cart(real, '?1)), distance (FST _v2, SND _v2) = real_add (distance (FST _v2, _v1)) (distance (_v1, SND _v2)))
  #|def midpoint['?1] = (λ _v1 : prod(cart(real, '?1), cart(real, '?1)), `%` (real_inv (real_of_num 2)) (vector_add (FST _v1) (SND _v1)))
  #|def open_interval['N] = (λ _v1 : prod(cart(real, 'N), cart(real, 'N)), GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` (FST _v1) i) (`$` x i) ∧ real_lt (`$` x i) (`$` (SND _v1) i)) x))
  #|def closed_interval['N] = (λ _v1 : list(prod(cart(real, 'N), cart(real, 'N))), GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` (FST (HD _v1)) i) (`$` x i) ∧ real_le (`$` x i) (`$` (SND (HD _v1)) i)) x))
  #|
  #|thm FORALL_1 = [P : num -> bool] |- (∀ i : num, 1 <= i ∧ i <= 1 ==> P i) <=> P 1
  #|thm FORALL_2 = |- ∀ P : num -> bool, (∀ i : num, 1 <= i ∧ i <= 2 ==> P i) <=> P 1 ∧ P 2
  #|thm FORALL_3 = |- ∀ P : num -> bool, (∀ i : num, 1 <= i ∧ i <= 3 ==> P i) <=> P 1 ∧ P 2 ∧ P 3
  #|thm FORALL_4 = |- ∀ P : num -> bool, (∀ i : num, 1 <= i ∧ i <= 4 ==> P i) <=> P 1 ∧ P 2 ∧ P 3 ∧ P 4
  #|thm SUM_1 = [f : num -> real] |- sum (`..` 1 1) f = f 1
  #|thm SUM_2 = |- ∀ t : num -> real, sum (`..` 1 2) t = real_add (t 1) (t 2)
  #|thm SUM_3 = |- ∀ t : num -> real, sum (`..` 1 3) t = real_add (t 1) (real_add (t 2) (t 3))
  #|thm SUM_4 = |- ∀ t : num -> real, sum (`..` 1 4) t = real_add (t 1) (real_add (t 2) (real_add (t 3) (t 4)))
  #|thm vector_add = |- ∀ x y : cart(real, 'N), vector_add x y = lambda[real, 'N] (λ i : num, real_add (`$` x i) (`$` y i))
  #|thm vector_sub = |- ∀ x y : cart(real, 'N), vector_sub x y = lambda[real, 'N] (λ i : num, real_sub (`$` x i) (`$` y i))
  #|thm vector_neg = |- ∀ x : cart(real, 'N), vector_neg x = lambda[real, 'N] (λ i : num, real_neg (`$` x i))
  #|thm vector_mul = |- ∀ c : real, ∀ x : cart(real, 'N), `%` c x = lambda[real, 'N] (λ i : num, real_mul c (`$` x i))
  #|thm vec = |- ∀ n : num, vec['N] n = lambda[real, 'N] (λ i : num, real_of_num n)
  #|thm dot = |- ∀ x y : cart(real, 'N), dot x y = sum (`..` 1 (dimindex UNIV['N])) (λ i : num, real_mul (`$` x i) (`$` y i))
  #|thm DOT_1 = [x : cart(real, `1`), y : cart(real, `1`)] |- dot x y = real_mul (`$` x 1) (`$` y 1)
  #|thm DOT_2 = [x : cart(real, tybit0(`1`)), y : cart(real, tybit0(`1`))] |- dot x y = real_add (real_mul (`$` x 1) (`$` y 1)) (real_mul (`$` x 2) (`$` y 2))
  #|thm DOT_3 = [x : cart(real, tybit1(`1`)), y : cart(real, tybit1(`1`))] |- dot x y = real_add (real_mul (`$` x 1) (`$` y 1)) (real_add (real_mul (`$` x 2) (`$` y 2)) (real_mul (`$` x 3) (`$` y 3)))
  #|thm DOT_4 = [x : cart(real, tybit0(tybit0(`1`))), y : cart(real, tybit0(tybit0(`1`)))] |- dot x y = real_add (real_mul (`$` x 1) (`$` y 1)) (real_add (real_mul (`$` x 2) (`$` y 2)) (real_add (real_mul (`$` x 3) (`$` y 3)) (real_mul (`$` x 4) (`$` y 4))))
  #|thm VEC_COMPONENT = |- ∀ k i : num, `$` (vec['N] k) i = real_of_num k
  #|thm VECTOR_ADD_COMPONENT = |- ∀ x y : cart(real, 'N), ∀ i : num, `$` (vector_add x y) i = real_add (`$` x i) (`$` y i)
  #|thm VECTOR_SUB_COMPONENT = |- ∀ x y : cart(real, 'N), ∀ i : num, `$` (vector_sub x y) i = real_sub (`$` x i) (`$` y i)
  #|thm VECTOR_NEG_COMPONENT = |- ∀ x : cart(real, 'N), ∀ i : num, `$` (vector_neg x) i = real_neg (`$` x i)
  #|thm VECTOR_MUL_COMPONENT = |- ∀ c : real, ∀ x : cart(real, 'N), ∀ i : num, `$` (`%` c x) i = real_mul c (`$` x i)
  #|thm COND_COMPONENT = [b : bool, x : cart('?1, '?2), y : cart('?1, '?2), i : num] |- `$` (COND b x y) i = COND b (`$` x i) (`$` y i)
  #|thm VECTOR_ADD_SYM = |- ∀ x y : cart(real, 'N), vector_add x y = vector_add y x
  #|thm VECTOR_ADD_LID = |- ∀ x : cart(real, '?1), vector_add (vec['?1] 0) x = x
  #|thm VECTOR_ADD_RID = |- ∀ x : cart(real, '?1), vector_add x (vec['?1] 0) = x
  #|thm VECTOR_SUB_REFL = |- ∀ x : cart(real, '?1), vector_sub x x = vec['?1] 0
  #|thm VECTOR_ADD_LINV = |- ∀ x : cart(real, '?1), vector_add (vector_neg x) x = vec['?1] 0
  #|thm VECTOR_ADD_RINV = |- ∀ x : cart(real, '?1), vector_add x (vector_neg x) = vec['?1] 0
  #|thm VECTOR_SUB_RADD = |- ∀ x y : cart(real, 'N), vector_sub x (vector_add x y) = vector_neg y
  #|thm VECTOR_NEG_SUB = |- ∀ x y : cart(real, 'N), vector_neg (vector_sub x y) = vector_sub y x
  #|thm VECTOR_SUB_EQ = |- ∀ x y : cart(real, '?1), vector_sub x y = vec['?1] 0 <=> x = y
  #|thm VECTOR_MUL_ASSOC = |- ∀ a b : real, ∀ x : cart(real, '?1), `%` a (`%` b x) = `%` (real_mul a b) x
  #|thm VECTOR_MUL_LID = |- ∀ x : cart(real, '?1), `%` (real_of_num 1) x = x
  #|thm VECTOR_MUL_LZERO = |- ∀ x : cart(real, '?1), `%` (real_of_num 0) x = vec['?1] 0
  #|thm VECTOR_SUB_ADD = [y : cart(real, 'N), x : cart(real, 'N)] |- vector_add (vector_sub x y) y = x
  #|thm VECTOR_SUB_ADD2 = [y : cart(real, 'N), x : cart(real, 'N)] |- vector_add y (vector_sub x y) = x
  #|thm VECTOR_ADD_LDISTRIB = [x : cart(real, '?1), c : real, y : cart(real, '?1)] |- `%` c (vector_add x y) = vector_add (`%` c x) (`%` c y)
  #|thm VECTOR_SUB_LDISTRIB = [x : cart(real, '?1), c : real, y : cart(real, '?1)] |- `%` c (vector_sub x y) = vector_sub (`%` c x) (`%` c y)
  #|thm VECTOR_ADD_RDISTRIB = [a : real, b : real, x : cart(real, '?1)] |- `%` (real_add a b) x = vector_add (`%` a x) (`%` b x)
  #|thm VECTOR_SUB_RDISTRIB = [a : real, b : real, x : cart(real, '?1)] |- `%` (real_sub a b) x = vector_sub (`%` a x) (`%` b x)
  #|thm VECTOR_ADD_SUB = [x : cart(real, 'N), y : cart(real, 'N)] |- vector_sub (vector_add x y) x = y
  #|thm VECTOR_EQ_ADDR = [x : cart(real, '?1), y : cart(real, '?1)] |- vector_add x y = x <=> y = vec['?1] 0
  #|thm VECTOR_SUB = [x : cart(real, 'N), y : cart(real, 'N)] |- vector_sub x y = vector_add x (vector_neg y)
  #|thm VECTOR_SUB_RZERO = [x : cart(real, '?1)] |- vector_sub x (vec['?1] 0) = x
  #|thm VECTOR_MUL_RZERO = [c : real] |- `%` c (vec['?1] 0) = vec['?1] 0
  #|thm VECTOR_NEG_MINUS1 = [x : cart(real, '?1)] |- vector_neg x = `%` (real_neg (real_of_num 1)) x
  #|thm VECTOR_ADD_ASSOC = [x : cart(real, 'N), y : cart(real, 'N), z : cart(real, 'N)] |- vector_add x (vector_add y z) = vector_add (vector_add x y) z
  #|thm VECTOR_SUB_LZERO = [x : cart(real, '?1)] |- vector_sub (vec['?1] 0) x = vector_neg x
  #|thm VECTOR_NEG_NEG = [x : cart(real, 'N)] |- vector_neg (vector_neg x) = x
  #|thm VECTOR_MUL_LNEG = [c : real, x : cart(real, '?1)] |- `%` (real_neg c) x = vector_neg (`%` c x)
  #|thm VECTOR_MUL_RNEG = [c : real, x : cart(real, '?1)] |- `%` c (vector_neg x) = vector_neg (`%` c x)
  #|thm VECTOR_NEG_0 = |- vector_neg (vec['?1] 0) = vec['?1] 0
  #|thm VECTOR_NEG_EQ_0 = [x : cart(real, '?1)] |- vector_neg x = vec['?1] 0 <=> x = vec['?1] 0
  #|thm VECTOR_EQ_NEG2 = |- ∀ x y : cart(real, 'N), vector_neg x = vector_neg y <=> x = y
  #|thm VECTOR_ADD_AC = [n : cart(real, 'N), m : cart(real, 'N), p : cart(real, 'N)] |- vector_add m n = vector_add n m ∧ vector_add (vector_add m n) p = vector_add m (vector_add n p) ∧ vector_add m (vector_add n p) = vector_add n (vector_add m p)
  #|thm VEC_EQ = |- ∀ m n : num, vec['?1] m = vec['?1] n <=> m = n
  #|thm SUMS_SYM = |- ∀ s t : cart(real, 'N) -> bool, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (vector_add x y)) = GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ y x : cart(real, 'N), SETSPEC `GEN%PVAR%2` (IN y t ∧ IN x s) (vector_add y x))
  #|thm SUMS_ASSOC = |- ∀ s t u : cart(real, 'N) -> bool, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ w z : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN w (GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%2` (IN x s ∧ IN y t) (vector_add x y))) ∧ IN z u) (vector_add w z)) = GSPEC (λ `GEN%PVAR%3` : cart(real, 'N), ∃ x v : cart(real, 'N), SETSPEC `GEN%PVAR%3` (IN x s ∧ IN v (GSPEC (λ `GEN%PVAR%4` : cart(real, 'N), ∃ y z : cart(real, 'N), SETSPEC `GEN%PVAR%4` (IN y t ∧ IN z u) (vector_add y z)))) (vector_add x v))
  #|thm EUCLIDEAN_SPACE_INFINITE = |- INFINITE UNIV[cart(real, 'N)]
  #|thm DOT_SYM = |- ∀ x y : cart(real, '?1), dot x y = dot y x
  #|thm DOT_LADD = |- ∀ x y z : cart(real, '?1), dot (vector_add x y) z = real_add (dot x z) (dot y z)
  #|thm DOT_RADD = |- ∀ x y z : cart(real, '?1), dot x (vector_add y z) = real_add (dot x y) (dot x z)
  #|thm DOT_LSUB = |- ∀ x y z : cart(real, '?1), dot (vector_sub x y) z = real_sub (dot x z) (dot y z)
  #|thm DOT_RSUB = |- ∀ x y z : cart(real, '?1), dot x (vector_sub y z) = real_sub (dot x y) (dot x z)
  #|thm DOT_LMUL = |- ∀ c : real, ∀ x y : cart(real, '?1), dot (`%` c x) y = real_mul c (dot x y)
  #|thm DOT_RMUL = |- ∀ c : real, ∀ x y : cart(real, '?1), dot x (`%` c y) = real_mul c (dot x y)
  #|thm DOT_LNEG = |- ∀ x y : cart(real, '?1), dot (vector_neg x) y = real_neg (dot x y)
  #|thm DOT_RNEG = |- ∀ x y : cart(real, '?1), dot x (vector_neg y) = real_neg (dot x y)
  #|thm DOT_LZERO = |- ∀ x : cart(real, '?1), dot (vec['?1] 0) x = real_of_num 0
  #|thm DOT_RZERO = |- ∀ x : cart(real, '?1), dot x (vec['?1] 0) = real_of_num 0
  #|thm DOT_POS_LE = |- ∀ x : cart(real, '?1), real_le (real_of_num 0) (dot x x)
  #|thm DOT_EQ_0 = |- ∀ x : cart(real, 'N), dot x x = real_of_num 0 <=> x = vec['N] 0
  #|thm DOT_POS_LT = |- ∀ x : cart(real, '?1), real_lt (real_of_num 0) (dot x x) <=> ¬(x = vec['?1] 0)
  #|thm FORALL_DOT_EQ_0 = |- (∀ y : cart(real, '?1), (∀ x : cart(real, '?1), dot x y = real_of_num 0) <=> y = vec['?1] 0) ∧ (∀ x : cart(real, '?2), (∀ y : cart(real, '?2), dot x y = real_of_num 0) <=> x = vec['?2] 0)
  #|thm REFLECT_UNIV = |- IMAGE vector_neg['N] UNIV[cart(real, 'N)] = UNIV[cart(real, 'N)]
  #|thm TRANSLATION_UNIV = |- ∀ a : cart(real, 'N), IMAGE (λ x : cart(real, 'N), vector_add a x) UNIV[cart(real, 'N)] = UNIV[cart(real, 'N)]
  #|thm TRANSLATION_SUBSET_GALOIS_RIGHT = |- ∀ s t : cart(real, 'N) -> bool, ∀ a : cart(real, 'N), SUBSET s (IMAGE (λ x : cart(real, 'N), vector_add a x) t) <=> SUBSET (IMAGE (λ x : cart(real, 'N), vector_add (vector_neg a) x) s) t
  #|thm TRANSLATION_SUBSET_GALOIS_LEFT = |- ∀ s t : cart(real, 'N) -> bool, ∀ a : cart(real, 'N), SUBSET (IMAGE (λ x : cart(real, 'N), vector_add a x) s) t <=> SUBSET s (IMAGE (λ x : cart(real, 'N), vector_add (vector_neg a) x) t)
  #|thm TRANSLATION_GALOIS = |- ∀ s t : cart(real, 'N) -> bool, ∀ a : cart(real, 'N), s = IMAGE (λ x : cart(real, 'N), vector_add a x) t <=> t = IMAGE (λ x : cart(real, 'N), vector_add (vector_neg a) x) s
  #|thm IN_TRANSLATION_GALOIS = |- ∀ s : cart(real, 'N) -> bool, ∀ a b : cart(real, 'N), IN b (IMAGE (λ x : cart(real, 'N), vector_add a x) s) <=> IN (vector_sub b a) s
  #|thm IN_TRANSLATION_GALOIS_ALT = |- ∀ s : cart(real, 'N) -> bool, ∀ a b : cart(real, 'N), IN (vector_add a b) s <=> IN b (IMAGE (λ x : cart(real, 'N), vector_add (vector_neg a) x) s)
  #|thm FORALL_DIMINDEX_1 = [P : num -> bool] |- (∀ i : num, 1 <= i ∧ i <= dimindex UNIV[`1`] ==> P i) <=> P 1
  #|thm VECTOR_ONE = |- ∀ x : cart(real, `1`), x = lambda[real, `1`] (λ i : num, `$` x 1)
  #|thm FORALL_REAL_ONE = [P : cart(real, `1`) -> bool] |- (∀ x : cart(real, `1`), P x) <=> (∀ x : real, P (lambda[real, `1`] (λ i : num, x)))
  #|thm vector_norm = |- ∀ x : cart(real, '?1), vector_norm x = sqrt (dot x x)
  #|thm dist = |- ∀ x y : cart(real, '?1), distance (x, y) = vector_norm (vector_sub x y)
  #|thm NORM_REAL = |- ∀ x : cart(real, `1`), vector_norm x = real_abs (`$` x 1)
  #|thm DIST_REAL = |- ∀ x y : cart(real, `1`), distance (x, y) = real_abs (real_sub (`$` x 1) (`$` y 1))
  #|thm NORM_0 = |- vector_norm (vec['?1] 0) = real_of_num 0
  #|thm NORM_POS_LE = |- ∀ x : cart(real, '?1), real_le (real_of_num 0) (vector_norm x)
  #|thm NORM_NEG = |- ∀ x : cart(real, '?1), vector_norm (vector_neg x) = vector_norm x
  #|thm NORM_SUB = |- ∀ x y : cart(real, '?1), vector_norm (vector_sub x y) = vector_norm (vector_sub y x)
  #|thm NORM_MUL = |- ∀ a : real, ∀ x : cart(real, '?1), vector_norm (`%` a x) = real_mul (real_abs a) (vector_norm x)
  #|thm NORM_EQ_0_DOT = |- ∀ x : cart(real, '?1), vector_norm x = real_of_num 0 <=> dot x x = real_of_num 0
  #|thm NORM_EQ_0 = |- ∀ x : cart(real, '?1), vector_norm x = real_of_num 0 <=> x = vec['?1] 0
  #|thm NORM_POS_LT = |- ∀ x : cart(real, '?1), real_lt (real_of_num 0) (vector_norm x) <=> ¬(x = vec['?1] 0)
  #|thm NORM_POW_2 = |- ∀ x : cart(real, '?1), real_pow (vector_norm x) 2 = dot x x
  #|thm NORM_EQ_0_IMP = |- ∀ x : cart(real, '?1), vector_norm x = real_of_num 0 ==> x = vec['?1] 0
  #|thm NORM_LE_0 = |- ∀ x : cart(real, '?1), real_le (vector_norm x) (real_of_num 0) <=> x = vec['?1] 0
  #|thm VECTOR_MUL_EQ_0 = |- ∀ a : real, ∀ x : cart(real, '?1), `%` a x = vec['?1] 0 <=> a = real_of_num 0 ∨ x = vec['?1] 0
  #|thm VECTOR_MUL_LCANCEL = |- ∀ a : real, ∀ x y : cart(real, '?1), `%` a x = `%` a y <=> a = real_of_num 0 ∨ x = y
  #|thm VECTOR_MUL_RCANCEL = |- ∀ a b : real, ∀ x : cart(real, '?1), `%` a x = `%` b x <=> a = b ∨ x = vec['?1] 0
  #|thm VECTOR_MUL_LCANCEL_IMP = |- ∀ a : real, ∀ x y : cart(real, '?1), ¬(a = real_of_num 0) ∧ `%` a x = `%` a y ==> x = y
  #|thm VECTOR_MUL_RCANCEL_IMP = |- ∀ a b : real, ∀ x : cart(real, '?1), ¬(x = vec['?1] 0) ∧ `%` a x = `%` b x ==> a = b
  #|thm NORM_CAUCHY_SCHWARZ = |- ∀ x y : cart(real, 'N), real_le (dot x y) (real_mul (vector_norm x) (vector_norm y))
  #|thm NORM_CAUCHY_SCHWARZ_ABS = |- ∀ x y : cart(real, 'N), real_le (real_abs (dot x y)) (real_mul (vector_norm x) (vector_norm y))
  #|thm REAL_ABS_NORM = |- ∀ x : cart(real, '?1), real_abs (vector_norm x) = vector_norm x
  #|thm NORM_CAUCHY_SCHWARZ_DIV = |- ∀ x y : cart(real, 'N), real_le (real_abs (real_div (dot x y) (real_mul (vector_norm x) (vector_norm y)))) (real_of_num 1)
  #|thm NORM_TRIANGLE = |- ∀ x y : cart(real, '?1), real_le (vector_norm (vector_add x y)) (real_add (vector_norm x) (vector_norm y))
  #|thm NORM_TRIANGLE_SUB = |- ∀ x y : cart(real, 'N), real_le (vector_norm x) (real_add (vector_norm y) (vector_norm (vector_sub x y)))
  #|thm NORM_TRIANGLE_LE = [e : real] |- ∀ x y : cart(real, '?1), real_le (real_add (vector_norm x) (vector_norm y)) e ==> real_le (vector_norm (vector_add x y)) e
  #|thm NORM_TRIANGLE_LT = [e : real] |- ∀ x y : cart(real, '?1), real_lt (real_add (vector_norm x) (vector_norm y)) e ==> real_lt (vector_norm (vector_add x y)) e
  #|thm COMPONENT_LE_NORM = |- ∀ x : cart(real, 'N), ∀ i : num, real_le (real_abs (`$` x i)) (vector_norm x)
  #|thm NORM_BOUND_COMPONENT_LE = |- ∀ x : cart(real, 'N), ∀ e : real, real_le (vector_norm x) e ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (real_abs (`$` x i)) e)
  #|thm NORM_BOUND_COMPONENT_LT = |- ∀ x : cart(real, 'N), ∀ e : real, real_lt (vector_norm x) e ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (real_abs (`$` x i)) e)
  #|thm NORM_LE_L1 = |- ∀ x : cart(real, 'N), real_le (vector_norm x) (sum (`..` 1 (dimindex UNIV['N])) (λ i : num, real_abs (`$` x i)))
  #|thm REAL_ABS_SUB_NORM = [x : cart(real, '?1), y : cart(real, '?1)] |- real_le (real_abs (real_sub (vector_norm x) (vector_norm y))) (vector_norm (vector_sub x y))
  #|thm NORM_LE = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_le (vector_norm x) (vector_norm y) <=> real_le (dot x x) (dot y y)
  #|thm NORM_LT = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_lt (vector_norm x) (vector_norm y) <=> real_lt (dot x x) (dot y y)
  #|thm NORM_EQ = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), vector_norm x = vector_norm y <=> dot x x = dot y y
  #|thm NORM_EQ_1 = |- ∀ x : cart(real, '?1), vector_norm x = real_of_num 1 <=> dot x x = real_of_num 1
  #|thm NORM_LE_COMPONENTWISE = |- ∀ x y : cart(real, 'N), (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (real_abs (`$` x i)) (real_abs (`$` y i))) ==> real_le (vector_norm x) (vector_norm y)
  #|thm NORM_EQ_COMPONENTWISE = |- ∀ x y : cart(real, 'N), (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_abs (`$` x i) = real_abs (`$` y i)) ==> vector_norm x = vector_norm y
  #|thm L1_LE_NORM = |- ∀ x : cart(real, 'N), real_le (sum (`..` 1 (dimindex UNIV['N])) (λ i : num, real_abs (`$` x i))) (real_mul (sqrt (real_of_num (dimindex UNIV['N]))) (vector_norm x))
  #|thm DIST_INCREASES_ONLINE = |- ∀ a b d : cart(real, '?1), ¬(d = vec['?1] 0) ==> real_gt (distance (a, vector_add b d)) (distance (a, b)) ∨ real_gt (distance (a, vector_sub b d)) (distance (a, b))
  #|thm NORM_INCREASES_ONLINE = |- ∀ a d : cart(real, 'N), ¬(d = vec['N] 0) ==> real_gt (vector_norm (vector_add a d)) (vector_norm a) ∨ real_gt (vector_norm (vector_sub a d)) (vector_norm a)
  #|thm DOT_SQUARE_NORM = |- ∀ x : cart(real, '?1), dot x x = real_pow (vector_norm x) 2
  #|thm NORM_EQ_SQUARE = [a : real] |- ∀ x : cart(real, 'N), vector_norm x = a <=> real_le (real_of_num 0) a ∧ dot x x = real_pow a 2
  #|thm NORM_LE_SQUARE = [a : real] |- ∀ x : cart(real, 'N), real_le (vector_norm x) a <=> real_le (real_of_num 0) a ∧ real_le (dot x x) (real_pow a 2)
  #|thm NORM_GE_SQUARE = [a : real] |- ∀ x : cart(real, 'N), real_ge (vector_norm x) a <=> real_le a (real_of_num 0) ∨ real_ge (dot x x) (real_pow a 2)
  #|thm NORM_LT_SQUARE = [a : real] |- ∀ x : cart(real, 'N), real_lt (vector_norm x) a <=> real_lt (real_of_num 0) a ∧ real_lt (dot x x) (real_pow a 2)
  #|thm NORM_GT_SQUARE = [a : real] |- ∀ x : cart(real, 'N), real_gt (vector_norm x) a <=> real_lt a (real_of_num 0) ∨ real_gt (dot x x) (real_pow a 2)
  #|thm NORM_LT_SQUARE_ALT = [a : real] |- ∀ x : cart(real, 'N), real_lt (vector_norm x) a <=> real_le (real_of_num 0) a ∧ real_lt (dot x x) (real_pow a 2)
  #|thm HOMOMORPHISM_REAL_TO_REAL = |- ∀ f : real -> real, (∀ x y : real, f (real_add x y) = real_add (f x) (f y)) ∧ (∀ x y : real, f (real_mul x y) = real_mul (f x) (f y)) <=> f = (λ x : real, real_of_num 0) ∨ f = (λ x : real, x)
  #|thm DOT_NORM = |- ∀ x y : cart(real, '?1), dot x y = real_div (real_sub (real_sub (real_pow (vector_norm (vector_add x y)) 2) (real_pow (vector_norm x) 2)) (real_pow (vector_norm y) 2)) (real_of_num 2)
  #|thm DOT_NORM_SUB = |- ∀ x y : cart(real, '?1), dot x y = real_div (real_sub (real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2)) (real_pow (vector_norm (vector_sub x y)) 2)) (real_of_num 2)
  #|thm VECTOR_EQ = |- ∀ x y : cart(real, '?1), x = y <=> dot x x = dot x y ∧ dot y y = dot x x
  #|thm DIST_REFL = |- ∀ x : cart(real, '?1), distance (x, x) = real_of_num 0
  #|thm DIST_SYM = |- ∀ x y : cart(real, '?1), distance (x, y) = distance (y, x)
  #|thm DIST_POS_LE = |- ∀ x y : cart(real, '?1), real_le (real_of_num 0) (distance (x, y))
  #|thm REAL_ABS_DIST = |- ∀ x y : cart(real, 'N), real_abs (distance (x, y)) = distance (x, y)
  #|thm DIST_TRIANGLE = |- ∀ x y z : cart(real, 'N), real_le (distance (x, z)) (real_add (distance (x, y)) (distance (y, z)))
  #|thm DIST_TRIANGLE_ALT = |- ∀ x y z : cart(real, '?1), real_le (distance (y, z)) (real_add (distance (x, y)) (distance (x, z)))
  #|thm DIST_EQ_0 = |- ∀ x y : cart(real, '?1), distance (x, y) = real_of_num 0 <=> x = y
  #|thm DIST_POS_LT = |- ∀ x y : cart(real, '?1), ¬(x = y) ==> real_lt (real_of_num 0) (distance (x, y))
  #|thm DIST_NZ = |- ∀ x y : cart(real, '?1), ¬(x = y) <=> real_lt (real_of_num 0) (distance (x, y))
  #|thm DIST_TRIANGLE_LE = |- ∀ x y z : cart(real, '?1), ∀ e : real, real_le (real_add (distance (x, z)) (distance (y, z))) e ==> real_le (distance (x, y)) e
  #|thm DIST_TRIANGLE_LT = |- ∀ x y z : cart(real, '?1), ∀ e : real, real_lt (real_add (distance (x, z)) (distance (y, z))) e ==> real_lt (distance (x, y)) e
  #|thm DIST_TRIANGLE_HALF_L = [e : real] |- ∀ x1 x2 y : cart(real, '?1), real_lt (distance (x1, y)) (real_div e (real_of_num 2)) ∧ real_lt (distance (x2, y)) (real_div e (real_of_num 2)) ==> real_lt (distance (x1, x2)) e
  #|thm DIST_TRIANGLE_HALF_R = [e : real] |- ∀ x1 x2 y : cart(real, '?1), real_lt (distance (y, x1)) (real_div e (real_of_num 2)) ∧ real_lt (distance (y, x2)) (real_div e (real_of_num 2)) ==> real_lt (distance (x1, x2)) e
  #|thm DIST_TRIANGLE_ADD = |- ∀ x x' y y' : cart(real, '?1), real_le (distance (vector_add x y, vector_add x' y')) (real_add (distance (x, x')) (distance (y, y')))
  #|thm DIST_MUL = |- ∀ x y : cart(real, '?1), ∀ c : real, distance (`%` c x, `%` c y) = real_mul (real_abs c) (distance (x, y))
  #|thm DIST_TRIANGLE_ADD_HALF = [e : real] |- ∀ x x' y y' : cart(real, 'N), real_lt (distance (x, x')) (real_div e (real_of_num 2)) ∧ real_lt (distance (y, y')) (real_div e (real_of_num 2)) ==> real_lt (distance (vector_add x y, vector_add x' y')) e
  #|thm DIST_LE_0 = |- ∀ x y : cart(real, '?1), real_le (distance (x, y)) (real_of_num 0) <=> x = y
  #|thm DIST_EQ = |- ∀ w x : cart(real, '?1), ∀ y z : cart(real, '?2), distance (w, x) = distance (y, z) <=> real_pow (distance (w, x)) 2 = real_pow (distance (y, z)) 2
  #|thm DIST_0 = |- ∀ x : cart(real, '?1), distance (x, vec['?1] 0) = vector_norm x ∧ distance (vec['?1] 0, x) = vector_norm x
  #|thm DIST_RESCALE = |- ∀ a : real, ∀ x y : cart(real, 'N), vector_norm x = vector_norm y ==> distance (`%` a x, y) = distance (x, `%` a y)
  #|thm DIST_DESCALE = |- ∀ a b : real, ∀ x y : cart(real, 'N), real_le (real_of_num 0) a ∧ real_le (real_of_num 0) b ∧ vector_norm x = vector_norm y ==> real_ge (distance (`%` a x, `%` b y)) (real_mul (real_min a b) (distance (x, y)))
  #|thm NEUTRAL_VECTOR_ADD = |- neutral vector_add['N] = vec['N] 0
  #|thm MONOIDAL_VECTOR_ADD = |- monoidal vector_add['N]
  #|thm vsum = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(real, 'N), vsum s f = lambda[real, 'N] (λ i : num, sum s (λ x : 'A, `$` (f x) i))
  #|thm VSUM_CLAUSES = |- (∀ f : '?1 -> cart(real, '?2), vsum EMPTY['?1] f = vec['?2] 0) ∧ (∀ x : '?3, ∀ f : '?3 -> cart(real, '?4), ∀ s : '?3 -> bool, FINITE s ==> vsum (INSERT x s) f = COND (IN x s) (vsum s f) (vector_add (f x) (vsum s f)))
  #|thm VSUM = |- ∀ f : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, FINITE s ==> vsum s f = iterate vector_add['?2] s f
  #|thm VSUM_EQ_0 = |- ∀ f : 'A -> cart(real, '?1), ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> f x = vec['?1] 0) ==> vsum s f = vec['?1] 0
  #|thm VSUM_0 = [s : '?2 -> bool] |- vsum s (λ x : '?2, vec['?1] 0) = vec['?1] 0
  #|thm VSUM_LMUL = |- ∀ f : '?1 -> cart(real, '?2), ∀ c : real, ∀ s : '?1 -> bool, vsum s (λ x : '?1, `%` c (f x)) = `%` c (vsum s f)
  #|thm VSUM_RMUL = |- ∀ c : '?1 -> real, ∀ s : '?1 -> bool, ∀ v : cart(real, '?2), vsum s (λ x : '?1, `%` (c x) v) = `%` (sum s c) v
  #|thm VSUM_ADD = |- ∀ f g : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, FINITE s ==> vsum s (λ x : '?1, vector_add (f x) (g x)) = vector_add (vsum s f) (vsum s g)
  #|thm VSUM_SUB = |- ∀ f g : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, FINITE s ==> vsum s (λ x : '?1, vector_sub (f x) (g x)) = vector_sub (vsum s f) (vsum s g)
  #|thm VSUM_CONST = |- ∀ c : cart(real, '?1), ∀ s : '?2 -> bool, FINITE s ==> vsum s (λ n : '?2, c) = `%` (real_of_num (CARD s)) c
  #|thm VSUM_COMPONENT = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(real, 'N), ∀ i : num, `$` (vsum s f) i = sum s (λ x : 'A, `$` (f x) i)
  #|thm VSUM_IMAGE = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> cart(real, '?3), ∀ s : '?1 -> bool, FINITE s ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> vsum (IMAGE f s) g = vsum s (o g f)
  #|thm VSUM_UNION = |- ∀ f : '?1 -> cart(real, '?2), ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> vsum (UNION s t) f = vector_add (vsum s f) (vsum t f)
  #|thm VSUM_DIFF = |- ∀ f : '?1 -> cart(real, '?2), ∀ s t : '?1 -> bool, FINITE s ∧ SUBSET t s ==> vsum (DIFF s t) f = vector_sub (vsum s f) (vsum t f)
  #|thm VSUM_DELETE = |- ∀ f : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, ∀ a : '?1, FINITE s ∧ IN a s ==> vsum (DELETE s a) f = vector_sub (vsum s f) (f a)
  #|thm VSUM_INCL_EXCL = |- ∀ s t : 'A -> bool, ∀ f : 'A -> cart(real, 'N), FINITE s ∧ FINITE t ==> vector_add (vsum s f) (vsum t f) = vector_add (vsum (UNION s t) f) (vsum (INTER s t) f)
  #|thm VSUM_NEG = |- ∀ f : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, vsum s (λ x : '?1, vector_neg (f x)) = vector_neg (vsum s f)
  #|thm VSUM_EQ = |- ∀ f g : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, (∀ x : '?1, IN x s ==> f x = g x) ==> vsum s f = vsum s g
  #|thm VSUM_SUPERSET = |- ∀ f : 'A -> cart(real, 'N), ∀ u v : 'A -> bool, SUBSET u v ∧ (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = vec['N] 0) ==> vsum v f = vsum u f
  #|thm VSUM_SUPPORT = |- ∀ f : 'A -> cart(real, 'N), ∀ s : 'A -> bool, vsum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = vec['N] 0)) x)) f = vsum s f
  #|thm VSUM_UNIV = |- ∀ f : 'A -> cart(real, 'N), ∀ s : 'A -> bool, SUBSET (support vector_add['N] f UNIV['A]) s ==> vsum s f = vsum UNIV['A] f
  #|thm VSUM_EQ_SUPERSET = [g : 'A -> cart(real, '?1)] |- ∀ f : 'A -> cart(real, '?1), ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ x : 'A, IN x t ==> f x = g x) ∧ (∀ x : 'A, IN x s ∧ ¬IN x t ==> f x = vec['?1] 0) ==> vsum s f = vsum t g
  #|thm VSUM_UNION_RZERO = |- ∀ f : 'A -> cart(real, 'N), ∀ u v : 'A -> bool, (∀ x : 'A, IN x v ∧ ¬IN x u ==> f x = vec['N] 0) ==> vsum (UNION u v) f = vsum u f
  #|thm VSUM_UNION_LZERO = |- ∀ f : 'A -> cart(real, 'N), ∀ u v : 'A -> bool, (∀ x : 'A, IN x u ∧ ¬IN x v ==> f x = vec['N] 0) ==> vsum (UNION u v) f = vsum v f
  #|thm VSUM_RESTRICT = |- ∀ f : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, vsum s (λ x : '?1, COND (IN x s) (f x) (vec['?2] 0)) = vsum s f
  #|thm VSUM_RESTRICT_SET = |- ∀ P s : '?1 -> bool, ∀ f : '?1 -> cart(real, '?2), vsum (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f = vsum s (λ x : '?1, COND (P x) (f x) (vec['?2] 0))
  #|thm VSUM_CASES = |- ∀ s P : 'A -> bool, ∀ f g : 'A -> cart(real, 'N), FINITE s ==> vsum s (λ x : 'A, COND (P x) (f x) (g x)) = vector_add (vsum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f) (vsum (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬P x) x)) g)
  #|thm VSUM_SING = |- ∀ f : '?1 -> cart(real, '?2), ∀ x : '?1, vsum (INSERT x EMPTY['?1]) f = f x
  #|thm VSUM_NORM = |- ∀ f : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, FINITE s ==> real_le (vector_norm (vsum s f)) (sum s (λ x : '?1, vector_norm (f x)))
  #|thm VSUM_NORM_LE = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(real, 'N), ∀ g : 'A -> real, FINITE s ∧ (∀ x : 'A, IN x s ==> real_le (vector_norm (f x)) (g x)) ==> real_le (vector_norm (vsum s f)) (sum s g)
  #|thm VSUM_NORM_TRIANGLE = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> cart(real, '?2), ∀ b : real, FINITE s ∧ real_le (sum s (λ a : '?1, vector_norm (f a))) b ==> real_le (vector_norm (vsum s f)) b
  #|thm VSUM_NORM_BOUND = |- ∀ s : 'A -> bool, ∀ f : 'A -> cart(real, '?1), ∀ b : real, FINITE s ∧ (∀ x : 'A, IN x s ==> real_le (vector_norm (f x)) b) ==> real_le (vector_norm (vsum s f)) (real_mul (real_of_num (CARD s)) b)
  #|thm VSUM_CLAUSES_NUMSEG = [f : num -> cart(real, '?1)] |- (∀ m : num, vsum (`..` m 0) f = COND (m = 0) (f 0) (vec['?1] 0)) ∧ (∀ m n : num, vsum (`..` m (SUC n)) f = COND (m <= SUC n) (vector_add (vsum (`..` m n) f) (f (SUC n))) (vsum (`..` m n) f))
  #|thm VSUM_CLAUSES_RIGHT = |- ∀ f : num -> cart(real, 'N), ∀ m n : num, 0 < n ∧ m <= n ==> vsum (`..` m n) f = vector_add (vsum (`..` m (n - 1)) f) (f n)
  #|thm VSUM_CMUL_NUMSEG = |- ∀ f : num -> cart(real, '?1), ∀ c : real, ∀ m n : num, vsum (`..` m n) (λ x : num, `%` c (f x)) = `%` c (vsum (`..` m n) f)
  #|thm VSUM_EQ_NUMSEG = |- ∀ f g : num -> cart(real, '?1), ∀ m n : num, (∀ x : num, m <= x ∧ x <= n ==> f x = g x) ==> vsum (`..` m n) f = vsum (`..` m n) g
  #|thm VSUM_IMAGE_GEN = |- ∀ f : 'A -> 'B, ∀ g : 'A -> cart(real, '?1), ∀ s : 'A -> bool, FINITE s ==> vsum s g = vsum (IMAGE f s) (λ y : 'B, vsum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g)
  #|thm VSUM_GROUP = |- ∀ f : 'A -> 'B, ∀ g : 'A -> cart(real, '?1), ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ SUBSET (IMAGE f s) t ==> vsum t (λ y : 'B, vsum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g) = vsum s g
  #|thm VSUM_GROUP_RELATION = |- ∀ R : 'A -> 'B -> bool, ∀ g : 'A -> cart(real, '?1), ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ (∀ x : 'A, IN x s ==> (∃! y : 'B, IN y t ∧ R x y)) ==> vsum t (λ y : 'B, vsum (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ R x y) x)) g) = vsum s g
  #|thm VSUM_VMUL = |- ∀ f : '?1 -> real, ∀ v : cart(real, '?2), ∀ s : '?1 -> bool, `%` (sum s f) v = vsum s (λ x : '?1, `%` (f x) v)
  #|thm VSUM_DELTA = [b : cart(real, '?2)] |- ∀ s : '?1 -> bool, ∀ a : '?1, vsum s (λ x : '?1, COND (x = a) b (vec['?2] 0)) = COND (IN a s) b (vec['?2] 0)
  #|thm VSUM_ADD_NUMSEG = |- ∀ f g : num -> cart(real, '?1), ∀ m n : num, vsum (`..` m n) (λ i : num, vector_add (f i) (g i)) = vector_add (vsum (`..` m n) f) (vsum (`..` m n) g)
  #|thm VSUM_SUB_NUMSEG = |- ∀ f g : num -> cart(real, '?1), ∀ m n : num, vsum (`..` m n) (λ i : num, vector_sub (f i) (g i)) = vector_sub (vsum (`..` m n) f) (vsum (`..` m n) g)
  #|thm VSUM_ADD_SPLIT = |- ∀ f : num -> cart(real, '?1), ∀ m n p : num, m <= n + 1 ==> vsum (`..` m (n + p)) f = vector_add (vsum (`..` m n) f) (vsum (`..` (n + 1) (n + p)) f)
  #|thm VSUM_VSUM_PRODUCT = |- ∀ s : 'A -> bool, ∀ t : 'A -> 'B -> bool, ∀ x : 'A -> 'B -> cart(real, '?1), FINITE s ∧ (∀ i : 'A, IN i s ==> FINITE (t i)) ==> vsum s (λ i : 'A, vsum (t i) (x i)) = vsum (GSPEC (λ `GEN%PVAR%1` : prod('A, 'B), ∃ i : 'A, ∃ j : 'B, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j (t i)) (i, j))) (GABS (λ f : prod('A, 'B) -> cart(real, '?1), ∀ i : 'A, ∀ j : 'B, GEQ (f (i, j)) (x i j)))
  #|thm VSUM_IMAGE_NONZERO = |- ∀ d : 'B -> cart(real, 'N), ∀ i : 'A -> 'B, ∀ s : 'A -> bool, FINITE s ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ∧ i x = i y ==> d (i x) = vec['N] 0) ==> vsum (IMAGE i s) d = vsum s (o d i)
  #|thm VSUM_UNION_NONZERO = |- ∀ f : '?1 -> cart(real, '?2), ∀ s t : '?1 -> bool, FINITE s ∧ FINITE t ∧ (∀ x : '?1, IN x (INTER s t) ==> f x = vec['?2] 0) ==> vsum (UNION s t) f = vector_add (vsum s f) (vsum t f)
  #|thm VSUM_UNIONS_NONZERO = |- ∀ f : 'A -> cart(real, '?1), ∀ s : ('A -> bool) -> bool, FINITE s ∧ (∀ t : 'A -> bool, IN t s ==> FINITE t) ∧ (∀ t1 t2 : 'A -> bool, ∀ x : 'A, IN t1 s ∧ IN t2 s ∧ ¬(t1 = t2) ∧ IN x t1 ∧ IN x t2 ==> f x = vec['?1] 0) ==> vsum (UNIONS s) f = vsum s (λ t : 'A -> bool, vsum t f)
  #|thm VSUM_CLAUSES_LEFT = |- ∀ f : num -> cart(real, '?1), ∀ m n : num, m <= n ==> vsum (`..` m n) f = vector_add (f m) (vsum (`..` (m + 1) n) f)
  #|thm VSUM_DIFFS = [f : num -> cart(real, '?1)] |- ∀ m n : num, vsum (`..` m n) (λ k : num, vector_sub (f k) (f (k + 1))) = COND (m <= n) (vector_sub (f m) (f (n + 1))) (vec['?1] 0)
  #|thm VSUM_DIFFS_ALT = [f : num -> cart(real, '?1)] |- ∀ m n : num, vsum (`..` m n) (λ k : num, vector_sub (f (k + 1)) (f k)) = COND (m <= n) (vector_sub (f (n + 1)) (f m)) (vec['?1] 0)
  #|thm VSUM_DELETE_CASES = |- ∀ x : 'A, ∀ f : 'A -> cart(real, '?1), ∀ s : 'A -> bool, FINITE s ==> vsum (DELETE s x) f = COND (IN x s) (vector_sub (vsum s f) (f x)) (vsum s f)
  #|thm VSUM_EQ_GENERAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> cart(real, 'N), ∀ g : 'B -> cart(real, 'N), ∀ h : 'A -> 'B, (∀ y : 'B, IN y t ==> (∃! x : 'A, IN x s ∧ h x = y)) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ g (h x) = f x) ==> vsum s f = vsum t g
  #|thm VSUM_EQ_GENERAL_INVERSES = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> cart(real, 'N), ∀ g : 'B -> cart(real, 'N), ∀ h : 'A -> 'B, ∀ k : 'B -> 'A, (∀ y : 'B, IN y t ==> IN (k y) s ∧ h (k y) = y) ∧ (∀ x : 'A, IN x s ==> IN (h x) t ∧ k (h x) = x ∧ g (h x) = f x) ==> vsum s f = vsum t g
  #|thm VSUM_NORM_ALLSUBSETS_BOUND = |- ∀ f : 'A -> cart(real, 'N), ∀ p : 'A -> bool, ∀ e : real, FINITE p ∧ (∀ q : 'A -> bool, SUBSET q p ==> real_le (vector_norm (vsum q f)) e) ==> real_le (sum p (λ x : 'A, vector_norm (f x))) (real_mul (real_of_num 2) (real_mul (real_of_num (dimindex UNIV['N])) e))
  #|thm DOT_LSUM = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> cart(real, '?2), ∀ y : cart(real, '?2), FINITE s ==> dot (vsum s f) y = sum s (λ x : '?1, dot (f x) y)
  #|thm DOT_RSUM = |- ∀ s : '?1 -> bool, ∀ f : '?1 -> cart(real, '?2), ∀ x : cart(real, '?2), FINITE s ==> dot x (vsum s f) = sum s (λ y : '?1, dot x (f y))
  #|thm VSUM_OFFSET = |- ∀ p : num, ∀ f : num -> cart(real, '?1), ∀ m n : num, vsum (`..` (m + p) (n + p)) f = vsum (`..` m n) (λ i : num, f (i + p))
  #|thm VSUM_OFFSET_0 = |- ∀ f : num -> cart(real, '?1), ∀ m n : num, m <= n ==> vsum (`..` m n) f = vsum (`..` 0 (n - m)) (λ i : num, f (i + m))
  #|thm VSUM_TRIV_NUMSEG = |- ∀ f : num -> cart(real, '?1), ∀ m n : num, n < m ==> vsum (`..` m n) f = vec['?1] 0
  #|thm VSUM_CONST_NUMSEG = |- ∀ c : cart(real, '?1), ∀ m n : num, vsum (`..` m n) (λ n : num, c) = `%` (real_of_num (n + 1 - m)) c
  #|thm VSUM_SUC = |- ∀ f : num -> cart(real, '?1), ∀ m n : num, vsum (`..` (SUC n) (SUC m)) f = vsum (`..` n m) (o f SUC)
  #|thm VSUM_BIJECTION = |- ∀ f : 'A -> cart(real, 'N), ∀ p : 'A -> 'A, ∀ s : 'A -> bool, (∀ x : 'A, IN x s ==> IN (p x) s) ∧ (∀ y : 'A, IN y s ==> (∃! x : 'A, IN x s ∧ p x = y)) ==> vsum s f = vsum s (o f p)
  #|thm VSUM_PARTIAL_SUC = |- ∀ f : num -> real, ∀ g : num -> cart(real, 'N), ∀ m n : num, vsum (`..` m n) (λ k : num, `%` (f k) (vector_sub (g (k + 1)) (g k))) = COND (m <= n) (vector_sub (vector_sub (`%` (f (n + 1)) (g (n + 1))) (`%` (f m) (g m))) (vsum (`..` m n) (λ k : num, `%` (real_sub (f (k + 1)) (f k)) (g (k + 1))))) (vec['N] 0)
  #|thm VSUM_PARTIAL_PRE = |- ∀ f : num -> real, ∀ g : num -> cart(real, 'N), ∀ m n : num, vsum (`..` m n) (λ k : num, `%` (f k) (vector_sub (g k) (g (k - 1)))) = COND (m <= n) (vector_sub (vector_sub (`%` (f (n + 1)) (g n)) (`%` (f m) (g (m - 1)))) (vsum (`..` m n) (λ k : num, `%` (real_sub (f (k + 1)) (f k)) (g k)))) (vec['N] 0)
  #|thm VSUM_COMBINE_L = |- ∀ f : num -> cart(real, '?1), ∀ m n p : num, 0 < n ∧ m <= n ∧ n <= p + 1 ==> vector_add (vsum (`..` m (n - 1)) f) (vsum (`..` n p) f) = vsum (`..` m p) f
  #|thm VSUM_COMBINE_R = |- ∀ f : num -> cart(real, '?1), ∀ m n p : num, m <= n + 1 ∧ n <= p ==> vector_add (vsum (`..` m n) f) (vsum (`..` (n + 1) p) f) = vsum (`..` m p) f
  #|thm VSUM_INJECTION = |- ∀ f : '?1 -> cart(real, '?2), ∀ p : '?1 -> '?1, ∀ s : '?1 -> bool, FINITE s ∧ (∀ x : '?1, IN x s ==> IN (p x) s) ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ p x = p y ==> x = y) ==> vsum s (o f p) = vsum s f
  #|thm VSUM_SWAP = |- ∀ f : '?1 -> '?2 -> cart(real, '?3), ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> vsum s (λ i : '?1, vsum t (f i)) = vsum t (λ j : '?2, vsum s (λ i : '?1, f i j))
  #|thm VSUM_SWAP_NUMSEG = |- ∀ a b c d : num, ∀ f : num -> num -> cart(real, '?1), vsum (`..` a b) (λ i : num, vsum (`..` c d) (f i)) = vsum (`..` c d) (λ j : num, vsum (`..` a b) (λ i : num, f i j))
  #|thm VSUM_ADD_GEN = |- ∀ f g : '?1 -> cart(real, '?2), ∀ s : '?1 -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ ¬(f x = vec['?2] 0)) x)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬(g x = vec['?2] 0)) x)) ==> vsum s (λ x : '?1, vector_add (f x) (g x)) = vector_add (vsum s f) (vsum s g)
  #|thm VSUM_CASES_1 = [y : cart(real, '?2), f : '?1 -> cart(real, '?2)] |- ∀ s : '?1 -> bool, ∀ a : '?1, FINITE s ∧ IN a s ==> vsum s (λ x : '?1, COND (x = a) y (f x)) = vector_add (vsum s f) (vector_sub y (f a))
  #|thm VSUM_SING_NUMSEG = [f : num -> cart(real, '?1), n : num] |- vsum (`..` n n) f = f n
  #|thm VSUM_1 = [f : num -> cart(real, '?1)] |- vsum (`..` 1 1) f = f 1
  #|thm VSUM_2 = |- ∀ t : num -> cart(real, '?1), vsum (`..` 1 2) t = vector_add (t 1) (t 2)
  #|thm VSUM_3 = |- ∀ t : num -> cart(real, '?1), vsum (`..` 1 3) t = vector_add (t 1) (vector_add (t 2) (t 3))
  #|thm VSUM_4 = |- ∀ t : num -> cart(real, '?1), vsum (`..` 1 4) t = vector_add (t 1) (vector_add (t 2) (vector_add (t 3) (t 4)))
  #|thm VSUM_PAIR = |- ∀ f : num -> cart(real, 'N), ∀ m n : num, vsum (`..` (2 * m) (2 * n + 1)) f = vsum (`..` m n) (λ i : num, vector_add (f (2 * i)) (f (2 * i + 1)))
  #|thm VSUM_PAIR_0 = |- ∀ f : num -> cart(real, 'N), ∀ n : num, vsum (`..` 0 (2 * n + 1)) f = vsum (`..` 0 n) (λ i : num, vector_add (f (2 * i)) (f (2 * i + 1)))
  #|thm VSUM_REFLECT = |- ∀ x : num -> cart(real, '?1), ∀ m n : num, vsum (`..` m n) x = COND (n < m) (vec['?1] 0) (vsum (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm basis = |- ∀ k : num, basis['?1] k = lambda[real, '?1] (λ i : num, COND (i = k) (real_of_num 1) (real_of_num 0))
  #|thm NORM_BASIS = |- ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ==> vector_norm (basis['N] k) = real_of_num 1
  #|thm NORM_BASIS_1 = |- vector_norm (basis['?1] 1) = real_of_num 1
  #|thm VECTOR_CHOOSE_SIZE = |- ∀ c : real, real_le (real_of_num 0) c ==> (∃ x : cart(real, 'N), vector_norm x = c)
  #|thm VECTOR_CHOOSE_DIST = |- ∀ x : cart(real, 'N), ∀ e : real, real_le (real_of_num 0) e ==> (∃ y : cart(real, 'N), distance (x, y) = e)
  #|thm BASIS_INJ = |- ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ∧ basis['N] i = basis['N] j ==> i = j
  #|thm BASIS_INJ_EQ = |- ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> (basis['N] i = basis['N] j <=> i = j)
  #|thm BASIS_NE = |- ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ∧ ¬(i = j) ==> ¬(basis['N] i = basis['N] j)
  #|thm BASIS_COMPONENT = |- ∀ k i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> `$` (basis['N] k) i = COND (i = k) (real_of_num 1) (real_of_num 0)
  #|thm BASIS_EXPANSION = |- ∀ x : cart(real, 'N), vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (`$` x i) (basis['N] i)) = x
  #|thm BASIS_EXPANSION_UNIQUE = |- ∀ f : num -> real, ∀ x : cart(real, 'N), vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (f i) (basis['N] i)) = x <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> f i = `$` x i)
  #|thm DOT_BASIS = |- ∀ x : cart(real, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> dot (basis['N] i) x = `$` x i ∧ dot x (basis['N] i) = `$` x i
  #|thm DOT_BASIS_BASIS = |- ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> dot (basis['N] i) (basis['N] j) = COND (i = j) (real_of_num 1) (real_of_num 0)
  #|thm DOT_BASIS_BASIS_UNEQUAL = |- ∀ i j : num, ¬(i = j) ==> dot (basis['?1] i) (basis['?1] j) = real_of_num 0
  #|thm BASIS_EQ_0 = |- ∀ i : num, basis['N] i = vec['N] 0 <=> ¬IN i (`..` 1 (dimindex UNIV['N]))
  #|thm BASIS_NONZERO = |- ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ==> ¬(basis['N] k = vec['N] 0)
  #|thm VECTOR_EQ_LDOT = |- ∀ y z : cart(real, '?1), (∀ x : cart(real, '?1), dot x y = dot x z) <=> y = z
  #|thm VECTOR_EQ_RDOT = |- ∀ x y : cart(real, '?1), (∀ z : cart(real, '?1), dot x z = dot y z) <=> x = y
  #|thm orthogonal = |- ∀ x y : cart(real, '?1), orthogonal x y <=> dot x y = real_of_num 0
  #|thm ORTHOGONAL_0 = |- ∀ x : cart(real, '?1), orthogonal (vec['?1] 0) x ∧ orthogonal x (vec['?1] 0)
  #|thm ORTHOGONAL_REFL = |- ∀ x : cart(real, '?1), orthogonal x x <=> x = vec['?1] 0
  #|thm ORTHOGONAL_SYM = |- ∀ x y : cart(real, '?1), orthogonal x y <=> orthogonal y x
  #|thm ORTHOGONAL_LNEG = |- ∀ x y : cart(real, '?1), orthogonal (vector_neg x) y <=> orthogonal x y
  #|thm ORTHOGONAL_RNEG = |- ∀ x y : cart(real, '?1), orthogonal x (vector_neg y) <=> orthogonal x y
  #|thm ORTHOGONAL_MUL = |- (∀ a : real, ∀ x y : cart(real, 'N), orthogonal (`%` a x) y <=> a = real_of_num 0 ∨ orthogonal x y) ∧ (∀ a : real, ∀ x y : cart(real, 'N), orthogonal x (`%` a y) <=> a = real_of_num 0 ∨ orthogonal x y)
  #|thm ORTHOGONAL_BASIS = |- ∀ x : cart(real, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> (orthogonal (basis['N] i) x <=> `$` x i = real_of_num 0)
  #|thm ORTHOGONAL_BASIS_BASIS = |- ∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> (orthogonal (basis['N] i) (basis['N] j) <=> ¬(i = j))
  #|thm ORTHOGONAL_CLAUSES = |- (∀ a : cart(real, '?1), orthogonal a (vec['?1] 0)) ∧ (∀ a x : cart(real, '?2), ∀ c : real, orthogonal a x ==> orthogonal a (`%` c x)) ∧ (∀ a x : cart(real, '?3), orthogonal a x ==> orthogonal a (vector_neg x)) ∧ (∀ a x y : cart(real, '?4), orthogonal a x ∧ orthogonal a y ==> orthogonal a (vector_add x y)) ∧ (∀ a x y : cart(real, '?5), orthogonal a x ∧ orthogonal a y ==> orthogonal a (vector_sub x y)) ∧ (∀ a : cart(real, '?6), orthogonal (vec['?6] 0) a) ∧ (∀ a x : cart(real, '?7), ∀ c : real, orthogonal x a ==> orthogonal (`%` c x) a) ∧ (∀ a x : cart(real, '?8), orthogonal x a ==> orthogonal (vector_neg x) a) ∧ (∀ a x y : cart(real, '?9), orthogonal x a ∧ orthogonal y a ==> orthogonal (vector_add x y) a) ∧ (∀ a x y : cart(real, '?10), orthogonal x a ∧ orthogonal y a ==> orthogonal (vector_sub x y) a)
  #|thm ORTHOGONAL_RVSUM = |- ∀ f : 'A -> cart(real, 'N), ∀ s : 'A -> bool, ∀ x : cart(real, 'N), FINITE s ∧ (∀ y : 'A, IN y s ==> orthogonal x (f y)) ==> orthogonal x (vsum s f)
  #|thm ORTHOGONAL_LVSUM = |- ∀ f : 'A -> cart(real, 'N), ∀ s : 'A -> bool, ∀ y : cart(real, 'N), FINITE s ∧ (∀ x : 'A, IN x s ==> orthogonal (f x) y) ==> orthogonal (vsum s f) y
  #|thm NORM_ADD_PYTHAGOREAN = |- ∀ a b : cart(real, 'N), orthogonal a b ==> real_pow (vector_norm (vector_add a b)) 2 = real_add (real_pow (vector_norm a) 2) (real_pow (vector_norm b) 2)
  #|thm NORM_VSUM_PYTHAGOREAN = |- ∀ k : 'A -> bool, ∀ u : 'A -> cart(real, 'N), FINITE k ∧ pairwise (λ i j : 'A, orthogonal (u i) (u j)) k ==> real_pow (vector_norm (vsum k u)) 2 = sum k (λ i : 'A, real_pow (vector_norm (u i)) 2)
  #|thm VECTOR_1 = [x : 'A] |- `$` (vector['A, `1`] (CONS x NIL['A])) 1 = x
  #|thm VECTOR_2 = [x : 'A, y : 'A] |- `$` (vector['A, tybit0(`1`)] (CONS x (CONS y NIL['A]))) 1 = x ∧ `$` (vector['A, tybit0(`1`)] (CONS x (CONS y NIL['A]))) 2 = y
  #|thm VECTOR_3 = [x : 'A, y : 'A, z : 'A] |- `$` (vector['A, tybit1(`1`)] (CONS x (CONS y (CONS z NIL['A])))) 1 = x ∧ `$` (vector['A, tybit1(`1`)] (CONS x (CONS y (CONS z NIL['A])))) 2 = y ∧ `$` (vector['A, tybit1(`1`)] (CONS x (CONS y (CONS z NIL['A])))) 3 = z
  #|thm VECTOR_4 = [w : 'A, x : 'A, y : 'A, z : 'A] |- `$` (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))) 1 = w ∧ `$` (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))) 2 = x ∧ `$` (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))) 3 = y ∧ `$` (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))) 4 = z
  #|thm FORALL_VECTOR_1 = [P : cart('A, `1`) -> bool] |- (∀ v : cart('A, `1`), P v) <=> (∀ x : 'A, P (vector['A, `1`] (CONS x NIL['A])))
  #|thm FORALL_VECTOR_2 = [P : cart('A, tybit0(`1`)) -> bool] |- (∀ v : cart('A, tybit0(`1`)), P v) <=> (∀ x y : 'A, P (vector['A, tybit0(`1`)] (CONS x (CONS y NIL['A]))))
  #|thm FORALL_VECTOR_3 = [P : cart('A, tybit1(`1`)) -> bool] |- (∀ v : cart('A, tybit1(`1`)), P v) <=> (∀ x y z : 'A, P (vector['A, tybit1(`1`)] (CONS x (CONS y (CONS z NIL['A])))))
  #|thm FORALL_VECTOR_4 = [P : cart('A, tybit0(tybit0(`1`))) -> bool] |- (∀ v : cart('A, tybit0(tybit0(`1`))), P v) <=> (∀ w x y z : 'A, P (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))))
  #|thm EXISTS_VECTOR_1 = [P : cart('A, `1`) -> bool] |- (∃ v : cart('A, `1`), P v) <=> (∃ x : 'A, P (vector['A, `1`] (CONS x NIL['A])))
  #|thm EXISTS_VECTOR_2 = [P : cart('A, tybit0(`1`)) -> bool] |- (∃ v : cart('A, tybit0(`1`)), P v) <=> (∃ x y : 'A, P (vector['A, tybit0(`1`)] (CONS x (CONS y NIL['A]))))
  #|thm EXISTS_VECTOR_3 = [P : cart('A, tybit1(`1`)) -> bool] |- (∃ v : cart('A, tybit1(`1`)), P v) <=> (∃ x y z : 'A, P (vector['A, tybit1(`1`)] (CONS x (CONS y (CONS z NIL['A])))))
  #|thm EXISTS_VECTOR_4 = [P : cart('A, tybit0(tybit0(`1`))) -> bool] |- (∃ v : cart('A, tybit0(tybit0(`1`))), P v) <=> (∃ w x y z : 'A, P (vector['A, tybit0(tybit0(`1`))] (CONS w (CONS x (CONS y (CONS z NIL['A]))))))
  #|thm VECTOR_EXPAND_1 = |- ∀ x : cart(real, `1`), x = vector[real, `1`] (CONS (`$` x 1) NIL[real])
  #|thm VECTOR_EXPAND_2 = |- ∀ x : cart(real, tybit0(`1`)), x = vector[real, tybit0(`1`)] (CONS (`$` x 1) (CONS (`$` x 2) NIL[real]))
  #|thm VECTOR_EXPAND_3 = |- ∀ x : cart(real, tybit1(`1`)), x = vector[real, tybit1(`1`)] (CONS (`$` x 1) (CONS (`$` x 2) (CONS (`$` x 3) NIL[real])))
  #|thm VECTOR_EXPAND_4 = |- ∀ x : cart(real, tybit0(tybit0(`1`))), x = vector[real, tybit0(tybit0(`1`))] (CONS (`$` x 1) (CONS (`$` x 2) (CONS (`$` x 3) (CONS (`$` x 4) NIL[real]))))
  #|thm linear = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f <=> (∀ x y : cart(real, 'M), f (vector_add x y) = vector_add (f x) (f y)) ∧ (∀ c : real, ∀ x : cart(real, 'M), f (`%` c x) = `%` c (f x))
  #|thm LINEAR_COMPOSE_CMUL = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ c : real, linear f ==> linear (λ x : cart(real, '?1), `%` c (f x))
  #|thm LINEAR_COMPOSE_NEG = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> linear (λ x : cart(real, '?1), vector_neg (f x))
  #|thm LINEAR_COMPOSE_NEG_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear (λ x : cart(real, 'M), vector_neg (f x)) <=> linear f
  #|thm LINEAR_COMPOSE_ADD = |- ∀ f g : cart(real, '?1) -> cart(real, '?2), linear f ∧ linear g ==> linear (λ x : cart(real, '?1), vector_add (f x) (g x))
  #|thm LINEAR_COMPOSE_SUB = |- ∀ f g : cart(real, '?1) -> cart(real, '?2), linear f ∧ linear g ==> linear (λ x : cart(real, '?1), vector_sub (f x) (g x))
  #|thm LINEAR_COMPOSE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ g : cart(real, '?2) -> cart(real, '?3), linear f ∧ linear g ==> linear (o g f)
  #|thm LINEAR_ID = |- linear (λ x : cart(real, '?1), x)
  #|thm LINEAR_I = |- linear I[cart(real, '?1)]
  #|thm LINEAR_ZERO = |- linear (λ x : cart(real, '?1), vec['?2] 0)
  #|thm LINEAR_NEGATION = |- linear vector_neg['?1]
  #|thm LINEAR_COMPOSE_VSUM = |- ∀ f : '?1 -> cart(real, '?2) -> cart(real, '?3), ∀ s : '?1 -> bool, FINITE s ∧ (∀ a : '?1, IN a s ==> linear (f a)) ==> linear (λ x : cart(real, '?2), vsum s (λ a : '?1, f a x))
  #|thm LINEAR_VMUL_COMPONENT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ v : cart(real, '?1), ∀ k : num, linear f ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> linear (λ x : cart(real, 'M), `%` (`$` (f x) k) v)
  #|thm LINEAR_0 = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> f (vec['?1] 0) = vec['?2] 0
  #|thm LINEAR_CMUL = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ c : real, ∀ x : cart(real, '?1), linear f ==> f (`%` c x) = `%` c (f x)
  #|thm LINEAR_NEG = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ x : cart(real, '?1), linear f ==> f (vector_neg x) = vector_neg (f x)
  #|thm LINEAR_ADD = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ x y : cart(real, '?1), linear f ==> f (vector_add x y) = vector_add (f x) (f y)
  #|thm LINEAR_SUB = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ x y : cart(real, '?1), linear f ==> f (vector_sub x y) = vector_sub (f x) (f y)
  #|thm LINEAR_VSUM = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ g : '?3 -> cart(real, '?1), ∀ s : '?3 -> bool, linear f ∧ FINITE s ==> f (vsum s g) = vsum s (o f g)
  #|thm LINEAR_VSUM_MUL = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : '?3 -> bool, ∀ c : '?3 -> real, ∀ v : '?3 -> cart(real, '?1), linear f ∧ FINITE s ==> f (vsum s (λ i : '?3, `%` (c i) (v i))) = vsum s (λ i : '?3, `%` (c i) (f (v i)))
  #|thm LINEAR_INJECTIVE_0 = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> ((∀ x y : cart(real, '?1), f x = f y ==> x = y) <=> (∀ x : cart(real, '?1), f x = vec['?2] 0 ==> x = vec['?1] 0))
  #|thm LINEAR_BOUNDED = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∃ B : real, ∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul B (vector_norm x)))
  #|thm LINEAR_BOUNDED_POS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul B (vector_norm x))))
  #|thm SYMMETRIC_LINEAR_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : cart(real, '?1) -> bool, (∀ x : cart(real, '?1), IN x s ==> IN (vector_neg x) s) ∧ linear f ==> (∀ x : cart(real, '?2), IN x (IMAGE f s) ==> IN (vector_neg x) (IMAGE f s))
  #|thm bilinear = |- ∀ f : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), bilinear f <=> (∀ x : cart(real, '?1), linear (λ y : cart(real, '?2), f x y)) ∧ (∀ y : cart(real, '?2), linear (λ x : cart(real, '?1), f x y))
  #|thm BILINEAR_SWAP = |- ∀ op : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), bilinear (λ x : cart(real, 'N), λ y : cart(real, 'M), op y x) <=> bilinear op
  #|thm BILINEAR_LADD = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x y : cart(real, '?1), ∀ z : cart(real, '?2), bilinear h ==> h (vector_add x y) z = vector_add (h x z) (h y z)
  #|thm BILINEAR_RADD = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?1), ∀ y z : cart(real, '?2), bilinear h ==> h x (vector_add y z) = vector_add (h x y) (h x z)
  #|thm BILINEAR_LMUL = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ c : real, ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), bilinear h ==> h (`%` c x) y = `%` c (h x y)
  #|thm BILINEAR_RMUL = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ c : real, ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), bilinear h ==> h x (`%` c y) = `%` c (h x y)
  #|thm BILINEAR_LNEG = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), bilinear h ==> h (vector_neg x) y = vector_neg (h x y)
  #|thm BILINEAR_RNEG = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), bilinear h ==> h x (vector_neg y) = vector_neg (h x y)
  #|thm BILINEAR_LZERO = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?2), bilinear h ==> h (vec['?1] 0) x = vec['?3] 0
  #|thm BILINEAR_RZERO = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?1), bilinear h ==> h x (vec['?2] 0) = vec['?3] 0
  #|thm BILINEAR_LSUB = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x y : cart(real, '?1), ∀ z : cart(real, '?2), bilinear h ==> h (vector_sub x y) z = vector_sub (h x z) (h y z)
  #|thm BILINEAR_RSUB = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), ∀ x : cart(real, '?1), ∀ y z : cart(real, '?2), bilinear h ==> h x (vector_sub y z) = vector_sub (h x y) (h x z)
  #|thm BILINEAR_LSUM = |- ∀ bop : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ f : 'A -> cart(real, 'M), ∀ s : 'A -> bool, ∀ y : cart(real, 'N), bilinear bop ∧ FINITE s ==> bop (vsum s f) y = vsum s (λ i : 'A, bop (f i) y)
  #|thm BILINEAR_RSUM = |- ∀ bop : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ f : 'A -> cart(real, 'N), ∀ s : 'A -> bool, ∀ x : cart(real, 'M), bilinear bop ∧ FINITE s ==> bop x (vsum s f) = vsum s (λ i : 'A, bop x (f i))
  #|thm BILINEAR_VSUM = [s : '?1 -> bool, t : '?2 -> bool, f : '?1 -> cart(real, 'M), g : '?2 -> cart(real, 'N)] |- ∀ h : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), bilinear h ∧ FINITE s ∧ FINITE t ==> h (vsum s f) (vsum t g) = vsum (CROSS s t) (GABS (λ f : prod('?1, '?2) -> cart(real, 'P), ∀ i : '?1, ∀ j : '?2, GEQ (f (i, j)) (h (var(f : '?1 -> cart(real, 'M)) i) (g j))))
  #|thm BILINEAR_BOUNDED = |- ∀ h : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), bilinear h ==> (∃ B : real, ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), real_le (vector_norm (h x y)) (real_mul B (real_mul (vector_norm x) (vector_norm y))))
  #|thm BILINEAR_BOUNDED_POS = |- ∀ h : cart(real, '?1) -> cart(real, '?2) -> cart(real, '?3), bilinear h ==> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_le (vector_norm (h x y)) (real_mul B (real_mul (vector_norm x) (vector_norm y)))))
  #|thm BILINEAR_VSUM_PARTIAL_SUC = |- ∀ f : num -> cart(real, 'M), ∀ g : num -> cart(real, 'N), ∀ h : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ m n : num, bilinear h ==> vsum (`..` m n) (λ k : num, h (f k) (vector_sub (g (k + 1)) (g k))) = COND (m <= n) (vector_sub (vector_sub (h (f (n + 1)) (g (n + 1))) (h (f m) (g m))) (vsum (`..` m n) (λ k : num, h (vector_sub (f (k + 1)) (f k)) (g (k + 1))))) (vec['P] 0)
  #|thm BILINEAR_VSUM_PARTIAL_PRE = |- ∀ f : num -> cart(real, 'M), ∀ g : num -> cart(real, 'N), ∀ h : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ m n : num, bilinear h ==> vsum (`..` m n) (λ k : num, h (f k) (vector_sub (g k) (g (k - 1)))) = COND (m <= n) (vector_sub (vector_sub (h (f (n + 1)) (g n)) (h (f m) (g (m - 1)))) (vsum (`..` m n) (λ k : num, h (vector_sub (f (k + 1)) (f k)) (g k)))) (vec['P] 0)
  #|thm BILINEAR_VSUM_CONVOLUTION_1 = |- ∀ bop : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ a : num -> cart(real, 'M), ∀ b : num -> cart(real, 'N), ∀ n : num, bilinear bop ==> vsum (`..` 0 n) (λ m : num, vsum (`..` 0 m) (λ i : num, bop (a i) (b (m - i)))) = vsum (`..` 0 n) (λ m : num, bop (a m) (vsum (`..` 0 (n - m)) b))
  #|thm BILINEAR_VSUM_CONVOLUTION_2 = |- ∀ bop : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ a : num -> cart(real, 'M), ∀ b : num -> cart(real, 'N), ∀ n : num, bilinear bop ==> vsum (`..` 0 n) (λ m : num, vsum (`..` 0 m) (λ k : num, vsum (`..` 0 k) (λ i : num, bop (a i) (b (k - i))))) = vsum (`..` 0 n) (λ m : num, bop (vsum (`..` 0 m) a) (vsum (`..` 0 (n - m)) b))
  #|thm adjoint = |- ∀ f : cart(real, 'M) -> cart(real, 'N), adjoint f = `@` (λ f' : cart(real, 'N) -> cart(real, 'M), ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot (f x) y = dot x (f' y))
  #|thm ADJOINT_WORKS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot (f x) y = dot x (adjoint f y))
  #|thm ADJOINT_LINEAR = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> linear (adjoint f)
  #|thm ADJOINT_CLAUSES = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot x (adjoint f y) = dot (f x) y) ∧ (∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot (adjoint f y) x = dot y (f x))
  #|thm ADJOINT_ADJOINT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> adjoint (adjoint f) = f
  #|thm ADJOINT_UNIQUE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ f' : cart(real, '?2) -> cart(real, '?1), linear f ∧ (∀ x : cart(real, '?2), ∀ y : cart(real, '?1), dot (f' x) y = dot x (f y)) ==> f' = adjoint f
  #|thm ADJOINT_COMPOSE = |- ∀ f : cart(real, 'N) -> cart(real, '?1), ∀ g : cart(real, 'N) -> cart(real, 'N), linear f ∧ linear g ==> adjoint (o f g) = o (adjoint g) (adjoint f)
  #|thm SELF_ADJOINT_COMPOSE = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), linear f ∧ linear g ∧ adjoint f = f ∧ adjoint g = g ==> (adjoint (o f g) = o f g <=> o f g = o g f)
  #|thm SELF_ADJOINT_ORTHOGONAL_EIGENVECTORS = |- ∀ f : cart(real, 'N) -> cart(real, 'N), ∀ v w : cart(real, 'N), ∀ a b : real, linear f ∧ adjoint f = f ∧ f v = `%` a v ∧ f w = `%` b w ∧ ¬(a = b) ==> orthogonal v w
  #|thm ORTHOGONAL_PROJECTION_ALT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'N), orthogonal (vector_sub (f x) x) (vector_sub (f x) (f y))) <=> (∀ x y : cart(real, 'N), orthogonal (vector_sub (f x) x) (f y)))
  #|thm ORTHOGONAL_PROJECTION_EQ_SELF_ADJOINT_IDEMPOTENT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'N), orthogonal (vector_sub (f x) x) (vector_sub (f x) (f y))) <=> adjoint f = f ∧ o f f = f)
  #|thm LIPSCHITZ_ON_POS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, (∃ B : real, ∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))) <=> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))))
  #|thm LIPSCHITZ_POS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), (∃ B : real, ∀ x y : cart(real, 'M), real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))) <=> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x y : cart(real, 'M), real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))))
  #|thm LIPSCHITZ_ON_COMPOSE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'N) -> cart(real, 'P), ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, (∃ B : real, ∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))) ∧ (∃ B : real, ∀ x y : cart(real, 'N), IN x t ∧ IN y t ==> real_le (vector_norm (vector_sub (g x) (g y))) (real_mul B (vector_norm (vector_sub x y)))) ∧ SUBSET (IMAGE f s) t ==> (∃ B : real, ∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (vector_norm (vector_sub (g (f x)) (g (f y)))) (real_mul B (vector_norm (vector_sub x y))))
  #|thm LINEAR_IMP_LIPSCHITZ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∃ B : real, ∀ x y : cart(real, 'M), real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y))))
  #|thm LIPSCHITZ_ON_COMPONENTWISE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, (∃ B : real, ∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (vector_norm (vector_sub (f x) (f y))) (real_mul B (vector_norm (vector_sub x y)))) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> (∃ B : real, ∀ x y : cart(real, 'M), IN x s ∧ IN y s ==> real_le (real_abs (real_sub (`$` (f x) i) (`$` (f y) i))) (real_mul B (vector_norm (vector_sub x y)))))
  #|thm matrix_cmul = |- ∀ c : real, ∀ A : cart(cart(real, 'N), 'M), `%%` c A = lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_mul c (`$` (`$` A i) j)))
  #|thm matrix_neg = |- ∀ A : cart(cart(real, 'N), 'M), matrix_neg A = lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_neg (`$` (`$` A i) j)))
  #|thm matrix_add = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_add A B = lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_add (`$` (`$` A i) j) (`$` (`$` B i) j)))
  #|thm matrix_sub = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_sub A B = lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, real_sub (`$` (`$` A i) j) (`$` (`$` B i) j)))
  #|thm matrix_mul = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), matrix_mul A B = lambda[cart(real, 'P), 'M] (λ i : num, lambda[real, 'P] (λ j : num, sum (`..` 1 (dimindex UNIV['N])) (λ k : num, real_mul (`$` (`$` A i) k) (`$` (`$` B k) j))))
  #|thm matrix_vector_mul = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'N), matrix_vector_mul A x = lambda[real, 'M] (λ i : num, sum (`..` 1 (dimindex UNIV['N])) (λ j : num, real_mul (`$` (`$` A i) j) (`$` x j)))
  #|thm vector_matrix_mul = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'M), vector_matrix_mul x A = lambda[real, 'N] (λ j : num, sum (`..` 1 (dimindex UNIV['M])) (λ i : num, real_mul (`$` (`$` A i) j) (`$` x i)))
  #|thm mat = |- ∀ k : num, mat['N, 'M] k = lambda[cart(real, 'N), 'M] (λ i : num, lambda[real, 'N] (λ j : num, COND (i = j) (real_of_num k) (real_of_num 0)))
  #|thm transp = |- ∀ A : cart(cart(real, 'N), 'M), transp A = lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, `$` (`$` A j) i))
  #|thm row = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i : num, row i A = lambda[real, 'N] (λ j : num, `$` (`$` A i) j)
  #|thm column = |- ∀ A : cart(cart(real, 'N), 'M), ∀ j : num, column j A = lambda[real, 'M] (λ i : num, `$` (`$` A i) j)
  #|thm rows = |- ∀ A : cart(cart(real, 'N), 'M), rows A = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['M]) (row i A))
  #|thm columns = |- ∀ A : cart(cart(real, 'N), 'M), columns A = GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (column i A))
  #|thm MATRIX_CMUL_COMPONENT = [j : num] |- ∀ c : real, ∀ A : cart(cart(real, 'N), 'M), ∀ i : num, `$` (`$` (`%%` c A) i) j = real_mul c (`$` (`$` A i) j)
  #|thm MATRIX_ADD_COMPONENT = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ i j : num, `$` (`$` (matrix_add A B) i) j = real_add (`$` (`$` A i) j) (`$` (`$` B i) j)
  #|thm MATRIX_SUB_COMPONENT = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ i j : num, `$` (`$` (matrix_sub A B) i) j = real_sub (`$` (`$` A i) j) (`$` (`$` B i) j)
  #|thm MATRIX_NEG_COMPONENT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i j : num, `$` (`$` (matrix_neg A) i) j = real_neg (`$` (`$` A i) j)
  #|thm TRANSP_COMPONENT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i j : num, `$` (`$` (transp A) i) j = `$` (`$` A j) i
  #|thm MAT_COMPONENT = |- ∀ n i j : num, 1 <= i ∧ i <= dimindex UNIV['M] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> `$` (`$` (mat['N, 'M] n) i) j = COND (i = j) (real_of_num n) (real_of_num 0)
  #|thm MAT_0_COMPONENT = |- ∀ i j : num, `$` (`$` (mat['N, 'M] 0) i) j = real_of_num 0
  #|thm MATRIX_ADD_ROW = |- ∀ X Y : cart(cart(real, 'M), 'N), ∀ i : num, `$` (matrix_add X Y) i = vector_add (`$` X i) (`$` Y i)
  #|thm MATRIX_SUB_ROW = |- ∀ X Y : cart(cart(real, 'M), 'N), ∀ i : num, `$` (matrix_sub X Y) i = vector_sub (`$` X i) (`$` Y i)
  #|thm MATRIX_NEG_ROW = |- ∀ X : cart(cart(real, 'M), 'N), ∀ i : num, `$` (matrix_neg X) i = vector_neg (`$` X i)
  #|thm MATRIX_CMUL_ROW = |- ∀ c : real, ∀ X : cart(cart(real, 'M), 'N), ∀ i : num, `$` (`%%` c X) i = `%` c (`$` X i)
  #|thm MAT_0_ROW = [i : num] |- `$` (mat['M, 'N] 0) i = vec['M] 0
  #|thm symmetric_matrix = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix A <=> transp A = A
  #|thm normal_matrix = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix A <=> matrix_mul (transp A) A = matrix_mul A (transp A)
  #|thm SYMMETRIC_IMP_NORMAL_MATRIX = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix A ==> normal_matrix A
  #|thm MAT_CMUL = |- ∀ a : num, mat['?1, '?2] a = `%%` (real_of_num a) (mat['?1, '?2] 1)
  #|thm ROW_0 = |- ∀ i : num, row i (mat['N, 'N] 0) = vec['N] 0
  #|thm COLUMN_0 = |- ∀ i : num, column i (mat['N, 'N] 0) = vec['N] 0
  #|thm MATRIX_CMUL_ASSOC = |- ∀ a b : real, ∀ X : cart(cart(real, 'M), 'N), `%%` a (`%%` b X) = `%%` (real_mul a b) X
  #|thm MATRIX_CMUL_LID = |- ∀ X : cart(cart(real, 'M), 'N), `%%` (real_of_num 1) X = X
  #|thm MATRIX_ADD_SYM = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_add A B = matrix_add B A
  #|thm MATRIX_ADD_ASSOC = |- ∀ A B C : cart(cart(real, 'N), 'M), matrix_add A (matrix_add B C) = matrix_add (matrix_add A B) C
  #|thm MATRIX_ADD_LID = |- ∀ A : cart(cart(real, '?1), '?2), matrix_add (mat['?1, '?2] 0) A = A
  #|thm MATRIX_ADD_RID = |- ∀ A : cart(cart(real, '?1), '?2), matrix_add A (mat['?1, '?2] 0) = A
  #|thm MATRIX_ADD_LNEG = |- ∀ A : cart(cart(real, '?1), '?2), matrix_add (matrix_neg A) A = mat['?1, '?2] 0
  #|thm MATRIX_ADD_RNEG = |- ∀ A : cart(cart(real, '?1), '?2), matrix_add A (matrix_neg A) = mat['?1, '?2] 0
  #|thm MATRIX_SUB = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_sub A B = matrix_add A (matrix_neg B)
  #|thm MATRIX_SUB_REFL = |- ∀ A : cart(cart(real, '?1), '?2), matrix_sub A A = mat['?1, '?2] 0
  #|thm MATRIX_SUB_EQ = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_sub A B = mat['N, 'M] 0 <=> A = B
  #|thm MATRIX_SUB_ADD = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_add (matrix_sub A B) B = A
  #|thm MATRIX_SUB_ADD2 = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_add A (matrix_sub B A) = B
  #|thm MATRIX_ADD_LDISTRIB = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B C : cart(cart(real, 'P), 'N), matrix_mul A (matrix_add B C) = matrix_add (matrix_mul A B) (matrix_mul A C)
  #|thm MATRIX_MUL_LID = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul (mat['M, 'M] 1) A = A
  #|thm MATRIX_MUL_RID = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul A (mat['N, 'N] 1) = A
  #|thm MATRIX_MUL_ASSOC = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), ∀ C : cart(cart(real, 'Q), 'P), matrix_mul A (matrix_mul B C) = matrix_mul (matrix_mul A B) C
  #|thm MATRIX_MUL_LZERO = |- ∀ A : cart(cart(real, 'P), 'N), matrix_mul (mat['N, 'M] 0) A = mat['P, 'M] 0
  #|thm MATRIX_MUL_RZERO = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul A (mat['P, 'N] 0) = mat['P, 'M] 0
  #|thm MATRIX_ADD_RDISTRIB = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ C : cart(cart(real, 'P), 'N), matrix_mul (matrix_add A B) C = matrix_add (matrix_mul A C) (matrix_mul B C)
  #|thm MATRIX_SUB_LDISTRIB = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B C : cart(cart(real, 'P), 'N), matrix_mul A (matrix_sub B C) = matrix_sub (matrix_mul A B) (matrix_mul A C)
  #|thm MATRIX_SUB_RDISTRIB = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ C : cart(cart(real, 'P), 'N), matrix_mul (matrix_sub A B) C = matrix_sub (matrix_mul A C) (matrix_mul B C)
  #|thm MATRIX_MUL_LMUL = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), ∀ c : real, matrix_mul (`%%` c A) B = `%%` c (matrix_mul A B)
  #|thm MATRIX_MUL_RMUL = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), ∀ c : real, matrix_mul A (`%%` c B) = `%%` c (matrix_mul A B)
  #|thm MATRIX_CMUL_ADD_LDISTRIB = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ c : real, `%%` c (matrix_add A B) = matrix_add (`%%` c A) (`%%` c B)
  #|thm MATRIX_CMUL_SUB_LDISTRIB = |- ∀ A B : cart(cart(real, 'N), 'M), ∀ c : real, `%%` c (matrix_sub A B) = matrix_sub (`%%` c A) (`%%` c B)
  #|thm MATRIX_CMUL_ADD_RDISTRIB = |- ∀ A : cart(cart(real, 'N), 'M), ∀ b c : real, `%%` (real_add b c) A = matrix_add (`%%` b A) (`%%` c A)
  #|thm MATRIX_CMUL_SUB_RDISTRIB = |- ∀ A : cart(cart(real, 'N), 'M), ∀ b c : real, `%%` (real_sub b c) A = matrix_sub (`%%` b A) (`%%` c A)
  #|thm MATRIX_CMUL_RZERO = |- ∀ c : real, `%%` c (mat['?1, '?2] 0) = mat['?1, '?2] 0
  #|thm MATRIX_CMUL_LZERO = |- ∀ A : cart(cart(real, '?1), '?2), `%%` (real_of_num 0) A = mat['?1, '?2] 0
  #|thm MATRIX_NEG_MINUS1 = |- ∀ A : cart(cart(real, 'N), 'M), matrix_neg A = `%%` (real_neg (real_of_num 1)) A
  #|thm MATRIX_ADD_AC = [B : cart(cart(real, 'N), 'M), A : cart(cart(real, 'N), 'M), C : cart(cart(real, 'N), 'M)] |- matrix_add A B = matrix_add B A ∧ matrix_add (matrix_add A B) C = matrix_add A (matrix_add B C) ∧ matrix_add A (matrix_add B C) = matrix_add B (matrix_add A C)
  #|thm MATRIX_NEG_ADD = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_neg (matrix_add A B) = matrix_add (matrix_neg A) (matrix_neg B)
  #|thm MATRIX_NEG_SUB = |- ∀ A B : cart(cart(real, 'N), 'M), matrix_neg (matrix_sub A B) = matrix_sub B A
  #|thm MATRIX_NEG_0 = |- matrix_neg (mat['?1, '?2] 0) = mat['?1, '?2] 0
  #|thm MATRIX_SUB_RZERO = |- ∀ A : cart(cart(real, 'N), 'M), matrix_sub A (mat['N, 'M] 0) = A
  #|thm MATRIX_SUB_LZERO = |- ∀ A : cart(cart(real, 'N), 'M), matrix_sub (mat['N, 'M] 0) A = matrix_neg A
  #|thm MATRIX_NEG_EQ_0 = |- ∀ A : cart(cart(real, 'N), 'M), matrix_neg A = mat['N, 'M] 0 <=> A = mat['N, 'M] 0
  #|thm MATRIX_VECTOR_MUL_ASSOC = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), ∀ x : cart(real, 'P), matrix_vector_mul A (matrix_vector_mul B x) = matrix_vector_mul (matrix_mul A B) x
  #|thm MATRIX_VECTOR_MUL_LID = |- ∀ x : cart(real, 'N), matrix_vector_mul (mat['N, 'N] 1) x = x
  #|thm MATRIX_VECTOR_MUL_LZERO = |- ∀ x : cart(real, 'N), matrix_vector_mul (mat['N, '?1] 0) x = vec['?1] 0
  #|thm MATRIX_VECTOR_MUL_RZERO = |- ∀ A : cart(cart(real, 'M), 'N), matrix_vector_mul A (vec['M] 0) = vec['N] 0
  #|thm MATRIX_VECTOR_MUL_ADD_LDISTRIB = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x y : cart(real, 'M), matrix_vector_mul A (vector_add x y) = vector_add (matrix_vector_mul A x) (matrix_vector_mul A y)
  #|thm MATRIX_VECTOR_MUL_SUB_LDISTRIB = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x y : cart(real, 'M), matrix_vector_mul A (vector_sub x y) = vector_sub (matrix_vector_mul A x) (matrix_vector_mul A y)
  #|thm MATRIX_VECTOR_MUL_ADD_RDISTRIB = |- ∀ A B : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul (matrix_add A B) x = vector_add (matrix_vector_mul A x) (matrix_vector_mul B x)
  #|thm MATRIX_VECTOR_MUL_SUB_RDISTRIB = |- ∀ A B : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul (matrix_sub A B) x = vector_sub (matrix_vector_mul A x) (matrix_vector_mul B x)
  #|thm MATRIX_VECTOR_MUL_RMUL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), ∀ c : real, matrix_vector_mul A (`%` c x) = `%` c (matrix_vector_mul A x)
  #|thm MATRIX_MUL_LNEG = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), matrix_mul (matrix_neg A) B = matrix_neg (matrix_mul A B)
  #|thm MATRIX_MUL_RNEG = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), matrix_mul A (matrix_neg B) = matrix_neg (matrix_mul A B)
  #|thm MATRIX_NEG_NEG = |- ∀ A : cart(cart(real, 'N), 'M), matrix_neg (matrix_neg A) = A
  #|thm MATRIX_TRANSP_MUL = |- ∀ A : cart(cart(real, '?1), '?2), ∀ B : cart(cart(real, '?3), '?1), transp (matrix_mul A B) = matrix_mul (transp B) (transp A)
  #|thm TRANSP_EQ_0 = |- ∀ A : cart(cart(real, 'N), 'M), transp A = mat['M, 'N] 0 <=> A = mat['N, 'M] 0
  #|thm SYMMETRIC_MATRIX_MUL = |- ∀ A B : cart(cart(real, 'N), 'N), symmetric_matrix A ∧ symmetric_matrix B ==> (symmetric_matrix (matrix_mul A B) <=> matrix_mul A B = matrix_mul B A)
  #|thm MATRIX_EQ = |- ∀ A B : cart(cart(real, 'N), 'M), A = B <=> (∀ x : cart(real, 'N), matrix_vector_mul A x = matrix_vector_mul B x)
  #|thm MATRIX_EQ_0 = |- ∀ A : cart(cart(real, 'N), 'N), A = mat['N, 'N] 0 <=> (∀ x : cart(real, 'N), matrix_vector_mul A x = vec['N] 0)
  #|thm MATRIX_VECTOR_MUL_COMPONENT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'N), ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['M] ==> `$` (matrix_vector_mul A x) k = dot (`$` A k) x
  #|thm DOT_LMUL_MATRIX = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), dot (vector_matrix_mul x A) y = dot x (matrix_vector_mul A y)
  #|thm TRANSP_MATRIX_CMUL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ c : real, transp (`%%` c A) = `%%` c (transp A)
  #|thm SYMMETRIC_MATRIX_CMUL = |- ∀ c : real, ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix A ==> symmetric_matrix (`%%` c A)
  #|thm TRANSP_MATRIX_ADD = |- ∀ A B : cart(cart(real, 'N), 'M), transp (matrix_add A B) = matrix_add (transp A) (transp B)
  #|thm SYMMETRIC_MATRIX_ADD = |- ∀ A B : cart(cart(real, 'N), 'N), symmetric_matrix A ∧ symmetric_matrix B ==> symmetric_matrix (matrix_add A B)
  #|thm TRANSP_MATRIX_SUB = |- ∀ A B : cart(cart(real, 'N), 'M), transp (matrix_sub A B) = matrix_sub (transp A) (transp B)
  #|thm SYMMETRIC_MATRIX_SUB = |- ∀ A B : cart(cart(real, 'N), 'N), symmetric_matrix A ∧ symmetric_matrix B ==> symmetric_matrix (matrix_sub A B)
  #|thm TRANSP_MATRIX_NEG = |- ∀ A : cart(cart(real, 'N), 'M), transp (matrix_neg A) = matrix_neg (transp A)
  #|thm SYMMETRIC_MATRIX_NEG = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix (matrix_neg A) <=> symmetric_matrix A
  #|thm TRANSP_MAT = |- ∀ n : num, transp (mat['?2, '?1] n) = mat['?1, '?2] n
  #|thm TRANSP_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), transp (transp A) = A
  #|thm SYMMETRIC_MATRIX_MAT = |- ∀ n : num, symmetric_matrix (mat['?1, '?1] n)
  #|thm SYMMETRIC_MATRIX_COVARIANCE = |- ∀ A : cart(cart(real, 'N), 'M), symmetric_matrix (matrix_mul (transp A) A)
  #|thm SYMMETRIC_MATRIX_SIMILAR = |- ∀ A : cart(cart(real, '?1), 'N), ∀ B : cart(cart(real, 'N), 'N), symmetric_matrix B ==> symmetric_matrix (matrix_mul (transp A) (matrix_mul B A))
  #|thm TRANSP_EQ = |- ∀ A B : cart(cart(real, 'M), 'N), transp A = transp B <=> A = B
  #|thm ROW_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> row i (transp A) = column i A
  #|thm COLUMN_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['M] ==> column i (transp A) = row i A
  #|thm ROWS_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), rows (transp A) = columns A
  #|thm COLUMNS_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), columns (transp A) = rows A
  #|thm VECTOR_MATRIX_MUL_TRANSP = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'N), vector_matrix_mul x A = matrix_vector_mul (transp A) x
  #|thm MATRIX_VECTOR_MUL_TRANSP = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul A x = vector_matrix_mul x (transp A)
  #|thm ROWS_NONEMPTY = |- ∀ A : cart(cart(real, 'N), 'M), ¬(rows A = EMPTY[cart(real, 'N)])
  #|thm COLUMNS_NONEMPTY = |- ∀ A : cart(cart(real, 'N), 'M), ¬(columns A = EMPTY[cart(real, 'M)])
  #|thm FINITE_ROWS = |- ∀ A : cart(cart(real, 'N), 'M), FINITE (rows A)
  #|thm FINITE_COLUMNS = |- ∀ A : cart(cart(real, 'N), 'M), FINITE (columns A)
  #|thm CARD_ROWS_LE = |- ∀ A : cart(cart(real, 'M), 'N), CARD (rows A) <= dimindex UNIV['N]
  #|thm CARD_COLUMNS_LE = |- ∀ A : cart(cart(real, 'M), 'N), CARD (columns A) <= dimindex UNIV['M]
  #|thm MATRIX_EQUAL_ROWS = |- ∀ A B : cart(cart(real, 'N), 'M), A = B <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['M] ==> row i A = row i B)
  #|thm MATRIX_EQUAL_COLUMNS = |- ∀ A B : cart(cart(real, 'N), 'M), A = B <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> column i A = column i B)
  #|thm MATRIX_CMUL_EQ_0 = |- ∀ A : cart(cart(real, 'M), 'N), ∀ c : real, `%%` c A = mat['M, 'N] 0 <=> c = real_of_num 0 ∨ A = mat['M, 'N] 0
  #|thm MAT_EQ = |- ∀ m n : num, mat['?1, '?2] m = mat['?1, '?2] n <=> m = n
  #|thm MATRIX_VECTOR_LMUL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ c : real, ∀ x : cart(real, 'M), matrix_vector_mul (`%%` c A) x = `%` c (matrix_vector_mul A x)
  #|thm MATRIX_VECTOR_MUL_LNEG = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul (matrix_neg A) x = vector_neg (matrix_vector_mul A x)
  #|thm MATRIX_VECTOR_MUL_RNEG = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul A (vector_neg x) = vector_neg (matrix_vector_mul A x)
  #|thm COLUMN_MATRIX_MUL = [i : num] |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), 1 <= i ∧ i <= dimindex UNIV['P] ==> column i (matrix_mul A B) = matrix_vector_mul A (column i B)
  #|thm ROW_MATRIX_MUL = [i : num] |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), 1 <= i ∧ i <= dimindex UNIV['M] ==> row i (matrix_mul A B) = matrix_vector_mul (transp B) (row i A)
  #|thm MATRIX_MUL_DOT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'N), matrix_vector_mul A x = lambda[real, 'M] (λ i : num, dot (`$` A i) x)
  #|thm MATRIX_MUL_VSUM = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'N), matrix_vector_mul A x = vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (`$` x i) (column i A))
  #|thm VECTOR_COMPONENTWISE = |- ∀ x : cart(real, 'N), x = lambda[real, 'N] (λ j : num, sum (`..` 1 (dimindex UNIV['N])) (λ i : num, real_mul (`$` x i) (`$` (basis['N] i) j)))
  #|thm LINEAR_COMPONENTWISE_EXPANSION = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∀ x : cart(real, 'M), ∀ j : num, 1 <= j ∧ j <= dimindex UNIV['N] ==> `$` (f x) j = sum (`..` 1 (dimindex UNIV['M])) (λ i : num, real_mul (`$` x i) (`$` (f (basis['M] i)) j)))
  #|thm invertible = |- ∀ A : cart(cart(real, 'N), 'M), invertible A <=> (∃ A' : cart(cart(real, 'M), 'N), matrix_mul A A' = mat['M, 'M] 1 ∧ matrix_mul A' A = mat['N, 'N] 1)
  #|thm INVERTIBLE_I = |- invertible (mat['N, 'N] 1)
  #|thm INVERTIBLE_NEG = |- ∀ A : cart(cart(real, 'N), 'M), invertible (matrix_neg A) <=> invertible A
  #|thm INVERTIBLE_CMUL = |- ∀ A : cart(cart(real, 'N), 'M), ∀ c : real, invertible (`%%` c A) <=> ¬(c = real_of_num 0) ∧ invertible A
  #|thm INVERTIBLE_MAT = |- ∀ a : num, invertible (mat['N, 'N] a) <=> ¬(a = 0)
  #|thm MATRIX_ENTIRE = |- (∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), invertible A ==> (matrix_mul A B = mat['P, 'M] 0 <=> B = mat['P, 'N] 0)) ∧ (∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), invertible B ==> (matrix_mul A B = mat['P, 'M] 0 <=> A = mat['N, 'M] 0))
  #|thm matrix = |- ∀ f : cart(real, 'M) -> cart(real, 'N), matrix f = lambda[cart(real, 'M), 'N] (λ i : num, lambda[real, 'M] (λ j : num, `$` (f (basis['M] j)) i))
  #|thm MATRIX_COMPONENT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ i j : num, 1 <= j ∧ j <= dimindex UNIV['M] ==> `$` (`$` (matrix f) i) j = `$` (f (basis['M] j)) i
  #|thm MATRIX_VECTOR_MUL_LINEAR = |- ∀ A : cart(cart(real, 'N), 'M), linear (λ x : cart(real, 'N), matrix_vector_mul A x)
  #|thm MATRIX_WORKS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∀ x : cart(real, 'M), matrix_vector_mul (matrix f) x = f x)
  #|thm MATRIX_VECTOR_MUL = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> f = (λ x : cart(real, 'M), matrix_vector_mul (matrix f) x)
  #|thm MATRIX_OF_MATRIX_VECTOR_MUL = |- ∀ A : cart(cart(real, 'N), 'M), matrix (λ x : cart(real, 'N), matrix_vector_mul A x) = A
  #|thm MATRIX_COMPOSE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ g : cart(real, '?2) -> cart(real, '?3), linear f ∧ linear g ==> matrix (o g f) = matrix_mul (matrix g) (matrix f)
  #|thm MATRIX_0 = |- matrix (λ x : cart(real, 'M), vec['N] 0) = mat['M, 'N] 0
  #|thm MATRIX_VECTOR_COLUMN = |- ∀ A : cart(cart(real, 'N), 'M), ∀ x : cart(real, 'N), matrix_vector_mul A x = vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (`$` x i) (`$` (transp A) i))
  #|thm MATRIX_MUL_COMPONENT = [B : cart(cart(real, 'M), 'N), A : cart(cart(real, 'N), 'P)] |- ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['P] ==> `$` (matrix_mul A B) i = matrix_vector_mul (transp B) (`$` A i)
  #|thm ADJOINT_MATRIX = |- ∀ A : cart(cart(real, 'N), 'M), adjoint (λ x : cart(real, 'N), matrix_vector_mul A x) = (λ x : cart(real, 'M), matrix_vector_mul (transp A) x)
  #|thm MATRIX_ADJOINT = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> matrix (adjoint f) = transp (matrix f)
  #|thm MATRIX_ID = |- matrix (λ x : cart(real, '?1), x) = mat['?1, '?1] 1
  #|thm MATRIX_I = |- matrix I[cart(real, '?1)] = mat['?1, '?1] 1
  #|thm LINEAR_EQ_MATRIX = |- ∀ f g : cart(real, '?1) -> cart(real, '?2), linear f ∧ linear g ∧ matrix f = matrix g ==> f = g
  #|thm MATRIX_CMUL = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ c : real, linear f ==> matrix (λ x : cart(real, 'M), `%` c (f x)) = `%%` c (matrix f)
  #|thm MATRIX_NEG = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> matrix (λ x : cart(real, 'M), vector_neg (f x)) = matrix_neg (matrix f)
  #|thm MATRIX_ADD = |- ∀ f g : cart(real, 'M) -> cart(real, 'N), linear f ∧ linear g ==> matrix (λ x : cart(real, 'M), vector_add (f x) (g x)) = matrix_add (matrix f) (matrix g)
  #|thm MATRIX_SELF_ADJOINT = |- ∀ f : cart(real, '?1) -> cart(real, '?1), linear f ==> (adjoint f = f <=> symmetric_matrix (matrix f))
  #|thm LINEAR_MATRIX_EXISTS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f <=> (∃ A : cart(cart(real, 'M), 'N), f = (λ x : cart(real, 'M), matrix_vector_mul A x))
  #|thm LINEAR_1_GEN = |- ∀ f : cart(real, 'N) -> cart(real, 'N), dimindex UNIV['N] = 1 ==> (linear f <=> (∃ c : real, f = (λ x : cart(real, 'N), `%` c x)))
  #|thm LINEAR_1 = |- ∀ f : cart(real, `1`) -> cart(real, `1`), linear f <=> (∃ c : real, f = (λ x : cart(real, `1`), `%` c x))
  #|thm SYMMETRIC_MATRIX = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix A <=> adjoint (λ x : cart(real, 'N), matrix_vector_mul A x) = (λ x : cart(real, 'N), matrix_vector_mul A x)
  #|thm DOT_MATRIX_TRANSP_LMUL = |- ∀ A : cart(cart(real, 'N), '?1), ∀ x : cart(real, '?1), ∀ y : cart(real, 'N), dot (matrix_vector_mul (transp A) x) y = dot x (matrix_vector_mul A y)
  #|thm DOT_MATRIX_TRANSP_RMUL = |- ∀ A : cart(cart(real, '?1), 'N), ∀ x : cart(real, '?1), ∀ y : cart(real, 'N), dot x (matrix_vector_mul (transp A) y) = dot (matrix_vector_mul A x) y
  #|thm SYMMETRIC_MATRIX_ORTHOGONAL_EIGENVECTORS = |- ∀ A : cart(cart(real, 'N), 'N), ∀ v w : cart(real, 'N), ∀ a b : real, symmetric_matrix A ∧ matrix_vector_mul A v = `%` a v ∧ matrix_vector_mul A w = `%` b w ∧ ¬(a = b) ==> orthogonal v w
  #|thm MATRIX_INJECTIVE_0 = |- ∀ m : cart(cart(real, 'M), 'N), (∀ x y : cart(real, 'M), matrix_vector_mul m x = matrix_vector_mul m y ==> x = y) <=> (∀ x : cart(real, 'M), matrix_vector_mul m x = vec['N] 0 ==> x = vec['M] 0)
  #|thm onorm = |- ∀ f : cart(real, 'M) -> cart(real, 'N), onorm f = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (vector_norm x = real_of_num 1) (vector_norm (f x))))
  #|thm NORM_BOUND_GENERALIZE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : real, linear f ==> ((∀ x : cart(real, 'M), vector_norm x = real_of_num 1 ==> real_le (vector_norm (f x)) b) <=> (∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul b (vector_norm x))))
  #|thm ONORM_DOT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), onorm f = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ x : cart(real, 'M), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (vector_norm x = real_of_num 1 ∧ vector_norm y = real_of_num 1) (dot (f x) y)))
  #|thm ONORM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul (onorm f) (vector_norm x))) ∧ (∀ b : real, (∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul b (vector_norm x))) ==> real_le (onorm f) b)
  #|thm ONORM_LE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : real, linear f ==> (real_le (onorm f) b <=> (∀ x : cart(real, 'M), real_le (vector_norm (f x)) (real_mul b (vector_norm x))))
  #|thm ONORM_POS_LE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> real_le (real_of_num 0) (onorm f)
  #|thm ONORM_EQ_0 = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (onorm f = real_of_num 0 <=> (∀ x : cart(real, 'M), f x = vec['N] 0))
  #|thm ONORM_CONST = |- ∀ y : cart(real, 'N), onorm (λ x : cart(real, 'M), y) = vector_norm y
  #|thm ONORM_POS_LT = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> (real_lt (real_of_num 0) (onorm f) <=> ¬(∀ x : cart(real, '?1), f x = vec['?2] 0))
  #|thm ONORM_COMPOSE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ g : cart(real, '?3) -> cart(real, '?1), linear f ∧ linear g ==> real_le (onorm (o f g)) (real_mul (onorm f) (onorm g))
  #|thm ONORM_CMUL = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ c : real, linear f ==> onorm (λ x : cart(real, 'M), `%` c (f x)) = real_mul (real_abs c) (onorm f)
  #|thm ONORM_NEG = |- ∀ f : cart(real, 'M) -> cart(real, 'N), onorm (λ x : cart(real, 'M), vector_neg (f x)) = onorm f
  #|thm ONORM_TRIANGLE = |- ∀ f g : cart(real, 'M) -> cart(real, 'N), linear f ∧ linear g ==> real_le (onorm (λ x : cart(real, 'M), vector_add (f x) (g x))) (real_add (onorm f) (onorm g))
  #|thm ONORM_TRIANGLE_LE = [e : real] |- ∀ f g : cart(real, '?1) -> cart(real, '?2), linear f ∧ linear g ∧ real_le (real_add (onorm f) (onorm g)) e ==> real_le (onorm (λ x : cart(real, '?1), vector_add (f x) (g x))) e
  #|thm ONORM_TRIANGLE_LT = [e : real] |- ∀ f g : cart(real, '?1) -> cart(real, '?2), linear f ∧ linear g ∧ real_lt (real_add (onorm f) (onorm g)) e ==> real_lt (onorm (λ x : cart(real, '?1), vector_add (f x) (g x))) e
  #|thm ONORM_ID = |- onorm (λ x : cart(real, 'N), x) = real_of_num 1
  #|thm ONORM_I = |- onorm I[cart(real, 'N)] = real_of_num 1
  #|thm ONORM_INVERSE_FUNCTION_BOUND = |- ∀ f : cart(real, 'N) -> cart(real, 'M), ∀ g : cart(real, 'M) -> cart(real, 'N), linear f ∧ linear g ∧ o f g = I[cart(real, 'M)] ==> real_le (real_of_num 1) (real_mul (onorm f) (onorm g))
  #|thm ONORM_ADJOINT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> onorm (adjoint f) = onorm f
  #|thm ONORM_COMPOSE_ADJOINT_LEFT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> onorm (o (adjoint f) f) = real_pow (onorm f) 2
  #|thm ONORM_COMPOSE_ADJOINT_RIGHT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> onorm (o f (adjoint f)) = real_pow (onorm f) 2
  #|thm ONORM_TRANSP = |- ∀ A : cart(cart(real, 'N), 'N), onorm (λ x : cart(real, 'N), matrix_vector_mul (transp A) x) = onorm (λ x : cart(real, 'N), matrix_vector_mul A x)
  #|thm ONORM_COVARIANCE = |- ∀ A : cart(cart(real, 'N), 'N), onorm (λ x : cart(real, 'N), matrix_vector_mul (matrix_mul (transp A) A) x) = real_pow (onorm (λ x : cart(real, 'N), matrix_vector_mul A x)) 2
  #|thm ONORM_COVARIANCE_ALT = |- ∀ A : cart(cart(real, 'N), 'N), onorm (λ x : cart(real, 'N), matrix_vector_mul (matrix_mul A (transp A)) x) = real_pow (onorm (λ x : cart(real, 'N), matrix_vector_mul A x)) 2
  #|thm ONORM_LE_EQ_2 = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : real, linear f ==> (real_le (onorm f) b <=> (∀ x : cart(real, 'N), ∀ y : cart(real, 'M), real_le (dot x (f y)) (real_mul b (real_mul (vector_norm x) (vector_norm y)))))
  #|thm ONORM_LE_EQ_2_ABS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : real, linear f ==> (real_le (onorm f) b <=> (∀ x : cart(real, 'N), ∀ y : cart(real, 'M), real_le (real_abs (dot x (f y))) (real_mul b (real_mul (vector_norm x) (vector_norm y)))))
  #|thm lift = |- ∀ x : real, lift x = lambda[real, `1`] (λ i : num, x)
  #|thm drop = |- ∀ x : cart(real, `1`), drop x = `$` x 1
  #|thm LIFT_COMPONENT = |- ∀ x : real, `$` (lift x) 1 = x
  #|thm LIFT_DROP = |- (∀ x : cart(real, `1`), lift (drop x) = x) ∧ (∀ x : real, drop (lift x) = x)
  #|thm IMAGE_LIFT_DROP = |- (∀ s : cart(real, `1`) -> bool, IMAGE (o lift drop) s = s) ∧ (∀ s : real -> bool, IMAGE (o drop lift) s = s)
  #|thm IN_IMAGE_LIFT_DROP = |- (∀ x : cart(real, `1`), ∀ s : real -> bool, IN x (IMAGE lift s) <=> IN (drop x) s) ∧ (∀ x : real, ∀ s : cart(real, `1`) -> bool, IN x (IMAGE drop s) <=> IN (lift x) s)
  #|thm FORALL_LIFT = [P : cart(real, `1`) -> bool] |- (∀ x : cart(real, `1`), P x) <=> (∀ x : real, P (lift x))
  #|thm EXISTS_LIFT = [P : cart(real, `1`) -> bool] |- (∃ x : cart(real, `1`), P x) <=> (∃ x : real, P (lift x))
  #|thm FORALL_DROP = [P : real -> bool] |- (∀ x : real, P x) <=> (∀ x : cart(real, `1`), P (drop x))
  #|thm EXISTS_DROP = [P : real -> bool] |- (∃ x : real, P x) <=> (∃ x : cart(real, `1`), P (drop x))
  #|thm FORALL_LIFT_FUN = |- ∀ P : ('A -> cart(real, `1`)) -> bool, (∀ f : 'A -> cart(real, `1`), P f) <=> (∀ f : 'A -> real, P (o lift f))
  #|thm FORALL_DROP_FUN = |- ∀ P : ('A -> real) -> bool, (∀ f : 'A -> real, P f) <=> (∀ f : 'A -> cart(real, `1`), P (o drop f))
  #|thm FORALL_FUN_LIFT = |- ∀ P : (real -> 'A) -> bool, (∀ f : real -> 'A, P f) <=> (∀ f : cart(real, `1`) -> 'A, P (o f lift))
  #|thm FORALL_FUN_DROP = |- ∀ P : (cart(real, `1`) -> 'A) -> bool, (∀ f : cart(real, `1`) -> 'A, P f) <=> (∀ f : real -> 'A, P (o f drop))
  #|thm EXISTS_LIFT_FUN = |- ∀ P : ('A -> cart(real, `1`)) -> bool, (∃ f : 'A -> cart(real, `1`), P f) <=> (∃ f : 'A -> real, P (o lift f))
  #|thm EXISTS_DROP_FUN = |- ∀ P : ('A -> real) -> bool, (∃ f : 'A -> real, P f) <=> (∃ f : 'A -> cart(real, `1`), P (o drop f))
  #|thm EXISTS_FUN_LIFT = |- ∀ P : (real -> 'A) -> bool, (∃ f : real -> 'A, P f) <=> (∃ f : cart(real, `1`) -> 'A, P (o f lift))
  #|thm EXISTS_FUN_DROP = |- ∀ P : (cart(real, `1`) -> 'A) -> bool, (∃ f : cart(real, `1`) -> 'A, P f) <=> (∃ f : real -> 'A, P (o f drop))
  #|thm LIFT_EQ = |- ∀ x y : real, lift x = lift y <=> x = y
  #|thm DROP_EQ = |- ∀ x y : cart(real, `1`), drop x = drop y <=> x = y
  #|thm LIFT_IN_IMAGE_LIFT = |- ∀ x : real, ∀ s : real -> bool, IN (lift x) (IMAGE lift s) <=> IN x s
  #|thm FORALL_LIFT_IMAGE = |- ∀ P : (cart(real, `1`) -> bool) -> bool, (∀ s : cart(real, `1`) -> bool, P s) <=> (∀ s : real -> bool, P (IMAGE lift s))
  #|thm EXISTS_LIFT_IMAGE = |- ∀ P : (cart(real, `1`) -> bool) -> bool, (∃ s : cart(real, `1`) -> bool, P s) <=> (∃ s : real -> bool, P (IMAGE lift s))
  #|thm SUBSET_LIFT_IMAGE = |- ∀ s t : real -> bool, SUBSET (IMAGE lift s) (IMAGE lift t) <=> SUBSET s t
  #|thm FORALL_DROP_IMAGE = |- ∀ P : (real -> bool) -> bool, (∀ s : real -> bool, P s) <=> (∀ s : cart(real, `1`) -> bool, P (IMAGE drop s))
  #|thm EXISTS_DROP_IMAGE = |- ∀ P : (real -> bool) -> bool, (∃ s : real -> bool, P s) <=> (∃ s : cart(real, `1`) -> bool, P (IMAGE drop s))
  #|thm SUBSET_DROP_IMAGE = |- ∀ s t : cart(real, `1`) -> bool, SUBSET (IMAGE drop s) (IMAGE drop t) <=> SUBSET s t
  #|thm DROP_IN_IMAGE_DROP = |- ∀ x : cart(real, `1`), ∀ s : cart(real, `1`) -> bool, IN (drop x) (IMAGE drop s) <=> IN x s
  #|thm LIFT_NUM = |- ∀ n : num, lift (real_of_num n) = vec[`1`] n
  #|thm LIFT_ADD = |- ∀ x y : real, lift (real_add x y) = vector_add (lift x) (lift y)
  #|thm LIFT_SUB = |- ∀ x y : real, lift (real_sub x y) = vector_sub (lift x) (lift y)
  #|thm LIFT_CMUL = |- ∀ x c : real, lift (real_mul c x) = `%` c (lift x)
  #|thm LIFT_NEG = |- ∀ x : real, lift (real_neg x) = vector_neg (lift x)
  #|thm LIFT_EQ_CMUL = |- ∀ x : real, lift x = `%` x (vec[`1`] 1)
  #|thm SUM_VSUM = |- ∀ f : '?1 -> real, ∀ s : '?1 -> bool, sum s f = drop (vsum s (o lift f))
  #|thm VSUM_REAL = |- ∀ f : '?1 -> cart(real, `1`), ∀ s : '?1 -> bool, vsum s f = lift (sum s (o drop f))
  #|thm LIFT_SUM = |- ∀ k : '?1 -> bool, ∀ x : '?1 -> real, lift (sum k x) = vsum k (o lift x)
  #|thm DROP_VSUM = |- ∀ k : '?1 -> bool, ∀ x : '?1 -> cart(real, `1`), drop (vsum k x) = sum k (o drop x)
  #|thm DROP_LAMBDA = |- ∀ x : num -> real, drop (lambda[real, `1`] (λ i : num, x i)) = x 1
  #|thm DROP_VEC = |- ∀ n : num, drop (vec[`1`] n) = real_of_num n
  #|thm DROP_ADD = |- ∀ x y : cart(real, `1`), drop (vector_add x y) = real_add (drop x) (drop y)
  #|thm DROP_SUB = |- ∀ x y : cart(real, `1`), drop (vector_sub x y) = real_sub (drop x) (drop y)
  #|thm DROP_CMUL = |- ∀ x : cart(real, `1`), ∀ c : real, drop (`%` c x) = real_mul c (drop x)
  #|thm DROP_NEG = |- ∀ x : cart(real, `1`), drop (vector_neg x) = real_neg (drop x)
  #|thm NORM_1 = |- ∀ x : cart(real, `1`), vector_norm x = real_abs (drop x)
  #|thm DIST_1 = |- ∀ x y : cart(real, `1`), distance (x, y) = real_abs (real_sub (drop x) (drop y))
  #|thm NORM_1_POS = |- ∀ x : cart(real, `1`), real_le (real_of_num 0) (drop x) ==> vector_norm x = drop x
  #|thm NORM_LIFT = |- ∀ x : real, vector_norm (lift x) = real_abs x
  #|thm DIST_LIFT = |- ∀ x y : real, distance (lift x, lift y) = real_abs (real_sub x y)
  #|thm ABS_DROP = |- ∀ x : cart(real, `1`), real_abs (drop x) = vector_norm x
  #|thm LINEAR_VMUL_DROP = |- ∀ f : cart(real, '?1) -> cart(real, `1`), ∀ v : cart(real, '?2), linear f ==> linear (λ x : cart(real, '?1), `%` (drop (f x)) v)
  #|thm LINEAR_FROM_REALS = |- ∀ f : cart(real, `1`) -> cart(real, 'N), linear f ==> f = (λ x : cart(real, `1`), `%` (drop x) (column 1 (matrix f)))
  #|thm LINEAR_TO_REALS = |- ∀ f : cart(real, 'N) -> cart(real, `1`), linear f ==> f = (λ x : cart(real, 'N), lift (dot (row 1 (matrix f)) x))
  #|thm LINEAR_FROM_1 = |- ∀ f : cart(real, `1`) -> cart(real, 'N), linear f <=> (∃ c : cart(real, 'N), f = (λ x : cart(real, `1`), `%` (drop x) c))
  #|thm DROP_EQ_0 = |- ∀ x : cart(real, `1`), drop x = real_of_num 0 <=> x = vec[`1`] 0
  #|thm DROP_WLOG_LE = [P : cart(real, `1`) -> cart(real, `1`) -> bool] |- (∀ x y : cart(real, `1`), P x y <=> P y x) ∧ (∀ x y : cart(real, `1`), real_le (drop x) (drop y) ==> P x y) ==> (∀ x y : cart(real, `1`), P x y)
  #|thm IMAGE_LIFT_UNIV = |- IMAGE lift UNIV[real] = UNIV[cart(real, `1`)]
  #|thm IMAGE_DROP_UNIV = |- IMAGE drop UNIV[cart(real, `1`)] = UNIV[real]
  #|thm LINEAR_LIFT_DOT = |- ∀ a : cart(real, '?1), linear (λ x : cart(real, '?1), lift (dot a x))
  #|thm LINEAR_TO_1 = |- ∀ f : cart(real, 'N) -> cart(real, `1`), linear f <=> (∃ a : cart(real, 'N), f = (λ x : cart(real, 'N), lift (dot a x)))
  #|thm LINEAR_LIFT_COMPONENT = |- ∀ k : num, linear (λ x : cart(real, 'N), lift (`$` x k))
  #|thm BILINEAR_DROP_MUL = |- bilinear (λ x : cart(real, `1`), λ y : cart(real, 'N), `%` (drop x) y)
  #|thm BILINEAR_MUL_DROP = |- bilinear (λ y : cart(real, 'N), λ x : cart(real, `1`), `%` (drop x) y)
  #|thm BILINEAR_LIFT_MUL = |- bilinear (λ x y : cart(real, `1`), lift (real_mul (drop x) (drop y)))
  #|thm LINEAR_COMPONENTWISE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> linear (λ x : cart(real, 'M), lift (`$` (f x) i)))
  #|thm DROP_BASIS = |- ∀ i : num, drop (basis[`1`] i) = COND (i = 1) (real_of_num 1) (real_of_num 0)
  #|thm indicator = |- ∀ s : cart(real, 'M) -> bool, indicator s = (λ x : cart(real, 'M), COND (IN x s) (vec[`1`] 1) (vec[`1`] 0))
  #|thm DROP_INDICATOR = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), drop (indicator s x) = COND (IN x s) (real_of_num 1) (real_of_num 0)
  #|thm DROP_INDICATOR_POS_LE = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), real_le (real_of_num 0) (drop (indicator s x))
  #|thm DROP_INDICATOR_LE_1 = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), real_le (drop (indicator s x)) (real_of_num 1)
  #|thm DROP_INDICATOR_ABS_LE_1 = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), real_le (real_abs (drop (indicator s x))) (real_of_num 1)
  #|thm INDICATOR_COMPLEMENT = |- ∀ s : cart(real, 'N) -> bool, indicator (DIFF UNIV[cart(real, 'N)] s) = (λ x : cart(real, 'N), vector_sub (vec[`1`] 1) (indicator s x))
  #|thm VECTORIZE_ADD = |- ∀ m1 m2 : cart(cart(real, 'N), 'M), vectorize (matrix_add m1 m2) = vector_add (vectorize m1) (vectorize m2)
  #|thm VECTORIZE_CMUL = |- ∀ c : real, ∀ m : cart(cart(real, 'N), 'M), vectorize (`%%` c m) = `%` c (vectorize m)
  #|thm VECTORIZE_SUB = |- ∀ m1 m2 : cart(cart(real, 'N), 'M), vectorize (matrix_sub m1 m2) = vector_sub (vectorize m1) (vectorize m2)
  #|thm VECTORIZE_0 = |- vectorize (mat['N, 'M] 0) = vec[finite_prod('M, 'N)] 0
  #|thm MATRIFY_0 = |- matrify (vec[finite_prod('?2, '?1)] 0) = mat['?1, '?2] 0
  #|thm VECTORIZE_EQ_0 = |- ∀ m : cart(cart(real, 'N), 'M), vectorize m = vec[finite_prod('M, 'N)] 0 <=> m = mat['N, 'M] 0
  #|thm MATRIFY_ADD = |- ∀ x y : cart(real, finite_prod('M, 'N)), matrify (vector_add x y) = matrix_add (matrify x) (matrify y)
  #|thm MATRIFY_CMUL = |- ∀ c : real, ∀ x : cart(real, finite_prod('M, 'N)), matrify (`%` c x) = `%%` c (matrify x)
  #|thm MATRIFY_SUB = |- ∀ x y : cart(real, finite_prod('M, 'N)), matrify (vector_sub x y) = matrix_sub (matrify x) (matrify y)
  #|thm MATRIFY_EQ_0 = |- ∀ m : cart(real, finite_prod('M, 'N)), matrify m = mat['N, 'M] 0 <=> m = vec[finite_prod('M, 'N)] 0
  #|thm BILINEAR_MATRIX_VECTOR_MUL = |- bilinear (λ m : cart(real, finite_prod('M, 'N)), λ x : cart(real, 'N), matrix_vector_mul (matrify m) x)
  #|thm BILINEAR_MATRIX_MUL = |- bilinear (λ m1 : cart(real, finite_prod('M, 'N)), λ m2 : cart(real, finite_prod('N, 'P)), vectorize (matrix_mul (matrify m1) (matrify m2)))
  #|thm LINEAR_FSTCART = |- linear fstcart[real, '?1, '?2]
  #|thm LINEAR_SNDCART = |- linear sndcart[real, '?1, '?2]
  #|thm FSTCART_VEC = |- ∀ n : num, fstcart (vec[finite_sum('?1, '?2)] n) = vec['?1] n
  #|thm FSTCART_ADD = |- ∀ x y : cart(real, finite_sum('M, 'N)), fstcart (vector_add x y) = vector_add (fstcart x) (fstcart y)
  #|thm FSTCART_CMUL = |- ∀ x : cart(real, finite_sum('M, 'N)), ∀ c : real, fstcart (`%` c x) = `%` c (fstcart x)
  #|thm FSTCART_NEG = |- ∀ x : cart(real, finite_sum('M, 'N)), vector_neg (fstcart x) = fstcart (vector_neg x)
  #|thm FSTCART_SUB = |- ∀ x y : cart(real, finite_sum('M, 'N)), fstcart (vector_sub x y) = vector_sub (fstcart x) (fstcart y)
  #|thm FSTCART_VSUM = |- ∀ k : '?1 -> bool, ∀ x : '?1 -> cart(real, finite_sum('?2, '?3)), FINITE k ==> fstcart (vsum k x) = vsum k (λ i : '?1, fstcart (x i))
  #|thm SNDCART_VEC = |- ∀ n : num, sndcart (vec[finite_sum('?2, '?1)] n) = vec['?1] n
  #|thm SNDCART_ADD = |- ∀ x y : cart(real, finite_sum('M, 'N)), sndcart (vector_add x y) = vector_add (sndcart x) (sndcart y)
  #|thm SNDCART_CMUL = |- ∀ x : cart(real, finite_sum('M, 'N)), ∀ c : real, sndcart (`%` c x) = `%` c (sndcart x)
  #|thm SNDCART_NEG = |- ∀ x : cart(real, finite_sum('M, 'N)), vector_neg (sndcart x) = sndcart (vector_neg x)
  #|thm SNDCART_SUB = |- ∀ x y : cart(real, finite_sum('M, 'N)), sndcart (vector_sub x y) = vector_sub (sndcart x) (sndcart y)
  #|thm SNDCART_VSUM = |- ∀ k : '?1 -> bool, ∀ x : '?1 -> cart(real, finite_sum('?2, '?3)), FINITE k ==> sndcart (vsum k x) = vsum k (λ i : '?1, sndcart (x i))
  #|thm PASTECART_VEC = |- ∀ n : num, pastecart (vec['?1] n) (vec['?2] n) = vec[finite_sum('?1, '?2)] n
  #|thm PASTECART_ADD = |- ∀ x1 : cart(real, 'M), ∀ y1 : cart(real, 'N), ∀ x2 : cart(real, 'M), ∀ y2 : cart(real, 'N), vector_add (pastecart x1 y1) (pastecart x2 y2) = pastecart (vector_add x1 x2) (vector_add y1 y2)
  #|thm PASTECART_CMUL = |- ∀ x1 : cart(real, '?1), ∀ y1 : cart(real, '?2), ∀ c : real, pastecart (`%` c x1) (`%` c y1) = `%` c (pastecart x1 y1)
  #|thm PASTECART_NEG = |- ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), pastecart (vector_neg x) (vector_neg y) = vector_neg (pastecart x y)
  #|thm PASTECART_SUB = |- ∀ x1 : cart(real, 'M), ∀ y1 : cart(real, 'N), ∀ x2 : cart(real, 'M), ∀ y2 : cart(real, 'N), vector_sub (pastecart x1 y1) (pastecart x2 y2) = pastecart (vector_sub x1 x2) (vector_sub y1 y2)
  #|thm PASTECART_VSUM = |- ∀ k : '?1 -> bool, ∀ x : '?1 -> cart(real, '?2), ∀ y : '?1 -> cart(real, '?3), FINITE k ==> pastecart (vsum k x) (vsum k y) = vsum k (λ i : '?1, pastecart (x i) (y i))
  #|thm PASTECART_EQ_VEC = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), ∀ n : num, pastecart x y = vec[finite_sum('?1, '?2)] n <=> x = vec['?1] n ∧ y = vec['?2] n
  #|thm FSTCART_SNDCART_MAT_ZERO = |- fstcart (mat['M, finite_sum('A, 'B)] 0) = mat['M, 'A] 0 ∧ sndcart (mat['M, finite_sum('A, 'B)] 0) = mat['M, 'B] 0
  #|thm FSTCART_SNDCART_MATRIX_ADD = |- ∀ x y : cart(cart(real, 'K), finite_sum('M, 'N)), fstcart (matrix_add x y) = matrix_add (fstcart x) (fstcart y) ∧ sndcart (matrix_add x y) = matrix_add (sndcart x) (sndcart y)
  #|thm NORM_FSTCART = |- ∀ x : cart(real, finite_sum('?1, '?2)), real_le (vector_norm (fstcart x)) (vector_norm x)
  #|thm DIST_FSTCART = |- ∀ x y : cart(real, finite_sum('?1, '?2)), real_le (distance (fstcart x, fstcart y)) (distance (x, y))
  #|thm NORM_SNDCART = |- ∀ x : cart(real, finite_sum('?1, '?2)), real_le (vector_norm (sndcart x)) (vector_norm x)
  #|thm DIST_SNDCART = |- ∀ x y : cart(real, finite_sum('?1, '?2)), real_le (distance (sndcart x, sndcart y)) (distance (x, y))
  #|thm DOT_PASTECART = |- ∀ x1 : cart(real, '?1), ∀ x2 : cart(real, '?2), ∀ y1 : cart(real, '?1), ∀ y2 : cart(real, '?2), dot (pastecart x1 x2) (pastecart y1 y2) = real_add (dot x1 y1) (dot x2 y2)
  #|thm SQNORM_PASTECART = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_pow (vector_norm (pastecart x y)) 2 = real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2)
  #|thm NORM_PASTECART = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), vector_norm (pastecart x y) = sqrt (real_add (real_pow (vector_norm x) 2) (real_pow (vector_norm y) 2))
  #|thm NORM_PASTECART_LE = |- ∀ x : cart(real, '?1), ∀ y : cart(real, '?2), real_le (vector_norm (pastecart x y)) (real_add (vector_norm x) (vector_norm y))
  #|thm DIST_PASTECART_LE = |- ∀ x1 : cart(real, '?1), ∀ y1 : cart(real, '?2), ∀ x2 : cart(real, '?1), ∀ y2 : cart(real, '?2), real_le (distance (pastecart x1 y1, pastecart x2 y2)) (real_add (distance (x1, x2)) (distance (y1, y2)))
  #|thm NORM_LE_PASTECART = |- ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), real_le (vector_norm x) (vector_norm (pastecart x y)) ∧ real_le (vector_norm y) (vector_norm (pastecart x y))
  #|thm DIST_LE_PASTECART = |- ∀ x1 : cart(real, '?1), ∀ y1 : cart(real, '?2), ∀ x2 : cart(real, '?1), ∀ y2 : cart(real, '?2), real_le (distance (x1, x2)) (distance (pastecart x1 y1, pastecart x2 y2)) ∧ real_le (distance (y1, y2)) (distance (pastecart x1 y1, pastecart x2 y2))
  #|thm NORM_PASTECART_0 = |- (∀ x : cart(real, '?1), vector_norm (pastecart x (vec['?2] 0)) = vector_norm x) ∧ (∀ y : cart(real, '?3), vector_norm (pastecart (vec['?4] 0) y) = vector_norm y)
  #|thm DIST_PASTECART_CANCEL = |- (∀ x x' : cart(real, '?1), ∀ y : cart(real, '?2), distance (pastecart x y, pastecart x' y) = distance (x, x')) ∧ (∀ x : cart(real, '?3), ∀ y y' : cart(real, '?4), distance (pastecart x y, pastecart x y') = distance (y, y'))
  #|thm LINEAR_PASTECART = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'M) -> cart(real, 'P), linear f ∧ linear g ==> linear (λ x : cart(real, 'M), pastecart (f x) (g x))
  #|thm LINEAR_PASTECART_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'M) -> cart(real, 'P), linear (λ x : cart(real, 'M), pastecart (f x) (g x)) <=> linear f ∧ linear g
  #|thm dropout = |- ∀ k : num, ∀ x : cart(real, 'M), dropout['M, 'N] k x = lambda[real, 'N] (λ i : num, COND (i < k ∧ i <= dimindex UNIV['M]) (`$` x i) (COND (i + 1 <= dimindex UNIV['M]) (`$` x (i + 1)) (real_of_num 0)))
  #|thm pushin = |- ∀ k : num, ∀ t : '?1, ∀ x : cart('?1, '?2), pushin['?1, '?2, '?3] k t x = lambda['?1, '?3] (λ i : num, COND (i < k) (`$` x i) (COND (i = k) t (`$` x (i - 1))))
  #|thm DROPOUT_PUSHIN = |- ∀ k : num, ∀ t : real, ∀ x : cart(real, 'M), dimindex UNIV['M] + 1 = dimindex UNIV['N] ==> dropout['N, 'M] k (pushin[real, 'M, 'N] k t x) = x
  #|thm PUSHIN_DROPOUT = |- ∀ k : num, ∀ x : cart(real, 'N), dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> pushin[real, 'M, 'N] k (`$` x k) (dropout['N, 'M] k x) = x
  #|thm DROPOUT_GALOIS = |- ∀ k : num, ∀ x : cart(real, 'N), ∀ y : cart(real, 'M), dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> (y = dropout['N, 'M] k x <=> (∃ t : real, x = pushin[real, 'M, 'N] k t y))
  #|thm IN_IMAGE_DROPOUT = [k : num] |- ∀ x : cart(real, 'M), ∀ s : cart(real, 'N) -> bool, dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> (IN x (IMAGE (dropout['N, 'M] k) s) <=> (∃ t : real, IN (pushin[real, 'M, 'N] k t x) s))
  #|thm DROPOUT_EQ = |- ∀ x y : cart(real, 'N), ∀ k : num, dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ∧ `$` x k = `$` y k ∧ dropout['N, 'M] k x = dropout['N, 'M] k y ==> x = y
  #|thm DROPOUT_0 = [k : num] |- dropout['N, '?1] k (vec['N] 0) = vec['?1] 0
  #|thm DOT_DROPOUT = |- ∀ k : num, ∀ x y : cart(real, 'N), dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> dot (dropout['N, 'M] k x) (dropout['N, 'M] k y) = real_sub (dot x y) (real_mul (`$` x k) (`$` y k))
  #|thm DOT_PUSHIN = |- ∀ k : num, ∀ a b : real, ∀ x y : cart(real, 'M), dimindex UNIV['M] + 1 = dimindex UNIV['N] ∧ 1 <= k ∧ k <= dimindex UNIV['N] ==> dot (pushin[real, 'M, 'N] k a x) (pushin[real, 'M, 'N] k b y) = real_add (dot x y) (real_mul a b)
  #|thm DROPOUT_ADD = |- ∀ k : num, ∀ x y : cart(real, 'N), dropout['N, '?1] k (vector_add x y) = vector_add (dropout['N, '?1] k x) (dropout['N, '?1] k y)
  #|thm DROPOUT_SUB = |- ∀ k : num, ∀ x y : cart(real, 'N), dropout['N, '?1] k (vector_sub x y) = vector_sub (dropout['N, '?1] k x) (dropout['N, '?1] k y)
  #|thm DROPOUT_MUL = |- ∀ k : num, ∀ c : real, ∀ x : cart(real, 'N), dropout['N, '?1] k (`%` c x) = `%` c (dropout['N, '?1] k x)
  #|thm LINEAR_DROPOUT = |- ∀ k : num, linear (dropout['N, 'M] k)
  #|thm LINEAR_PUSHIN = |- ∀ k : num, linear (pushin[real, '?1, '?2] k (real_of_num 0))
  #|thm subspace = |- ∀ s : cart(real, '?1) -> bool, subspace s <=> IN (vec['?1] 0) s ∧ (∀ x y : cart(real, '?1), IN x s ∧ IN y s ==> IN (vector_add x y) s) ∧ (∀ c : real, ∀ x : cart(real, '?1), IN x s ==> IN (`%` c x) s)
  #|thm span = |- ∀ s : cart(real, '?1) -> bool, span s = hull subspace['?1] s
  #|thm dependent = |- ∀ s : cart(real, '?1) -> bool, dependent s <=> (∃ a : cart(real, '?1), IN a s ∧ IN a (span (DELETE s a)))
  #|thm independent = |- ∀ s : cart(real, '?1) -> bool, independent s <=> ¬dependent s
  #|thm SUBSPACE_UNIV = |- subspace UNIV[cart(real, 'N)]
  #|thm SUBSPACE_IMP_NONEMPTY = |- ∀ s : cart(real, '?1) -> bool, subspace s ==> ¬(s = EMPTY[cart(real, '?1)])
  #|thm SUBSPACE_0 = [s : cart(real, '?1) -> bool] |- subspace s ==> IN (vec['?1] 0) s
  #|thm SUBSPACE_ADD = |- ∀ x y : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, subspace s ∧ IN x s ∧ IN y s ==> IN (vector_add x y) s
  #|thm SUBSPACE_MUL = |- ∀ x : cart(real, '?1), ∀ c : real, ∀ s : cart(real, '?1) -> bool, subspace s ∧ IN x s ==> IN (`%` c x) s
  #|thm SUBSPACE_MUL_EQ = |- ∀ s : cart(real, 'N) -> bool, ∀ c : real, ∀ x : cart(real, 'N), subspace s ==> (IN (`%` c x) s <=> c = real_of_num 0 ∨ IN x s)
  #|thm SUBSPACE_NEG = |- ∀ x : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, subspace s ∧ IN x s ==> IN (vector_neg x) s
  #|thm SUBSPACE_NEG_EQ = |- ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), subspace s ==> (IN (vector_neg x) s <=> IN x s)
  #|thm SUBSPACE_SUB = |- ∀ x y : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, subspace s ∧ IN x s ∧ IN y s ==> IN (vector_sub x y) s
  #|thm SUBSPACE_VSUM = |- ∀ s : cart(real, '?1) -> bool, ∀ f : '?2 -> cart(real, '?1), ∀ t : '?2 -> bool, subspace s ∧ FINITE t ∧ (∀ x : '?2, IN x t ==> IN (f x) s) ==> IN (vsum t f) s
  #|thm SUBSPACE_LINEAR_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : cart(real, '?1) -> bool, linear f ∧ subspace s ==> subspace (IMAGE f s)
  #|thm SUBSPACE_LINEAR_PREIMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : cart(real, '?2) -> bool, linear f ∧ subspace s ==> subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x : cart(real, '?1), SETSPEC `GEN%PVAR%1` (IN (f x) s) x))
  #|thm SUBSPACE_TRIVIAL = |- subspace (INSERT (vec['?1] 0) EMPTY[cart(real, '?1)])
  #|thm SUBSPACE_INTER = |- ∀ s t : cart(real, '?1) -> bool, subspace s ∧ subspace t ==> subspace (INTER s t)
  #|thm SUBSPACE_INTERS = |- ∀ f : (cart(real, '?1) -> bool) -> bool, (∀ s : cart(real, '?1) -> bool, IN s f ==> subspace s) ==> subspace (INTERS f)
  #|thm LINEAR_INJECTIVE_0_SUBSPACE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ subspace s ==> ((∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y) <=> (∀ x : cart(real, 'M), IN x s ∧ f x = vec['N] 0 ==> x = vec['M] 0))
  #|thm SUBSPACE_UNION_CHAIN = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ subspace (UNION s t) ==> SUBSET s t ∨ SUBSET t s
  #|thm SUBSPACE_PCROSS = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> subspace (PCROSS s t)
  #|thm SUBSPACE_PCROSS_EQ = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace (PCROSS s t) <=> subspace s ∧ subspace t
  #|thm SPAN_SPAN = |- ∀ s : cart(real, '?1) -> bool, span (span s) = span s
  #|thm SPAN_MONO = |- ∀ s t : cart(real, '?1) -> bool, SUBSET s t ==> SUBSET (span s) (span t)
  #|thm SUBSPACE_SPAN = |- ∀ s : cart(real, '?1) -> bool, subspace (span s)
  #|thm NONEMPTY_SPAN = |- ∀ s : cart(real, 'N) -> bool, ¬(span s = EMPTY[cart(real, 'N)])
  #|thm SPAN_CLAUSES = [s : cart(real, '?2) -> bool] |- (∀ a : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN a s ==> IN a (span s)) ∧ IN (vec['?2] 0) (span s) ∧ (∀ x y : cart(real, '?3), ∀ s : cart(real, '?3) -> bool, IN x (span s) ∧ IN y (span s) ==> IN (vector_add x y) (span s)) ∧ (∀ x : cart(real, '?4), ∀ c : real, ∀ s : cart(real, '?4) -> bool, IN x (span s) ==> IN (`%` c x) (span s))
  #|thm SPAN_INDUCT = |- ∀ s h : cart(real, '?1) -> bool, (∀ x : cart(real, '?1), IN x s ==> IN x h) ∧ subspace h ==> (∀ x : cart(real, '?1), IN x (span s) ==> h x)
  #|thm SPAN_EMPTY = |- span EMPTY[cart(real, '?1)] = INSERT (vec['?1] 0) EMPTY[cart(real, '?1)]
  #|thm INDEPENDENT_EMPTY = |- independent EMPTY[cart(real, '?1)]
  #|thm INDEPENDENT_NONZERO = |- ∀ s : cart(real, '?1) -> bool, independent s ==> ¬IN (vec['?1] 0) s
  #|thm INDEPENDENT_MONO = |- ∀ s t : cart(real, '?1) -> bool, independent t ∧ SUBSET s t ==> independent s
  #|thm DEPENDENT_MONO = |- ∀ s t : cart(real, 'N) -> bool, dependent s ∧ SUBSET s t ==> dependent t
  #|thm SPAN_SUBSPACE = |- ∀ b s : cart(real, '?1) -> bool, SUBSET b s ∧ SUBSET s (span b) ∧ subspace s ==> span b = s
  #|thm SPAN_INDUCT_ALT = |- ∀ s h : cart(real, 'N) -> bool, h (vec['N] 0) ∧ (∀ c : real, ∀ x y : cart(real, 'N), IN x s ∧ h y ==> h (vector_add (`%` c x) y)) ==> (∀ x : cart(real, 'N), IN x (span s) ==> h x)
  #|thm SPAN_SUPERSET = [s : cart(real, '?1) -> bool] |- ∀ x : cart(real, '?1), IN x s ==> IN x (span s)
  #|thm SPAN_INC = |- ∀ s : cart(real, '?1) -> bool, SUBSET s (span s)
  #|thm SPAN_UNION_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, SUBSET (UNION (span s) (span t)) (span (UNION s t))
  #|thm SPAN_UNIV = |- span UNIV[cart(real, 'N)] = UNIV[cart(real, 'N)]
  #|thm SPAN_0 = [s : cart(real, '?1) -> bool] |- IN (vec['?1] 0) (span s)
  #|thm SPAN_ADD = |- ∀ x y : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN x (span s) ∧ IN y (span s) ==> IN (vector_add x y) (span s)
  #|thm SPAN_MUL = |- ∀ x : cart(real, '?1), ∀ c : real, ∀ s : cart(real, '?1) -> bool, IN x (span s) ==> IN (`%` c x) (span s)
  #|thm SPAN_MUL_EQ = |- ∀ x : cart(real, 'N), ∀ c : real, ∀ s : cart(real, 'N) -> bool, ¬(c = real_of_num 0) ==> (IN (`%` c x) (span s) <=> IN x (span s))
  #|thm SPAN_NEG = |- ∀ x : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN x (span s) ==> IN (vector_neg x) (span s)
  #|thm SPAN_NEG_EQ = |- ∀ x : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN (vector_neg x) (span s) <=> IN x (span s)
  #|thm SPAN_SUB = |- ∀ x y : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN x (span s) ∧ IN y (span s) ==> IN (vector_sub x y) (span s)
  #|thm SPAN_VSUM = |- ∀ s : cart(real, '?1) -> bool, ∀ f : '?2 -> cart(real, '?1), ∀ t : '?2 -> bool, FINITE t ∧ (∀ x : '?2, IN x t ==> IN (f x) (span s)) ==> IN (vsum t f) (span s)
  #|thm SPAN_ADD_EQ = |- ∀ s : cart(real, '?1) -> bool, ∀ x y : cart(real, '?1), IN x (span s) ==> (IN (vector_add x y) (span s) <=> IN y (span s))
  #|thm SPAN_EQ_SELF = |- ∀ s : cart(real, '?1) -> bool, span s = s <=> subspace s
  #|thm SPAN_OF_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ==> span s = s
  #|thm SPAN_SUBSET_SUBSPACE = |- ∀ s t : cart(real, 'N) -> bool, SUBSET s t ∧ subspace t ==> SUBSET (span s) t
  #|thm SUBSPACE_TRANSLATION_SELF = |- ∀ s : cart(real, '?1) -> bool, ∀ a : cart(real, '?1), subspace s ∧ IN a s ==> IMAGE (λ x : cart(real, '?1), vector_add a x) s = s
  #|thm SUBSPACE_TRANSLATION_SELF_EQ = |- ∀ s : cart(real, 'N) -> bool, ∀ a : cart(real, 'N), subspace s ==> (IMAGE (λ x : cart(real, 'N), vector_add a x) s = s <=> IN a s)
  #|thm SUBSPACE_SUMS = |- ∀ s t : cart(real, '?1) -> bool, subspace s ∧ subspace t ==> subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (vector_add x y)))
  #|thm SPAN_UNION = |- ∀ s t : cart(real, 'N) -> bool, span (UNION s t) = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN x (span s) ∧ IN y (span t)) (vector_add x y))
  #|thm SPAN_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ==> span (IMAGE f s) = IMAGE f (span s)
  #|thm DEPENDENT_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (dependent (IMAGE f s) <=> dependent s)
  #|thm DEPENDENT_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ dependent s ==> dependent (IMAGE f s)
  #|thm INDEPENDENT_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (independent (IMAGE f s) <=> independent s)
  #|thm SPAN_BREAKDOWN = |- ∀ b : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, ∀ a : cart(real, 'N), IN b s ∧ IN a (span s) ==> (∃ k : real, IN (vector_sub a (`%` k b)) (span (DELETE s b)))
  #|thm SPAN_BREAKDOWN_EQ = [x : cart(real, 'N)] |- ∀ a : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, IN x (span (INSERT a s)) <=> (∃ k : real, IN (vector_sub x (`%` k a)) (span s))
  #|thm SPAN_INSERT_0 = |- ∀ s : cart(real, '?1) -> bool, span (INSERT (vec['?1] 0) s) = span s
  #|thm SPAN_SING = |- ∀ a : cart(real, '?1), span (INSERT a EMPTY[cart(real, '?1)]) = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ u : real, SETSPEC `GEN%PVAR%1` (IN u UNIV[real]) (`%` u a))
  #|thm SPAN_2 = |- ∀ a b : cart(real, '?1), span (INSERT a (INSERT b EMPTY[cart(real, '?1)])) = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ u v : real, SETSPEC `GEN%PVAR%1` (IN u UNIV[real] ∧ IN v UNIV[real]) (vector_add (`%` u a) (`%` v b)))
  #|thm SPAN_3 = |- ∀ a b c : cart(real, '?1), span (INSERT a (INSERT b (INSERT c EMPTY[cart(real, '?1)]))) = GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ u v w : real, SETSPEC `GEN%PVAR%1` (IN u UNIV[real] ∧ IN v UNIV[real] ∧ IN w UNIV[real]) (vector_add (`%` u a) (vector_add (`%` v b) (`%` w c))))
  #|thm IN_SPAN_INSERT = |- ∀ a b : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, IN a (span (INSERT b s)) ∧ ¬IN a (span s) ==> IN b (span (INSERT a s))
  #|thm IN_SPAN_DELETE = |- ∀ a b : cart(real, '?1), ∀ s : cart(real, '?1) -> bool, IN a (span s) ∧ ¬IN a (span (DELETE s b)) ==> IN b (span (INSERT a (DELETE s b)))
  #|thm EQ_SPAN_INSERT_EQ = |- ∀ s : cart(real, 'N) -> bool, ∀ x y : cart(real, 'N), IN (vector_sub x y) (span s) ==> span (INSERT x s) = span (INSERT y s)
  #|thm SPAN_EXPLICIT = |- ∀ p : cart(real, 'N) -> bool, span p = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∃ s : cart(real, 'N) -> bool, ∃ u : cart(real, 'N) -> real, FINITE s ∧ SUBSET s p ∧ vsum s (λ v : cart(real, 'N), `%` (u v) v) = y) y)
  #|thm DEPENDENT_EXPLICIT = |- ∀ p : cart(real, 'N) -> bool, dependent p <=> (∃ s : cart(real, 'N) -> bool, ∃ u : cart(real, 'N) -> real, FINITE s ∧ SUBSET s p ∧ (∃ v : cart(real, 'N), IN v s ∧ ¬(u v = real_of_num 0)) ∧ vsum s (λ v : cart(real, 'N), `%` (u v) v) = vec['N] 0)
  #|thm DEPENDENT_FINITE = |- ∀ s : cart(real, 'N) -> bool, FINITE s ==> (dependent s <=> (∃ u : cart(real, 'N) -> real, (∃ v : cart(real, 'N), IN v s ∧ ¬(u v = real_of_num 0)) ∧ vsum s (λ v : cart(real, 'N), `%` (u v) v) = vec['N] 0))
  #|thm SPAN_FINITE = |- ∀ s : cart(real, 'N) -> bool, FINITE s ==> span s = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∃ u : cart(real, 'N) -> real, vsum s (λ v : cart(real, 'N), `%` (u v) v) = y) y)
  #|thm SPAN_STDBASIS = |- span (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (basis['N] i))) = UNIV[cart(real, 'N)]
  #|thm HAS_SIZE_STDBASIS = |- HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (basis['N] i))) (dimindex UNIV['N])
  #|thm FINITE_STDBASIS = |- FINITE (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (basis['N] i)))
  #|thm CARD_STDBASIS = |- CARD (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (basis['N] i))) = dimindex UNIV['N]
  #|thm IN_SPAN_IMAGE_BASIS = |- ∀ x : cart(real, 'N), ∀ s : num -> bool, IN x (span (IMAGE basis['N] s)) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ ¬IN i s ==> `$` x i = real_of_num 0)
  #|thm INDEPENDENT_STDBASIS = |- independent (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (basis['N] i)))
  #|thm INDEPENDENT_BASIS_IMAGE = |- ∀ k : num -> bool, independent (IMAGE basis['N] k) <=> SUBSET k (`..` 1 (dimindex UNIV['N]))
  #|thm dim = |- ∀ v : cart(real, 'N) -> bool, dim v = `@` (λ n : num, ∃ b : cart(real, 'N) -> bool, SUBSET b v ∧ independent b ∧ SUBSET v (span b) ∧ HAS_SIZE b n)
  #|thm euclidean_matroid = |- euclidean_matroid['N] = matroid (UNIV[cart(real, 'N)], span['N])
  #|thm EUCLIDEAN_MATROID = |- matroid_set euclidean_matroid['N] = UNIV[cart(real, 'N)] ∧ matroid_span euclidean_matroid['N] = span['N]
  #|thm EUCLIDEAN_MATROID_INDEPENDENT = |- matroid_independent euclidean_matroid['N] = independent['N]
  #|thm EUCLIDEAN_MATROID_SPANNING = |- ∀ s : cart(real, 'N) -> bool, matroid_spanning euclidean_matroid['N] s <=> span s = UNIV[cart(real, 'N)]
  #|thm EUCLIDEAN_MATROID_SUBSPACE = |- matroid_subspace euclidean_matroid['N] = subspace['N]
  #|thm EUCLIDEAN_MATROID_FINITE_DIMENSIONAL = |- matroid_finite_dimensional euclidean_matroid['N]
  #|thm EUCLIDEAN_MATROID_DIMENSION = |- matroid_dimension euclidean_matroid['N] = dimindex UNIV['N]
  #|thm EUCLIDEAN_MATROID_FINITE_DIM = |- ∀ s : cart(real, 'N) -> bool, matroid_finite_dim euclidean_matroid['N] s
  #|thm EUCLIDEAN_SUBMATROID = |- (∀ s : cart(real, 'N) -> bool, matroid_set (submatroid euclidean_matroid['N] s) = span s) ∧ (∀ s : cart(real, 'N) -> bool, matroid_span (submatroid euclidean_matroid['N] s) = span['N])
  #|thm EUCLIDEAN_MATROID_DIM = |- matroid_dim euclidean_matroid['N] = dim['N]
  #|thm SPAN_EQ = |- ∀ s t : cart(real, 'N) -> bool, span s = span t <=> SUBSET s (span t) ∧ SUBSET t (span s)
  #|thm SPAN_EQ_INSERT = |- ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), span (INSERT x s) = span s <=> IN x (span s)
  #|thm INDEPENDENT_INSERT = |- ∀ a : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, independent (INSERT a s) <=> COND (IN a s) (independent s) (independent s ∧ ¬IN a (span s))
  #|thm SPAN_TRANS = |- ∀ x y : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, IN x (span s) ∧ IN y (span (INSERT x s)) ==> IN y (span s)
  #|thm SPANNING_SUBSET_INDEPENDENT = |- ∀ s t : cart(real, 'N) -> bool, SUBSET t s ∧ independent s ∧ SUBSET s (span t) ==> s = t
  #|thm EXCHANGE_LEMMA = |- ∀ s t : cart(real, 'N) -> bool, FINITE t ∧ independent s ∧ SUBSET s (span t) ==> (∃ t' : cart(real, 'N) -> bool, HAS_SIZE t' (CARD t) ∧ SUBSET s t' ∧ SUBSET t' (UNION s t) ∧ SUBSET s (span t'))
  #|thm INDEPENDENT_SPAN_BOUND = |- ∀ s t : cart(real, '?1) -> bool, FINITE t ∧ independent s ∧ SUBSET s (span t) ==> FINITE s ∧ CARD s <= CARD t
  #|thm INDEPENDENT_BOUND = |- ∀ s : cart(real, 'N) -> bool, independent s ==> FINITE s ∧ CARD s <= dimindex UNIV['N]
  #|thm DEPENDENT_BIGGERSET = |- ∀ s : cart(real, 'N) -> bool, (FINITE s ==> CARD s > dimindex UNIV['N]) ==> dependent s
  #|thm INDEPENDENT_IMP_FINITE = |- ∀ s : cart(real, 'N) -> bool, independent s ==> FINITE s
  #|thm MAXIMAL_INDEPENDENT_SUBSET_EXTEND = |- ∀ s v : cart(real, 'N) -> bool, SUBSET s v ∧ independent s ==> (∃ b : cart(real, 'N) -> bool, SUBSET s b ∧ SUBSET b v ∧ independent b ∧ SUBSET v (span b))
  #|thm MAXIMAL_INDEPENDENT_SUBSET = |- ∀ v : cart(real, 'N) -> bool, ∃ b : cart(real, 'N) -> bool, SUBSET b v ∧ independent b ∧ SUBSET v (span b)
  #|thm BASIS_EXISTS = |- ∀ v : cart(real, '?1) -> bool, ∃ b : cart(real, '?1) -> bool, SUBSET b v ∧ independent b ∧ SUBSET v (span b) ∧ HAS_SIZE b (dim v)
  #|thm BASIS_EXISTS_FINITE = |- ∀ v : cart(real, '?1) -> bool, ∃ b : cart(real, '?1) -> bool, FINITE b ∧ SUBSET b v ∧ independent b ∧ SUBSET v (span b) ∧ HAS_SIZE b (dim v)
  #|thm BASIS_SUBSPACE_EXISTS = |- ∀ s : cart(real, 'N) -> bool, subspace s ==> (∃ b : cart(real, 'N) -> bool, FINITE b ∧ SUBSET b s ∧ independent b ∧ span b = s ∧ HAS_SIZE b (dim s))
  #|thm INDEPENDENT_CARD_LE_DIM = |- ∀ v b : cart(real, 'N) -> bool, SUBSET b v ∧ independent b ==> FINITE b ∧ CARD b <= dim v
  #|thm SPAN_CARD_GE_DIM = |- ∀ v b : cart(real, 'N) -> bool, SUBSET v (span b) ∧ FINITE b ==> dim v <= CARD b
  #|thm BASIS_CARD_EQ_DIM = |- ∀ v b : cart(real, '?1) -> bool, SUBSET b v ∧ SUBSET v (span b) ∧ independent b ==> FINITE b ∧ CARD b = dim v
  #|thm BASIS_HAS_SIZE_DIM = |- ∀ v b : cart(real, '?1) -> bool, independent b ∧ span b = v ==> HAS_SIZE b (dim v)
  #|thm DIM_SPAN = |- ∀ s : cart(real, 'N) -> bool, dim (span s) = dim s
  #|thm DIM_UNIQUE = [n : num] |- ∀ v b : cart(real, '?1) -> bool, SUBSET b v ∧ SUBSET v (span b) ∧ independent b ∧ HAS_SIZE b n ==> dim v = n
  #|thm DIM_LE_CARD = |- ∀ s : cart(real, '?1) -> bool, FINITE s ==> dim s <= CARD s
  #|thm DIM_UNIV = |- dim UNIV[cart(real, 'N)] = dimindex UNIV['N]
  #|thm DIM_SUBSET = |- ∀ s t : cart(real, 'N) -> bool, SUBSET s t ==> dim s <= dim t
  #|thm DIM_SUBSET_UNIV = |- ∀ s : cart(real, 'N) -> bool, dim s <= dimindex UNIV['N]
  #|thm BASIS_HAS_SIZE_UNIV = |- ∀ b : cart(real, 'N) -> bool, independent b ∧ span b = UNIV[cart(real, 'N)] ==> HAS_SIZE b (dimindex UNIV['N])
  #|thm CARD_GE_DIM_INDEPENDENT = |- ∀ v b : cart(real, 'N) -> bool, SUBSET b v ∧ independent b ∧ dim v <= CARD b ==> SUBSET v (span b)
  #|thm CARD_LE_DIM_SPANNING = |- ∀ v b : cart(real, 'N) -> bool, SUBSET v (span b) ∧ FINITE b ∧ CARD b <= dim v ==> independent b
  #|thm CARD_EQ_DIM = |- ∀ v b : cart(real, '?1) -> bool, SUBSET b v ∧ HAS_SIZE b (dim v) ==> (independent b <=> SUBSET v (span b))
  #|thm INDEPENDENT_BOUND_GENERAL = |- ∀ s : cart(real, 'N) -> bool, independent s ==> FINITE s ∧ CARD s <= dim s
  #|thm DEPENDENT_BIGGERSET_GENERAL = |- ∀ s : cart(real, 'N) -> bool, (FINITE s ==> CARD s > dim s) ==> dependent s
  #|thm DIM_INSERT_0 = |- ∀ s : cart(real, 'N) -> bool, dim (INSERT (vec['N] 0) s) = dim s
  #|thm DIM_EQ_CARD = |- ∀ s : cart(real, 'N) -> bool, independent s ==> dim s = CARD s
  #|thm DEPENDENT_EQ_DIM_LT_CARD = |- ∀ s : cart(real, 'N) -> bool, dependent s <=> FINITE s ==> dim s < CARD s
  #|thm INDEPENDENT_EQ_DIM_EQ_CARD = |- ∀ s : cart(real, 'N) -> bool, independent s <=> FINITE s ∧ dim s = CARD s
  #|thm SUBSET_LE_DIM = |- ∀ s t : cart(real, 'N) -> bool, SUBSET s (span t) ==> dim s <= dim t
  #|thm SPAN_EQ_DIM = |- ∀ s t : cart(real, '?1) -> bool, span s = span t ==> dim s = dim t
  #|thm DIM_EMPTY = |- dim EMPTY[cart(real, 'N)] = 0
  #|thm DIM_INSERT = |- ∀ x : cart(real, 'N), ∀ s : cart(real, 'N) -> bool, dim (INSERT x s) = COND (IN x (span s)) (dim s) (dim s + 1)
  #|thm CHOOSE_SUBSPACE_OF_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, ∀ n : num, n <= dim s ==> (∃ t : cart(real, 'N) -> bool, subspace t ∧ SUBSET t (span s) ∧ dim t = n)
  #|thm SUBSPACE_EXISTS = |- ∀ n : num, n <= dimindex UNIV['N] ==> (∃ s : cart(real, 'N) -> bool, subspace s ∧ dim s = n)
  #|thm DIM_EQ_SPAN = |- ∀ s t : cart(real, 'N) -> bool, SUBSET s t ∧ dim t <= dim s ==> span s = span t
  #|thm DIM_EQ_FULL = |- ∀ s : cart(real, 'N) -> bool, dim s = dimindex UNIV['N] <=> span s = UNIV[cart(real, 'N)]
  #|thm DIM_PSUBSET = |- ∀ s t : cart(real, 'N) -> bool, PSUBSET (span s) (span t) ==> dim s < dim t
  #|thm LOWDIM_EXPAND_DIMENSION = |- ∀ s : cart(real, 'N) -> bool, ∀ n : num, dim s <= n ∧ n <= dimindex UNIV['N] ==> (∃ t : cart(real, 'N) -> bool, dim t = n ∧ SUBSET (span s) (span t))
  #|thm LOWDIM_EXPAND_BASIS = |- ∀ s : cart(real, 'N) -> bool, ∀ n : num, dim s <= n ∧ n <= dimindex UNIV['N] ==> (∃ b : cart(real, 'N) -> bool, HAS_SIZE b n ∧ independent b ∧ SUBSET (span s) (span b))
  #|thm INDEPENDENT_EXPLICIT = |- ∀ b : cart(real, 'N) -> bool, independent b <=> FINITE b ∧ (∀ c : cart(real, 'N) -> real, vsum b (λ v : cart(real, 'N), `%` (c v) v) = vec['N] 0 ==> (∀ v : cart(real, 'N), IN v b ==> c v = real_of_num 0))
  #|thm INDEPENDENT_SING = |- ∀ x : cart(real, '?1), independent (INSERT x EMPTY[cart(real, '?1)]) <=> ¬(x = vec['?1] 0)
  #|thm DEPENDENT_SING = |- ∀ x : cart(real, '?1), dependent (INSERT x EMPTY[cart(real, '?1)]) <=> x = vec['?1] 0
  #|thm DEPENDENT_2 = |- ∀ a b : cart(real, 'N), dependent (INSERT a (INSERT b EMPTY[cart(real, 'N)])) <=> COND (a = b) (a = vec['N] 0) (∃ x y : real, vector_add (`%` x a) (`%` y b) = vec['N] 0 ∧ ¬(x = real_of_num 0 ∧ y = real_of_num 0))
  #|thm DEPENDENT_3 = |- ∀ a b c : cart(real, 'N), ¬(a = b) ∧ ¬(a = c) ∧ ¬(b = c) ==> (dependent (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) <=> (∃ x y z : real, vector_add (`%` x a) (vector_add (`%` y b) (`%` z c)) = vec['N] 0 ∧ ¬(x = real_of_num 0 ∧ y = real_of_num 0 ∧ z = real_of_num 0)))
  #|thm INDEPENDENT_2 = |- ∀ a b : cart(real, 'N), ∀ x y : real, independent (INSERT a (INSERT b EMPTY[cart(real, 'N)])) ∧ ¬(a = b) ==> (vector_add (`%` x a) (`%` y b) = vec['N] 0 <=> x = real_of_num 0 ∧ y = real_of_num 0)
  #|thm INDEPENDENT_3 = |- ∀ a b c : cart(real, 'N), ∀ x y z : real, independent (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) ∧ ¬(a = b) ∧ ¬(a = c) ∧ ¬(b = c) ==> (vector_add (`%` x a) (vector_add (`%` y b) (`%` z c)) = vec['N] 0 <=> x = real_of_num 0 ∧ y = real_of_num 0 ∧ z = real_of_num 0)
  #|thm LINEAR_SUBSPACE_GRAPH = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f <=> subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, finite_sum('M, 'N)), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (IN x UNIV[cart(real, 'M)]) (pastecart x (f x))))
  #|thm SPANS_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ b v : cart(real, '?1) -> bool, linear f ∧ SUBSET v (span b) ==> SUBSET (IMAGE f v) (span (IMAGE f b))
  #|thm DIM_LINEAR_IMAGE_LE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ==> dim (IMAGE f s) <= dim s
  #|thm DIM_SING = |- ∀ x : cart(real, '?1), dim (INSERT x EMPTY[cart(real, '?1)]) = COND (x = vec['?1] 0) 0 1
  #|thm DIM_EQ_0 = |- ∀ s : cart(real, 'N) -> bool, dim s = 0 <=> SUBSET s (INSERT (vec['N] 0) EMPTY[cart(real, 'N)])
  #|thm SPANNING_SURJECTIVE_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, SUBSET UNIV[cart(real, 'M)] (span s) ∧ linear f ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) ==> SUBSET UNIV[cart(real, 'N)] (span (IMAGE f s))
  #|thm INDEPENDENT_INJECTIVE_IMAGE_GEN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, independent s ∧ linear f ∧ (∀ x y : cart(real, 'M), IN x (span s) ∧ IN y (span s) ∧ f x = f y ==> x = y) ==> independent (IMAGE f s)
  #|thm INDEPENDENT_INJECTIVE_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, independent s ∧ linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> independent (IMAGE f s)
  #|thm VECTOR_SUB_PROJECT_ORTHOGONAL = |- ∀ b x : cart(real, 'N), dot b (vector_sub x (`%` (real_div (dot b x) (dot b b)) b)) = real_of_num 0
  #|thm BASIS_ORTHOGONAL = |- ∀ b : cart(real, 'N) -> bool, FINITE b ==> (∃ c : cart(real, 'N) -> bool, FINITE c ∧ CARD c <= CARD b ∧ span c = span b ∧ pairwise orthogonal['N] c)
  #|thm ORTHOGONAL_BASIS_EXISTS = |- ∀ v : cart(real, 'N) -> bool, ∃ b : cart(real, 'N) -> bool, independent b ∧ SUBSET b (span v) ∧ SUBSET v (span b) ∧ HAS_SIZE b (dim v) ∧ pairwise orthogonal['N] b
  #|thm SPAN_SPECIAL_SCALE = |- ∀ s : cart(real, 'N) -> bool, ∀ a : real, ∀ x : cart(real, 'N), span (INSERT (`%` a x) s) = COND (a = real_of_num 0) (span s) (span (INSERT x s))
  #|thm LINEAR_INDEP_IMAGE_LEMMA = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : cart(real, 'M) -> bool, linear f ∧ FINITE b ∧ independent (IMAGE f b) ∧ (∀ x y : cart(real, 'M), IN x b ∧ IN y b ∧ f x = f y ==> x = y) ==> (∀ x : cart(real, 'M), IN x (span b) ==> f x = vec['N] 0 ==> x = vec['M] 0)
  #|thm LINEAR_INDEPENDENT_EXTEND_LEMMA = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : cart(real, 'M) -> bool, FINITE b ==> independent b ==> (∃ g : cart(real, 'M) -> cart(real, 'N), (∀ x y : cart(real, 'M), IN x (span b) ∧ IN y (span b) ==> g (vector_add x y) = vector_add (g x) (g y)) ∧ (∀ x : cart(real, 'M), ∀ c : real, IN x (span b) ==> g (`%` c x) = `%` c (g x)) ∧ (∀ x : cart(real, 'M), IN x b ==> g x = f x))
  #|thm LINEAR_INDEPENDENT_EXTEND = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : cart(real, 'M) -> bool, independent b ==> (∃ g : cart(real, 'M) -> cart(real, 'N), linear g ∧ (∀ x : cart(real, 'M), IN x b ==> g x = f x))
  #|thm SUBSPACE_KERNEL = |- ∀ f : cart(real, '?1) -> cart(real, '?2), linear f ==> subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ x : cart(real, '?1), SETSPEC `GEN%PVAR%1` (f x = vec['?2] 0) x))
  #|thm LINEAR_EQ_0_SPAN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ b : cart(real, 'M) -> bool, linear f ∧ (∀ x : cart(real, 'M), IN x b ==> f x = vec['N] 0) ==> (∀ x : cart(real, 'M), IN x (span b) ==> f x = vec['N] 0)
  #|thm LINEAR_EQ_0 = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ b s : cart(real, '?1) -> bool, linear f ∧ SUBSET s (span b) ∧ (∀ x : cart(real, '?1), IN x b ==> f x = vec['?2] 0) ==> (∀ x : cart(real, '?1), IN x s ==> f x = vec['?2] 0)
  #|thm LINEAR_EQ = |- ∀ f g : cart(real, '?1) -> cart(real, '?2), ∀ b s : cart(real, '?1) -> bool, linear f ∧ linear g ∧ SUBSET s (span b) ∧ (∀ x : cart(real, '?1), IN x b ==> f x = g x) ==> (∀ x : cart(real, '?1), IN x s ==> f x = g x)
  #|thm LINEAR_EQ_STDBASIS = |- ∀ f g : cart(real, 'M) -> cart(real, 'N), linear f ∧ linear g ∧ (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['M] ==> f (basis['M] i) = g (basis['M] i)) ==> f = g
  #|thm SUBSPACE_LINEAR_FIXED_POINTS = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (f x = x) x))
  #|thm BILINEAR_EQ = [t : cart(real, 'N) -> bool] |- ∀ f g : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), ∀ b : cart(real, 'M) -> bool, ∀ c : cart(real, 'N) -> bool, ∀ s : cart(real, 'M) -> bool, bilinear f ∧ bilinear g ∧ SUBSET s (span b) ∧ SUBSET t (span c) ∧ (∀ x : cart(real, 'M), ∀ y : cart(real, 'N), IN x b ∧ IN y c ==> f x y = g x y) ==> (∀ x : cart(real, 'M), ∀ y : cart(real, 'N), IN x s ∧ IN y t ==> f x y = g x y)
  #|thm BILINEAR_EQ_STDBASIS = |- ∀ f g : cart(real, 'M) -> cart(real, 'N) -> cart(real, 'P), bilinear f ∧ bilinear g ∧ (∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['M] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> f (basis['M] i) (basis['N] j) = g (basis['M] i) (basis['N] j)) ==> f = g
  #|thm LEFT_INVERTIBLE_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'N), 'M), matrix_mul B (transp A) = mat['M, 'M] 1) <=> (∃ B : cart(cart(real, 'M), 'N), matrix_mul A B = mat['M, 'M] 1)
  #|thm RIGHT_INVERTIBLE_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'N), 'M), matrix_mul (transp A) B = mat['N, 'N] 1) <=> (∃ B : cart(cart(real, 'M), 'N), matrix_mul B A = mat['N, 'N] 1)
  #|thm INVERTIBLE_TRANSP = |- ∀ A : cart(cart(real, 'N), 'M), invertible (transp A) <=> invertible A
  #|thm LINEAR_INJECTIVE_LEFT_INVERSE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o g f = I[cart(real, 'M)])
  #|thm LINEAR_INJECTIVE_LEFT_INVERSE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'M), f x = f y ==> x = y) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o g f = I[cart(real, 'M)]))
  #|thm LINEAR_SURJECTIVE_RIGHT_INVERSE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) ==> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)])
  #|thm LINEAR_SURJECTIVE_RIGHT_INVERSE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)]))
  #|thm MATRIX_LEFT_INVERTIBLE_INJECTIVE = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul B A = mat['N, 'N] 1) <=> (∀ x y : cart(real, 'N), matrix_vector_mul A x = matrix_vector_mul A y ==> x = y)
  #|thm MATRIX_LEFT_INVERTIBLE_KER = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul B A = mat['N, 'N] 1) <=> (∀ x : cart(real, 'N), matrix_vector_mul A x = vec['M] 0 ==> x = vec['N] 0)
  #|thm MATRIX_RIGHT_INVERTIBLE_SURJECTIVE = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul A B = mat['M, 'M] 1) <=> (∀ y : cart(real, 'M), ∃ x : cart(real, 'N), matrix_vector_mul A x = y)
  #|thm MATRIX_LEFT_INVERTIBLE_INDEPENDENT_COLUMNS = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul B A = mat['N, 'N] 1) <=> (∀ c : num -> real, vsum (`..` 1 (dimindex UNIV['N])) (λ i : num, `%` (c i) (column i A)) = vec['M] 0 ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> c i = real_of_num 0))
  #|thm MATRIX_RIGHT_INVERTIBLE_INDEPENDENT_ROWS = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul A B = mat['M, 'M] 1) <=> (∀ c : num -> real, vsum (`..` 1 (dimindex UNIV['M])) (λ i : num, `%` (c i) (row i A)) = vec['N] 0 ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['M] ==> c i = real_of_num 0))
  #|thm MATRIX_RIGHT_INVERTIBLE_SPAN_COLUMNS = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul A B = mat['M, 'M] 1) <=> span (columns A) = UNIV[cart(real, 'M)]
  #|thm MATRIX_LEFT_INVERTIBLE_SPAN_ROWS = |- ∀ A : cart(cart(real, 'N), 'M), (∃ B : cart(cart(real, 'M), 'N), matrix_mul B A = mat['N, 'N] 1) <=> span (rows A) = UNIV[cart(real, 'N)]
  #|thm LINEAR_INJECTIVE_IMP_SURJECTIVE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'N), f x = f y ==> x = y) ==> (∀ y : cart(real, 'N), ∃ x : cart(real, 'N), f x = y)
  #|thm LINEAR_SURJECTIVE_IMP_INJECTIVE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'N), f x = y) ==> (∀ x y : cart(real, 'N), f x = f y ==> x = y)
  #|thm LINEAR_SURJECTIVE_IFF_INJECTIVE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ y : cart(real, 'N), ∃ x : cart(real, 'N), f x = y) <=> (∀ x y : cart(real, 'N), f x = f y ==> x = y))
  #|thm LEFT_RIGHT_INVERSE_EQ = |- ∀ f g h : 'A -> 'A, o f g = I['A] ∧ o g h = I['A] ==> f = h
  #|thm ISOMORPHISM_EXPAND = |- ∀ f : '?1 -> '?2, ∀ g : '?2 -> '?1, o f g = I['?2] ∧ o g f = I['?1] <=> (∀ x : '?2, f (g x) = x) ∧ (∀ x : '?1, g (f x) = x)
  #|thm LINEAR_INJECTIVE_ISOMORPHISM = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'N), f x = f y ==> x = y) ==> (∃ f' : cart(real, 'N) -> cart(real, 'N), linear f' ∧ (∀ x : cart(real, 'N), f' (f x) = x) ∧ (∀ x : cart(real, 'N), f (f' x) = x))
  #|thm LINEAR_SURJECTIVE_ISOMORPHISM = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'N), f x = y) ==> (∃ f' : cart(real, 'N) -> cart(real, 'N), linear f' ∧ (∀ x : cart(real, 'N), f' (f x) = x) ∧ (∀ x : cart(real, 'N), f (f' x) = x))
  #|thm LINEAR_INVERSE_LEFT = |- ∀ f f' : cart(real, 'N) -> cart(real, 'N), linear f ∧ linear f' ==> (o f f' = I[cart(real, 'N)] <=> o f' f = I[cart(real, 'N)])
  #|thm LEFT_INVERSE_LINEAR = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), linear f ∧ o g f = I[cart(real, 'N)] ==> linear g
  #|thm RIGHT_INVERSE_LINEAR = |- ∀ f g : cart(real, 'N) -> cart(real, 'N), linear f ∧ o f g = I[cart(real, 'N)] ==> linear g
  #|thm LEFT_RIGHT_INVERSE_LINEAR = |- ∀ f : cart(real, 'N) -> cart(real, 'M), ∀ g : cart(real, 'M) -> cart(real, 'N), linear f ∧ o g f = I[cart(real, 'N)] ∧ o f g = I[cart(real, 'M)] ==> linear g
  #|thm LINEAR_BIJECTIVE_LEFT_RIGHT_INVERSE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) ==> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ (∀ x : cart(real, 'M), g (f x) = x) ∧ (∀ y : cart(real, 'N), f (g y) = y))
  #|thm LINEAR_BIJECTIVE_LEFT_RIGHT_INVERSE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'M), f x = f y ==> x = y) ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)] ∧ o g f = I[cart(real, 'M)]))
  #|thm LINEAR_INJECTIVE_LEFT_RIGHT_INVERSE_EQ = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'N), f x = f y ==> x = y) <=> (∃ g : cart(real, 'N) -> cart(real, 'N), linear g ∧ o f g = I[cart(real, 'N)] ∧ o g f = I[cart(real, 'N)]))
  #|thm LINEAR_SURJECTIVE_LEFT_RIGHT_INVERSE_EQ = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ y : cart(real, 'N), ∃ x : cart(real, 'N), f x = y) <=> (∃ g : cart(real, 'N) -> cart(real, 'N), linear g ∧ o f g = I[cart(real, 'N)] ∧ o g f = I[cart(real, 'N)]))
  #|thm MATRIX_LEFT_RIGHT_INVERSE = |- ∀ A A' : cart(cart(real, 'N), 'N), matrix_mul A A' = mat['N, 'N] 1 <=> matrix_mul A' A = mat['N, 'N] 1
  #|thm MATRIX_LEFT_INVERTIBLE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∃ B : cart(cart(real, 'N), 'M), matrix_mul B (matrix f) = mat['M, 'M] 1) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o g f = I[cart(real, 'M)]))
  #|thm MATRIX_RIGHT_INVERTIBLE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∃ B : cart(cart(real, 'N), 'M), matrix_mul (matrix f) B = mat['N, 'N] 1) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)]))
  #|thm INVERTIBLE_LEFT_INVERSE = |- ∀ A : cart(cart(real, 'N), 'N), invertible A <=> (∃ B : cart(cart(real, 'N), 'N), matrix_mul B A = mat['N, 'N] 1)
  #|thm INVERTIBLE_RIGHT_INVERSE = |- ∀ A : cart(cart(real, 'N), 'N), invertible A <=> (∃ B : cart(cart(real, 'N), 'N), matrix_mul A B = mat['N, 'N] 1)
  #|thm MATRIX_INVERTIBLE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> (invertible (matrix f) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)] ∧ o g f = I[cart(real, 'M)]))
  #|thm INVERTIBLE_EQ_INJECTIVE_AND_SURJECTIVE = |- ∀ m : cart(cart(real, 'M), 'N), invertible m <=> (∀ x y : cart(real, 'M), matrix_vector_mul m x = matrix_vector_mul m y ==> x = y) ∧ IMAGE (λ x : cart(real, 'M), matrix_vector_mul m x) UNIV[cart(real, 'M)] = UNIV[cart(real, 'N)]
  #|thm LINEAR_INVERTIBLE_BOUNDED_BELOW_POS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'N) -> cart(real, 'M), linear f ∧ linear g ∧ o g f = I[cart(real, 'M)] ==> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x : cart(real, 'M), real_le (real_mul B (vector_norm x)) (vector_norm (f x))))
  #|thm LINEAR_INVERTIBLE_BOUNDED_BELOW = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'N) -> cart(real, 'M), linear f ∧ linear g ∧ o g f = I[cart(real, 'M)] ==> (∃ B : real, ∀ x : cart(real, 'M), real_le (real_mul B (vector_norm x)) (vector_norm (f x)))
  #|thm LINEAR_INJECTIVE_BOUNDED_BELOW_POS = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (∃ B : real, real_lt (real_of_num 0) B ∧ (∀ x : cart(real, 'M), real_le (real_mul (vector_norm x) B) (vector_norm (f x))))
  #|thm DIM_INJECTIVE_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> dim (IMAGE f s) = dim s
  #|thm LINEAR_INJECTIVE_DIMINDEX_LE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> dimindex UNIV['M] <= dimindex UNIV['N]
  #|thm LINEAR_SURJECTIVE_DIMINDEX_LE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) ==> dimindex UNIV['N] <= dimindex UNIV['M]
  #|thm LINEAR_BIJECTIVE_DIMINDEX_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ∧ (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) ==> dimindex UNIV['M] = dimindex UNIV['N]
  #|thm INVERTIBLE_IMP_SQUARE_MATRIX = |- ∀ A : cart(cart(real, 'N), 'M), invertible A ==> dimindex UNIV['M] = dimindex UNIV['N]
  #|thm rowvector = |- ∀ v : cart(real, 'N), rowvector v = lambda[cart(real, 'N), `1`] (λ i : num, lambda[real, 'N] (λ j : num, `$` v j))
  #|thm columnvector = |- ∀ v : cart(real, 'N), columnvector v = lambda[cart(real, `1`), 'N] (λ i : num, lambda[real, `1`] (λ j : num, `$` v i))
  #|thm TRANSP_COLUMNVECTOR = |- ∀ v : cart(real, '?1), transp (columnvector v) = rowvector v
  #|thm TRANSP_ROWVECTOR = |- ∀ v : cart(real, '?1), transp (rowvector v) = columnvector v
  #|thm DOT_ROWVECTOR_COLUMNVECTOR = |- ∀ A : cart(cart(real, 'N), 'M), ∀ v : cart(real, 'N), columnvector (matrix_vector_mul A v) = matrix_mul A (columnvector v)
  #|thm DOT_MATRIX_PRODUCT = |- ∀ x y : cart(real, 'N), dot x y = `$` (`$` (matrix_mul (rowvector x) (columnvector y)) 1) 1
  #|thm DOT_MATRIX_VECTOR_MUL = |- ∀ A B : cart(cart(real, 'N), 'N), ∀ x y : cart(real, 'N), dot (matrix_vector_mul A x) (matrix_vector_mul B y) = `$` (`$` (matrix_mul (rowvector x) (matrix_mul (matrix_mul (transp A) B) (columnvector y))) 1) 1
  #|thm MATRIX_VECTOR_MUL_IN_COLUMNSPACE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), IN (matrix_vector_mul A x) (span (columns A))
  #|thm SUBSPACE_ORTHOGONAL_TO_VECTOR = |- ∀ x : cart(real, '?1), subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (orthogonal x y) y))
  #|thm SUBSPACE_ORTHOGONAL_TO_VECTORS = |- ∀ s : cart(real, '?1) -> bool, subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, '?1), ∃ y : cart(real, '?1), SETSPEC `GEN%PVAR%1` (∀ x : cart(real, '?1), IN x s ==> orthogonal x y) y))
  #|thm ORTHOGONAL_TO_SPAN = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), (∀ y : cart(real, '?1), IN y s ==> orthogonal x y) ==> (∀ y : cart(real, '?1), IN y (span s) ==> orthogonal x y)
  #|thm ORTHOGONAL_TO_SPAN_EQ = |- ∀ s : cart(real, '?1) -> bool, ∀ x : cart(real, '?1), (∀ y : cart(real, '?1), IN y (span s) ==> orthogonal x y) <=> (∀ y : cart(real, '?1), IN y s ==> orthogonal x y)
  #|thm ORTHOGONAL_TO_SPANS_EQ = |- ∀ s t : cart(real, '?1) -> bool, (∀ x y : cart(real, '?1), IN x (span s) ∧ IN y (span t) ==> orthogonal x y) <=> (∀ x y : cart(real, '?1), IN x s ∧ IN y t ==> orthogonal x y)
  #|thm ORTHOGONAL_NULLSPACE_ROWSPACE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x y : cart(real, 'M), matrix_vector_mul A x = vec['N] 0 ∧ IN y (span (rows A)) ==> orthogonal x y
  #|thm NULLSPACE_INTER_ROWSPACE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul A x = vec['N] 0 ∧ IN x (span (rows A)) <=> x = vec['M] 0
  #|thm MATRIX_VECTOR_MUL_INJECTIVE_ON_ROWSPACE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x y : cart(real, 'M), IN x (span (rows A)) ∧ IN y (span (rows A)) ∧ matrix_vector_mul A x = matrix_vector_mul A y ==> x = y
  #|thm DIM_ROWS_LE_DIM_COLUMNS = |- ∀ A : cart(cart(real, 'M), 'N), dim (rows A) <= dim (columns A)
  #|thm rank = |- ∀ A : cart(cart(real, 'M), 'N), rank A = dim (columns A)
  #|thm RANK_ROW = |- ∀ A : cart(cart(real, 'M), 'N), rank A = dim (rows A)
  #|thm RANK_TRANSP = |- ∀ A : cart(cart(real, 'M), 'N), rank (transp A) = rank A
  #|thm MATRIX_VECTOR_MUL_BASIS = |- ∀ A : cart(cart(real, 'M), 'N), ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['M] ==> matrix_vector_mul A (basis['M] k) = column k A
  #|thm COLUMNS_IMAGE_BASIS = |- ∀ A : cart(cart(real, 'M), 'N), columns A = IMAGE (λ x : cart(real, 'M), matrix_vector_mul A x) (GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['M]) (basis['M] i)))
  #|thm RANK_DIM_IM = |- ∀ A : cart(cart(real, 'M), 'N), rank A = dim (IMAGE (λ x : cart(real, 'M), matrix_vector_mul A x) UNIV[cart(real, 'M)])
  #|thm RANK_BOUND = |- ∀ A : cart(cart(real, 'M), 'N), rank A <= MIN (dimindex UNIV['M]) (dimindex UNIV['N])
  #|thm FULL_RANK_INJECTIVE = |- ∀ A : cart(cart(real, 'M), 'N), rank A = dimindex UNIV['M] <=> (∀ x y : cart(real, 'M), matrix_vector_mul A x = matrix_vector_mul A y ==> x = y)
  #|thm FULL_RANK_SURJECTIVE = |- ∀ A : cart(cart(real, 'M), 'N), rank A = dimindex UNIV['N] <=> (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), matrix_vector_mul A x = y)
  #|thm RANK_I = |- rank (mat['N, 'N] 1) = dimindex UNIV['N]
  #|thm MATRIX_FULL_LINEAR_EQUATIONS = |- ∀ A : cart(cart(real, 'M), 'N), ∀ b : cart(real, 'N), rank A = dimindex UNIV['N] ==> (∃ x : cart(real, 'M), matrix_vector_mul A x = b)
  #|thm MATRIX_NONFULL_LINEAR_EQUATIONS_EQ = |- ∀ A : cart(cart(real, 'M), 'N), (∃ x : cart(real, 'M), ¬(x = vec['M] 0) ∧ matrix_vector_mul A x = vec['N] 0) <=> ¬(rank A = dimindex UNIV['M])
  #|thm MATRIX_NONFULL_LINEAR_EQUATIONS = |- ∀ A : cart(cart(real, 'M), 'N), ¬(rank A = dimindex UNIV['M]) ==> (∃ x : cart(real, 'M), ¬(x = vec['M] 0) ∧ matrix_vector_mul A x = vec['N] 0)
  #|thm MATRIX_TRIVIAL_LINEAR_EQUATIONS = |- ∀ A : cart(cart(real, 'M), 'N), dimindex UNIV['N] < dimindex UNIV['M] ==> (∃ x : cart(real, 'M), ¬(x = vec['M] 0) ∧ matrix_vector_mul A x = vec['N] 0)
  #|thm RANK_EQ_0 = |- ∀ A : cart(cart(real, 'M), 'N), rank A = 0 <=> A = mat['M, 'N] 0
  #|thm RANK_0 = |- rank (mat['?1, '?2] 0) = 0
  #|thm RANK_MUL_LE_RIGHT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), rank (matrix_mul A B) <= rank B
  #|thm RANK_MUL_LE_LEFT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), rank (matrix_mul A B) <= rank A
  #|thm SPAN_COLUMNSPACE = |- ∀ A : cart(cart(real, 'M), 'N), span (columns A) = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∃ x : cart(real, 'M), matrix_vector_mul A x = y) y)
  #|thm MATRIX_AUGMENTED_LINEAR_EQUATIONS = |- ∀ A : cart(cart(real, 'N), 'M), ∀ y : cart(real, 'N), (∃ x : cart(real, 'M), matrix_vector_mul (transp A) x = y) <=> rank (pastecart A (rowvector y)) = rank A
  #|thm NORM_COLUMN_LE_ONORM = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i : num, real_le (vector_norm (column i A)) (onorm (λ x : cart(real, 'N), matrix_vector_mul A x))
  #|thm MATRIX_COMPONENT_LE_ONORM = |- ∀ A : cart(cart(real, 'N), 'M), ∀ i j : num, real_le (real_abs (`$` (`$` A i) j)) (onorm (λ x : cart(real, 'N), matrix_vector_mul A x))
  #|thm COMPONENT_LE_ONORM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ i j : num, linear f ==> real_le (real_abs (`$` (`$` (matrix f) i) j)) (onorm f)
  #|thm ONORM_LE_MATRIX_COMPONENT_SUM = |- ∀ A : cart(cart(real, 'N), 'M), real_le (onorm (λ x : cart(real, 'N), matrix_vector_mul A x)) (sum (`..` 1 (dimindex UNIV['M])) (λ i : num, sum (`..` 1 (dimindex UNIV['N])) (λ j : num, real_abs (`$` (`$` A i) j))))
  #|thm ONORM_LE_MATRIX_COMPONENT = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : real, (∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['M] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> real_le (real_abs (`$` (`$` A i) j)) B) ==> real_le (onorm (λ x : cart(real, 'N), matrix_vector_mul A x)) (real_mul (real_of_num (dimindex UNIV['M])) (real_mul (real_of_num (dimindex UNIV['N])) B))
  #|thm MATRIX_RATIONAL_APPROXIMATION = |- ∀ A : cart(cart(real, 'N), 'M), ∀ e : real, real_lt (real_of_num 0) e ==> (∃ B : cart(cart(real, 'N), 'M), (∀ i j : num, 1 <= i ∧ i <= dimindex UNIV['M] ∧ 1 <= j ∧ j <= dimindex UNIV['N] ==> rational (`$` (`$` B i) j)) ∧ real_lt (onorm (λ x : cart(real, 'N), matrix_vector_mul (matrix_sub A B) x)) e)
  #|thm HYPERPLANE_EQ_EMPTY = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = b) x) = EMPTY[cart(real, 'N)] <=> a = vec['N] 0 ∧ ¬(b = real_of_num 0)
  #|thm HYPERPLANE_EQ_UNIV = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = b) x) = UNIV[cart(real, 'N)] <=> a = vec['N] 0 ∧ b = real_of_num 0
  #|thm HALFSPACE_EQ_EMPTY_LT = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (real_lt (dot a x) b) x) = EMPTY[cart(real, 'N)] <=> a = vec['N] 0 ∧ real_le b (real_of_num 0)
  #|thm HALFSPACE_EQ_EMPTY_GT = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (real_gt (dot a x) b) x) = EMPTY[cart(real, 'N)] <=> a = vec['N] 0 ∧ real_ge b (real_of_num 0)
  #|thm HALFSPACE_EQ_EMPTY_LE = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (real_le (dot a x) b) x) = EMPTY[cart(real, 'N)] <=> a = vec['N] 0 ∧ real_lt b (real_of_num 0)
  #|thm HALFSPACE_EQ_EMPTY_GE = |- ∀ a : cart(real, 'N), ∀ b : real, GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (real_ge (dot a x) b) x) = EMPTY[cart(real, 'N)] <=> a = vec['N] 0 ∧ real_gt b (real_of_num 0)
  #|thm ADJOINT_INJECTIVE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'N), adjoint f x = adjoint f y ==> x = y) <=> (∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y))
  #|thm ADJOINT_SURJECTIVE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ y : cart(real, 'M), ∃ x : cart(real, 'N), adjoint f x = y) <=> (∀ x y : cart(real, 'M), f x = f y ==> x = y))
  #|thm ADJOINT_INJECTIVE_INJECTIVE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'N), adjoint f x = adjoint f y ==> x = y) <=> (∀ x y : cart(real, 'N), f x = f y ==> x = y))
  #|thm ADJOINT_INJECTIVE_INJECTIVE_0 = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> ((∀ x : cart(real, 'N), adjoint f x = vec['N] 0 ==> x = vec['N] 0) <=> (∀ x : cart(real, 'N), f x = vec['N] 0 ==> x = vec['N] 0))
  #|thm TRANSP_INJECTIVE = |- ∀ m : cart(cart(real, 'M), 'N), (∀ x y : cart(real, 'N), matrix_vector_mul (transp m) x = matrix_vector_mul (transp m) y ==> x = y) <=> IMAGE (λ x : cart(real, 'M), matrix_vector_mul m x) UNIV[cart(real, 'M)] = UNIV[cart(real, 'N)]
  #|thm TRANSP_SURJECTIVE = |- ∀ m : cart(cart(real, 'M), 'N), IMAGE (λ x : cart(real, 'N), matrix_vector_mul (transp m) x) UNIV[cart(real, 'N)] = UNIV[cart(real, 'M)] <=> (∀ x y : cart(real, 'M), matrix_vector_mul m x = matrix_vector_mul m y ==> x = y)
  #|thm LINEAR_SINGULAR_INTO_HYPERPLANE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> (¬(∀ x y : cart(real, 'N), f x = f y ==> x = y) <=> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ (∀ x : cart(real, 'N), dot a (f x) = real_of_num 0)))
  #|thm LINEAR_SINGULAR_IMAGE_HYPERPLANE = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ ¬(∀ x y : cart(real, 'N), f x = f y ==> x = y) ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ (∀ s : cart(real, 'N) -> bool, SUBSET (IMAGE f s) (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x))))
  #|thm SPAN_DELETE_0 = |- ∀ s : cart(real, 'N) -> bool, span (DELETE s (vec['N] 0)) = span s
  #|thm DIM_BASIS_IMAGE = |- ∀ k : num -> bool, dim (IMAGE basis['N] k) = CARD (INTER (`..` 1 (dimindex UNIV['N])) k)
  #|thm SPAN_IMAGE_SCALE = |- ∀ c : cart(real, 'N) -> real, ∀ s : cart(real, 'N) -> bool, (∀ x : cart(real, 'N), IN x s ==> ¬(c x = real_of_num 0)) ==> span (IMAGE (λ x : cart(real, 'N), `%` (c x) x) s) = span s
  #|thm DIM_IMAGE_SCALE = |- ∀ c : cart(real, 'N) -> real, ∀ s : cart(real, 'N) -> bool, (∀ x : cart(real, 'N), IN x s ==> ¬(c x = real_of_num 0)) ==> dim (IMAGE (λ x : cart(real, 'N), `%` (c x) x) s) = dim s
  #|thm PAIRWISE_ORTHOGONAL_INDEPENDENT = |- ∀ s : cart(real, 'N) -> bool, pairwise orthogonal['N] s ∧ ¬IN (vec['N] 0) s ==> independent s
  #|thm PAIRWISE_ORTHOGONAL_IMP_FINITE = |- ∀ s : cart(real, 'N) -> bool, pairwise orthogonal['N] s ==> FINITE s
  #|thm GRAM_SCHMIDT_STEP = |- ∀ s : cart(real, 'N) -> bool, ∀ a x : cart(real, 'N), pairwise orthogonal['N] s ∧ IN x (span s) ==> orthogonal x (vector_sub a (vsum s (λ b : cart(real, 'N), `%` (real_div (dot b a) (dot b b)) b)))
  #|thm ORTHOGONAL_EXTENSION = |- ∀ s t : cart(real, 'N) -> bool, pairwise orthogonal['N] s ==> (∃ u : cart(real, 'N) -> bool, pairwise orthogonal['N] (UNION s u) ∧ span (UNION s u) = span (UNION s t))
  #|thm ORTHOGONAL_EXTENSION_STRONG = |- ∀ s t : cart(real, 'N) -> bool, pairwise orthogonal['N] s ==> (∃ u : cart(real, 'N) -> bool, DISJOINT u (INSERT (vec['N] 0) s) ∧ pairwise orthogonal['N] (UNION s u) ∧ span (UNION s u) = span (UNION s t))
  #|thm ORTHONORMAL_EXTENSION = |- ∀ s t : cart(real, 'N) -> bool, pairwise orthogonal['N] s ∧ (∀ x : cart(real, 'N), IN x s ==> vector_norm x = real_of_num 1) ==> (∃ u : cart(real, 'N) -> bool, DISJOINT u s ∧ pairwise orthogonal['N] (UNION s u) ∧ (∀ x : cart(real, 'N), IN x u ==> vector_norm x = real_of_num 1) ∧ span (UNION s u) = span (UNION s t))
  #|thm VECTOR_IN_ORTHOGONAL_SPANNINGSET = |- ∀ a : cart(real, 'N), ∃ s : cart(real, 'N) -> bool, IN a s ∧ pairwise orthogonal['N] s ∧ span s = UNIV[cart(real, 'N)]
  #|thm VECTOR_IN_ORTHOGONAL_BASIS = |- ∀ a : cart(real, 'N), ¬(a = vec['N] 0) ==> (∃ s : cart(real, 'N) -> bool, IN a s ∧ ¬IN (vec['N] 0) s ∧ pairwise orthogonal['N] s ∧ independent s ∧ HAS_SIZE s (dimindex UNIV['N]) ∧ span s = UNIV[cart(real, 'N)])
  #|thm VECTOR_IN_ORTHONORMAL_BASIS = |- ∀ a : cart(real, 'N), vector_norm a = real_of_num 1 ==> (∃ s : cart(real, 'N) -> bool, IN a s ∧ pairwise orthogonal['N] s ∧ (∀ x : cart(real, 'N), IN x s ==> vector_norm x = real_of_num 1) ∧ independent s ∧ HAS_SIZE s (dimindex UNIV['N]) ∧ span s = UNIV[cart(real, 'N)])
  #|thm BESSEL_INEQUALITY = |- ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), pairwise orthogonal['N] s ∧ (∀ x : cart(real, 'N), IN x s ==> vector_norm x = real_of_num 1) ==> real_le (sum s (λ e : cart(real, 'N), real_pow (dot e x) 2)) (real_pow (vector_norm x) 2)
  #|thm ORTHOGONAL_SPANNINGSET_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ==> (∃ b : cart(real, 'N) -> bool, SUBSET b s ∧ pairwise orthogonal['N] b ∧ span b = s)
  #|thm ORTHOGONAL_BASIS_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ==> (∃ b : cart(real, 'N) -> bool, ¬IN (vec['N] 0) b ∧ SUBSET b s ∧ pairwise orthogonal['N] b ∧ independent b ∧ HAS_SIZE b (dim s) ∧ span b = s)
  #|thm ORTHONORMAL_BASIS_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ==> (∃ b : cart(real, 'N) -> bool, SUBSET b s ∧ pairwise orthogonal['N] b ∧ (∀ x : cart(real, 'N), IN x b ==> vector_norm x = real_of_num 1) ∧ independent b ∧ HAS_SIZE b (dim s) ∧ span b = s)
  #|thm ORTHOGONAL_TO_SUBSPACE_EXISTS_GEN = |- ∀ s t : cart(real, 'N) -> bool, PSUBSET (span s) (span t) ==> (∃ x : cart(real, 'N), ¬(x = vec['N] 0) ∧ IN x (span t) ∧ (∀ y : cart(real, 'N), IN y (span s) ==> orthogonal x y))
  #|thm ORTHOGONAL_TO_SUBSPACE_EXISTS = |- ∀ s : cart(real, 'N) -> bool, dim s < dimindex UNIV['N] ==> (∃ x : cart(real, 'N), ¬(x = vec['N] 0) ∧ (∀ y : cart(real, 'N), IN y s ==> orthogonal x y))
  #|thm ORTHOGONAL_TO_VECTOR_EXISTS = |- ∀ x : cart(real, 'N), 2 <= dimindex UNIV['N] ==> (∃ y : cart(real, 'N), ¬(y = vec['N] 0) ∧ orthogonal x y)
  #|thm SPAN_NOT_UNIV_ORTHOGONAL = |- ∀ s : cart(real, 'N) -> bool, ¬(span s = UNIV[cart(real, 'N)]) ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ (∀ x : cart(real, 'N), IN x (span s) ==> dot a x = real_of_num 0))
  #|thm SPAN_NOT_UNIV_SUBSET_HYPERPLANE = |- ∀ s : cart(real, 'N) -> bool, ¬(span s = UNIV[cart(real, 'N)]) ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ SUBSET (span s) (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x)))
  #|thm LOWDIM_SUBSET_HYPERPLANE = |- ∀ s : cart(real, 'N) -> bool, dim s < dimindex UNIV['N] ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ SUBSET (span s) (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x)))
  #|thm VECTOR_EQ_DOT_SPAN = |- ∀ b : cart(real, 'N) -> bool, ∀ x y : cart(real, 'N), (∀ v : cart(real, 'N), IN v b ==> dot v x = dot v y) ∧ IN x (span b) ∧ IN y (span b) ==> x = y
  #|thm ORTHONORMAL_BASIS_EXPAND = |- ∀ b : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), pairwise orthogonal['N] b ∧ (∀ v : cart(real, 'N), IN v b ==> vector_norm v = real_of_num 1) ∧ IN x (span b) ==> vsum b (λ v : cart(real, 'N), `%` (dot v x) v) = x
  #|thm ORTHONORMAL_BASIS_EXPAND_DOT = |- ∀ b : cart(real, 'N) -> bool, ∀ x y : cart(real, 'N), pairwise orthogonal['N] b ∧ (∀ v : cart(real, 'N), IN v b ==> vector_norm v = real_of_num 1) ∧ (IN x (span b) ∨ IN y (span b)) ==> sum b (λ v : cart(real, 'N), real_mul (dot v x) (dot v y)) = dot x y
  #|thm ORTHONORMAL_BASIS_EXPAND_NORM = |- ∀ b : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), pairwise orthogonal['N] b ∧ (∀ v : cart(real, 'N), IN v b ==> vector_norm v = real_of_num 1) ∧ IN x (span b) ==> sum b (λ v : cart(real, 'N), real_pow (dot v x) 2) = real_pow (vector_norm x) 2
  #|thm ORTHOGONAL_IMP_INDEPENDENT_SUBSPACES = |- ∀ s t : cart(real, 'N) -> bool, (∀ a b : cart(real, 'N), IN a s ∧ IN b t ==> orthogonal a b) ==> SUBSET (INTER s t) (INSERT (vec['N] 0) EMPTY[cart(real, 'N)])
  #|thm INDEPENDENT_SUBSPACES_ALT = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> (SUBSET (INTER s t) (INSERT (vec['N] 0) EMPTY[cart(real, 'N)]) <=> INTER s t = INSERT (vec['N] 0) EMPTY[cart(real, 'N)])
  #|thm INDEPENDENT_SUBSPACES_0 = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> (SUBSET (INTER s t) (INSERT (vec['N] 0) EMPTY[cart(real, 'N)]) <=> (∀ x y : cart(real, 'N), IN x s ∧ IN y t ∧ vector_add x y = vec['N] 0 ==> x = vec['N] 0 ∧ y = vec['N] 0))
  #|thm INDEPENDENT_SUBSPACES = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> (SUBSET (INTER s t) (INSERT (vec['N] 0) EMPTY[cart(real, 'N)]) <=> (∀ x y x' y' : cart(real, 'N), IN x s ∧ IN x' s ∧ IN y t ∧ IN y' t ∧ vector_add x y = vector_add x' y' ==> x = x' ∧ y = y'))
  #|thm ORTHOGONAL_SUBSPACE_DECOMP_UNIQUE = |- ∀ s t : cart(real, 'N) -> bool, ∀ x y x' y' : cart(real, 'N), (∀ a b : cart(real, 'N), IN a s ∧ IN b t ==> orthogonal a b) ∧ IN x (span s) ∧ IN x' (span s) ∧ IN y (span t) ∧ IN y' (span t) ∧ vector_add x y = vector_add x' y' ==> x = x' ∧ y = y'
  #|thm ORTHOGONAL_SUBSPACE_DECOMP_EXISTS = |- ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), ∃ y z : cart(real, 'N), IN y (span s) ∧ (∀ w : cart(real, 'N), IN w (span s) ==> orthogonal z w) ∧ x = vector_add y z
  #|thm ORTHOGONAL_SUBSPACE_DECOMP = |- ∀ s : cart(real, 'N) -> bool, ∀ x : cart(real, 'N), `?!` (GABS (λ f : prod(cart(real, 'N), cart(real, 'N)) -> bool, ∀ y z : cart(real, 'N), GEQ (f (y, z)) (IN y (span s) ∧ IN z (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ z : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ x : cart(real, 'N), IN x (span s) ==> orthogonal z x) z)) ∧ x = vector_add y z)))
  #|thm ISOMETRY_SUBSET_SUBSPACE = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ dim s <= dim t ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ SUBSET (IMAGE f s) t ∧ (∀ x : cart(real, 'M), IN x s ==> vector_norm (f x) = vector_norm x))
  #|thm ISOMETRIES_SUBSPACES = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ dim s = dim t ==> (∃ f : cart(real, 'M) -> cart(real, 'N), ∃ g : cart(real, 'N) -> cart(real, 'M), linear f ∧ linear g ∧ IMAGE f s = t ∧ IMAGE g t = s ∧ (∀ x : cart(real, 'M), IN x s ==> vector_norm (f x) = vector_norm x) ∧ (∀ y : cart(real, 'N), IN y t ==> vector_norm (g y) = vector_norm y) ∧ (∀ x : cart(real, 'M), IN x s ==> g (f x) = x) ∧ (∀ y : cart(real, 'N), IN y t ==> f (g y) = y))
  #|thm ISOMETRY_SUBSPACES = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ dim s = dim t ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ IMAGE f s = t ∧ (∀ x : cart(real, 'M), IN x s ==> vector_norm (f x) = vector_norm x))
  #|thm ISOMETRY_UNIV_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ∧ dimindex UNIV['M] = dim s ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ IMAGE f UNIV[cart(real, 'M)] = s ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x))
  #|thm ISOMETRY_UNIV_SUPERSET_SUBSPACE = |- ∀ s : cart(real, 'N) -> bool, subspace s ∧ dim s <= dimindex UNIV['M] ∧ dimindex UNIV['M] <= dimindex UNIV['N] ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ SUBSET s (IMAGE f UNIV[cart(real, 'M)]) ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x))
  #|thm ISOMETRY_UNIV_UNIV = |- dimindex UNIV['M] <= dimindex UNIV['N] ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x))
  #|thm SUBSPACE_ISOMORPHISM = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ dim s = dim t ==> (∃ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ IMAGE f s = t ∧ (∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y))
  #|thm ISOMORPHISMS_UNIV_UNIV = |- dimindex UNIV['M] = dimindex UNIV['N] ==> (∃ f : cart(real, 'M) -> cart(real, 'N), ∃ g : cart(real, 'N) -> cart(real, 'M), linear f ∧ linear g ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x) ∧ (∀ y : cart(real, 'N), vector_norm (g y) = vector_norm y) ∧ (∀ x : cart(real, 'M), g (f x) = x) ∧ (∀ y : cart(real, 'N), f (g y) = y))
  #|thm SUBSPACE_HYPERPLANE = |- ∀ a : cart(real, 'N), subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x))
  #|thm SUBSPACE_SPECIAL_HYPERPLANE = |- ∀ k : num, subspace (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (`$` x k = real_of_num 0) x))
  #|thm SPECIAL_HYPERPLANE_SPAN = |- ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ==> GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (`$` x k = real_of_num 0) x) = span (IMAGE basis['N] (DELETE (`..` 1 (dimindex UNIV['N])) k))
  #|thm DIM_SPECIAL_HYPERPLANE = |- ∀ k : num, 1 <= k ∧ k <= dimindex UNIV['N] ==> dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (`$` x k = real_of_num 0) x)) = dimindex UNIV['N] - 1
  #|thm LOWDIM_EQ_INTER_HYPERPLANE = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ SUBSET t s ∧ dim t + 1 = dim s ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ INTER (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x)) s = t)
  #|thm LOWDIM_EQ_HYPERPLANE = |- ∀ s : cart(real, 'N) -> bool, dim s = dimindex UNIV['N] - 1 ==> (∃ a : cart(real, 'N), ¬(a = vec['N] 0) ∧ span s = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (dot a x = real_of_num 0) x))
  #|thm DIM_IMAGE_KERNEL_GEN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ subspace s ==> dim (IMAGE f s) + dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = vec['N] 0) x)) = dim s
  #|thm DIM_IMAGE_KERNEL = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> dim (IMAGE f UNIV[cart(real, 'M)]) + dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (f x = vec['N] 0) x)) = dimindex UNIV['M]
  #|thm DIM_SUMS_INTER = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (vector_add x y))) + dim (INTER s t) = dim s + dim t
  #|thm DIM_UNION_INTER = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> dim (UNION s t) + dim (INTER s t) = dim s + dim t
  #|thm DIM_KERNEL_COMPOSE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'N) -> cart(real, 'P), linear f ∧ linear g ==> dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (o g f x = vec['P] 0) x)) <= dim (GSPEC (λ `GEN%PVAR%2` : cart(real, 'M), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%2` (f x = vec['N] 0) x)) + dim (GSPEC (λ `GEN%PVAR%3` : cart(real, 'N), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%3` (g y = vec['P] 0) y))
  #|thm DIM_ORTHOGONAL_SUM = |- ∀ s t : cart(real, 'N) -> bool, (∀ x y : cart(real, 'N), IN x s ∧ IN y t ==> dot x y = real_of_num 0) ==> dim (UNION s t) = dim s + dim t
  #|thm DIM_SUBSPACE_ORTHOGONAL_TO_VECTORS = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ SUBSET s t ==> dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN y t ∧ (∀ x : cart(real, 'N), IN x s ==> orthogonal x y)) y)) + dim s = dim t
  #|thm DIM_SPECIAL_SUBSPACE = |- ∀ k : num -> bool, dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ IN i k ==> `$` x i = real_of_num 0) x)) = CARD (DIFF (`..` 1 (dimindex UNIV['N])) k)
  #|thm INDEPENDENT_UNION = |- ∀ s t : cart(real, 'N) -> bool, independent s ∧ independent t ∧ SUBSET (INTER (span s) (span t)) (INSERT (vec['N] 0) EMPTY[cart(real, 'N)]) ==> independent (UNION s t)
  #|thm LINEAR_INJECTIVE_ON_IFF_DIM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ subspace s ==> ((∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y) <=> dim (IMAGE f s) = dim s)
  #|thm DIM_INJECTIVE_ON_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, linear f ∧ subspace s ∧ (∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> dim (IMAGE f s) = dim s
  #|thm DIM_EQ_SUBSPACES = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ SUBSET s t ∧ dim t <= dim s ==> s = t
  #|thm DIM_EQ_SUBSPACE = |- ∀ s t : cart(real, 'N) -> bool, subspace s ∧ subspace t ∧ SUBSET s t ==> (dim s = dim t <=> s = t)
  #|thm LINEAR_SURJECTIVE_ON_IFF_DIM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, linear f ∧ subspace s ∧ subspace t ∧ SUBSET (IMAGE f s) t ==> (IMAGE f s = t <=> dim (IMAGE f s) = dim t)
  #|thm LINEAR_INJECTIVE_IMP_SURJECTIVE_ON = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, linear f ∧ subspace s ∧ subspace t ∧ SUBSET (IMAGE f s) t ∧ dim t <= dim s ∧ (∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> IMAGE f s = t
  #|thm LINEAR_SURJECTIVE_IFF_INJECTIVE_ON = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, linear f ∧ subspace s ∧ subspace t ∧ SUBSET (IMAGE f s) t ∧ dim s = dim t ==> (IMAGE f s = t <=> (∀ x y : cart(real, 'M), IN x s ∧ IN y s ∧ f x = f y ==> x = y))
  #|thm LINEAR_INJECTIVE_IFF_DIM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ x y : cart(real, 'M), f x = f y ==> x = y) <=> dim (IMAGE f UNIV[cart(real, 'M)]) = dimindex UNIV['M])
  #|thm LINEAR_SURJECTIVE_IFF_DIM = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ==> ((∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) <=> dim (IMAGE f UNIV[cart(real, 'M)]) = dimindex UNIV['N])
  #|thm LINEAR_SURJECTIVE_IFF_INJECTIVE_GEN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), dimindex UNIV['M] = dimindex UNIV['N] ∧ linear f ==> ((∀ y : cart(real, 'N), ∃ x : cart(real, 'M), f x = y) <=> (∀ x y : cart(real, 'M), f x = f y ==> x = y))
  #|thm MATRIX_INVERTIBLE_LEFT_GEN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ dimindex UNIV['N] <= dimindex UNIV['M] ==> (invertible (matrix f) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o g f = I[cart(real, 'M)]))
  #|thm MATRIX_INVERTIBLE_LEFT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> (invertible (matrix f) <=> (∃ g : cart(real, 'N) -> cart(real, 'N), linear g ∧ o g f = I[cart(real, 'N)]))
  #|thm MATRIX_INVERTIBLE_RIGHT_GEN = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ dimindex UNIV['M] <= dimindex UNIV['N] ==> (invertible (matrix f) <=> (∃ g : cart(real, 'N) -> cart(real, 'M), linear g ∧ o f g = I[cart(real, 'N)]))
  #|thm MATRIX_INVERTIBLE_RIGHT = |- ∀ f : cart(real, 'N) -> cart(real, 'N), linear f ==> (invertible (matrix f) <=> (∃ g : cart(real, 'N) -> cart(real, 'N), linear g ∧ o f g = I[cart(real, 'N)]))
  #|thm PASTECART_AS_ORTHOGONAL_SUM = |- ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), pastecart x y = vector_add (pastecart x (vec['N] 0)) (pastecart (vec['M] 0) y)
  #|thm PCROSS_AS_ORTHOGONAL_SUM = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, PCROSS s t = GSPEC (λ `GEN%PVAR%1` : cart(real, finite_sum('M, 'N)), ∃ u v : cart(real, finite_sum('M, 'N)), SETSPEC `GEN%PVAR%1` (IN u (IMAGE (λ x : cart(real, 'M), pastecart x (vec['N] 0)) s) ∧ IN v (IMAGE (λ y : cart(real, 'N), pastecart (vec['M] 0) y) t)) (vector_add u v))
  #|thm DIM_PCROSS = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, subspace s ∧ subspace t ==> dim (PCROSS s t) = dim s + dim t
  #|thm SPAN_PCROSS_SUBSET = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, SUBSET (span (PCROSS s t)) (PCROSS (span s) (span t))
  #|thm SPAN_PCROSS = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, ¬(s = EMPTY[cart(real, 'M)]) ∧ ¬(t = EMPTY[cart(real, 'N)]) ∧ (IN (vec['M] 0) s ∨ IN (vec['N] 0) t) ==> span (PCROSS s t) = PCROSS (span s) (span t)
  #|thm DIM_PCROSS_STRONG = |- ∀ s : cart(real, 'M) -> bool, ∀ t : cart(real, 'N) -> bool, ¬(s = EMPTY[cart(real, 'M)]) ∧ ¬(t = EMPTY[cart(real, 'N)]) ∧ (IN (vec['M] 0) s ∨ IN (vec['N] 0) t) ==> dim (PCROSS s t) = dim s + dim t
  #|thm SPAN_SUMS = |- ∀ s t : cart(real, 'N) -> bool, ¬(s = EMPTY[cart(real, 'N)]) ∧ ¬(t = EMPTY[cart(real, 'N)]) ∧ IN (vec['N] 0) (UNION s t) ==> span (GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (vector_add x y))) = GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ x y : cart(real, 'N), SETSPEC `GEN%PVAR%2` (IN x (span s) ∧ IN y (span t)) (vector_add x y))
  #|thm RANK_NULLSPACE = |- ∀ A : cart(cart(real, 'M), 'N), rank A + dim (GSPEC (λ `GEN%PVAR%1` : cart(real, 'M), ∃ x : cart(real, 'M), SETSPEC `GEN%PVAR%1` (matrix_vector_mul A x = vec['N] 0) x)) = dimindex UNIV['M]
  #|thm RANK_SYLVESTER = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'P), 'N), rank A + rank B <= rank (matrix_mul A B) + dimindex UNIV['N]
  #|thm RANK_GRAM = |- ∀ A : cart(cart(real, 'M), 'N), rank (matrix_mul (transp A) A) = rank A
  #|thm RANK_TRIANGLE = |- ∀ A B : cart(cart(real, 'M), 'N), rank (matrix_add A B) <= rank A + rank B
  #|thm COVARIANCE_MATRIX_EQ_0 = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul (transp A) A = mat['N, 'N] 0 <=> A = mat['N, 'M] 0
  #|thm MATRIX_MUL_COVARIANCE_LCANCEL = |- ∀ A : cart(cart(real, 'N), 'P), ∀ B C : cart(cart(real, 'M), 'N), matrix_mul (matrix_mul (transp A) A) B = matrix_mul (matrix_mul (transp A) A) C <=> matrix_mul A B = matrix_mul A C
  #|thm MATRIX_MUL_COVARIANCE_RCANCEL = |- ∀ A : cart(cart(real, 'P), 'N), ∀ B C : cart(cart(real, 'N), 'M), matrix_mul B (matrix_mul A (transp A)) = matrix_mul C (matrix_mul A (transp A)) <=> matrix_mul B A = matrix_mul C A
  #|thm MATRIX_VECTOR_MUL_COVARIANCE_EQ_0 = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), matrix_vector_mul (matrix_mul (transp A) A) x = vec['M] 0 <=> matrix_vector_mul A x = vec['N] 0
  #|thm matrix_inv = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv A = matrix (λ y : cart(real, 'N), `@` (λ x : cart(real, 'M), (∀ w : cart(real, 'M), matrix_vector_mul A w = vec['N] 0 ==> orthogonal x w) ∧ (∀ z : cart(real, 'M), orthogonal (vector_sub y (matrix_vector_mul A x)) (matrix_vector_mul A z))))
  #|thm MOORE_PENROSE_PSEUDOINVERSE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ y : cart(real, 'N), (∀ w : cart(real, 'M), matrix_vector_mul A w = vec['N] 0 ==> orthogonal (matrix_vector_mul (matrix_inv A) y) w) ∧ (∀ z : cart(real, 'M), orthogonal (vector_sub y (matrix_vector_mul A (matrix_vector_mul (matrix_inv A) y))) (matrix_vector_mul A z))
  #|thm MOORE_PENROSE_PSEUDOINVERSE_UNIQUE = |- ∀ A : cart(cart(real, 'M), 'N), ∀ x : cart(real, 'M), ∀ y : cart(real, 'N), (∀ w : cart(real, 'M), matrix_vector_mul A w = vec['N] 0 ==> orthogonal x w) ∧ (∀ z : cart(real, 'M), orthogonal (vector_sub y (matrix_vector_mul A x)) (matrix_vector_mul A z)) ==> matrix_vector_mul (matrix_inv A) y = x
  #|thm MATRIX_INV_MUL_INNER = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul A (matrix_mul (matrix_inv A) A) = A
  #|thm SYMMETRIC_MATRIX_INV_RMUL = |- ∀ A : cart(cart(real, 'M), 'N), symmetric_matrix (matrix_mul A (matrix_inv A))
  #|thm MATRIX_INV_INV = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv (matrix_inv A) = A
  #|thm MATRIX_INV_EQ = |- ∀ A B : cart(cart(real, 'M), 'N), matrix_inv A = matrix_inv B <=> A = B
  #|thm MATRIX_INV_MUL_OUTER = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul (matrix_inv A) (matrix_mul A (matrix_inv A)) = matrix_inv A
  #|thm SYMMETRIC_MATRIX_INV_LMUL = |- ∀ A : cart(cart(real, 'M), 'N), symmetric_matrix (matrix_mul (matrix_inv A) A)
  #|thm MATRIX_INV_UNIQUE_STRONG = |- ∀ A : cart(cart(real, 'M), 'N), ∀ X : cart(cart(real, 'N), 'M), matrix_mul A (matrix_mul X A) = A ∧ matrix_mul X (matrix_mul A X) = X ∧ symmetric_matrix (matrix_mul A X) ∧ symmetric_matrix (matrix_mul X A) ==> matrix_inv A = X
  #|thm MATRIX_INV_TRANSP = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv (transp A) = transp (matrix_inv A)
  #|thm TRANSP_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), transp (matrix_inv A) = matrix_inv (transp A)
  #|thm SYMMETRIC_MATRIX_INV = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix (matrix_inv A) <=> symmetric_matrix A
  #|thm MATRIX_INV_0 = |- matrix_inv (mat['M, 'N] 0) = mat['N, 'M] 0
  #|thm MATRIX_INV_EQ_0 = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv A = mat['N, 'M] 0 <=> A = mat['M, 'N] 0
  #|thm MATRIX_INV_CMUL = |- ∀ c : real, ∀ A : cart(cart(real, 'M), 'N), matrix_inv (`%%` c A) = `%%` (real_inv c) (matrix_inv A)
  #|thm MATRIX_INV = |- ∀ A : cart(cart(real, 'N), 'M), invertible A ==> matrix_mul A (matrix_inv A) = mat['M, 'M] 1 ∧ matrix_mul (matrix_inv A) A = mat['N, 'N] 1
  #|thm MATRIX_INV_LEFT = |- ∀ A : cart(cart(real, 'N), 'N), matrix_mul (matrix_inv A) A = mat['N, 'N] 1 <=> invertible A
  #|thm MATRIX_INV_RIGHT = |- ∀ A : cart(cart(real, 'N), 'N), matrix_mul A (matrix_inv A) = mat['N, 'N] 1 <=> invertible A
  #|thm MATRIX_MUL_LCANCEL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ B C : cart(cart(real, 'P), 'M), invertible A ==> (matrix_mul A B = matrix_mul A C <=> B = C)
  #|thm MATRIX_MUL_RCANCEL = |- ∀ A B : cart(cart(real, 'M), 'N), ∀ C : cart(cart(real, 'P), 'M), invertible C ==> (matrix_mul A C = matrix_mul B C <=> A = B)
  #|thm RANK_INVERTIBLE_RMUL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ B : cart(cart(real, 'P), 'M), invertible B ==> rank (matrix_mul A B) = rank A
  #|thm RANK_INVERTIBLE_LMUL = |- ∀ A : cart(cart(real, 'M), 'N), ∀ B : cart(cart(real, 'P), 'M), invertible A ==> rank (matrix_mul A B) = rank B
  #|thm RANK_CMUL = |- ∀ A : cart(cart(real, 'N), 'M), ∀ c : real, rank (`%%` c A) = COND (c = real_of_num 0) 0 (rank A)
  #|thm RANK_NEG = |- ∀ A : cart(cart(real, 'N), 'M), rank (matrix_neg A) = rank A
  #|thm MATRIX_INV_UNIQUE = |- ∀ A : cart(cart(real, 'N), 'M), ∀ B : cart(cart(real, 'M), 'N), matrix_mul A B = mat['M, 'M] 1 ∧ matrix_mul B A = mat['N, 'N] 1 ==> matrix_inv A = B
  #|thm MATRIX_INV_I = |- matrix_inv (mat['N, 'N] 1) = mat['N, 'N] 1
  #|thm INVERTIBLE_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), invertible (matrix_inv A) <=> invertible A
  #|thm MATRIX_INV_UNIQUE_LEFT = |- ∀ A B : cart(cart(real, 'N), 'N), matrix_mul A B = mat['N, 'N] 1 ==> matrix_inv B = A
  #|thm MATRIX_INV_UNIQUE_RIGHT = |- ∀ A B : cart(cart(real, 'N), 'N), matrix_mul A B = mat['N, 'N] 1 ==> matrix_inv A = B
  #|thm MATRIX_INV_COVARIANCE = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv (matrix_mul (transp A) A) = matrix_mul (matrix_inv A) (transp (matrix_inv A))
  #|thm COVARIANCE_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul (transp (matrix_inv A)) (matrix_inv A) = matrix_inv (matrix_mul A (transp A))
  #|thm NORMAL_MATRIX_INV = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix (matrix_inv A) <=> normal_matrix A
  #|thm MATRIX_INV_COVARIANCE_RMUL = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul (matrix_inv (matrix_mul (transp A) A)) (transp A) = matrix_inv A
  #|thm MATRIX_INV_COVARIANCE_LMUL = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul (transp A) (matrix_inv (matrix_mul A (transp A))) = matrix_inv A
  #|thm RANK_SIMILAR = |- ∀ A : cart(cart(real, 'N), 'N), ∀ U : cart(cart(real, 'M), 'N), invertible U ==> rank (matrix_mul (matrix_inv U) (matrix_mul A U)) = rank A
  #|thm RANK_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), rank (matrix_inv A) = rank A
  #|thm RANK_MATRIX_INV_RMUL = |- ∀ A : cart(cart(real, 'M), 'N), rank (matrix_mul A (matrix_inv A)) = rank A
  #|thm RANK_MATRIX_INV_LMUL = |- ∀ A : cart(cart(real, 'M), 'N), rank (matrix_mul (matrix_inv A) A) = rank A
  #|thm MATRIX_INV_MULTIPLE_TRANP_RIGHT = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv A = matrix_mul (matrix_inv A) (matrix_mul (transp (matrix_inv A)) (transp A))
  #|thm MATRIX_TRANSP_MULTIPLE_INV_RIGHT = |- ∀ A : cart(cart(real, 'M), 'N), transp A = matrix_mul (transp A) (matrix_mul A (matrix_inv A))
  #|thm MATRIX_INV_MULTIPLE_TRANP_LEFT = |- ∀ A : cart(cart(real, 'M), 'N), matrix_inv A = matrix_mul (transp A) (matrix_mul (transp (matrix_inv A)) (matrix_inv A))
  #|thm MATRIX_TRANSP_MULTIPLE_INV_LEFT = |- ∀ A : cart(cart(real, 'M), 'N), transp A = matrix_mul (matrix_inv A) (matrix_mul A (transp A))
  #|thm MATRIX_VECTOR_MUL_INV_EQ_0 = [x : cart(real, 'N)] |- ∀ A : cart(cart(real, 'M), 'N), matrix_vector_mul (matrix_inv A) x = vec['M] 0 <=> matrix_vector_mul (transp A) x = vec['M] 0
  #|thm KERNEL_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (matrix_vector_mul (matrix_inv A) x = vec['M] 0) x) = GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%2` (matrix_vector_mul (transp A) x = vec['M] 0) x)
  #|thm IMAGE_MATRIX_INV = |- ∀ A : cart(cart(real, 'M), 'N), IMAGE (λ x : cart(real, 'N), matrix_vector_mul (matrix_inv A) x) UNIV[cart(real, 'N)] = IMAGE (λ x : cart(real, 'N), matrix_vector_mul (transp A) x) UNIV[cart(real, 'N)]
  #|thm COMMUTING_MATRIX_INV_COVARIANCE = |- ∀ A : cart(cart(real, 'M), 'N), matrix_mul (matrix_inv (matrix_mul (transp A) A)) (matrix_mul (transp A) A) = matrix_mul (matrix_mul (transp A) A) (matrix_inv (matrix_mul (transp A) A))
  #|thm COMMUTING_MATRIX_INV_NORMAL = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix A ==> matrix_mul (matrix_inv A) A = matrix_mul A (matrix_inv A)
  #|thm MATRIX_MUL_INV_EQ_0 = |- ∀ A : cart(cart(real, 'P), 'N), ∀ B : cart(cart(real, 'N), 'M), matrix_mul (matrix_inv A) (matrix_inv B) = mat['M, 'P] 0 <=> matrix_mul B A = mat['P, 'M] 0
  #|thm MATRIX_INV_IDEMPOTENT = |- ∀ A : cart(cart(real, 'N), 'N), symmetric_matrix A ∧ matrix_mul A A = A ==> matrix_inv A = A
  #|thm IDEMPOTENT_MATRIX_MUL_LINV = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul (matrix_mul (matrix_inv A) A) (matrix_mul (matrix_inv A) A) = matrix_mul (matrix_inv A) A
  #|thm IDEMPOTENT_MATRIX_MUL_RINV = |- ∀ A : cart(cart(real, 'N), 'M), matrix_mul (matrix_mul A (matrix_inv A)) (matrix_mul A (matrix_inv A)) = matrix_mul A (matrix_inv A)
  #|thm MATRIX_INV_MUL_LINV = |- ∀ A : cart(cart(real, 'N), 'M), matrix_inv (matrix_mul (matrix_inv A) A) = matrix_mul (matrix_inv A) A
  #|thm MATRIX_INV_MUL_RINV = |- ∀ A : cart(cart(real, 'N), 'M), matrix_inv (matrix_mul A (matrix_inv A)) = matrix_mul A (matrix_inv A)
  #|thm infnorm = [x : cart(real, 'N)] |- infnorm x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))))
  #|thm NUMSEG_DIMINDEX_NONEMPTY = |- ∃ i : num, IN i (`..` 1 (dimindex UNIV['N]))
  #|thm INFNORM_SET_IMAGE = [x : cart(real, '?1)] |- GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))) = IMAGE (λ i : num, real_abs (`$` x i)) (`..` 1 (dimindex UNIV['N]))
  #|thm INFNORM_SET_LEMMA = [x : cart(real, 'N)] |- FINITE (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i)))) ∧ ¬(GSPEC (λ `GEN%PVAR%2` : real, ∃ i : num, SETSPEC `GEN%PVAR%2` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))) = EMPTY[real])
  #|thm INFNORM_POS_LE = |- ∀ x : cart(real, '?1), real_le (real_of_num 0) (infnorm x)
  #|thm INFNORM_TRIANGLE = |- ∀ x y : cart(real, '?1), real_le (infnorm (vector_add x y)) (real_add (infnorm x) (infnorm y))
  #|thm INFNORM_EQ_0 = |- ∀ x : cart(real, '?1), infnorm x = real_of_num 0 <=> x = vec['?1] 0
  #|thm INFNORM_0 = |- infnorm (vec['?1] 0) = real_of_num 0
  #|thm INFNORM_NEG = |- ∀ x : cart(real, '?1), infnorm (vector_neg x) = infnorm x
  #|thm INFNORM_SUB = |- ∀ x y : cart(real, '?1), infnorm (vector_sub x y) = infnorm (vector_sub y x)
  #|thm REAL_ABS_SUB_INFNORM = [x : cart(real, '?1), y : cart(real, '?1)] |- real_le (real_abs (real_sub (infnorm x) (infnorm y))) (infnorm (vector_sub x y))
  #|thm REAL_ABS_INFNORM = |- ∀ x : cart(real, '?1), real_abs (infnorm x) = infnorm x
  #|thm COMPONENT_LE_INFNORM = |- ∀ x : cart(real, 'N), ∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (real_abs (`$` x i)) (infnorm x)
  #|thm INFNORM_MUL_LEMMA = |- ∀ a : real, ∀ x : cart(real, '?1), real_le (infnorm (`%` a x)) (real_mul (real_abs a) (infnorm x))
  #|thm INFNORM_MUL = |- ∀ a : real, ∀ x : cart(real, 'N), infnorm (`%` a x) = real_mul (real_abs a) (infnorm x)
  #|thm INFNORM_POS_LT = |- ∀ x : cart(real, '?1), real_lt (real_of_num 0) (infnorm x) <=> ¬(x = vec['?1] 0)
  #|thm INFNORM_LE_NORM = |- ∀ x : cart(real, '?1), real_le (infnorm x) (vector_norm x)
  #|thm NORM_LE_INFNORM = |- ∀ x : cart(real, 'N), real_le (vector_norm x) (real_mul (sqrt (real_of_num (dimindex UNIV['N]))) (infnorm x))
  #|thm NORM_CAUCHY_SCHWARZ_EQ = |- ∀ x y : cart(real, 'N), dot x y = real_mul (vector_norm x) (vector_norm y) <=> `%` (vector_norm x) y = `%` (vector_norm y) x
  #|thm NORM_CAUCHY_SCHWARZ_ABS_EQ = |- ∀ x y : cart(real, 'N), real_abs (dot x y) = real_mul (vector_norm x) (vector_norm y) <=> `%` (vector_norm x) y = `%` (vector_norm y) x ∨ `%` (vector_norm x) y = `%` (real_neg (vector_norm y)) x
  #|thm NORM_TRIANGLE_EQ = |- ∀ x y : cart(real, 'N), vector_norm (vector_add x y) = real_add (vector_norm x) (vector_norm y) <=> `%` (vector_norm x) y = `%` (vector_norm y) x
  #|thm DIST_TRIANGLE_EQ = |- ∀ x y z : cart(real, '?1), distance (x, z) = real_add (distance (x, y)) (distance (y, z)) <=> `%` (vector_norm (vector_sub x y)) (vector_sub y z) = `%` (vector_norm (vector_sub y z)) (vector_sub x y)
  #|thm NORM_CROSS_MULTIPLY = |- ∀ a b : real, ∀ x y : cart(real, 'N), `%` a x = `%` b y ∧ real_lt (real_of_num 0) a ∧ real_lt (real_of_num 0) b ==> `%` (vector_norm y) x = `%` (vector_norm x) y
  #|thm collinear = |- ∀ s : cart(real, '?1) -> bool, collinear s <=> (∃ u : cart(real, '?1), ∀ x y : cart(real, '?1), IN x s ∧ IN y s ==> (∃ c : real, vector_sub x y = `%` c u))
  #|thm COLLINEAR_ALT2 = |- ∀ s : cart(real, 'N) -> bool, collinear s <=> (∃ u v : cart(real, 'N), ∀ x : cart(real, 'N), IN x s ==> (∃ c : real, vector_sub x u = `%` c v))
  #|thm COLLINEAR_ALT = |- ∀ s : cart(real, 'N) -> bool, collinear s <=> (∃ u v : cart(real, 'N), ∀ x : cart(real, 'N), IN x s ==> (∃ c : real, x = vector_add u (`%` c v)))
  #|thm COLLINEAR_SUBSET = |- ∀ s t : cart(real, '?1) -> bool, collinear t ∧ SUBSET s t ==> collinear s
  #|thm COLLINEAR_EMPTY = |- collinear EMPTY[cart(real, '?1)]
  #|thm COLLINEAR_SING = |- ∀ x : cart(real, '?1), collinear (INSERT x EMPTY[cart(real, '?1)])
  #|thm COLLINEAR_2 = |- ∀ x y : cart(real, 'N), collinear (INSERT x (INSERT y EMPTY[cart(real, 'N)]))
  #|thm COLLINEAR_SMALL = |- ∀ s : cart(real, '?1) -> bool, FINITE s ∧ CARD s <= 2 ==> collinear s
  #|thm COLLINEAR_3 = |- ∀ x y z : cart(real, '?1), collinear (INSERT x (INSERT y (INSERT z EMPTY[cart(real, '?1)]))) <=> collinear (INSERT (vec['?1] 0) (INSERT (vector_sub x y) (INSERT (vector_sub z y) EMPTY[cart(real, '?1)])))
  #|thm COLLINEAR_LEMMA = |- ∀ x y : cart(real, 'N), collinear (INSERT (vec['N] 0) (INSERT x (INSERT y EMPTY[cart(real, 'N)]))) <=> x = vec['N] 0 ∨ y = vec['N] 0 ∨ (∃ c : real, y = `%` c x)
  #|thm COLLINEAR_LEMMA_ALT = |- ∀ x y : cart(real, '?1), collinear (INSERT (vec['?1] 0) (INSERT x (INSERT y EMPTY[cart(real, '?1)]))) <=> x = vec['?1] 0 ∨ (∃ c : real, y = `%` c x)
  #|thm COLLINEAR_SPAN = |- ∀ a b : cart(real, 'N), collinear (INSERT (vec['N] 0) (INSERT a (INSERT b EMPTY[cart(real, 'N)]))) <=> a = vec['N] 0 ∨ IN b (span (INSERT a EMPTY[cart(real, 'N)]))
  #|thm NORM_CAUCHY_SCHWARZ_EQUAL = |- ∀ x y : cart(real, 'N), real_abs (dot x y) = real_mul (vector_norm x) (vector_norm y) <=> collinear (INSERT (vec['N] 0) (INSERT x (INSERT y EMPTY[cart(real, 'N)])))
  #|thm DOT_CAUCHY_SCHWARZ_EQUAL = |- ∀ x y : cart(real, 'N), real_pow (dot x y) 2 = real_mul (dot x x) (dot y y) <=> collinear (INSERT (vec['N] 0) (INSERT x (INSERT y EMPTY[cart(real, 'N)])))
  #|thm COLLINEAR_3_EXPAND = |- ∀ a b c : cart(real, 'N), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) <=> a = c ∨ (∃ u : real, b = vector_add (`%` u a) (`%` (real_sub (real_of_num 1) u) c))
  #|thm COLLINEAR_TRIPLES = |- ∀ s : cart(real, 'N) -> bool, ∀ a b : cart(real, 'N), ¬(a = b) ==> (collinear (INSERT a (INSERT b s)) <=> (∀ x : cart(real, 'N), IN x s ==> collinear (INSERT a (INSERT b (INSERT x EMPTY[cart(real, 'N)])))))
  #|thm COLLINEAR_4_3 = |- ∀ a b c d : cart(real, 'N), ¬(a = b) ==> (collinear (INSERT a (INSERT b (INSERT c (INSERT d EMPTY[cart(real, 'N)])))) <=> collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) ∧ collinear (INSERT a (INSERT b (INSERT d EMPTY[cart(real, 'N)]))))
  #|thm COLLINEAR_3_TRANS = |- ∀ a b c d : cart(real, 'N), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) ∧ collinear (INSERT b (INSERT c (INSERT d EMPTY[cart(real, 'N)]))) ∧ ¬(b = c) ==> collinear (INSERT a (INSERT b (INSERT d EMPTY[cart(real, 'N)])))
  #|thm ORTHOGONAL_TO_ORTHOGONAL_2D = |- ∀ x y z : cart(real, tybit0(`1`)), ¬(x = vec[tybit0(`1`)] 0) ∧ orthogonal x y ∧ orthogonal x z ==> collinear (INSERT (vec[tybit0(`1`)] 0) (INSERT y (INSERT z EMPTY[cart(real, tybit0(`1`))])))
  #|thm COLLINEAR_3_2D = |- ∀ x y z : cart(real, tybit0(`1`)), collinear (INSERT x (INSERT y (INSERT z EMPTY[cart(real, tybit0(`1`))]))) <=> real_mul (real_sub (`$` z 1) (`$` x 1)) (real_sub (`$` y 2) (`$` x 2)) = real_mul (real_sub (`$` y 1) (`$` x 1)) (real_sub (`$` z 2) (`$` x 2))
  #|thm COLLINEAR_3_DOT_MULTIPLES = |- ∀ a b c : cart(real, 'N), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) <=> `%` (dot (vector_sub b a) (vector_sub b a)) (vector_sub c a) = `%` (dot (vector_sub c a) (vector_sub b a)) (vector_sub b a)
  #|thm ORTHOGONAL_AND_COLLINEAR = |- ∀ x y : cart(real, 'N), orthogonal x y ∧ collinear (INSERT (vec['N] 0) (INSERT x (INSERT y EMPTY[cart(real, 'N)]))) <=> x = vec['N] 0 ∨ y = vec['N] 0
  #|thm between = |- ∀ a x b : cart(real, '?1), between x (a, b) <=> distance (a, b) = real_add (distance (a, x)) (distance (x, b))
  #|thm BETWEEN_REFL = |- ∀ a b : cart(real, '?1), between a (a, b) ∧ between b (a, b) ∧ between a (a, a)
  #|thm BETWEEN_REFL_EQ = |- ∀ a x : cart(real, '?1), between x (a, a) <=> x = a
  #|thm BETWEEN_SYM = |- ∀ a b x : cart(real, '?1), between x (a, b) <=> between x (b, a)
  #|thm BETWEEN_ANTISYM = |- ∀ a b c : cart(real, '?1), between a (b, c) ∧ between b (a, c) ==> a = b
  #|thm BETWEEN_TRANS = |- ∀ a b c d : cart(real, '?1), between a (b, c) ∧ between d (a, c) ==> between d (b, c)
  #|thm BETWEEN_TRANS_2 = |- ∀ a b c d : cart(real, '?1), between a (b, c) ∧ between d (a, b) ==> between a (c, d)
  #|thm BETWEEN_TRANSLATION = [z : cart(real, '?1)] |- ∀ a x y : cart(real, '?1), between (vector_add a x) (vector_add a y, vector_add a z) <=> between x (y, z)
  #|thm BETWEEN_NORM = |- ∀ a b x : cart(real, 'N), between x (a, b) <=> `%` (vector_norm (vector_sub x a)) (vector_sub b x) = `%` (vector_norm (vector_sub b x)) (vector_sub x a)
  #|thm BETWEEN_DOT = |- ∀ a b x : cart(real, 'N), between x (a, b) <=> dot (vector_sub x a) (vector_sub b x) = real_mul (vector_norm (vector_sub x a)) (vector_norm (vector_sub b x))
  #|thm BETWEEN_EXISTS_EXTENSION = |- ∀ a b x : cart(real, 'N), between b (a, x) ∧ ¬(b = a) ==> (∃ d : real, real_le (real_of_num 0) d ∧ x = vector_add b (`%` d (vector_sub b a)))
  #|thm BETWEEN_IMP_COLLINEAR = |- ∀ a b x : cart(real, 'N), between x (a, b) ==> collinear (INSERT a (INSERT x (INSERT b EMPTY[cart(real, 'N)])))
  #|thm BETWEEN_CMUL_LIFT = |- ∀ a b c : real, ∀ v : cart(real, 'N), between (`%` c v) (`%` a v, `%` b v) <=> v = vec['N] 0 ∨ between (lift c) (lift a, lift b)
  #|thm BETWEEN_1 = |- ∀ a b x : cart(real, `1`), between x (a, b) <=> real_le (drop a) (drop x) ∧ real_le (drop x) (drop b) ∨ real_le (drop b) (drop x) ∧ real_le (drop x) (drop a)
  #|thm COLLINEAR_BETWEEN_CASES = |- ∀ a b c : cart(real, 'N), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) <=> between a (b, c) ∨ between b (c, a) ∨ between c (a, b)
  #|thm COLLINEAR_BETWEEN_CASES_2 = |- ∀ a b c d : cart(real, 'N), between c (a, b) ∧ between d (a, b) ==> between d (a, c) ∨ between d (c, b)
  #|thm BETWEEN_RESTRICTED_CASES = |- ∀ a b c x : cart(real, 'N), between x (a, b) ∧ between x (a, c) ∧ ¬(x = a) ==> between b (a, c) ∨ between c (a, b)
  #|thm COLLINEAR_DIST_BETWEEN = |- ∀ a b x : cart(real, '?1), collinear (INSERT x (INSERT a (INSERT b EMPTY[cart(real, '?1)]))) ∧ real_le (distance (x, a)) (distance (a, b)) ∧ real_le (distance (x, b)) (distance (a, b)) ==> between x (a, b)
  #|thm BETWEEN_COLLINEAR_DIST_EQ = |- ∀ a b x : cart(real, 'N), between x (a, b) <=> collinear (INSERT a (INSERT x (INSERT b EMPTY[cart(real, 'N)]))) ∧ real_le (distance (x, a)) (distance (a, b)) ∧ real_le (distance (x, b)) (distance (a, b))
  #|thm COLLINEAR_1 = |- ∀ s : cart(real, `1`) -> bool, collinear s
  #|thm midpoint = |- ∀ a b : cart(real, '?1), midpoint (a, b) = `%` (real_inv (real_of_num 2)) (vector_add a b)
  #|thm MIDPOINT_REFL = |- ∀ x : cart(real, '?1), midpoint (x, x) = x
  #|thm MIDPOINT_SYM = |- ∀ a b : cart(real, '?1), midpoint (a, b) = midpoint (b, a)
  #|thm DIST_MIDPOINT = |- ∀ a b : cart(real, '?1), distance (a, midpoint (a, b)) = real_div (distance (a, b)) (real_of_num 2) ∧ distance (b, midpoint (a, b)) = real_div (distance (a, b)) (real_of_num 2) ∧ distance (midpoint (a, b), a) = real_div (distance (a, b)) (real_of_num 2) ∧ distance (midpoint (a, b), b) = real_div (distance (a, b)) (real_of_num 2)
  #|thm MIDPOINT_EQ_ENDPOINT = |- ∀ a b : cart(real, '?1), (midpoint (a, b) = a <=> a = b) ∧ (midpoint (a, b) = b <=> a = b) ∧ (a = midpoint (a, b) <=> a = b) ∧ (b = midpoint (a, b) <=> a = b)
  #|thm BETWEEN_MIDPOINT = |- ∀ a b : cart(real, '?1), between (midpoint (a, b)) (a, b) ∧ between (midpoint (a, b)) (b, a)
  #|thm MIDPOINT_LINEAR_IMAGE = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ a b : cart(real, '?1), linear f ==> midpoint (f a, f b) = f (midpoint (a, b))
  #|thm COLLINEAR_MIDPOINT = |- ∀ a b : cart(real, '?1), collinear (INSERT a (INSERT (midpoint (a, b)) (INSERT b EMPTY[cart(real, '?1)])))
  #|thm MIDPOINT_COLLINEAR = |- ∀ a b c : cart(real, 'N), ¬(a = c) ==> (b = midpoint (a, c) <=> collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, 'N)]))) ∧ distance (a, b) = distance (b, c))
  #|thm MIDPOINT_BETWEEN = |- ∀ a b c : cart(real, 'N), b = midpoint (a, c) <=> between b (a, c) ∧ distance (a, b) = distance (b, c)
  #|thm DROP_MIDPOINT = |- ∀ x y : cart(real, `1`), drop (midpoint (x, y)) = real_div (real_add (drop x) (drop y)) (real_of_num 2)
  #|thm open_interval = |- ∀ a b : cart(real, 'N), open_interval (a, b) = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` x i) ∧ real_lt (`$` x i) (`$` b i)) x)
  #|thm closed_interval = |- ∀ l : list(prod(cart(real, 'N), cart(real, 'N))), closed_interval l = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` (FST (HD l)) i) (`$` x i) ∧ real_le (`$` x i) (`$` (SND (HD l)) i)) x)
  #|thm interval = [a : cart(real, 'N), b : cart(real, 'N)] |- open_interval (a, b) = GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` x i) ∧ real_lt (`$` x i) (`$` b i)) x) ∧ closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))]) = GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%2` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` x i) ∧ real_le (`$` x i) (`$` b i)) x)
  #|thm IN_INTERVAL = [a : cart(real, 'N), b : cart(real, 'N)] |- (∀ x : cart(real, 'N), IN x (open_interval (a, b)) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` x i) ∧ real_lt (`$` x i) (`$` b i))) ∧ (∀ x : cart(real, 'N), IN x (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` x i) ∧ real_le (`$` x i) (`$` b i)))
  #|thm IN_INTERVAL_REFLECT = |- (∀ a b x : cart(real, '?1), IN (vector_neg x) (closed_interval (CONS (vector_neg b, vector_neg a) NIL[prod(cart(real, '?1), cart(real, '?1))])) <=> IN x (closed_interval (CONS (a, b) NIL[prod(cart(real, '?1), cart(real, '?1))]))) ∧ (∀ a b x : cart(real, '?2), IN (vector_neg x) (open_interval (vector_neg b, vector_neg a)) <=> IN x (open_interval (a, b)))
  #|thm REFLECT_INTERVAL = |- (∀ a b : cart(real, 'N), IMAGE vector_neg['N] (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) = closed_interval (CONS (vector_neg b, vector_neg a) NIL[prod(cart(real, 'N), cart(real, 'N))])) ∧ (∀ a b : cart(real, 'N), IMAGE vector_neg['N] (open_interval (a, b)) = open_interval (vector_neg b, vector_neg a))
  #|thm INTERVAL_EQ_EMPTY = [b : cart(real, 'N), a : cart(real, 'N)] |- (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))]) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ real_lt (`$` b i) (`$` a i))) ∧ (open_interval (a, b) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ real_le (`$` b i) (`$` a i)))
  #|thm INTERVAL_NE_EMPTY = [a : cart(real, 'N), b : cart(real, 'N)] |- (¬(closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))]) = EMPTY[cart(real, 'N)]) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` b i))) ∧ (¬(open_interval (a, b) = EMPTY[cart(real, 'N)]) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` b i)))
  #|thm SUBSET_INTERVAL_IMP = [c : cart(real, 'N), d : cart(real, 'N), a : cart(real, 'N), b : cart(real, 'N)] |- ((∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i)) ==> SUBSET (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))]))) ∧ ((∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` c i) ∧ real_lt (`$` d i) (`$` b i)) ==> SUBSET (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) (open_interval (a, b))) ∧ ((∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i)) ==> SUBSET (open_interval (c, d)) (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))]))) ∧ ((∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i)) ==> SUBSET (open_interval (c, d)) (open_interval (a, b)))
  #|thm INTERVAL_SING = [a : cart(real, '?1)] |- closed_interval (CONS (a, a) NIL[prod(cart(real, '?1), cart(real, '?1))]) = INSERT a EMPTY[cart(real, '?1)] ∧ open_interval (a, a) = EMPTY[cart(real, '?1)]
  #|thm SUBSET_INTERVAL = [a : cart(real, 'N), c : cart(real, 'N), d : cart(real, 'N), b : cart(real, 'N)] |- (SUBSET (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` c i) (`$` d i)) ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i))) ∧ (SUBSET (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) (open_interval (a, b)) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` c i) (`$` d i)) ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` a i) (`$` c i) ∧ real_lt (`$` d i) (`$` b i))) ∧ (SUBSET (open_interval (c, d)) (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` c i) (`$` d i)) ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i))) ∧ (SUBSET (open_interval (c, d)) (open_interval (a, b)) <=> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_lt (`$` c i) (`$` d i)) ==> (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> real_le (`$` a i) (`$` c i) ∧ real_le (`$` d i) (`$` b i)))
  #|thm DISJOINT_INTERVAL = |- ∀ a b c d : cart(real, 'N), (INTER (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ (real_lt (`$` b i) (`$` a i) ∨ real_lt (`$` d i) (`$` c i) ∨ real_lt (`$` b i) (`$` c i) ∨ real_lt (`$` d i) (`$` a i)))) ∧ (INTER (closed_interval (CONS (a, b) NIL[prod(cart(real, 'N), cart(real, 'N))])) (open_interval (c, d)) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ (real_lt (`$` b i) (`$` a i) ∨ real_le (`$` d i) (`$` c i) ∨ real_le (`$` b i) (`$` c i) ∨ real_le (`$` d i) (`$` a i)))) ∧ (INTER (open_interval (a, b)) (closed_interval (CONS (c, d) NIL[prod(cart(real, 'N), cart(real, 'N))])) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ (real_le (`$` b i) (`$` a i) ∨ real_lt (`$` d i) (`$` c i) ∨ real_le (`$` b i) (`$` c i) ∨ real_le (`$` d i) (`$` a i)))) ∧ (INTER (open_interval (a, b)) (open_interval (c, d)) = EMPTY[cart(real, 'N)] <=> (∃ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ∧ (real_le (`$` b i) (`$` a i) ∨ real_le (`$` d i) (`$` c i) ∨ real_le (`$` b i) (`$` c i) ∨ real_le (`$` d i) (`$` a i))))
  #|thm ENDS_IN_INTERVAL = |- (∀ a b : cart(real, '?1), IN a (closed_interval (CONS (a, b) NIL[prod(cart(real, '?1), cart(real, '?1))])) <=> ¬(closed_interval (CONS (a, b) NIL[prod(cart(real, '?1), cart(real, '?1))]) = EMPTY[cart(real, '?1)])) ∧ (∀ a b : cart(real, '?2), IN b (closed_interval (CONS (a, b) NIL[prod(cart(real, '?2), cart(real, '?2))])) <=> ¬(closed_interval (CONS (a, b) NIL[prod(cart(real, '?2), cart(real, '?2))]) = EMPTY[cart(real, '?2)])) ∧ (∀ a b : cart(real, '?3), ¬IN a (open_interval (a, b))) ∧ (∀ a b : cart(real, '?4), ¬IN b (open_interval (a, b)))
  #|thm ENDS_IN_UNIT_INTERVAL = |- IN (vec['?1] 0) (closed_interval (CONS (vec['?1] 0, vec['?1] 1) NIL[prod(cart(real, '?1), cart(real, '?1))])) ∧ IN (vec['?2] 1) (closed_interval (CONS (vec['?2] 0, vec['?2] 1) NIL[prod(cart(real, '?2), cart(real, '?2))])) ∧ ¬IN (vec['?3] 0) (open_interval (vec['?3] 0, vec['?3] 1)) ∧ ¬IN (vec['?4] 1) (open_interval (vec['?4] 0, vec['?4] 1))
  #|thm INTER_INTERVAL = [a : cart(real, '?1), c : cart(real, '?1), b : cart(real, '?1), d : cart(real, '?1)] |- INTER (closed_interval (CONS (a, b) NIL[prod(cart(real, '?1), cart(real, '?1))])) (closed_interval (CONS (c, d) NIL[prod(cart(real, '?1), cart(real, '?1))])) = closed_interval (CONS (lambda[real, '?1] (λ i : num, real_max (`$` a i) (`$` c i)), lambda[real, '?1] (λ i : num, real_min (`$` b i) (`$` d i))) NIL[prod(cart(real, '?1), cart(real, '?1))])
  #|thm INTERVAL_OPEN_SUBSET_CLOSED = |- ∀ a b : cart(real, '?1), SUBSET (open_interval (a, b)) (closed_interval (CONS (a, b) NIL[prod(cart(real, '?1), cart(real, '?1))]))
  #|thm WLOG_LINEAR_INJECTIVE_IMAGE_2 = |- ∀ P : (cart(real, 'M) -> bool) -> bool, ∀ Q : (cart(real, 'N) -> bool) -> bool, (∀ f : cart(real, 'M) -> cart(real, 'N), ∀ s : cart(real, 'M) -> bool, P s ∧ linear f ==> Q (IMAGE f s)) ∧ (∀ g : cart(real, 'N) -> cart(real, 'M), ∀ t : cart(real, 'N) -> bool, Q t ∧ linear g ==> P (IMAGE g t)) ==> (∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (∀ s : cart(real, 'M) -> bool, Q (IMAGE f s) <=> P s))
  #|thm WLOG_LINEAR_INJECTIVE_IMAGE_2_ALT = |- ∀ P : (cart(real, '?1) -> bool) -> bool, ∀ Q : (cart(real, '?2) -> bool) -> bool, ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : cart(real, '?1) -> bool, (∀ h : cart(real, '?1) -> cart(real, '?2), ∀ u : cart(real, '?1) -> bool, P u ∧ linear h ==> Q (IMAGE h u)) ∧ (∀ g : cart(real, '?2) -> cart(real, '?1), ∀ t : cart(real, '?2) -> bool, Q t ∧ linear g ==> P (IMAGE g t)) ∧ linear f ∧ (∀ x y : cart(real, '?1), f x = f y ==> x = y) ==> (Q (IMAGE f s) <=> P s)
  #|thm WLOG_LINEAR_INJECTIVE_IMAGE = |- ∀ P : (cart(real, 'N) -> bool) -> bool, (∀ f : cart(real, 'N) -> cart(real, 'N), ∀ s : cart(real, 'N) -> bool, P s ∧ linear f ==> P (IMAGE f s)) ==> (∀ f : cart(real, 'N) -> cart(real, 'N), linear f ∧ (∀ x y : cart(real, 'N), f x = f y ==> x = y) ==> (∀ s : cart(real, 'N) -> bool, P (IMAGE f s) <=> P s))
  #|thm WLOG_LINEAR_INJECTIVE_IMAGE_ALT = |- ∀ P : (cart(real, '?1) -> bool) -> bool, ∀ f : cart(real, '?1) -> cart(real, '?1), ∀ s : cart(real, '?1) -> bool, (∀ g : cart(real, '?1) -> cart(real, '?1), ∀ t : cart(real, '?1) -> bool, P t ∧ linear g ==> P (IMAGE g t)) ∧ linear f ∧ (∀ x y : cart(real, '?1), f x = f y ==> x = y) ==> (P (IMAGE f s) <=> P s)
  #|thm SUBSPACE_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, '?1) -> cart(real, '?2), ∀ s : cart(real, '?1) -> bool, linear f ∧ (∀ x y : cart(real, '?1), f x = f y ==> x = y) ==> (subspace (IMAGE f s) <=> subspace s)
  #|thm COUNTABLE_UNION_OF_BIJECTIVE_IMAGE = |- ∀ f : 'A -> 'B, ∀ P : ('A -> bool) -> bool, ∀ P' : ('B -> bool) -> bool, (∀ x y : 'A, f x = f y ==> x = y) ∧ (∀ y : 'B, ∃ x : 'A, f x = y) ∧ (∀ s : 'A -> bool, P' (IMAGE f s) <=> P s) ==> (∀ s : 'A -> bool, UNION_OF COUNTABLE['B -> bool] P' (IMAGE f s) <=> UNION_OF COUNTABLE['A -> bool] P s)
  #|thm COUNTABLE_INTERSECTION_OF_BIJECTIVE_IMAGE = |- ∀ f : 'A -> 'B, ∀ P : ('A -> bool) -> bool, ∀ P' : ('B -> bool) -> bool, (∀ x y : 'A, f x = f y ==> x = y) ∧ (∀ y : 'B, ∃ x : 'A, f x = y) ∧ (∀ s : 'A -> bool, P' (IMAGE f s) <=> P s) ==> (∀ s : 'A -> bool, INTERSECTION_OF COUNTABLE['B -> bool] P' (IMAGE f s) <=> INTERSECTION_OF COUNTABLE['A -> bool] P s)
  #|thm AFFINITY_SCALING_TRANSLATION = |- ∀ m : real, ∀ c : cart(real, 'N), (λ x : cart(real, 'N), vector_add (`%` m x) c) = o (λ x : cart(real, 'N), vector_add c x) (λ x : cart(real, 'N), `%` m x)
  #|thm LINEAR_SCALING = |- ∀ c : real, linear (λ x : cart(real, 'N), `%` c x)
  #|thm INJECTIVE_SCALING = |- ∀ c : real, (∀ x y : cart(real, 'N), `%` c x = `%` c y ==> x = y) <=> ¬(c = real_of_num 0)
  #|thm SURJECTIVE_SCALING = |- ∀ c : real, (∀ y : cart(real, 'N), ∃ x : cart(real, 'N), `%` c x = y) <=> ¬(c = real_of_num 0)
  #|thm SAME_NORM_SAME_DOT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ g : cart(real, 'M) -> cart(real, 'P), ∀ x y : cart(real, 'M), linear f ∧ linear g ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm (g x)) ==> dot (f x) (f y) = dot (g x) (g y)
  #|thm PRESERVES_NORM_PRESERVES_DOT = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ x y : cart(real, 'M), linear f ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x) ==> dot (f x) (f y) = dot x y
  #|thm PRESEVES_NORM_PRESERVES_DIST = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x) ==> (∀ x y : cart(real, 'M), distance (f x, f y) = distance (x, y))
  #|thm PRESERVES_NORM_INJECTIVE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), linear f ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x) ==> (∀ x y : cart(real, 'M), f x = f y ==> x = y)
  #|thm ORTHOGONAL_LINEAR_IMAGE_EQ = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ x y : cart(real, 'M), linear f ∧ (∀ x : cart(real, 'M), vector_norm (f x) = vector_norm x) ==> (orthogonal (f x) (f y) <=> orthogonal x y)
  #|thm NORMAL_MATRIX_IFF_SAME_NORM_TRANSP = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix A <=> (∀ x : cart(real, 'N), vector_norm (matrix_vector_mul (transp A) x) = vector_norm (matrix_vector_mul A x))
  #|thm NORMAL_MATRIX_IFF_SAME_DOT_TRANSP = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix A <=> (∀ x y : cart(real, 'N), dot (matrix_vector_mul (transp A) x) (matrix_vector_mul (transp A) y) = dot (matrix_vector_mul A x) (matrix_vector_mul A y))
  #|thm NORMAL_MATRIX_KERNEL_TRANSP_EXPLICIT = |- ∀ A : cart(cart(real, 'N), 'N), ∀ x : cart(real, 'N), normal_matrix A ==> (matrix_vector_mul (transp A) x = vec['N] 0 <=> matrix_vector_mul A x = vec['N] 0)
  #|thm NORMAL_MATRIX_KERNEL_TRANSP = |- ∀ A : cart(cart(real, 'N), 'N), normal_matrix A ==> GSPEC (λ `GEN%PVAR%1` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%1` (matrix_vector_mul (transp A) x = vec['N] 0) x) = GSPEC (λ `GEN%PVAR%2` : cart(real, 'N), ∃ x : cart(real, 'N), SETSPEC `GEN%PVAR%2` (matrix_vector_mul A x = vec['N] 0) x)
  #|thm MEM_TRANSLATION = |- ∀ a x : cart(real, 'N), ∀ l : list(cart(real, 'N)), MEM (vector_add a x) (MAP (λ x : cart(real, 'N), vector_add a x) l) <=> MEM x l
  #|thm MEM_LINEAR_IMAGE = |- ∀ f : cart(real, 'M) -> cart(real, 'N), ∀ x : cart(real, 'M), ∀ l : list(cart(real, 'M)), linear f ∧ (∀ x y : cart(real, 'M), f x = f y ==> x = y) ==> (MEM (f x) (MAP f l) <=> MEM x l)
  #|thm QUANTIFY_SURJECTION_THM = |- ∀ f : 'A -> 'B, (∀ y : 'B, ∃ x : 'A, f x = y) ==> ((∀ P : 'B -> bool, (∀ x : 'B, P x) <=> (∀ x : 'A, P (f x))) ∧ (∀ P : 'B -> bool, (∃ x : 'B, P x) <=> (∃ x : 'A, P (f x))) ∧ (∀ Q : ('B -> bool) -> bool, (∀ s : 'B -> bool, Q s) <=> (∀ s : 'A -> bool, Q (IMAGE f s))) ∧ (∀ Q : ('B -> bool) -> bool, (∃ s : 'B -> bool, Q s) <=> (∃ s : 'A -> bool, Q (IMAGE f s)))) ∧ (∀ P : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'B, ∃ x : 'B, SETSPEC `GEN%PVAR%1` (P x) x) = IMAGE f (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (P (f x)) x)))
  #|thm QUANTIFY_SURJECTION_HIGHER_THM = |- ∀ f : 'A -> 'B, (∀ y : 'B, ∃ x : 'A, f x = y) ==> ((∀ P : 'B -> bool, (∀ x : 'B, P x) <=> (∀ x : 'A, P (f x))) ∧ (∀ P : 'B -> bool, (∃ x : 'B, P x) <=> (∃ x : 'A, P (f x))) ∧ (∀ Q : ('B -> bool) -> bool, (∀ s : 'B -> bool, Q s) <=> (∀ s : 'A -> bool, Q (IMAGE f s))) ∧ (∀ Q : ('B -> bool) -> bool, (∃ s : 'B -> bool, Q s) <=> (∃ s : 'A -> bool, Q (IMAGE f s))) ∧ (∀ Q : (('B -> bool) -> bool) -> bool, (∀ s : ('B -> bool) -> bool, Q s) <=> (∀ s : ('A -> bool) -> bool, Q (IMAGE (IMAGE f) s))) ∧ (∀ Q : (('B -> bool) -> bool) -> bool, (∃ s : ('B -> bool) -> bool, Q s) <=> (∃ s : ('A -> bool) -> bool, Q (IMAGE (IMAGE f) s))) ∧ (∀ P : (cart(real, `1`) -> 'B) -> bool, (∀ g : cart(real, `1`) -> 'B, P g) <=> (∀ g : cart(real, `1`) -> 'A, P (o f g))) ∧ (∀ P : (cart(real, `1`) -> 'B) -> bool, (∃ g : cart(real, `1`) -> 'B, P g) <=> (∃ g : cart(real, `1`) -> 'A, P (o f g))) ∧ (∀ P : (num -> 'B) -> bool, (∀ g : num -> 'B, P g) <=> (∀ g : num -> 'A, P (o f g))) ∧ (∀ P : (num -> 'B) -> bool, (∃ g : num -> 'B, P g) <=> (∃ g : num -> 'A, P (o f g))) ∧ (∀ Q : list('B) -> bool, (∀ l : list('B), Q l) <=> (∀ l : list('A), Q (MAP f l))) ∧ (∀ Q : list('B) -> bool, (∃ l : list('B), Q l) <=> (∃ l : list('A), Q (MAP f l)))) ∧ (∀ P : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'B, ∃ x : 'B, SETSPEC `GEN%PVAR%1` (P x) x) = IMAGE f (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (P (f x)) x))) ∧ (∀ Q : ('B -> bool) -> bool, GSPEC (λ `GEN%PVAR%3` : 'B -> bool, ∃ s : 'B -> bool, SETSPEC `GEN%PVAR%3` (Q s) s) = IMAGE (IMAGE f) (GSPEC (λ `GEN%PVAR%4` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%4` (Q (IMAGE f s)) s))) ∧ (∀ R : list('B) -> bool, GSPEC (λ `GEN%PVAR%5` : list('B), ∃ l : list('B), SETSPEC `GEN%PVAR%5` (R l) l) = IMAGE (MAP f) (GSPEC (λ `GEN%PVAR%6` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%6` (R (MAP f l)) l)))
  #|
  #|state pair_def vector_add
  #|state pair_def vector_sub
  #|state pair_def vector_neg
  #|state pair_def vector_mul
  #|state pair_def vec
  #|state pair_def dot
  #|state pair_def vector_norm
  #|state pair_def dist
  #|state pair_def vsum
  #|state pair_def basis
  #|state pair_def orthogonal
  #|state pair_def linear
  #|state pair_def bilinear
  #|state pair_def adjoint
  #|state pair_def matrix_cmul
  #|state pair_def matrix_neg
  #|state pair_def matrix_add
  #|state pair_def matrix_sub
  #|state pair_def matrix_mul
  #|state pair_def matrix_vector_mul
  #|state pair_def vector_matrix_mul
  #|state pair_def mat
  #|state pair_def transp
  #|state pair_def row
  #|state pair_def column
  #|state pair_def rows
  #|state pair_def columns
  #|state pair_def symmetric_matrix
  #|state pair_def normal_matrix
  #|state pair_def invertible
  #|state pair_def matrix
  #|state pair_def onorm
  #|state pair_def lift
  #|state pair_def drop
  #|state pair_def indicator
  #|state pair_def dropout
  #|state pair_def pushin
  #|state pair_def subspace
  #|state pair_def span
  #|state pair_def dependent
  #|state pair_def independent
  #|state pair_def dim
  #|state pair_def euclidean_matroid
  #|state pair_def rowvector
  #|state pair_def columnvector
  #|state pair_def rank
  #|state pair_def matrix_inv
  #|state pair_def (|- infnorm['N] = `@` (λ infnorm : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> cart(real, 'N) -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ x : cart(real, 'N), infnorm _v1 x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))))) (105, 110, 102, 110, 111, 114, 109))
  #|state pair_def infnorm
  #|state pair_def collinear
  #|state pair_def between
  #|state pair_def midpoint
  #|state pair_def open_interval
  #|state pair_def closed_interval
  #|state spec ["infnorm"] (|- ∃ infnorm : cart(real, 'N) -> real, ∀ x : cart(real, 'N), infnorm x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i))))) => (|- ∀ x : cart(real, 'N), infnorm x = sup (GSPEC (λ `GEN%PVAR%1` : real, ∃ i : num, SETSPEC `GEN%PVAR%1` (1 <= i ∧ i <= dimindex UNIV['N]) (real_abs (`$` x i)))))

///|
fn init {
  @theory.register_interface("Multivariate/vectors", theory_interface)
}
