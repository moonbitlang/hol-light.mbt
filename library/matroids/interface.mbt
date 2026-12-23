// Checked-in human-readable theory interface for Library/matroids.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/matroids`.

///|
pub let theory_interface : String =
  #|theory "Library/matroids"
  #|
  #|type matroid/1
  #|
  #|const matroid : prod('A -> bool, ('A -> bool) -> 'A -> bool) -> matroid('A)
  #|const dest_matroid : matroid('A) -> prod('A -> bool, ('A -> bool) -> 'A -> bool)
  #|const matroid_set : matroid('A) -> 'A -> bool
  #|const matroid_span : matroid('A) -> ('A -> bool) -> 'A -> bool
  #|const matroid_spanning : matroid('A) -> ('A -> bool) -> bool
  #|const matroid_independent : matroid('A) -> ('A -> bool) -> bool
  #|const matroid_basis : matroid('A) -> ('A -> bool) -> bool
  #|const matroid_dependent : matroid('A) -> ('A -> bool) -> bool
  #|const matroid_subspace : matroid('A) -> ('A -> bool) -> bool
  #|const submatroid : matroid('A) -> ('A -> bool) -> matroid('A)
  #|const matroid_finite_dimensional : matroid('A) -> bool
  #|const matroid_dimension : matroid('A) -> num
  #|const matroid_finite_dim : matroid('A) -> ('A -> bool) -> bool
  #|const matroid_dim : matroid('A) -> ('A -> bool) -> num
  #|
  #|def matroid_set['A] = (λ m : matroid('A), FST (dest_matroid m))
  #|def matroid_span['A] = (λ m : matroid('A), SND (dest_matroid m))
  #|def matroid_spanning['A] = (λ _v1 : matroid('A), λ _v2 : 'A -> bool, SUBSET _v2 (matroid_set _v1) ∧ matroid_span _v1 _v2 = matroid_set _v1)
  #|def matroid_independent['A] = (λ _v1 : matroid('A), λ _v2 : 'A -> bool, SUBSET _v2 (matroid_set _v1) ∧ (∀ x : 'A, IN x _v2 ==> ¬IN x (matroid_span _v1 (DELETE _v2 x))))
  #|def matroid_basis['A] = (λ _v1 : matroid('A), λ _v2 : 'A -> bool, matroid_spanning _v1 _v2 ∧ matroid_independent _v1 _v2)
  #|def matroid_dependent['A] = `@` (λ matroid_dependent : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> matroid('A) -> ('A -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent _v1 m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_independent m s) (109, 97, 116, 114, 111, 105, 100, 95, 100, 101, 112, 101, 110, 100, 101, 110, 116)
  #|def matroid_subspace['A] = (λ _v1 : matroid('A), λ _v2 : 'A -> bool, SUBSET _v2 (matroid_set _v1) ∧ matroid_span _v1 _v2 = _v2)
  #|def submatroid['A] = (λ _v1 : matroid('A), λ _v2 : 'A -> bool, matroid (matroid_span _v1 (INTER (matroid_set _v1) _v2), matroid_span _v1))
  #|def matroid_finite_dimensional['A] = `@` (λ matroid_finite_dimensional : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> matroid('A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), ∀ m : matroid('A), matroid_finite_dimensional _v1 m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_spanning m b)) (109, 97, 116, 114, 111, 105, 100, 95, 102, 105, 110, 105, 116, 101, 95, 100, 105, 109, 101, 110, 115, 105, 111, 110, 97, 108)
  #|def matroid_dimension['A] = `@` (λ matroid_dimension : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> matroid('A) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∀ m : matroid('A), matroid_dimension _v1 m = `@` (λ n : num, ∀ b : 'A -> bool, matroid_basis m b ==> HAS_SIZE b n)) (109, 97, 116, 114, 111, 105, 100, 95, 100, 105, 109, 101, 110, 115, 105, 111, 110)
  #|def matroid_finite_dim['A] = `@` (λ matroid_finite_dim : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))) -> matroid('A) -> ('A -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim _v1 m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dimensional (submatroid m s)) (109, 97, 116, 114, 111, 105, 100, 95, 102, 105, 110, 105, 116, 101, 95, 100, 105, 109)
  #|def matroid_dim['A] = `@` (λ matroid_dim : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> matroid('A) -> ('A -> bool) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dim _v1 m s = matroid_dimension (submatroid m s)) (109, 97, 116, 114, 111, 105, 100, 95, 100, 105, 109)
  #|
  #|thm matroid_tybij = |- (∀ a : matroid('A), matroid (dest_matroid a) = a) ∧ (∀ r : prod('A -> bool, ('A -> bool) -> 'A -> bool), (∀ s : 'A -> bool, SUBSET s (FST r) ==> SUBSET (SND r s) (FST r)) ∧ (∀ s : 'A -> bool, SUBSET s (FST r) ==> SUBSET s (SND r s)) ∧ (∀ s t : 'A -> bool, SUBSET s t ∧ SUBSET t (FST r) ==> SUBSET (SND r s) (SND r t)) ∧ (∀ s : 'A -> bool, SUBSET s (FST r) ==> SND r (SND r s) = SND r s) ∧ (∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (FST r) ∧ IN x (SND r s) ==> (∃ s' : 'A -> bool, FINITE s' ∧ SUBSET s' s ∧ IN x (SND r s'))) ∧ (∀ s : 'A -> bool, ∀ x y : 'A, SUBSET s (FST r) ∧ IN x (FST r) ∧ IN y (SND r (INSERT x s)) ∧ ¬IN y (SND r s) ==> IN x (SND r (INSERT y s))) <=> dest_matroid (matroid r) = r)
  #|thm matroid_set = |- matroid_set['A] = (λ m : matroid('A), FST (dest_matroid m))
  #|thm matroid_span = |- matroid_span['A] = (λ m : matroid('A), SND (dest_matroid m))
  #|thm MATROID_SPAN_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> SUBSET (matroid_span m s) (matroid_set m)
  #|thm MATROID_SPAN_SUPERSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> SUBSET s (matroid_span m s)
  #|thm MATROID_SPAN_MONO = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s t ∧ SUBSET t (matroid_set m) ==> SUBSET (matroid_span m s) (matroid_span m t)
  #|thm MATROID_SPAN_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_span m (matroid_span m s) = matroid_span m s
  #|thm MATROID_SPAN_FINITARY = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (matroid_set m) ∧ IN x (matroid_span m s) ==> (∃ s' : 'A -> bool, FINITE s' ∧ SUBSET s' s ∧ IN x (matroid_span m s'))
  #|thm MATROID_SPAN_EXCHANGE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x y : 'A, SUBSET s (matroid_set m) ∧ IN x (matroid_set m) ∧ IN y (matroid_span m (INSERT x s)) ∧ ¬IN y (matroid_span m s) ==> IN x (matroid_span m (INSERT y s))
  #|thm MATROID_SPAN_INC = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (matroid_set m) ∧ IN x s ==> IN x (matroid_span m s)
  #|thm SUBSET_MATROID_SPAN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> (SUBSET (matroid_span m s) (matroid_span m t) <=> SUBSET s (matroid_span m t))
  #|thm MATROID_SPAN_MINIMAL = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET t (matroid_set m) ∧ SUBSET s (matroid_span m t) ==> SUBSET (matroid_span m s) (matroid_span m t)
  #|thm MATROID_SPAN_SET = |- ∀ m : matroid('A), matroid_span m (matroid_set m) = matroid_set m
  #|thm MATROID_SPAN_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> (matroid_span m s = matroid_span m t <=> SUBSET s (matroid_span m t) ∧ SUBSET t (matroid_span m s))
  #|thm MATROID_SPAN_EQ_SET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_span m s = matroid_set m <=> SUBSET (matroid_set m) (matroid_span m s))
  #|thm MATROID_SPAN_SUBSET_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s t ∧ SUBSET t (matroid_set m) ==> (matroid_span m s = matroid_span m t <=> SUBSET t (matroid_span m s))
  #|thm MATROID_SPAN_INTER_SUBSET = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> SUBSET (matroid_span m (INTER s t)) (INTER (matroid_span m s) (matroid_span m t))
  #|thm MATROID_SPAN_UNION = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> matroid_span m (UNION s t) = matroid_span m (UNION (matroid_span m s) (matroid_span m t))
  #|thm MATROID_SPAN_UNION_LEFT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> matroid_span m (UNION s t) = matroid_span m (UNION (matroid_span m s) t)
  #|thm MATROID_SPAN_UNION_RIGHT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> matroid_span m (UNION s t) = matroid_span m (UNION s (matroid_span m t))
  #|thm MATROID_SPAN_UNION_SUBSET = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> SUBSET (UNION (matroid_span m s) (matroid_span m t)) (matroid_span m (UNION s t))
  #|thm MATROID_SPAN_EXCHANGE_DELETE = |- ∀ m : matroid('A), ∀ a b : 'A, ∀ s : 'A -> bool, SUBSET s (matroid_set m) ∧ IN b (matroid_set m) ∧ IN a (matroid_span m s) ∧ ¬IN a (matroid_span m (DELETE s b)) ==> IN b (matroid_span m (INSERT a (DELETE s b)))
  #|thm MATROID_SPAN_UNION_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> (matroid_span m (UNION s t) = matroid_span m t <=> SUBSET s (matroid_span m t))
  #|thm MATROID_SPAN_INSERT_EQ = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (matroid_set m) ∧ IN x (matroid_set m) ==> (matroid_span m (INSERT x s) = matroid_span m s <=> IN x (matroid_span m s))
  #|thm MATROID_SPAN_DELETE_EQ = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x s ∧ SUBSET s (matroid_set m) ==> (matroid_span m (DELETE s x) = matroid_span m s <=> IN x (matroid_span m (DELETE s x)))
  #|thm MATROID_SPAN_TRANS = |- ∀ m : matroid('A), ∀ x y : 'A, ∀ s : 'A -> bool, SUBSET s (matroid_set m) ∧ IN x (matroid_span m s) ∧ IN y (matroid_span m (INSERT x s)) ==> IN y (matroid_span m s)
  #|thm MATROID_SPAN_FINITARY_GEN = |- ∀ m : matroid('A), ∀ s k : 'A -> bool, SUBSET s (matroid_set m) ∧ FINITE k ∧ SUBSET k (matroid_span m s) ==> (∃ s' : 'A -> bool, FINITE s' ∧ SUBSET s' s ∧ SUBSET k (matroid_span m s'))
  #|thm MATROID_SPAN_FINITARY_MINIMAL = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (matroid_set m) ∧ IN x (matroid_span m s) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ IN x (matroid_span m t) ∧ (∀ t' : 'A -> bool, PSUBSET t' t ==> ¬IN x (matroid_span m t')))
  #|thm matroid_spanning = |- ∀ s : 'A -> bool, ∀ m : matroid('A), matroid_spanning m s <=> SUBSET s (matroid_set m) ∧ matroid_span m s = matroid_set m
  #|thm matroid_independent = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_independent m s <=> SUBSET s (matroid_set m) ∧ (∀ x : 'A, IN x s ==> ¬IN x (matroid_span m (DELETE s x)))
  #|thm matroid_basis = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_basis m s <=> matroid_spanning m s ∧ matroid_independent m s
  #|thm matroid_dependent = [m : matroid('A), s : 'A -> bool] |- matroid_dependent m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_independent m s
  #|thm MATROID_SPANNING_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_spanning m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_INDEPENDENT_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_independent m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_DEPENDENT_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_BASIS_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_basis m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_SPANNING_ALT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_spanning m s <=> SUBSET s (matroid_set m) ∧ SUBSET (matroid_set m) (matroid_span m s)
  #|thm MATROID_SPANNING_SET = |- ∀ m : matroid('A), matroid_spanning m (matroid_set m)
  #|thm MATROID_INDEPENDENT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_independent m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_dependent m s
  #|thm MATROID_DEPENDENT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s <=> SUBSET s (matroid_set m) ∧ (∃ x : 'A, IN x s ∧ IN x (matroid_span m (DELETE s x)))
  #|thm MATROID_INDEPENDENT_EMPTY = |- ∀ m : matroid('A), matroid_independent m EMPTY['A]
  #|thm MATROID_INDEPENDENT_MONO = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m t ∧ SUBSET s t ==> matroid_independent m s
  #|thm MATROID_INDEPENDENT_FINITARY = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_independent m s <=> SUBSET s (matroid_set m) ∧ (∀ t : 'A -> bool, FINITE t ∧ SUBSET t s ==> matroid_independent m t)
  #|thm MATROID_DEPENDENT_FINITARY = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s <=> SUBSET s (matroid_set m) ∧ (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ matroid_dependent m t)
  #|thm MATROID_INDEPENDENT_INSERT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ a : 'A, matroid_independent m (INSERT a s) <=> COND (IN a s) (matroid_independent m s) (IN a (matroid_set m) ∧ matroid_independent m s ∧ ¬IN a (matroid_span m s))
  #|thm MATROID_SPAN_PSUBSET_INDEPENDENT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, PSUBSET s t ∧ matroid_independent m t ==> PSUBSET (matroid_span m s) (matroid_span m t)
  #|thm MATROID_SPAN_PSUBSET_EXPLICIT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, PSUBSET s t ∧ matroid_independent m t ==> (∃ a : 'A, IN a t ∧ ¬IN a (matroid_span m s))
  #|thm MATROID_SPANNING_SUBSET_INDEPENDENT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET t s ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> s = t
  #|thm MATROID_SPANNING_PSUBSET_INDEPENDENT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, ¬(PSUBSET s t ∧ matroid_spanning m s ∧ matroid_independent m t)
  #|thm MATROID_MAXIMAL_INDEPENDENT_SUBSET_SPAN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s t ∧ SUBSET t (matroid_set m) ∧ matroid_independent m s ∧ (∀ s' : 'A -> bool, PSUBSET s s' ∧ SUBSET s' t ==> ¬matroid_independent m s') ==> matroid_span m s = matroid_span m t
  #|thm MATROID_BASIS_EQ_MAXIMAL_INDEPENDENT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_basis m s <=> matroid_independent m s ∧ (∀ s' : 'A -> bool, PSUBSET s s' ==> ¬matroid_independent m s')
  #|thm MATROID_BASIS_EQ_MINIMAL_SPANNING = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_basis m s <=> matroid_spanning m s ∧ (∀ s' : 'A -> bool, PSUBSET s' s ==> ¬matroid_spanning m s')
  #|thm MATROID_INDEPENDENT_CHAIN = |- ∀ m : matroid('A), ∀ c : ('A -> bool) -> bool, (∀ s : 'A -> bool, IN s c ==> matroid_independent m s) ∧ (∀ s t : 'A -> bool, IN s c ∧ IN t c ==> SUBSET s t ∨ SUBSET t s) ==> matroid_independent m (UNIONS c)
  #|thm MATROID_SPAN_CHAIN = |- ∀ m : matroid('A), ∀ c : ('A -> bool) -> bool, ¬(c = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s c ==> SUBSET s (matroid_set m)) ∧ (∀ s t : 'A -> bool, IN s c ∧ IN t c ==> SUBSET s t ∨ SUBSET t s) ==> matroid_span m (UNIONS c) = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ s : 'A -> bool, SETSPEC `GEN%PVAR%1` (IN s c) (matroid_span m s)))
  #|thm MATROID_INTERMEDIATE_SPAN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ SUBSET t (matroid_set m) ∧ SUBSET s (matroid_span m t) ==> (∃ b : 'A -> bool, SUBSET s b ∧ SUBSET b (UNION s t) ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m t)
  #|thm MATROID_INTERMEDIATE_BASIS = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ matroid_spanning m t ==> (∃ b : 'A -> bool, SUBSET s b ∧ SUBSET b (UNION s t) ∧ matroid_basis m b)
  #|thm MATROID_INDEPENDENT_EXTENDS_TO_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_independent m s ==> (∃ b : 'A -> bool, SUBSET s b ∧ matroid_basis m b)
  #|thm MATROID_BASIS_EXISTS = |- ∀ m : matroid('A), ∃ b : 'A -> bool, matroid_basis m b
  #|thm MATROID_SPANNING_CONTAINS_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_spanning m s ==> (∃ b : 'A -> bool, SUBSET b s ∧ matroid_basis m b)
  #|thm MATROID_SPAN_DEPENDENCE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x (matroid_set m) ∧ SUBSET s (matroid_set m) ==> (IN x (matroid_span m s) <=> IN x s ∨ (∃ t : 'A -> bool, SUBSET t s ∧ matroid_independent m t ∧ matroid_dependent m (INSERT x t)))
  #|thm MATROID_STEINITZ_EXCHANGE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET t (matroid_set m) ∧ FINITE s ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> (∃ t' : 'A -> bool, SUBSET t' t ∧ HAS_SIZE t' (CARD s) ∧ matroid_span m (UNION (DIFF t t') s) = matroid_span m t)
  #|thm MATROID_INDEPENDENT_CARD_LE_SPAN_FINITE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t (matroid_set m) ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> FINITE s ∧ CARD s <= CARD t
  #|thm MATROID_EQ_SPANS_FINITE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ matroid_independent m t ∧ matroid_span m s = matroid_span m t ==> (FINITE s <=> FINITE t)
  #|thm MATROID_EQ_SPANS_SIZE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, ∀ n : num, matroid_independent m s ∧ matroid_independent m t ∧ matroid_span m s = matroid_span m t ==> (HAS_SIZE s n <=> HAS_SIZE t n)
  #|thm MATROID_BASES_FINITE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_basis m s ∧ matroid_basis m t ==> (FINITE s <=> FINITE t)
  #|thm MATROID_BASES_SIZE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, ∀ n : num, matroid_basis m s ∧ matroid_basis m t ==> (HAS_SIZE s n <=> HAS_SIZE t n)
  #|thm MATROID_INDEPENDENT_CARD_LE_SPAN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET t (matroid_set m) ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> `<=_c` s t
  #|thm MATROID_INDEPENDENT_CARD_LE_SPANNING = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ matroid_spanning m t ==> `<=_c` s t
  #|thm MATROID_EQ_SPANS_CARD_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ matroid_independent m t ∧ matroid_span m s = matroid_span m t ==> `=_c` s t
  #|thm MATROID_BASES_CARD_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_basis m s ∧ matroid_basis m t ==> `=_c` s t
  #|thm MATROID_INDEPENDENT_SPANNING_FINITE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_independent m s ∧ matroid_spanning m t ∧ FINITE t ==> FINITE s
  #|thm MATROID_DEPENDENT_FINITARY_MINIMAL = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ matroid_dependent m t ∧ (∀ t' : 'A -> bool, PSUBSET t' t ==> matroid_independent m t'))
  #|thm MATROID_MINIMALLY_DEPENDENT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, (∀ t : 'A -> bool, PSUBSET t s ==> matroid_independent m t) ==> (matroid_dependent m s <=> ¬(s = EMPTY['A]) ∧ SUBSET s (matroid_set m) ∧ (∀ a : 'A, IN a s ==> IN a (matroid_span m (DELETE s a))))
  #|thm MATROID_MINIMALLY_DEPENDENT_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ matroid_dependent m t ∧ ¬(t = EMPTY['A]) ∧ (∀ a : 'A, IN a t ==> IN a (matroid_span m (DELETE t a))))
  #|thm matroid_subspace = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_subspace m s <=> SUBSET s (matroid_set m) ∧ matroid_span m s = s
  #|thm MATROID_SUBSPACE_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_subspace m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_SUBSPACE_SET = |- ∀ m : matroid('A), matroid_subspace m (matroid_set m)
  #|thm MATROID_SUBSPACE_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_subspace m (matroid_span m s)
  #|thm MATROID_SUBSPACE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_subspace m s <=> SUBSET s (matroid_set m) ∧ SUBSET (matroid_span m s) s
  #|thm MATROID_SUBSPACE_INTERS = |- ∀ m : matroid('A), ∀ f : ('A -> bool) -> bool, ¬(f = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s f ==> matroid_subspace m s) ==> matroid_subspace m (INTERS f)
  #|thm MATROID_SUBSPACE_INTER = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_subspace m s ∧ matroid_subspace m t ==> matroid_subspace m (INTER s t)
  #|thm MATROID_SPAN_INTER_SPANS = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ==> matroid_span m (INTER (matroid_span m s) (matroid_span m t)) = INTER (matroid_span m s) (matroid_span m t)
  #|thm MATROID_SUBSPACE_CHAIN = |- ∀ m : matroid('A), ∀ c : ('A -> bool) -> bool, ¬(c = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s c ==> matroid_subspace m s) ∧ (∀ s t : 'A -> bool, IN s c ∧ IN t c ==> SUBSET s t ∨ SUBSET t s) ==> matroid_subspace m (UNIONS c)
  #|thm MATROID_SPAN_SUBSPACE = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, SUBSET b s ∧ SUBSET s (matroid_span m b) ∧ matroid_subspace m s ==> matroid_span m b = s
  #|thm MATROID_SPAN_EQ_SELF = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_span m s = s <=> matroid_subspace m s)
  #|thm MATROID_SPAN_OF_SUBSPACE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_subspace m s ==> matroid_span m s = s
  #|thm MATROID_SPAN_SUBSET_SUBSPACE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s t ∧ matroid_subspace m t ==> SUBSET (matroid_span m s) t
  #|thm submatroid = |- ∀ s : 'A -> bool, ∀ m : matroid('A), submatroid m s = matroid (matroid_span m (INTER (matroid_set m) s), matroid_span m)
  #|thm SUBMATROID_GEN = |- (∀ m : matroid('A), ∀ s : 'A -> bool, matroid_set (submatroid m s) = matroid_span m (INTER (matroid_set m) s)) ∧ (∀ m : matroid('A), ∀ s : 'A -> bool, matroid_span (submatroid m s) = matroid_span m)
  #|thm SUBMATROID = |- (∀ m : matroid('A), ∀ s : 'A -> bool, matroid_subspace m s ==> matroid_set (submatroid m s) = s) ∧ (∀ m : matroid('A), ∀ s : 'A -> bool, matroid_span (submatroid m s) = matroid_span m)
  #|thm SUBMATROID_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> submatroid m (matroid_span m s) = submatroid m s
  #|thm SUBMATROID_SUBSET = |- (∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_set (submatroid m s) = matroid_span m s) ∧ (∀ m : matroid('A), ∀ s : 'A -> bool, matroid_span (submatroid m s) = matroid_span m)
  #|thm SUBMATROID_SET = |- ∀ m : matroid('A), submatroid m (matroid_set m) = m
  #|thm MATROID_INDEPENDENT_SUBMATROID = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_independent (submatroid m s) b <=> SUBSET b (matroid_span m s) ∧ matroid_independent m b)
  #|thm MATROID_SPANNING_SUBMATROID = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_spanning (submatroid m s) b <=> SUBSET b (matroid_span m s) ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_SPANNING_SUBMATROID_SELF = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_spanning (submatroid m s) s
  #|thm MATROID_BASIS_SUBMATROID = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_basis (submatroid m s) b <=> SUBSET b (matroid_span m s) ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_SUBSET_CONTAINS_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> (∃ b : 'A -> bool, SUBSET b s ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_STEINITZ_EXCHANGE_FINITE = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t (matroid_set m) ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> (∃ t' : 'A -> bool, HAS_SIZE t' (CARD t) ∧ SUBSET s t' ∧ SUBSET t' (UNION s t) ∧ matroid_span m t' = matroid_span m t)
  #|thm MATROID_STEINITZ_EXCHANGE_ALT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, FINITE t ∧ SUBSET t (matroid_set m) ∧ matroid_independent m s ∧ SUBSET s (matroid_span m t) ==> (∃ t' : 'A -> bool, SUBSET t' t ∧ CARD t' + CARD s = CARD t ∧ matroid_span m (UNION s t') = matroid_span m t)
  #|thm matroid_finite_dimensional = [m : matroid('A)] |- matroid_finite_dimensional m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_spanning m b)
  #|thm matroid_dimension = [m : matroid('A)] |- matroid_dimension m = `@` (λ n : num, ∀ b : 'A -> bool, matroid_basis m b ==> HAS_SIZE b n)
  #|thm matroid_finite_dim = [m : matroid('A), s : 'A -> bool] |- matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dimensional (submatroid m s)
  #|thm matroid_dim = [m : matroid('A), s : 'A -> bool] |- matroid_dim m s = matroid_dimension (submatroid m s)
  #|thm MATROID_FINITE_DIM_IMP_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s ==> SUBSET s (matroid_set m)
  #|thm MATROID_FINITE_DIM_SET = |- ∀ m : matroid('A), matroid_finite_dim m (matroid_set m) <=> matroid_finite_dimensional m
  #|thm MATROID_DIM_SET = |- ∀ m : matroid('A), matroid_dim m (matroid_set m) = matroid_dimension m
  #|thm MATROID_FINITE_DIM_SPAN_EQ = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dim m (matroid_span m s)
  #|thm MATROID_FINITE_DIM_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> (matroid_finite_dim m (matroid_span m s) <=> matroid_finite_dim m s)
  #|thm MATROID_DIM_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_dim m (matroid_span m s) = matroid_dim m s
  #|thm MATROID_FINITE_DIMENSIONAL = |- ∀ m : matroid('A), matroid_finite_dimensional m <=> (∃ b : 'A -> bool, FINITE b ∧ SUBSET b (matroid_set m) ∧ SUBSET (matroid_set m) (matroid_span m b))
  #|thm MATROID_FINITE_DIMENSIONAL_BASIS = |- ∀ m : matroid('A), matroid_finite_dimensional m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_basis m b)
  #|thm MATROID_FINITE_DIMENSIONAL_CONTAINS_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dimensional m ∧ matroid_spanning m s ==> (∃ b : 'A -> bool, FINITE b ∧ SUBSET b s ∧ matroid_basis m b)
  #|thm MATROID_FINITE_DIMENSIONAL_ANY = |- ∀ m : matroid('A), ∀ b : 'A -> bool, matroid_basis m b ==> (matroid_finite_dimensional m <=> FINITE b)
  #|thm MATROID_FINITE_DIM = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> (∃ b : 'A -> bool, FINITE b ∧ SUBSET b (matroid_set m) ∧ SUBSET s (matroid_span m b))
  #|thm MATROID_FINITE_DIM_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ (∃ b : 'A -> bool, FINITE b ∧ SUBSET b s ∧ SUBSET s (matroid_span m b))
  #|thm MATROID_FINITE_DIM_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ (∃ b : 'A -> bool, FINITE b ∧ SUBSET b s ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_FINITE_DIMENSIONAL_DIM = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dimensional m ∧ SUBSET s (matroid_set m) ==> matroid_finite_dim m s
  #|thm FINITE_IMP_MATROID_FINITE_DIM = |- ∀ m : matroid('A), ∀ s : 'A -> bool, FINITE s ∧ SUBSET s (matroid_set m) ==> matroid_finite_dim m s
  #|thm MATROID_FINITE_DIM_FINITE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, FINITE s ==> (matroid_finite_dim m s <=> SUBSET s (matroid_set m))
  #|thm MATROID_FINITE_DIM_EMPTY = |- ∀ m : matroid('A), matroid_finite_dim m EMPTY['A]
  #|thm MATROID_FINITE_DIM_MONO = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_finite_dim m t ∧ SUBSET s t ==> matroid_finite_dim m s
  #|thm MATROID_FINITE_DIM_UNION = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_finite_dim m (UNION s t) <=> matroid_finite_dim m s ∧ matroid_finite_dim m t
  #|thm MATROID_FINITE_DIM_INSERT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, matroid_finite_dim m (INSERT x s) <=> IN x (matroid_set m) ∧ matroid_finite_dim m s
  #|thm MATROID_DIMENSION_ALT = |- ∀ m : matroid('A), matroid_dimension m = `@` (λ n : num, ∃ b : 'A -> bool, matroid_basis m b ∧ HAS_SIZE b n)
  #|thm MATROID_DIM_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_dim m s = `@` (λ n : num, ∃ b : 'A -> bool, SUBSET b s ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s ∧ HAS_SIZE b n)
  #|thm MATROID_DIM_ALT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ==> matroid_dim m s = `@` (λ n : num, ∃ b : 'A -> bool, SUBSET b s ∧ matroid_independent m b ∧ SUBSET s (matroid_span m b) ∧ HAS_SIZE b n)
  #|thm MATROID_DIMENSION_UNIQUE = |- ∀ m : matroid('A), ∀ b : 'A -> bool, ∀ n : num, matroid_basis m b ∧ HAS_SIZE b n ==> matroid_dimension m = n
  #|thm MATROID_DIMENSION_EQ_CARD = |- ∀ m : matroid('A), ∀ b : 'A -> bool, matroid_basis m b ∧ FINITE b ==> matroid_dimension m = CARD b
  #|thm MATROID_DIM_UNIQUE_ALT = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, ∀ n : num, SUBSET s (matroid_set m) ∧ SUBSET b (matroid_set m) ∧ HAS_SIZE b n ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s ==> matroid_dim m s = n
  #|thm MATROID_DIM_UNIQUE = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, ∀ n : num, SUBSET b s ∧ HAS_SIZE b n ∧ matroid_independent m b ∧ SUBSET s (matroid_span m b) ==> matroid_dim m s = n
  #|thm MATROID_SPAN_DIM_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET t (matroid_set m) ∧ matroid_span m s = matroid_span m t ==> matroid_dim m s = matroid_dim m t
  #|thm MATROID_SPAN_INSERT_REFL = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (matroid_set m) ∧ IN x (matroid_span m s) ==> matroid_span m (INSERT x s) = matroid_span m s
  #|thm MATROID_BASIS_EXISTS_DIMENSION = |- ∀ m : matroid('A), matroid_finite_dimensional m <=> (∃ b : 'A -> bool, HAS_SIZE b (matroid_dimension m) ∧ matroid_basis m b)
  #|thm MATROID_BASIS_EXISTS_DIM = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ (∃ b : 'A -> bool, HAS_SIZE b (matroid_dim m s) ∧ SUBSET b (matroid_span m s) ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_CONTAINS_BASIS_DIM = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ (∃ b : 'A -> bool, HAS_SIZE b (matroid_dim m s) ∧ SUBSET b s ∧ matroid_independent m b ∧ matroid_span m b = matroid_span m s)
  #|thm MATROID_DIM_EQ_CARD_GEN = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, SUBSET b s ∧ FINITE b ∧ matroid_independent m b ∧ SUBSET s (matroid_span m b) ==> matroid_dim m s = CARD b
  #|thm MATROID_DIM_EQ_CARD = |- ∀ m : matroid('A), ∀ b : 'A -> bool, FINITE b ∧ matroid_independent m b ==> matroid_dim m b = CARD b
  #|thm MATROID_DIMENSION_LE = |- ∀ m : matroid('A), ∀ b : 'A -> bool, ∀ n : num, SUBSET b (matroid_set m) ∧ SUBSET (matroid_set m) (matroid_span m b) ∧ FINITE b ∧ CARD b <= n ==> matroid_dimension m <= n
  #|thm MATROID_DIMENSION_FINITE_LE = |- ∀ m : matroid('A), ∀ b : 'A -> bool, ∀ n : num, SUBSET b (matroid_set m) ∧ SUBSET (matroid_set m) (matroid_span m b) ∧ FINITE b ∧ CARD b <= n ==> matroid_finite_dimensional m ∧ matroid_dimension m <= n
  #|thm MATROID_DIM_LE = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, ∀ n : num, FINITE b ∧ CARD b <= n ∧ SUBSET b (matroid_set m) ∧ SUBSET s (matroid_span m b) ==> matroid_dim m s <= n
  #|thm MATROID_DIM_FINITE_LE = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, ∀ n : num, FINITE b ∧ CARD b <= n ∧ SUBSET b (matroid_set m) ∧ SUBSET s (matroid_span m b) ==> matroid_finite_dim m s ∧ matroid_dim m s <= n
  #|thm MATROID_DIM_LE_CARD_GEN = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, FINITE b ∧ SUBSET b (matroid_set m) ∧ SUBSET s (matroid_span m b) ==> matroid_dim m s <= CARD b
  #|thm MATROID_DIM_LE_CARD = |- ∀ m : matroid('A), ∀ s : 'A -> bool, FINITE s ∧ SUBSET s (matroid_set m) ==> matroid_dim m s <= CARD s
  #|thm MATROID_DIMENSION_GE_FINITE_CARD = |- ∀ m : matroid('A), ∀ b : 'A -> bool, matroid_finite_dimensional m ∧ matroid_independent m b ==> FINITE b ∧ CARD b <= matroid_dimension m
  #|thm MATROID_DIMENSION_GE = |- ∀ m : matroid('A), ∀ b : 'A -> bool, ∀ n : num, matroid_finite_dimensional m ∧ matroid_independent m b ∧ n <= CARD b ==> n <= matroid_dimension m
  #|thm MATROID_DIMENSION_GE_CARD = |- ∀ m : matroid('A), ∀ b : 'A -> bool, matroid_finite_dimensional m ∧ matroid_independent m b ==> CARD b <= matroid_dimension m
  #|thm MATROID_DIM_GE_FINITE_CARD = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, matroid_finite_dim m s ∧ matroid_independent m b ∧ SUBSET b s ==> FINITE b ∧ CARD b <= matroid_dim m s
  #|thm MATROID_DIM_GE = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, ∀ n : num, matroid_finite_dim m s ∧ matroid_independent m b ∧ SUBSET b s ∧ n <= CARD b ==> n <= matroid_dim m s
  #|thm MATROID_DIM_GE_CARD_GEN = |- ∀ m : matroid('A), ∀ s b : 'A -> bool, matroid_finite_dim m s ∧ matroid_independent m b ∧ SUBSET b s ==> CARD b <= matroid_dim m s
  #|thm MATROID_DIM_GE_CARD = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s ∧ matroid_independent m s ==> CARD s <= matroid_dim m s
  #|thm FINITE_IMP_MATROID_FINITE_DIM_SPAN = |- ∀ m : matroid('A), ∀ s : 'A -> bool, FINITE s ∧ SUBSET s (matroid_set m) ==> matroid_finite_dim m (matroid_span m s)
  #|thm MATROID_INDEPENDENT_IMP_FINITE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s ∧ matroid_independent m s ==> FINITE s
  #|thm MATROID_DIM_EQ_FINITE_CARD_EQ = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ∧ FINITE s ∧ matroid_dim m s = CARD s <=> matroid_finite_dim m s ∧ matroid_independent m s
  #|thm MATROID_DIM_GE_FINITE_CARD_EQ = |- ∀ m : matroid('A), ∀ s : 'A -> bool, SUBSET s (matroid_set m) ∧ FINITE s ∧ CARD s <= matroid_dim m s <=> matroid_finite_dim m s ∧ matroid_independent m s
  #|thm MATROID_DIM_EMPTY = |- ∀ m : matroid('A), matroid_dim m EMPTY['A] = 0
  #|thm MATROID_DIM_INSERT = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ x : 'A, matroid_finite_dim m s ∧ IN x (matroid_set m) ==> matroid_dim m (INSERT x s) = COND (IN x (matroid_span m s)) (matroid_dim m s) (matroid_dim m s + 1)
  #|thm MATROID_DIM_SUBSET = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s t ∧ matroid_finite_dim m t ==> matroid_dim m s <= matroid_dim m t
  #|thm MATROID_DIM_SUBSET_ALT = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_span m t) ∧ matroid_finite_dim m t ==> matroid_dim m s <= matroid_dim m t
  #|thm MATROID_DIM_SPAN_SUBSET = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ SUBSET (matroid_span m s) (matroid_span m t) ∧ matroid_finite_dim m t ==> matroid_dim m s <= matroid_dim m t
  #|thm MATROID_DIM_SPAN_PSUBSET = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ PSUBSET (matroid_span m s) (matroid_span m t) ∧ matroid_finite_dim m t ==> matroid_dim m s < matroid_dim m t
  #|thm MATROID_DIM_SPAN_EQ_GEN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ matroid_finite_dim m t ∧ SUBSET (matroid_span m s) (matroid_span m t) ∧ matroid_dim m t <= matroid_dim m s ==> matroid_span m s = matroid_span m t
  #|thm MATROID_DIM_SPAN_EQ = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, SUBSET s (matroid_set m) ∧ matroid_finite_dim m t ∧ SUBSET (matroid_span m s) (matroid_span m t) ∧ matroid_dim m s = matroid_dim m t ==> matroid_span m s = matroid_span m t
  #|thm MATROID_DIM_EQ_SPAN = |- ∀ m : matroid('A), ∀ s t : 'A -> bool, matroid_finite_dim m t ∧ SUBSET s t ∧ matroid_dim m t <= matroid_dim m s ==> matroid_span m s = matroid_span m t
  #|thm MATROID_CHOOSE_SUBSET = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ n : num, SUBSET s (matroid_set m) ∧ (matroid_finite_dim m s ==> n <= matroid_dim m s) ==> (∃ t : 'A -> bool, SUBSET t s ∧ matroid_independent m t ∧ HAS_SIZE t n)
  #|thm MATROID_CHOOSE_SUBSPACE = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ n : num, SUBSET s (matroid_set m) ∧ (matroid_finite_dim m s ==> n <= matroid_dim m s) ==> (∃ t : 'A -> bool, matroid_subspace m t ∧ SUBSET t (matroid_span m s) ∧ matroid_finite_dim m t ∧ matroid_dim m t = n)
  #|thm MATROID_LOWDIM_EXPAND_BASIS = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ n : num, matroid_finite_dim m s ∧ matroid_dim m s <= n ∧ (matroid_finite_dimensional m ==> n <= matroid_dimension m) ==> (∃ b : 'A -> bool, HAS_SIZE b n ∧ matroid_independent m b ∧ SUBSET (matroid_span m s) (matroid_span m b))
  #|thm MATROID_LOWDIM_EXPAND_DIMENSION = |- ∀ m : matroid('A), ∀ s : 'A -> bool, ∀ n : num, matroid_finite_dim m s ∧ matroid_dim m s <= n ∧ (matroid_finite_dimensional m ==> n <= matroid_dimension m) ==> (∃ t : 'A -> bool, matroid_finite_dim m t ∧ matroid_dim m t = n ∧ SUBSET (matroid_span m s) (matroid_span m t))
  #|
  #|state pair_def matroid_set
  #|state pair_def matroid_span
  #|state pair_def matroid_spanning
  #|state pair_def matroid_independent
  #|state pair_def matroid_basis
  #|state pair_def (|- matroid_dependent['A] = `@` (λ matroid_dependent : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> matroid('A) -> ('A -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent _v1 m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_independent m s) (109, 97, 116, 114, 111, 105, 100, 95, 100, 101, 112, 101, 110, 100, 101, 110, 116))
  #|state pair_def matroid_dependent
  #|state pair_def matroid_subspace
  #|state pair_def submatroid
  #|state pair_def (|- matroid_finite_dimensional['A] = `@` (λ matroid_finite_dimensional : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))) -> matroid('A) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))))))))))), ∀ m : matroid('A), matroid_finite_dimensional _v1 m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_spanning m b)) (109, 97, 116, 114, 111, 105, 100, 95, 102, 105, 110, 105, 116, 101, 95, 100, 105, 109, 101, 110, 115, 105, 111, 110, 97, 108))
  #|state pair_def matroid_finite_dimensional
  #|state pair_def (|- matroid_dimension['A] = `@` (λ matroid_dimension : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> matroid('A) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), ∀ m : matroid('A), matroid_dimension _v1 m = `@` (λ n : num, ∀ b : 'A -> bool, matroid_basis m b ==> HAS_SIZE b n)) (109, 97, 116, 114, 111, 105, 100, 95, 100, 105, 109, 101, 110, 115, 105, 111, 110))
  #|state pair_def matroid_dimension
  #|state pair_def (|- matroid_finite_dim['A] = `@` (λ matroid_finite_dim : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))) -> matroid('A) -> ('A -> bool) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim _v1 m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dimensional (submatroid m s)) (109, 97, 116, 114, 111, 105, 100, 95, 102, 105, 110, 105, 116, 101, 95, 100, 105, 109))
  #|state pair_def matroid_finite_dim
  #|state pair_def (|- matroid_dim['A] = `@` (λ matroid_dim : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> matroid('A) -> ('A -> bool) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dim _v1 m s = matroid_dimension (submatroid m s)) (109, 97, 116, 114, 111, 105, 100, 95, 100, 105, 109))
  #|state pair_def matroid_dim
  #|state spec ["matroid_dependent"] (|- ∃ matroid_dependent : matroid('A) -> ('A -> bool) -> bool, ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_independent m s) => (|- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dependent m s <=> SUBSET s (matroid_set m) ∧ ¬matroid_independent m s)
  #|state spec ["matroid_finite_dimensional"] (|- ∃ matroid_finite_dimensional : matroid('A) -> bool, ∀ m : matroid('A), matroid_finite_dimensional m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_spanning m b)) => (|- ∀ m : matroid('A), matroid_finite_dimensional m <=> (∃ b : 'A -> bool, FINITE b ∧ matroid_spanning m b))
  #|state spec ["matroid_dimension"] (|- ∃ matroid_dimension : matroid('A) -> num, ∀ m : matroid('A), matroid_dimension m = `@` (λ n : num, ∀ b : 'A -> bool, matroid_basis m b ==> HAS_SIZE b n)) => (|- ∀ m : matroid('A), matroid_dimension m = `@` (λ n : num, ∀ b : 'A -> bool, matroid_basis m b ==> HAS_SIZE b n))
  #|state spec ["matroid_finite_dim"] (|- ∃ matroid_finite_dim : matroid('A) -> ('A -> bool) -> bool, ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dimensional (submatroid m s)) => (|- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_finite_dim m s <=> SUBSET s (matroid_set m) ∧ matroid_finite_dimensional (submatroid m s))
  #|state spec ["matroid_dim"] (|- ∃ matroid_dim : matroid('A) -> ('A -> bool) -> num, ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dim m s = matroid_dimension (submatroid m s)) => (|- ∀ m : matroid('A), ∀ s : 'A -> bool, matroid_dim m s = matroid_dimension (submatroid m s))
  #|state tydef ("matroid", "matroid", "dest_matroid") (|- ∃ m : prod('A -> bool, ('A -> bool) -> 'A -> bool), (∀ s : 'A -> bool, SUBSET s (FST m) ==> SUBSET (SND m s) (FST m)) ∧ (∀ s : 'A -> bool, SUBSET s (FST m) ==> SUBSET s (SND m s)) ∧ (∀ s t : 'A -> bool, SUBSET s t ∧ SUBSET t (FST m) ==> SUBSET (SND m s) (SND m t)) ∧ (∀ s : 'A -> bool, SUBSET s (FST m) ==> SND m (SND m s) = SND m s) ∧ (∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (FST m) ∧ IN x (SND m s) ==> (∃ s' : 'A -> bool, FINITE s' ∧ SUBSET s' s ∧ IN x (SND m s'))) ∧ (∀ s : 'A -> bool, ∀ x y : 'A, SUBSET s (FST m) ∧ IN x (FST m) ∧ IN y (SND m (INSERT x s)) ∧ ¬IN y (SND m s) ==> IN x (SND m (INSERT y s)))) matroid_tybij

///|
fn init {
  @theory.register_interface("Library/matroids", theory_interface)
}
