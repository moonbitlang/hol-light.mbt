// Checked-in human-readable theory interface for Library/ringtheory.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/ringtheory`.

///|
pub let theory_interface : String =
  #|theory "Library/ringtheory"
  #|
  #|type ring/1
  #|
  #|const ring : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))) -> ring('A)
  #|const ring_operations : ring('A) -> prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))
  #|const ring_carrier : ring('A) -> 'A -> bool
  #|const ring_0 : ring('A) -> 'A
  #|const ring_1 : ring('A) -> 'A
  #|const ring_neg : ring('A) -> 'A -> 'A
  #|const ring_add : ring('A) -> 'A -> 'A -> 'A
  #|const ring_mul : ring('A) -> 'A -> 'A -> 'A
  #|const ring_sub : ring('?1) -> '?1 -> '?1 -> '?1
  #|const trivial_ring : ring('?1) -> bool
  #|const singleton_ring : 'A -> ring('A)
  #|const ring_of_num : ring('A) -> num -> 'A
  #|const ring_of_int : ring('A) -> int -> 'A
  #|const ring_char : ring('A) -> num
  #|const ring_pow : ring('?1) -> '?1 -> num -> '?1
  #|const ring_sum : ring('A) -> ('K -> bool) -> ('K -> 'A) -> 'A
  #|const ring_product : ring('A) -> ('K -> bool) -> ('K -> 'A) -> 'A
  #|const ring_divides : ring('A) -> 'A -> 'A -> bool
  #|const ring_zerodivisor : ring('A) -> 'A -> bool
  #|const ring_regular : ring('A) -> 'A -> bool
  #|const ring_nilpotent : ring('A) -> 'A -> bool
  #|const ring_unit : ring('A) -> 'A -> bool
  #|const ring_associates : ring('A) -> 'A -> 'A -> bool
  #|const ring_coprime : ring('A) -> prod('A, 'A) -> bool
  #|const ring_inv : ring('A) -> 'A -> 'A
  #|const ring_div : ring('A) -> 'A -> 'A -> 'A
  #|const subring_of : ('A -> bool) -> ring('A) -> bool
  #|const subring_generated : ring('A) -> ('A -> bool) -> ring('A)
  #|const ring_ideal : ring('A) -> ('A -> bool) -> bool
  #|const ring_setneg : ring('A) -> ('A -> bool) -> 'A -> bool
  #|const ring_setadd : ring('A) -> ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const ring_setmul : ring('A) -> ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const ideal_generated : ring('A) -> ('A -> bool) -> 'A -> bool
  #|const integral_domain : ring('A) -> bool
  #|const field : ring('A) -> bool
  #|const ring_homomorphism : prod(ring('A), ring('B)) -> ('A -> 'B) -> bool
  #|const ring_monomorphism : prod(ring('A), ring('B)) -> ('A -> 'B) -> bool
  #|const ring_epimorphism : prod(ring('A), ring('B)) -> ('A -> 'B) -> bool
  #|const ring_endomorphism : ring('A) -> ('A -> 'A) -> bool
  #|const ring_isomorphisms : prod(ring('A), ring('B)) -> prod('A -> 'B, 'B -> 'A) -> bool
  #|const ring_isomorphism : prod(ring('A), ring('B)) -> ('A -> 'B) -> bool
  #|const ring_automorphism : ring('A) -> ('A -> 'A) -> bool
  #|const isomorphic_ring : ring('A) -> ring('B) -> bool
  #|const ring_kernel : prod(ring('A), ring('B)) -> ('A -> 'B) -> 'A -> bool
  #|const ring_image : prod(ring('A), ring('B)) -> ('A -> 'B) -> 'B -> bool
  #|const prod_ring : ring('A) -> ring('B) -> ring(prod('A, 'B))
  #|const product_ring : ('K -> bool) -> ('K -> ring('A)) -> ring('K -> 'A)
  #|const ring_coset : ring('A) -> ('A -> bool) -> 'A -> 'A -> bool
  #|const quotient_ring : ring('A) -> ('A -> bool) -> ring('A -> bool)
  #|const ring_prime : ring('A) -> 'A -> bool
  #|const ring_irreducible : ring('A) -> 'A -> bool
  #|const ring_squarefree : ring('A) -> 'A -> bool
  #|const ring_multsys : ring('A) -> ('A -> bool) -> bool
  #|const ring_localequiv : ring('?1) -> ('?1 -> bool) -> prod('?1, '?1) -> prod('?1, '?1) -> bool
  #|const ring_localization : ring('A) -> ('A -> bool) -> ring(prod('A, 'A) -> bool)
  #|const ring_fractionate : ring('A) -> ('A -> bool) -> 'A -> prod('A, 'A) -> bool
  #|const fraction_ring : ring('A) -> ring(prod('A, 'A) -> bool)
  #|const proper_ideal : ring('A) -> ('A -> bool) -> bool
  #|const principal_ideal : ring('A) -> ('A -> bool) -> bool
  #|const finitely_generated_ideal : ring('A) -> ('A -> bool) -> bool
  #|const prime_ideal : ring('A) -> ('A -> bool) -> bool
  #|const maximal_ideal : ring('A) -> ('A -> bool) -> bool
  #|const PID : ring('A) -> bool
  #|const noetherian_ring : ring('A) -> bool
  #|const radical : ring('A) -> ('A -> bool) -> 'A -> bool
  #|const UFD : ring('A) -> bool
  #|const euclidean_ring : ring('A) -> bool
  #|const ring_gcd : ring('A) -> prod('A, 'A) -> 'A
  #|const bezout_ring : ring('A) -> bool
  #|const boolean_ring : ring('A) -> bool
  #|const local_ring : ring('A) -> bool
  #|const vnregular_ring : ring('A) -> bool
  #|const bool_ring : ring(bool)
  #|const integer_ring : ring(int)
  #|const integer_mod_ring : num -> ring(int)
  #|const real_ring : ring(real)
  #|const monomial_1 : 'V -> num
  #|const monomial_mul : ('V -> num) -> ('V -> num) -> 'V -> num
  #|const monomial_div : ('V -> num) -> ('V -> num) -> 'V -> num
  #|const monomial_restrict : ('V -> bool) -> ('V -> num) -> 'V -> num
  #|const monomial_divides : ('V -> num) -> ('V -> num) -> bool
  #|const monomial_var : 'V -> 'V -> num
  #|const monomial_vars : ('V -> num) -> 'V -> bool
  #|const monomial_deg : ('V -> num) -> num
  #|const monomial : ('V -> bool) -> ('V -> num) -> bool
  #|const ring_powerseries : ring('?1) -> (('?2 -> num) -> '?1) -> bool
  #|const ring_polynomial : ring('?1) -> (('?2 -> num) -> '?1) -> bool
  #|const poly_vars : ring('?1) -> (('?2 -> num) -> '?1) -> '?2 -> bool
  #|const poly_const : ring('A) -> 'A -> ('V -> num) -> 'A
  #|const poly_0 : ring('A) -> ('?1 -> num) -> 'A
  #|const poly_1 : ring('A) -> ('?1 -> num) -> 'A
  #|const poly_neg : ring('A) -> (('V -> num) -> 'A) -> ('V -> num) -> 'A
  #|const poly_add : ring('A) -> (('V -> num) -> 'A) -> (('V -> num) -> 'A) -> ('V -> num) -> 'A
  #|const poly_sub : ring('A) -> (('V -> num) -> 'A) -> (('V -> num) -> 'A) -> ('V -> num) -> 'A
  #|const poly_mul : ring('A) -> (('V -> num) -> 'A) -> (('V -> num) -> 'A) -> ('V -> num) -> 'A
  #|const poly_var : ring('A) -> 'V -> ('V -> num) -> 'A
  #|const powser_ring : ring('A) -> ('V -> bool) -> ring(('V -> num) -> 'A)
  #|const poly_ring : ring('A) -> ('V -> bool) -> ring(('V -> num) -> 'A)
  #|const poly_pow : ring('A) -> (('V -> num) -> 'A) -> num -> ('V -> num) -> 'A
  #|const poly_extend : prod(ring('A), ring('B)) -> ('A -> 'B) -> ('V -> 'B) -> (('V -> num) -> 'A) -> 'B
  #|const poly_reindex : ring('R) -> (('Y -> num) -> 'R) -> ('X -> 'Y) -> ('X -> bool) -> ('Y -> bool) -> ('X -> num) -> 'R
  #|const monomial_le : ('V -> 'V -> bool) -> ('V -> num) -> ('V -> num) -> bool
  #|const monomial_lt : ('V -> 'V -> bool) -> ('V -> num) -> ('V -> num) -> bool
  #|const coeff : num -> ((`1` -> num) -> 'A) -> 'A
  #|const poly_deg : ring('A) -> (('V -> num) -> 'A) -> num
  #|const poly_evaluate : ring('A) -> (('V -> num) -> 'A) -> ('V -> 'A) -> 'A
  #|const poly_eval : ring('A) -> ((`1` -> num) -> 'A) -> 'A -> 'A
  #|const poly_div : ring('A) -> ((`1` -> num) -> 'A) -> ((`1` -> num) -> 'A) -> (`1` -> num) -> 'A
  #|const poly_rem : ring('A) -> ((`1` -> num) -> 'A) -> ((`1` -> num) -> 'A) -> (`1` -> num) -> 'A
  #|const monic : ring('A) -> ((`1` -> num) -> 'A) -> bool
  #|const poly_recip : ring('A) -> ((`1` -> num) -> 'A) -> (`1` -> num) -> 'A
  #|const poly_deriv : ring('A) -> ((`1` -> num) -> 'A) -> (`1` -> num) -> 'A
  #|const ring_order : ring('A) -> 'A -> num
  #|
  #|def ring_carrier['A] = (λ r : ring('A), FST (ring_operations r))
  #|def ring_0['A] = (λ r : ring('A), FST (SND (ring_operations r)))
  #|def ring_1['A] = (λ r : ring('A), FST (SND (SND (ring_operations r))))
  #|def ring_neg['A] = (λ r : ring('A), FST (SND (SND (SND (ring_operations r)))))
  #|def ring_add['A] = (λ r : ring('A), FST (SND (SND (SND (SND (ring_operations r))))))
  #|def ring_mul['A] = (λ r : ring('A), SND (SND (SND (SND (SND (ring_operations r))))))
  #|def ring_sub['?1] = (λ _v1 : ring('?1), λ _v2 _v3 : '?1, ring_add _v1 _v2 (ring_neg _v1 _v3))
  #|def trivial_ring['?1] = (λ _v1 : ring('?1), ring_carrier _v1 = INSERT (ring_0 _v1) EMPTY['?1])
  #|def singleton_ring['A] = (λ _v1 : 'A, ring (INSERT _v1 EMPTY['A], _v1, _v1, λ x : 'A, _v1, λ x y : 'A, _v1, λ x y : 'A, _v1))
  #|def ring_of_num['A] = `@` (λ ring_of_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> ring('A) -> num -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ r : ring('A), ring_of_num _v1 r 0 = ring_0 r) ∧ (∀ n : num, ∀ r : ring('A), ring_of_num _v1 r (SUC n) = ring_add r (ring_of_num _v1 r n) (ring_1 r))) (114, 105, 110, 103, 95, 111, 102, 95, 110, 117, 109)
  #|def ring_of_int['A] = (λ _v1 : ring('A), λ _v2 : int, COND (int_le (int_of_num 0) _v2) (ring_of_num _v1 (num_of_int _v2)) (ring_neg _v1 (ring_of_num _v1 (num_of_int (int_neg _v2)))))
  #|def ring_char['A] = `@` (λ p : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ring('A) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ r : ring('A), ∀ n : num, ring_of_num r n = ring_0 r <=> num_divides (p _v1 r) n) (114, 105, 110, 103, 95, 99, 104, 97, 114)
  #|def ring_pow['?1] = `@` (λ ring_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> ring('?1) -> '?1 -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ x : '?1, ∀ r : ring('?1), ring_pow _v1 r x 0 = ring_1 r) ∧ (∀ r : ring('?1), ∀ x : '?1, ∀ n : num, ring_pow _v1 r x (SUC n) = ring_mul r x (ring_pow _v1 r x n))) (114, 105, 110, 103, 95, 112, 111, 119)
  #|def ring_sum['A, 'K] = (λ _v1 : ring('A), λ _v2 : 'K -> bool, λ _v3 : 'K -> 'A, iterate (λ x y : 'A, COND (IN x (ring_carrier _v1) ∧ IN y (ring_carrier _v1)) (ring_add _v1 x y) (COND (IN x (ring_carrier _v1)) y (COND (IN y (ring_carrier _v1)) x (`@` (λ z : 'A, ¬IN z (ring_carrier _v1)))))) (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x _v2 ∧ IN (_v3 x) (ring_carrier _v1)) x)) _v3)
  #|def ring_product['A, 'K] = (λ _v1 : ring('A), λ _v2 : 'K -> bool, λ _v3 : 'K -> 'A, iterate (λ x y : 'A, COND (IN x (ring_carrier _v1) ∧ IN y (ring_carrier _v1)) (ring_mul _v1 x y) (COND (IN x (ring_carrier _v1)) y (COND (IN y (ring_carrier _v1)) x (`@` (λ z : 'A, ¬IN z (ring_carrier _v1)))))) (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x _v2 ∧ IN (_v3 x) (ring_carrier _v1)) x)) _v3)
  #|def ring_divides['A] = (λ _v1 : ring('A), λ _v2 _v3 : 'A, IN _v2 (ring_carrier _v1) ∧ IN _v3 (ring_carrier _v1) ∧ (∃ x : 'A, IN x (ring_carrier _v1) ∧ _v3 = ring_mul _v1 _v2 x))
  #|def ring_zerodivisor['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ (∃ x : 'A, IN x (ring_carrier _v1) ∧ ¬(x = ring_0 _v1) ∧ ring_mul _v1 _v2 x = ring_0 _v1))
  #|def ring_regular['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ ¬ring_zerodivisor _v1 _v2)
  #|def ring_nilpotent['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ (∃ n : num, ¬(n = 0) ∧ ring_pow _v1 _v2 n = ring_0 _v1))
  #|def ring_unit['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ (∃ x : 'A, IN x (ring_carrier _v1) ∧ ring_mul _v1 _v2 x = ring_1 _v1))
  #|def ring_associates['A] = (λ _v1 : ring('A), λ _v2 _v3 : 'A, ring_divides _v1 _v2 _v3 ∧ ring_divides _v1 _v3 _v2)
  #|def ring_coprime['A] = (λ _v1 : ring('A), λ _v2 : prod('A, 'A), IN (FST _v2) (ring_carrier _v1) ∧ IN (SND _v2) (ring_carrier _v1) ∧ (∀ d : 'A, ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ==> ring_unit _v1 d))
  #|def ring_inv['A] = (λ _v1 : ring('A), λ _v2 : 'A, COND (ring_unit _v1 _v2) (`@` (λ x : 'A, IN x (ring_carrier _v1) ∧ ring_mul _v1 _v2 x = ring_1 _v1)) (ring_0 _v1))
  #|def ring_div['A] = (λ _v1 : ring('A), λ _v2 _v3 : 'A, ring_mul _v1 _v2 (ring_inv _v1 _v3))
  #|def subring_of['A] = (λ _v1 : 'A -> bool, λ _v2 : ring('A), SUBSET _v1 (ring_carrier _v2) ∧ IN (ring_0 _v2) _v1 ∧ IN (ring_1 _v2) _v1 ∧ (∀ x : 'A, IN x _v1 ==> IN (ring_neg _v2 x) _v1) ∧ (∀ x y : 'A, IN x _v1 ∧ IN y _v1 ==> IN (ring_add _v2 x y) _v1) ∧ (∀ x y : 'A, IN x _v1 ∧ IN y _v1 ==> IN (ring_mul _v2 x y) _v1))
  #|def subring_generated['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ring (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ h : 'A -> bool, SETSPEC `GEN%PVAR%1` (subring_of h _v1 ∧ SUBSET (INTER (ring_carrier _v1) _v2) h) h)), ring_0 _v1, ring_1 _v1, ring_neg _v1, ring_add _v1, ring_mul _v1))
  #|def ring_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, SUBSET _v2 (ring_carrier _v1) ∧ IN (ring_0 _v1) _v2 ∧ (∀ x : 'A, IN x _v2 ==> IN (ring_neg _v1 x) _v2) ∧ (∀ x y : 'A, IN x _v2 ∧ IN y _v2 ==> IN (ring_add _v1 x y) _v2) ∧ (∀ x y : 'A, IN x (ring_carrier _v1) ∧ IN y _v2 ==> IN (ring_mul _v1 x y) _v2))
  #|def ring_setneg['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x _v2) (ring_neg _v1 x)))
  #|def ring_setadd['A] = (λ _v1 : ring('A), λ _v2 _v3 : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x _v2 ∧ IN y _v3) (ring_add _v1 x y)))
  #|def ring_setmul['A] = (λ _v1 : ring('A), λ _v2 _v3 : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x _v2 ∧ IN y _v3) (ring_mul _v1 x y)))
  #|def ideal_generated['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (ring_ideal _v1 j ∧ SUBSET (INTER (ring_carrier _v1) _v2) j) j)))
  #|def integral_domain['A] = (λ _v1 : ring('A), ¬(ring_1 _v1 = ring_0 _v1) ∧ (∀ x y : 'A, IN x (ring_carrier _v1) ∧ IN y (ring_carrier _v1) ∧ ring_mul _v1 x y = ring_0 _v1 ==> x = ring_0 _v1 ∨ y = ring_0 _v1))
  #|def field['A] = (λ _v1 : ring('A), ¬(ring_1 _v1 = ring_0 _v1) ∧ (∀ x : 'A, IN x (ring_carrier _v1) ∧ ¬(x = ring_0 _v1) ==> (∃ y : 'A, IN y (ring_carrier _v1) ∧ ring_mul _v1 x y = ring_1 _v1)))
  #|def ring_homomorphism['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, SUBSET (IMAGE _v2 (ring_carrier (FST _v1))) (ring_carrier (SND _v1)) ∧ _v2 (ring_0 (FST _v1)) = ring_0 (SND _v1) ∧ _v2 (ring_1 (FST _v1)) = ring_1 (SND _v1) ∧ (∀ x : 'A, IN x (ring_carrier (FST _v1)) ==> _v2 (ring_neg (FST _v1) x) = ring_neg (SND _v1) (_v2 x)) ∧ (∀ x y : 'A, IN x (ring_carrier (FST _v1)) ∧ IN y (ring_carrier (FST _v1)) ==> _v2 (ring_add (FST _v1) x y) = ring_add (SND _v1) (_v2 x) (_v2 y)) ∧ (∀ x y : 'A, IN x (ring_carrier (FST _v1)) ∧ IN y (ring_carrier (FST _v1)) ==> _v2 (ring_mul (FST _v1) x y) = ring_mul (SND _v1) (_v2 x) (_v2 y)))
  #|def ring_monomorphism['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, ring_homomorphism (FST _v1, SND _v1) _v2 ∧ (∀ x y : 'A, IN x (ring_carrier (FST _v1)) ∧ IN y (ring_carrier (FST _v1)) ∧ _v2 x = _v2 y ==> x = y))
  #|def ring_epimorphism['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, ring_homomorphism (FST _v1, SND _v1) _v2 ∧ IMAGE _v2 (ring_carrier (FST _v1)) = ring_carrier (SND _v1))
  #|def ring_endomorphism['A] = (λ _v1 : ring('A), λ _v2 : 'A -> 'A, ring_homomorphism (_v1, _v1) _v2)
  #|def ring_isomorphisms['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : prod('A -> 'B, 'B -> 'A), ring_homomorphism (FST _v1, SND _v1) (FST _v2) ∧ ring_homomorphism (SND _v1, FST _v1) (SND _v2) ∧ (∀ x : 'A, IN x (ring_carrier (FST _v1)) ==> SND _v2 (FST _v2 x) = x) ∧ (∀ y : 'B, IN y (ring_carrier (SND _v1)) ==> FST _v2 (SND _v2 y) = y))
  #|def ring_isomorphism['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, ∃ g : 'B -> 'A, ring_isomorphisms (FST _v1, SND _v1) (_v2, g))
  #|def ring_automorphism['A] = (λ _v1 : ring('A), λ _v2 : 'A -> 'A, ring_isomorphism (_v1, _v1) _v2)
  #|def isomorphic_ring['A, 'B] = (λ _v1 : ring('A), λ _v2 : ring('B), ∃ f : 'A -> 'B, ring_isomorphism (_v1, _v2) f)
  #|def ring_kernel['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier (FST _v1)) ∧ _v2 x = ring_0 (SND _v1)) x))
  #|def ring_image['A, 'B] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, IMAGE _v2 (ring_carrier (FST _v1)))
  #|def prod_ring['A, 'B] = (λ _v1 : ring('A), λ _v2 : ring('B), ring (CROSS (ring_carrier _v1) (ring_carrier _v2), (ring_0 _v1, ring_0 _v2), (ring_1 _v1, ring_1 _v2), GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (ring_neg _v1 x, ring_neg _v2 x')), GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_add _v1 x y, ring_add _v2 x' y')))), GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_mul _v1 x y, ring_mul _v2 x' y'))))))
  #|def product_ring['K, 'A] = (λ _v1 : 'K -> bool, λ _v2 : 'K -> ring('A), ring (cartesian_product _v1 (λ i : 'K, ring_carrier (_v2 i)), RESTRICTION _v1 (λ i : 'K, ring_0 (_v2 i)), RESTRICTION _v1 (λ i : 'K, ring_1 (_v2 i)), λ x : 'K -> 'A, RESTRICTION _v1 (λ i : 'K, ring_neg (_v2 i) (x i)), λ x y : 'K -> 'A, RESTRICTION _v1 (λ i : 'K, ring_add (_v2 i) (x i) (y i)), λ x y : 'K -> 'A, RESTRICTION _v1 (λ i : 'K, ring_mul (_v2 i) (x i) (y i))))
  #|def ring_coset['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, λ a : 'A, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x _v2) (ring_add _v1 a x)))
  #|def quotient_ring['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ring (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier _v1)) (ring_coset _v1 _v2 a)), ring_coset _v1 _v2 (ring_0 _v1), ring_coset _v1 _v2 (ring_1 _v1), ring_setneg _v1, ring_setadd _v1, λ s t : 'A -> bool, ring_setadd _v1 (ring_setmul _v1 s t) _v2))
  #|def ring_prime['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ ¬(_v2 = ring_0 _v1) ∧ ¬ring_unit _v1 _v2 ∧ (∀ a b : 'A, IN a (ring_carrier _v1) ∧ IN b (ring_carrier _v1) ∧ ring_divides _v1 _v2 (ring_mul _v1 a b) ==> ring_divides _v1 _v2 a ∨ ring_divides _v1 _v2 b))
  #|def ring_irreducible['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ ¬(_v2 = ring_0 _v1) ∧ ¬ring_unit _v1 _v2 ∧ (∀ a b : 'A, IN a (ring_carrier _v1) ∧ IN b (ring_carrier _v1) ∧ ring_mul _v1 a b = _v2 ==> ring_unit _v1 a ∨ ring_unit _v1 b))
  #|def ring_squarefree['A] = (λ _v1 : ring('A), λ _v2 : 'A, IN _v2 (ring_carrier _v1) ∧ (∀ q : 'A, IN q (ring_carrier _v1) ∧ ring_divides _v1 (ring_pow _v1 q 2) _v2 ==> ring_unit _v1 q))
  #|def ring_multsys['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, SUBSET _v2 (ring_carrier _v1) ∧ IN (ring_1 _v1) _v2 ∧ (∀ x y : 'A, IN x _v2 ∧ IN y _v2 ==> IN (ring_mul _v1 x y) _v2))
  #|def ring_localequiv['?1] = (λ _v1 : ring('?1), λ _v2 : '?1 -> bool, λ _v3 _v4 : prod('?1, '?1), IN (FST _v3) (ring_carrier _v1) ∧ IN (FST _v4) (ring_carrier _v1) ∧ IN (SND _v3) _v2 ∧ IN (SND _v4) _v2 ∧ (∃ u : '?1, IN u _v2 ∧ ring_mul _v1 u (ring_sub _v1 (ring_mul _v1 (FST _v3) (SND _v4)) (ring_mul _v1 (FST _v4) (SND _v3))) = ring_0 _v1))
  #|def ring_localization['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ring (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier _v1) ∧ IN b _v2) (ring_localequiv _v1 _v2 (a, b))), ring_localequiv _v1 _v2 (ring_0 _v1, ring_1 _v1), ring_localequiv _v1 _v2 (ring_1 _v1, ring_1 _v1), `@` (λ f : (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a b : 'A, IN a (ring_carrier _v1) ∧ IN b _v2 ==> f (ring_localequiv _v1 _v2 (a, b)) = ring_localequiv _v1 _v2 (ring_neg _v1 a, b)), `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier _v1) ∧ IN b1 _v2 ∧ IN a2 (ring_carrier _v1) ∧ IN b2 _v2 ==> f (ring_localequiv _v1 _v2 (a1, b1)) (ring_localequiv _v1 _v2 (a2, b2)) = ring_localequiv _v1 _v2 (ring_add _v1 (ring_mul _v1 a1 b2) (ring_mul _v1 a2 b1), ring_mul _v1 b1 b2)), `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier _v1) ∧ IN b1 _v2 ∧ IN a2 (ring_carrier _v1) ∧ IN b2 _v2 ==> f (ring_localequiv _v1 _v2 (a1, b1)) (ring_localequiv _v1 _v2 (a2, b2)) = ring_localequiv _v1 _v2 (ring_mul _v1 a1 a2, ring_mul _v1 b1 b2))))
  #|def ring_fractionate['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, λ x : 'A, ring_localequiv _v1 _v2 (x, ring_1 _v1))
  #|def fraction_ring['A] = (λ _v1 : ring('A), ring_localization _v1 (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular _v1 a) a)))
  #|def proper_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ring_ideal _v1 _v2 ∧ PSUBSET _v2 (ring_carrier _v1))
  #|def principal_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ∃ a : 'A, IN a (ring_carrier _v1) ∧ ideal_generated _v1 (INSERT a EMPTY['A]) = _v2)
  #|def finitely_generated_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, ∃ s : 'A -> bool, FINITE s ∧ SUBSET s (ring_carrier _v1) ∧ ideal_generated _v1 s = _v2)
  #|def prime_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, proper_ideal _v1 _v2 ∧ (∀ x y : 'A, IN x (ring_carrier _v1) ∧ IN y (ring_carrier _v1) ∧ IN (ring_mul _v1 x y) _v2 ==> IN x _v2 ∨ IN y _v2))
  #|def maximal_ideal['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, proper_ideal _v1 _v2 ∧ ¬(∃ j' : 'A -> bool, proper_ideal _v1 j' ∧ PSUBSET _v2 j'))
  #|def PID['A] = (λ _v1 : ring('A), integral_domain _v1 ∧ (∀ j : 'A -> bool, ring_ideal _v1 j ==> principal_ideal _v1 j))
  #|def noetherian_ring['A] = (λ _v1 : ring('A), ∀ j : 'A -> bool, ring_ideal _v1 j ==> finitely_generated_ideal _v1 j)
  #|def radical['A] = (λ _v1 : ring('A), λ _v2 : 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier _v1) ∧ (∃ n : num, ¬(n = 0) ∧ IN (ring_pow _v1 x n) _v2)) x))
  #|def UFD['A] = (λ _v1 : ring('A), integral_domain _v1 ∧ (∀ j : 'A -> bool, prime_ideal _v1 j ∧ ¬(j = INSERT (ring_0 _v1) EMPTY['A]) ==> (∃ p : 'A, ring_prime _v1 p ∧ IN p j)))
  #|def euclidean_ring['A] = (λ _v1 : ring('A), ∃ n : 'A -> num, ∀ a b : 'A, IN a (ring_carrier _v1) ∧ IN b (ring_carrier _v1) ∧ ¬(b = ring_0 _v1) ==> (∃ q t : 'A, IN q (ring_carrier _v1) ∧ IN t (ring_carrier _v1) ∧ ring_add _v1 (ring_mul _v1 b q) t = a ∧ (t = ring_0 _v1 ∨ n t < n b)))
  #|def ring_gcd['A] = (λ _v1 : ring('A), λ _v2 : prod('A, 'A), COND (IN (FST _v2) (ring_carrier _v1) ∧ IN (SND _v2) (ring_carrier _v1) ==> ring_coprime _v1 (FST _v2, SND _v2)) (ring_1 _v1) (COND (∃ d : 'A, IN d (IMAGE (ring_of_num _v1) UNIV[num]) ∧ ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ∧ (∀ d' : 'A, ring_divides _v1 d' (FST _v2) ∧ ring_divides _v1 d' (SND _v2) ==> ring_divides _v1 d' d)) (`@` (λ d : 'A, IN d (IMAGE (ring_of_num _v1) UNIV[num]) ∧ ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ∧ (∀ d' : 'A, ring_divides _v1 d' (FST _v2) ∧ ring_divides _v1 d' (SND _v2) ==> ring_divides _v1 d' d))) (COND (∃ d : 'A, IN d (ring_carrier _v1) ∧ ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ∧ (∀ d' : 'A, ring_divides _v1 d' (FST _v2) ∧ ring_divides _v1 d' (SND _v2) ==> ring_divides _v1 d' d)) (`@` (λ d : 'A, IN d (ring_carrier _v1) ∧ ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ∧ (∀ d' : 'A, ring_divides _v1 d' (FST _v2) ∧ ring_divides _v1 d' (SND _v2) ==> ring_divides _v1 d' d))) (`@` (λ d : 'A, ring_divides _v1 d (FST _v2) ∧ ring_divides _v1 d (SND _v2) ∧ ¬ring_unit _v1 d)))))
  #|def bezout_ring['A] = (λ _v1 : ring('A), ∀ j : 'A -> bool, finitely_generated_ideal _v1 j ==> principal_ideal _v1 j)
  #|def boolean_ring['A] = (λ _v1 : ring('A), ∀ x : 'A, IN x (ring_carrier _v1) ==> ring_mul _v1 x x = x)
  #|def local_ring['A] = (λ _v1 : ring('A), ∃! j : 'A -> bool, maximal_ideal _v1 j)
  #|def vnregular_ring['A] = (λ _v1 : ring('A), ∀ a : 'A, IN a (ring_carrier _v1) ==> (∃ x : 'A, IN x (ring_carrier _v1) ∧ ring_mul _v1 a (ring_mul _v1 x a) = a))
  #|def bool_ring = ring (UNIV[bool], F, T, I[bool], λ x y : bool, ¬(x <=> y), `/\\`)
  #|def integer_ring = ring (UNIV[int], int_of_num 0, int_of_num 1, int_neg, int_add, int_mul)
  #|def integer_mod_ring = (λ _v1 : num, COND (_v1 = 0) integer_ring (ring (GSPEC (λ `GEN%PVAR%1` : int, ∃ m : int, SETSPEC `GEN%PVAR%1` (int_le (int_of_num 0) m ∧ int_lt m (int_of_num _v1)) m), int_of_num 0, rem (int_of_num 1) (int_of_num _v1), λ a : int, rem (int_neg a) (int_of_num _v1), λ a b : int, rem (int_add a b) (int_of_num _v1), λ a b : int, rem (int_mul a b) (int_of_num _v1))))
  #|def real_ring = ring (UNIV[real], real_of_num 0, real_of_num 1, real_neg, real_add, real_mul)
  #|def monomial_1['V] = (λ i : 'V, 0)
  #|def monomial_mul['V] = (λ _v1 _v2 : 'V -> num, λ i : 'V, _v1 i + _v2 i)
  #|def monomial_div['V] = (λ _v1 _v2 : 'V -> num, λ i : 'V, _v1 i - _v2 i)
  #|def monomial_restrict['V] = (λ _v1 : 'V -> bool, λ _v2 : 'V -> num, λ i : 'V, COND (IN i _v1) (_v2 i) 0)
  #|def monomial_divides['V] = (λ _v1 _v2 : 'V -> num, ∀ i : 'V, _v1 i <= _v2 i)
  #|def monomial_var['V] = (λ _v1 i : 'V, COND (i = _v1) 1 0)
  #|def monomial_vars['V] = (λ _v1 : 'V -> num, GSPEC (λ `GEN%PVAR%1` : 'V, ∃ i : 'V, SETSPEC `GEN%PVAR%1` (¬(_v1 i = 0)) i))
  #|def monomial_deg['V] = (λ _v1 : 'V -> num, nsum (monomial_vars _v1) _v1)
  #|def monomial['V] = (λ _v1 : 'V -> bool, λ _v2 : 'V -> num, FINITE (monomial_vars _v2) ∧ SUBSET (monomial_vars _v2) _v1)
  #|def ring_powerseries['?1, '?2] = (λ _v1 : ring('?1), λ _v2 : ('?2 -> num) -> '?1, (∀ m : '?2 -> num, IN (_v2 m) (ring_carrier _v1)) ∧ (∀ m : '?2 -> num, INFINITE (monomial_vars m) ==> _v2 m = ring_0 _v1))
  #|def ring_polynomial['?1, '?2] = (λ _v1 : ring('?1), λ _v2 : ('?2 -> num) -> '?1, ring_powerseries _v1 _v2 ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : '?2 -> num, ∃ m : '?2 -> num, SETSPEC `GEN%PVAR%1` (¬(_v2 m = ring_0 _v1)) m)))
  #|def poly_vars['?1, '?2] = (λ _v1 : ring('?1), λ _v2 : ('?2 -> num) -> '?1, UNIONS (GSPEC (λ `GEN%PVAR%1` : '?2 -> bool, ∃ m : '?2 -> num, SETSPEC `GEN%PVAR%1` (¬(_v2 m = ring_0 _v1)) (monomial_vars m))))
  #|def poly_const['A, 'V] = (λ _v1 : ring('A), λ _v2 : 'A, λ m : 'V -> num, COND (m = monomial_1['V]) _v2 (ring_0 _v1))
  #|def poly_0['A, '?1] = (λ _v1 : ring('A), poly_const['A, '?1] _v1 (ring_0 _v1))
  #|def poly_1['A, '?1] = (λ _v1 : ring('A), poly_const['A, '?1] _v1 (ring_1 _v1))
  #|def poly_neg['A, 'V] = (λ _v1 : ring('A), λ _v2 : ('V -> num) -> 'A, λ m : 'V -> num, ring_neg _v1 (_v2 m))
  #|def poly_add['A, 'V] = (λ _v1 : ring('A), λ _v2 _v3 : ('V -> num) -> 'A, λ m : 'V -> num, ring_add _v1 (_v2 m) (_v3 m))
  #|def poly_sub['A, 'V] = (λ _v1 : ring('A), λ _v2 _v3 : ('V -> num) -> 'A, λ m : 'V -> num, ring_sub _v1 (_v2 m) (_v3 m))
  #|def poly_mul['A, 'V] = (λ _v1 : ring('A), λ _v2 _v3 : ('V -> num) -> 'A, λ m : 'V -> num, ring_sum _v1 (GSPEC (λ `GEN%PVAR%1` : prod('V -> num, 'V -> num), ∃ m1 m2 : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial_mul m1 m2 = m) (m1, m2))) (GABS (λ f : prod('V -> num, 'V -> num) -> 'A, ∀ m1 m2 : 'V -> num, GEQ (f (m1, m2)) (ring_mul _v1 (_v2 m1) (_v3 m2)))))
  #|def poly_var['A, 'V] = (λ _v1 : ring('A), λ _v2 : 'V, λ m : 'V -> num, COND (m = monomial_var _v2) (ring_1 _v1) (ring_0 _v1))
  #|def powser_ring['A, 'V] = (λ _v1 : ring('A), λ _v2 : 'V -> bool, ring (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_powerseries _v1 p ∧ SUBSET (poly_vars _v1 p) _v2) p), poly_0['A, 'V] _v1, poly_1['A, 'V] _v1, poly_neg['A, 'V] _v1, poly_add['A, 'V] _v1, poly_mul['A, 'V] _v1))
  #|def poly_ring['A, 'V] = (λ _v1 : ring('A), λ _v2 : 'V -> bool, ring (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial _v1 p ∧ SUBSET (poly_vars _v1 p) _v2) p), poly_0['A, 'V] _v1, poly_1['A, 'V] _v1, poly_neg['A, 'V] _v1, poly_add['A, 'V] _v1, poly_mul['A, 'V] _v1))
  #|def poly_pow['A, 'V] = (λ _v1 : ring('A), ring_pow (powser_ring _v1 UNIV['V]))
  #|def poly_extend['A, 'B, 'V] = (λ _v1 : prod(ring('A), ring('B)), λ _v2 : 'A -> 'B, λ _v3 : 'V -> 'B, λ _v4 : ('V -> num) -> 'A, ring_sum (SND _v1) (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (¬(_v4 m = ring_0 (FST _v1))) m)) (λ m : 'V -> num, ring_mul (SND _v1) (_v2 (_v4 m)) (ring_product (SND _v1) (monomial_vars m) (λ i : 'V, ring_pow (SND _v1) (_v3 i) (m i)))))
  #|def poly_reindex['R, 'Y, 'X] = (λ _v1 : ring('R), λ _v2 : ('Y -> num) -> 'R, λ _v3 : 'X -> 'Y, λ _v4 : 'X -> bool, λ _v5 : 'Y -> bool, λ m : 'X -> num, COND (SUBSET (monomial_vars m) _v4) (_v2 (λ b : 'Y, COND (IN b _v5) (m (`@` (λ a : 'X, IN a _v4 ∧ _v3 a = b))) 0)) (ring_0 _v1))
  #|def monomial_le['V] = (λ _v1 : 'V -> 'V -> bool, λ _v2 _v3 : 'V -> num, monomial UNIV['V] _v2 ∧ monomial UNIV['V] _v3 ∧ (∃ ma mb : 'V -> num, monomial UNIV['V] ma ∧ monomial UNIV['V] mb ∧ monomial_mul _v2 ma = monomial_mul _v3 mb ∧ (∀ i : 'V, IN i (monomial_vars mb) ==> (∃ j : 'V, IN j (monomial_vars ma) ∧ properly _v1 i j))))
  #|def monomial_lt['V] = (λ _v1 : 'V -> 'V -> bool, λ _v2 _v3 : 'V -> num, ¬(_v2 = _v3) ∧ monomial_le _v1 _v2 _v3)
  #|def coeff['A] = (λ i : num, λ p : (`1` -> num) -> 'A, p (λ v : `1`, i))
  #|def poly_deg['A, 'V] = (λ _v1 : ring('A), λ _v2 : ('V -> num) -> 'A, minimal (λ d : num, ∀ m : 'V -> num, ¬(_v2 m = ring_0 _v1) ==> monomial_deg m <= d))
  #|def poly_evaluate['A, 'V] = (λ _v1 : ring('A), λ _v2 : ('V -> num) -> 'A, λ _v3 : 'V -> 'A, poly_extend (_v1, _v1) I['A] _v3 _v2)
  #|def poly_eval['A] = (λ _v1 : ring('A), λ _v2 : (`1` -> num) -> 'A, λ _v3 : 'A, poly_evaluate _v1 _v2 (λ v : `1`, _v3))
  #|def poly_div['A] = (λ _v1 : ring('A), λ _v2 _v3 : (`1` -> num) -> 'A, COND (ring_unit _v1 (coeff (poly_deg _v1 _v3) _v3)) (`@` (λ q : (`1` -> num) -> 'A, IN q (ring_carrier (poly_ring _v1 UNIV[`1`])) ∧ (∃ t : (`1` -> num) -> 'A, IN t (ring_carrier (poly_ring _v1 UNIV[`1`])) ∧ (poly_deg _v1 t < poly_deg _v1 _v3 ∨ t = ring_0 (poly_ring _v1 UNIV[`1`])) ∧ ring_add (poly_ring _v1 UNIV[`1`]) (ring_mul (poly_ring _v1 UNIV[`1`]) q _v3) t = _v2))) (ring_0 (poly_ring _v1 UNIV[`1`])))
  #|def poly_rem['A] = (λ _v1 : ring('A), λ _v2 _v3 : (`1` -> num) -> 'A, ring_sub (poly_ring _v1 UNIV[`1`]) _v2 (ring_mul (poly_ring _v1 UNIV[`1`]) (poly_div _v1 _v2 _v3) _v3))
  #|def monic['A] = (λ _v1 : ring('A), λ _v2 : (`1` -> num) -> 'A, coeff (poly_deg _v1 _v2) _v2 = ring_1 _v1)
  #|def poly_recip['A] = (λ _v1 : ring('A), λ _v2 : (`1` -> num) -> 'A, λ m : `1` -> num, COND (m one <= poly_deg _v1 _v2) (_v2 (λ v : `1`, poly_deg _v1 _v2 - m one)) (ring_0 _v1))
  #|def poly_deriv['A] = (λ _v1 : ring('A), λ _v2 : (`1` -> num) -> 'A, λ m : `1` -> num, ring_mul _v1 (ring_of_num _v1 (SUC (m one))) (coeff (SUC (m one)) _v2))
  #|def ring_order['A] = `@` (λ d : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ring('A) -> 'A -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ r : ring('A), ∀ x : 'A, ∀ n : num, num_divides (d _v1 r x) n <=> IN x (ring_carrier r) ==> ring_pow r x n = ring_1 r) (114, 105, 110, 103, 95, 111, 114, 100, 101, 114)
  #|
  #|thm ring_tybij = |- (∀ a : ring('A), ring (ring_operations a) = a) ∧ (∀ r : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))), IN (FST (SND r)) (FST r) ∧ IN (FST (SND (SND r))) (FST r) ∧ (∀ x : 'A, IN x (FST r) ==> IN (FST (SND (SND (SND r))) x) (FST r)) ∧ (∀ x y : 'A, IN x (FST r) ∧ IN y (FST r) ==> IN (FST (SND (SND (SND (SND r)))) x y) (FST r)) ∧ (∀ x y : 'A, IN x (FST r) ∧ IN y (FST r) ==> IN (SND (SND (SND (SND (SND r)))) x y) (FST r)) ∧ (∀ x y : 'A, IN x (FST r) ∧ IN y (FST r) ==> FST (SND (SND (SND (SND r)))) x y = FST (SND (SND (SND (SND r)))) y x) ∧ (∀ x y z : 'A, IN x (FST r) ∧ IN y (FST r) ∧ IN z (FST r) ==> FST (SND (SND (SND (SND r)))) x (FST (SND (SND (SND (SND r)))) y z) = FST (SND (SND (SND (SND r)))) (FST (SND (SND (SND (SND r)))) x y) z) ∧ (∀ x : 'A, IN x (FST r) ==> FST (SND (SND (SND (SND r)))) (FST (SND r)) x = x) ∧ (∀ x : 'A, IN x (FST r) ==> FST (SND (SND (SND (SND r)))) (FST (SND (SND (SND r))) x) x = FST (SND r)) ∧ (∀ x y : 'A, IN x (FST r) ∧ IN y (FST r) ==> SND (SND (SND (SND (SND r)))) x y = SND (SND (SND (SND (SND r)))) y x) ∧ (∀ x y z : 'A, IN x (FST r) ∧ IN y (FST r) ∧ IN z (FST r) ==> SND (SND (SND (SND (SND r)))) x (SND (SND (SND (SND (SND r)))) y z) = SND (SND (SND (SND (SND r)))) (SND (SND (SND (SND (SND r)))) x y) z) ∧ (∀ x : 'A, IN x (FST r) ==> SND (SND (SND (SND (SND r)))) (FST (SND (SND r))) x = x) ∧ (∀ x y z : 'A, IN x (FST r) ∧ IN y (FST r) ∧ IN z (FST r) ==> SND (SND (SND (SND (SND r)))) x (FST (SND (SND (SND (SND r)))) y z) = FST (SND (SND (SND (SND r)))) (SND (SND (SND (SND (SND r)))) x y) (SND (SND (SND (SND (SND r)))) x z)) <=> ring_operations (ring r) = r)
  #|thm ring_carrier = |- ring_carrier['A] = (λ r : ring('A), FST (ring_operations r))
  #|thm ring_0 = |- ring_0['A] = (λ r : ring('A), FST (SND (ring_operations r)))
  #|thm ring_1 = |- ring_1['A] = (λ r : ring('A), FST (SND (SND (ring_operations r))))
  #|thm ring_neg = |- ring_neg['A] = (λ r : ring('A), FST (SND (SND (SND (ring_operations r)))))
  #|thm ring_add = |- ring_add['A] = (λ r : ring('A), FST (SND (SND (SND (SND (ring_operations r))))))
  #|thm ring_mul = |- ring_mul['A] = (λ r : ring('A), SND (SND (SND (SND (SND (ring_operations r))))))
  #|thm ring_sub = |- ∀ x : '?1, ∀ r : ring('?1), ∀ y : '?1, ring_sub r x y = ring_add r x (ring_neg r y)
  #|thm RINGS_EQ = |- ∀ r r' : ring('A), r = r' <=> ring_carrier r = ring_carrier r' ∧ ring_0 r = ring_0 r' ∧ ring_1 r = ring_1 r' ∧ ring_neg r = ring_neg r' ∧ ring_add r = ring_add r' ∧ ring_mul r = ring_mul r'
  #|thm RING_PROPERTIES = |- ∀ a : ring('A), IN (FST (SND (ring_operations a))) (FST (ring_operations a)) ∧ IN (FST (SND (SND (ring_operations a)))) (FST (ring_operations a)) ∧ (∀ x : 'A, IN x (FST (ring_operations a)) ==> IN (FST (SND (SND (SND (ring_operations a)))) x) (FST (ring_operations a))) ∧ (∀ x y : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ==> IN (FST (SND (SND (SND (SND (ring_operations a))))) x y) (FST (ring_operations a))) ∧ (∀ x y : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ==> IN (SND (SND (SND (SND (SND (ring_operations a))))) x y) (FST (ring_operations a))) ∧ (∀ x y : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ==> FST (SND (SND (SND (SND (ring_operations a))))) x y = FST (SND (SND (SND (SND (ring_operations a))))) y x) ∧ (∀ x y z : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ∧ IN z (FST (ring_operations a)) ==> FST (SND (SND (SND (SND (ring_operations a))))) x (FST (SND (SND (SND (SND (ring_operations a))))) y z) = FST (SND (SND (SND (SND (ring_operations a))))) (FST (SND (SND (SND (SND (ring_operations a))))) x y) z) ∧ (∀ x : 'A, IN x (FST (ring_operations a)) ==> FST (SND (SND (SND (SND (ring_operations a))))) (FST (SND (ring_operations a))) x = x) ∧ (∀ x : 'A, IN x (FST (ring_operations a)) ==> FST (SND (SND (SND (SND (ring_operations a))))) (FST (SND (SND (SND (ring_operations a)))) x) x = FST (SND (ring_operations a))) ∧ (∀ x y : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ==> SND (SND (SND (SND (SND (ring_operations a))))) x y = SND (SND (SND (SND (SND (ring_operations a))))) y x) ∧ (∀ x y z : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ∧ IN z (FST (ring_operations a)) ==> SND (SND (SND (SND (SND (ring_operations a))))) x (SND (SND (SND (SND (SND (ring_operations a))))) y z) = SND (SND (SND (SND (SND (ring_operations a))))) (SND (SND (SND (SND (SND (ring_operations a))))) x y) z) ∧ (∀ x : 'A, IN x (FST (ring_operations a)) ==> SND (SND (SND (SND (SND (ring_operations a))))) (FST (SND (SND (ring_operations a)))) x = x) ∧ (∀ x y z : 'A, IN x (FST (ring_operations a)) ∧ IN y (FST (ring_operations a)) ∧ IN z (FST (ring_operations a)) ==> SND (SND (SND (SND (SND (ring_operations a))))) x (FST (SND (SND (SND (SND (ring_operations a))))) y z) = FST (SND (SND (SND (SND (ring_operations a))))) (SND (SND (SND (SND (SND (ring_operations a))))) x y) (SND (SND (SND (SND (SND (ring_operations a))))) x z))
  #|thm RING_0 = |- ∀ r : ring('A), IN (ring_0 r) (ring_carrier r)
  #|thm RING_1 = |- ∀ r : ring('A), IN (ring_1 r) (ring_carrier r)
  #|thm RING_NEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> IN (ring_neg r x) (ring_carrier r)
  #|thm RING_ADD = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_add r x y) (ring_carrier r)
  #|thm RING_SUB = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_sub r x y) (ring_carrier r)
  #|thm RING_MUL = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_mul r x y) (ring_carrier r)
  #|thm RING_ADD_SYM = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_add r x y = ring_add r y x
  #|thm RING_MUL_SYM = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_mul r x y = ring_mul r y x
  #|thm RING_ADD_ASSOC = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_add r x (ring_add r y z) = ring_add r (ring_add r x y) z
  #|thm RING_MUL_ASSOC = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r x (ring_mul r y z) = ring_mul r (ring_mul r x y) z
  #|thm RING_ADD_LDISTRIB = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r x (ring_add r y z) = ring_add r (ring_mul r x y) (ring_mul r x z)
  #|thm RING_ADD_RDISTRIB = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r (ring_add r x y) z = ring_add r (ring_mul r x z) (ring_mul r y z)
  #|thm RING_ADD_LZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_add r (ring_0 r) x = x
  #|thm RING_ADD_RZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_add r x (ring_0 r) = x
  #|thm RING_MUL_LID = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_mul r (ring_1 r) x = x
  #|thm RING_MUL_RID = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_mul r x (ring_1 r) = x
  #|thm RING_ADD_LNEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_add r (ring_neg r x) x = ring_0 r
  #|thm RING_ADD_RNEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_add r x (ring_neg r x) = ring_0 r
  #|thm RING_ADD_AC = |- ∀ r : ring('A), (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_add r x y = ring_add r y x) ∧ (∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_add r (ring_add r x y) z = ring_add r x (ring_add r y z)) ∧ (∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_add r x (ring_add r y z) = ring_add r y (ring_add r x z))
  #|thm RING_MUL_AC = |- ∀ r : ring('A), (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_mul r x y = ring_mul r y x) ∧ (∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r (ring_mul r x y) z = ring_mul r x (ring_mul r y z)) ∧ (∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r x (ring_mul r y z) = ring_mul r y (ring_mul r x z))
  #|thm RING_ADD_LCANCEL = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> (ring_add r x y = ring_add r x z <=> y = z)
  #|thm RING_ADD_RCANCEL = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> (ring_add r x z = ring_add r y z <=> x = y)
  #|thm RING_ADD_LCANCEL_IMP = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ∧ ring_add r x y = ring_add r x z ==> y = z
  #|thm RING_ADD_RCANCEL_IMP = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ∧ ring_add r x z = ring_add r y z ==> x = y
  #|thm RING_ADD_EQ_RIGHT = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_add r x y = y <=> x = ring_0 r)
  #|thm RING_ADD_EQ_LEFT = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_add r x y = x <=> y = ring_0 r)
  #|thm RING_LZERO_UNIQUE = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r x y = y ==> x = ring_0 r
  #|thm RING_RZERO_UNIQUE = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r x y = x ==> y = ring_0 r
  #|thm RING_ADD_EQ_0 = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_add r x y = ring_0 r <=> ring_neg r x = y)
  #|thm RING_LNEG_UNIQUE = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r x y = ring_0 r ==> ring_neg r x = y
  #|thm RING_RNEG_UNIQUE = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r x y = ring_0 r ==> ring_neg r y = x
  #|thm RING_NEG_NEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_neg r (ring_neg r x) = x
  #|thm RING_NEG_EQ_SWAP = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_neg r x = y <=> ring_neg r y = x)
  #|thm RING_NEG_EQ = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_neg r x = ring_neg r y <=> x = y)
  #|thm RING_NEG_0 = |- ∀ r : ring('A), ring_neg r (ring_0 r) = ring_0 r
  #|thm RING_NEG_EQ_0 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_neg r x = ring_0 r <=> x = ring_0 r)
  #|thm RING_MUL_LZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_mul r (ring_0 r) x = ring_0 r
  #|thm RING_MUL_RZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_mul r x (ring_0 r) = ring_0 r
  #|thm RING_MUL_LNEG = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_mul r (ring_neg r x) y = ring_neg r (ring_mul r x y)
  #|thm RING_MUL_RNEG = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_mul r x (ring_neg r y) = ring_neg r (ring_mul r x y)
  #|thm RING_NEG_ADD = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_neg r (ring_add r x y) = ring_add r (ring_neg r x) (ring_neg r y)
  #|thm RING_SUB_REFL = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_sub r x x = ring_0 r
  #|thm RING_SUB_LZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_sub r (ring_0 r) x = ring_neg r x
  #|thm RING_SUB_RZERO = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_sub r x (ring_0 r) = x
  #|thm RING_SUB_EQ_0 = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_sub r x y = ring_0 r <=> x = y)
  #|thm RING_SUB_LDISTRIB = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r x (ring_sub r y z) = ring_sub r (ring_mul r x y) (ring_mul r x z)
  #|thm RING_SUB_RDISTRIB = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> ring_mul r (ring_sub r x y) z = ring_sub r (ring_mul r x z) (ring_mul r y z)
  #|thm RING_EQ_SUB_LADD = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> (x = ring_sub r y z <=> ring_add r x z = y)
  #|thm RING_EQ_SUB_RADD = |- ∀ r : ring('A), ∀ x y z : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN z (ring_carrier r) ==> (ring_sub r x y = z <=> x = ring_add r z y)
  #|thm RING_SUB_TELESCOPE = |- ∀ r : ring('A), ∀ a b c : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> ring_add r (ring_sub r a b) (ring_sub r b c) = ring_sub r a c
  #|thm RING_NEG_SUB = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_neg r (ring_sub r x y) = ring_sub r y x
  #|thm RING_CARRIER_NONEMPTY = |- ∀ r : ring('A), ¬(ring_carrier r = EMPTY['A])
  #|thm trivial_ring = |- ∀ r : ring('?1), trivial_ring r <=> ring_carrier r = INSERT (ring_0 r) EMPTY['?1]
  #|thm TRIVIAL_IMP_FINITE_RING = |- ∀ r : ring('A), trivial_ring r ==> FINITE (ring_carrier r)
  #|thm TRIVIAL_RING_SUBSET = |- ∀ r : ring('A), trivial_ring r <=> SUBSET (ring_carrier r) (INSERT (ring_0 r) EMPTY['A])
  #|thm TRIVIAL_RING = |- ∀ r : ring('A), trivial_ring r <=> (∃ a : 'A, ring_carrier r = INSERT a EMPTY['A])
  #|thm TRIVIAL_RING_ALT = |- ∀ r : ring('A), trivial_ring r <=> (∃ a : 'A, SUBSET (ring_carrier r) (INSERT a EMPTY['A]))
  #|thm TRIVIAL_RING_10 = |- ∀ r : ring('A), trivial_ring r <=> ring_1 r = ring_0 r
  #|thm RING_CARRIER_HAS_SIZE_1 = |- ∀ r : ring('A), HAS_SIZE (ring_carrier r) 1 <=> trivial_ring r
  #|thm TRIVIAL_RING_HAS_SIZE_1 = |- ∀ r : ring('A), trivial_ring r <=> HAS_SIZE (ring_carrier r) 1
  #|thm RING_CARRIER_HAS_SIZE_2 = |- ∀ r : ring('A), HAS_SIZE (ring_carrier r) 2 <=> ¬trivial_ring r ∧ ring_carrier r = INSERT (ring_0 r) (INSERT (ring_1 r) EMPTY['A])
  #|thm singleton_ring = |- ∀ a : 'A, singleton_ring a = ring (INSERT a EMPTY['A], a, a, λ x : 'A, a, λ x y : 'A, a, λ x y : 'A, a)
  #|thm SINGLETON_RING = |- (∀ a : 'A, ring_carrier (singleton_ring a) = INSERT a EMPTY['A]) ∧ (∀ a : 'A, ring_0 (singleton_ring a) = a) ∧ (∀ a : 'A, ring_1 (singleton_ring a) = a) ∧ (∀ a : 'A, ring_neg (singleton_ring a) = (λ x : 'A, a)) ∧ (∀ a : 'A, ring_add (singleton_ring a) = (λ x y : 'A, a)) ∧ (∀ a : 'A, ring_mul (singleton_ring a) = (λ x y : 'A, a))
  #|thm TRIVIAL_RING_SINGLETON_RING = |- ∀ a : 'A, trivial_ring (singleton_ring a)
  #|thm FINITE_SINGLETON_RING = |- ∀ a : 'A, FINITE (ring_carrier (singleton_ring a))
  #|thm ring_of_num = [n : num, r : ring('A)] |- ring_of_num r 0 = ring_0 r ∧ ring_of_num r (SUC n) = ring_add r (ring_of_num r n) (ring_1 r)
  #|thm ring_of_int = |- ∀ r : ring('A), ∀ n : int, ring_of_int r n = COND (int_le (int_of_num 0) n) (ring_of_num r (num_of_int n)) (ring_neg r (ring_of_num r (num_of_int (int_neg n))))
  #|thm RING_OF_NUM = |- ∀ r : ring('A), ∀ n : num, IN (ring_of_num r n) (ring_carrier r)
  #|thm RING_OF_INT = |- ∀ r : ring('A), ∀ n : int, IN (ring_of_int r n) (ring_carrier r)
  #|thm RING_OF_INT_OF_NUM = |- ∀ r : ring('A), ∀ n : num, ring_of_int r (int_of_num n) = ring_of_num r n
  #|thm RING_OF_NUM_0 = |- ∀ r : ring('A), ring_of_num r 0 = ring_0 r
  #|thm RING_OF_NUM_1 = |- ∀ r : ring('A), ring_of_num r 1 = ring_1 r
  #|thm RING_OF_NUM_ADD = |- ∀ r : ring('A), ∀ m n : num, ring_of_num r (m + n) = ring_add r (ring_of_num r m) (ring_of_num r n)
  #|thm RING_OF_NUM_MUL = |- ∀ r : ring('A), ∀ m n : num, ring_of_num r (m * n) = ring_mul r (ring_of_num r m) (ring_of_num r n)
  #|thm RING_OF_INT_0 = |- ∀ r : ring('A), ring_of_int r (int_of_num 0) = ring_0 r
  #|thm RING_OF_INT_1 = |- ∀ r : ring('A), ring_of_int r (int_of_num 1) = ring_1 r
  #|thm RING_OF_INT_CASES = |- (∀ r : ring('A), ∀ n : num, ring_of_int r (int_of_num n) = ring_of_num r n) ∧ (∀ r : ring('A), ∀ n : num, ring_of_int r (int_neg (int_of_num n)) = ring_neg r (ring_of_num r n))
  #|thm RING_OF_INT_NEG = |- ∀ r : ring('A), ∀ n : int, ring_of_int r (int_neg n) = ring_neg r (ring_of_int r n)
  #|thm RING_OF_INT_ADD = |- ∀ r : ring('A), ∀ m n : int, ring_of_int r (int_add m n) = ring_add r (ring_of_int r m) (ring_of_int r n)
  #|thm RING_OF_INT_MUL = |- ∀ r : ring('A), ∀ m n : int, ring_of_int r (int_mul m n) = ring_mul r (ring_of_int r m) (ring_of_int r n)
  #|thm RING_OF_INT_SUB = |- ∀ r : ring('A), ∀ m n : int, ring_of_int r (int_sub m n) = ring_sub r (ring_of_int r m) (ring_of_int r n)
  #|thm RING_OF_NUM_EQ_0 = |- ∀ r : ring('A), ∀ n : num, ring_of_num r n = ring_0 r <=> num_divides (ring_char r) n
  #|thm RING_CHAR_EQ_0 = |- ∀ r : ring('A), ring_char r = 0 <=> (∀ n : num, ring_of_num r n = ring_0 r <=> n = 0)
  #|thm RING_CHAR_EQ_1 = |- ∀ r : ring('A), ring_char r = 1 <=> trivial_ring r
  #|thm RING_OF_INT_EQ_0 = |- ∀ r : ring('A), ∀ n : int, ring_of_int r n = ring_0 r <=> int_divides (int_of_num (ring_char r)) n
  #|thm RING_OF_INT_EQ = |- ∀ r : ring('A), ∀ m n : int, ring_of_int r m = ring_of_int r n <=> `==` m n (int_mod (int_of_num (ring_char r)))
  #|thm RING_OF_NUM_EQ = |- ∀ r : ring('A), ∀ m n : num, ring_of_num r m = ring_of_num r n <=> `==` m n (num_mod (ring_char r))
  #|thm RING_OF_INT_REM = |- ∀ f : ring('A), ∀ n : int, ring_of_int f (rem n (int_of_num (ring_char f))) = ring_of_int f n
  #|thm RING_OF_NUM_MOD = |- ∀ f : ring('A), ∀ n : num, ring_of_num f (MOD n (ring_char f)) = ring_of_num f n
  #|thm RING_OF_NUM_CHAR = |- ∀ r : ring('A), ring_of_num r (ring_char r) = ring_0 r
  #|thm RING_CHAR_INFINITE = |- ∀ r : ring('A), ring_char r = 0 ==> INFINITE (ring_carrier r)
  #|thm RING_CHAR_FINITE = |- ∀ r : ring('A), FINITE (ring_carrier r) ==> ¬(ring_char r = 0)
  #|thm RING_CHAR_UNIQUE = |- ∀ r : ring('A), ∀ p : num, ring_char r = p <=> (∀ n : num, ring_of_num r n = ring_0 r <=> num_divides p n)
  #|thm ring_pow = [r : ring('?1), x : '?1, n : num] |- ring_pow r x 0 = ring_1 r ∧ ring_pow r x (SUC n) = ring_mul r x (ring_pow r x n)
  #|thm RING_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> IN (ring_pow r x n) (ring_carrier r)
  #|thm RING_POW_ZERO = |- ∀ r : ring('?1), ∀ k : num, ring_pow r (ring_0 r) k = COND (k = 0) (ring_1 r) (ring_0 r)
  #|thm RING_POW_0 = |- ∀ r : ring('A), ∀ x : 'A, ring_pow r x 0 = ring_1 r
  #|thm RING_POW_1 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_pow r x 1 = x
  #|thm RING_POW_2 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_pow r x 2 = ring_mul r x x
  #|thm RING_POW_ONE = [r : ring('?1)] |- ∀ n : num, ring_pow r (ring_1 r) n = ring_1 r
  #|thm RING_POW_ADD = |- ∀ r : ring('A), ∀ x : 'A, ∀ m n : num, IN x (ring_carrier r) ==> ring_pow r x (m + n) = ring_mul r (ring_pow r x m) (ring_pow r x n)
  #|thm RING_POW_MUL = |- ∀ r : ring('A), ∀ x : 'A, ∀ m n : num, IN x (ring_carrier r) ==> ring_pow r x (m * n) = ring_pow r (ring_pow r x m) n
  #|thm RING_POW_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ m n : num, IN x (ring_carrier r) ==> ring_pow r (ring_pow r x m) n = ring_pow r x (m * n)
  #|thm RING_MUL_POW = |- ∀ r : ring('A), ∀ x y : 'A, ∀ n : num, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_pow r (ring_mul r x y) n = ring_mul r (ring_pow r x n) (ring_pow r y n)
  #|thm RING_OF_NUM_EXP = |- ∀ r : ring('A), ∀ m n : num, ring_of_num r (EXP m n) = ring_pow r (ring_of_num r m) n
  #|thm RING_OF_INT_POW = |- ∀ r : ring('A), ∀ x : int, ∀ n : num, ring_of_int r (int_pow x n) = ring_pow r (ring_of_int r x) n
  #|thm RING_POW_NEG = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> ring_pow r (ring_neg r x) n = COND (EVEN n) (ring_pow r x n) (ring_neg r (ring_pow r x n))
  #|thm RING_POW_IDEMPOTENT = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ∧ ring_mul r x x = x ==> ring_pow r x n = COND (n = 0) (ring_1 r) x
  #|thm RING_OF_NUM_CLAUSES = |- (∀ r : ring('A), ring_0 r = ring_of_num r 0) ∧ (∀ r : ring('A), ring_1 r = ring_of_num r 1) ∧ (∀ r : ring('A), ∀ m n : num, ring_add r (ring_of_num r m) (ring_of_num r n) = ring_of_num r (m + n)) ∧ (∀ r : ring('A), ∀ m n : num, ring_mul r (ring_of_num r m) (ring_of_num r n) = ring_of_num r (m * n)) ∧ (∀ r : ring('A), ∀ m n : num, ring_pow r (ring_of_num r m) n = ring_of_num r (EXP m n))
  #|thm RING_OF_INT_CLAUSES = |- (∀ r : ring('A), ring_0 r = ring_of_int r (int_of_num 0)) ∧ (∀ r : ring('A), ring_1 r = ring_of_int r (int_of_num 1)) ∧ (∀ r : ring('A), ∀ n : int, ring_neg r (ring_of_int r n) = ring_of_int r (int_neg n)) ∧ (∀ r : ring('A), ∀ m n : int, ring_add r (ring_of_int r m) (ring_of_int r n) = ring_of_int r (int_add m n)) ∧ (∀ r : ring('A), ∀ m n : int, ring_sub r (ring_of_int r m) (ring_of_int r n) = ring_of_int r (int_sub m n)) ∧ (∀ r : ring('A), ∀ m n : int, ring_mul r (ring_of_int r m) (ring_of_int r n) = ring_of_int r (int_mul m n)) ∧ (∀ r : ring('A), ∀ m : int, ∀ n : num, ring_pow r (ring_of_int r m) n = ring_of_int r (int_pow m n))
  #|thm ring_sum = |- ∀ s : 'K -> bool, ∀ r : ring('A), ∀ f : 'K -> 'A, ring_sum r s f = iterate (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_add r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r)))))) (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) (ring_carrier r)) x)) f
  #|thm NEUTRAL_RING_ADD = |- ∀ r : ring('A), neutral (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_add r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r)))))) = ring_0 r
  #|thm MONOIDAL_RING_ADD = |- ∀ r : ring('A), monoidal (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_add r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r))))))
  #|thm RING_SUM = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, IN (ring_sum r s f) (ring_carrier r)
  #|thm RING_SUM_RESTRICT = [r : ring('?2)] |- ∀ s : '?1 -> bool, ∀ f : '?1 -> '?2, ring_sum r (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%1` (IN a s ∧ IN (f a) (ring_carrier r)) a)) f = ring_sum r s f
  #|thm RING_SUM_SUPPORT = [r : ring('A)] |- ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ a : 'K, SETSPEC `GEN%PVAR%1` (IN a s ∧ ¬(f a = ring_0 r)) a)) f = ring_sum r s f
  #|thm RING_SUM_TRIVIAL = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, INFINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ IN (f i) (ring_carrier r) ∧ ¬(f i = ring_0 r)) i)) ==> ring_sum r k f = ring_0 r
  #|thm RING_SUM_CLAUSES = |- (∀ r : ring('A), ∀ f : 'K -> 'A, ring_sum r EMPTY['K] f = ring_0 r) ∧ (∀ r : ring('A), ∀ x : 'K, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ==> ring_sum r (INSERT x s) f = COND (IN (f x) (ring_carrier r) ==> IN x s) (ring_sum r s f) (ring_add r (f x) (ring_sum r s f)))
  #|thm RING_SUM_SING = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ a : 'K, ring_sum r (INSERT a EMPTY['K]) f = COND (IN (f a) (ring_carrier r)) (f a) (ring_0 r)
  #|thm RING_SUM_CLAUSES_NUMSEG_ALT = |- (∀ r : ring('A), ∀ m : num, ∀ f : num -> 'A, ring_sum r (`..` m 0) f = COND (m = 0 ∧ IN (f 0) (ring_carrier r)) (f 0) (ring_0 r)) ∧ (∀ r : ring('A), ∀ m n : num, ∀ f : num -> 'A, ring_sum r (`..` m (SUC n)) f = COND (m <= SUC n ∧ IN (f (SUC n)) (ring_carrier r)) (ring_add r (f (SUC n)) (ring_sum r (`..` m n) f)) (ring_sum r (`..` m n) f))
  #|thm RING_SUM_CLAUSES_NUMSEG = |- (∀ r : ring('A), ∀ m : num, ∀ f : num -> 'A, ring_sum r (`..` m 0) f = COND (m = 0 ∧ IN (f 0) (ring_carrier r)) (f 0) (ring_0 r)) ∧ (∀ r : ring('A), ∀ m n : num, ∀ f : num -> 'A, ring_sum r (`..` m (SUC n)) f = COND (m <= SUC n ∧ IN (f (SUC n)) (ring_carrier r)) (ring_add r (ring_sum r (`..` m n) f) (f (SUC n))) (ring_sum r (`..` m n) f))
  #|thm RING_SUM_CLAUSES_LEFT = |- ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, m <= n ==> ring_sum r (`..` m n) f = COND (IN (f m) (ring_carrier r)) (ring_add r (f m) (ring_sum r (`..` (m + 1) n) f)) (ring_sum r (`..` (m + 1) n) f)
  #|thm RING_SUM_CLAUSES_RIGHT = |- ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, 0 < n ∧ m <= n ==> ring_sum r (`..` m n) f = COND (IN (f n) (ring_carrier r)) (ring_add r (ring_sum r (`..` m (n - 1)) f) (f n)) (ring_sum r (`..` m (n - 1)) f)
  #|thm RING_SUM_UNION = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> ring_sum r (UNION s t) f = ring_add r (ring_sum r s f) (ring_sum r t f)
  #|thm RING_SUM_DIFF = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE s ∧ SUBSET t s ==> ring_sum r (DIFF s t) f = ring_sub r (ring_sum r s f) (ring_sum r t f)
  #|thm RING_SUM_INCL_EXCL = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE s ∧ FINITE t ==> ring_add r (ring_sum r s f) (ring_sum r t f) = ring_add r (ring_sum r (UNION s t) f) (ring_sum r (INTER s t) f)
  #|thm RING_SUM_CLOSED = |- ∀ r : ring('A), ∀ P : 'A -> bool, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, P (ring_0 r) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P x ∧ P y ==> P (ring_add r x y)) ∧ (∀ a : 'K, IN a s ==> P (f a)) ==> P (ring_sum r s f)
  #|thm RING_SUM_RELATED = |- ∀ r : ring('A), ∀ R : 'A -> 'A -> bool, ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, R (ring_0 r) (ring_0 r) ∧ (∀ x y x' y' : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN x' (ring_carrier r) ∧ IN y' (ring_carrier r) ∧ R x y ∧ R x' y' ==> R (ring_add r x x') (ring_add r y y')) ∧ FINITE s ∧ (∀ a : 'K, IN a s ==> (IN (f a) (ring_carrier r) <=> IN (g a) (ring_carrier r)) ∧ R (f a) (g a)) ==> R (ring_sum r s f) (ring_sum r s g)
  #|thm RING_SUM_EQ_0 = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, (∀ a : 'K, IN a s ∧ IN (f a) (ring_carrier r) ==> f a = ring_0 r) ==> ring_sum r s f = ring_0 r
  #|thm RING_SUM_0 = |- ∀ r : ring('A), ∀ s : 'K -> bool, ring_sum r s (λ i : 'K, ring_0 r) = ring_0 r
  #|thm RING_SUM_DELETE = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, ∀ a : 'K, FINITE s ∧ IN a s ∧ IN (f a) (ring_carrier r) ==> ring_sum r (DELETE s a) f = ring_sub r (ring_sum r s f) (f a)
  #|thm RING_SUM_NEG = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r)) ==> ring_sum r s (λ x : 'K, ring_neg r (f x)) = ring_neg r (ring_sum r s f)
  #|thm RING_SUM_ADD = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r) ∧ IN (g a) (ring_carrier r)) ==> ring_sum r s (λ x : 'K, ring_add r (f x) (g x)) = ring_add r (ring_sum r s f) (ring_sum r s g)
  #|thm RING_SUM_SUB = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r) ∧ IN (g a) (ring_carrier r)) ==> ring_sum r s (λ x : 'K, ring_sub r (f x) (g x)) = ring_sub r (ring_sum r s f) (ring_sum r s g)
  #|thm RING_SUM_EQ = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, (∀ a : 'K, IN a s ==> f a = g a) ==> ring_sum r s f = ring_sum r s g
  #|thm RING_SUM_DELTA = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ i : 'K, ∀ a : 'A, ring_sum r s (λ j : 'K, COND (j = i) a (ring_0 r)) = COND (IN i s ∧ IN a (ring_carrier r)) a (ring_0 r)
  #|thm RING_SUM_LMUL = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ c : 'A, ∀ s : 'K -> bool, IN c (ring_carrier r) ∧ FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r)) ==> ring_sum r s (λ x : 'K, ring_mul r c (f x)) = ring_mul r c (ring_sum r s f)
  #|thm RING_SUM_RMUL = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ c : 'A, ∀ s : 'K -> bool, IN c (ring_carrier r) ∧ FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r)) ==> ring_sum r s (λ x : 'K, ring_mul r (f x) c) = ring_mul r (ring_sum r s f) c
  #|thm RING_SUM_SWAP = |- ∀ r : ring('A), ∀ f : 'K -> 'L -> 'A, ∀ s : 'K -> bool, ∀ t : 'L -> bool, FINITE s ∧ FINITE t ∧ (∀ i : 'K, ∀ j : 'L, IN i s ∧ IN j t ==> IN (f i j) (ring_carrier r)) ==> ring_sum r s (λ i : 'K, ring_sum r t (f i)) = ring_sum r t (λ j : 'L, ring_sum r s (λ i : 'K, f i j))
  #|thm RING_SUM_REFLECT = |- ∀ r : ring('A), ∀ x : num -> 'A, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> IN (x i) (ring_carrier r)) ==> ring_sum r (`..` m n) x = COND (n < m) (ring_0 r) (ring_sum r (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm RING_SUM_SUM_PRODUCT = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ t : 'K -> 'L -> bool, ∀ x : 'K -> 'L -> 'A, FINITE s ∧ (∀ i : 'K, IN i s ==> FINITE (t i)) ∧ (∀ i : 'K, ∀ j : 'L, IN i s ∧ IN j (t i) ==> IN (x i j) (ring_carrier r)) ==> ring_sum r s (λ i : 'K, ring_sum r (t i) (x i)) = ring_sum r (GSPEC (λ `GEN%PVAR%1` : prod('K, 'L), ∃ i : 'K, ∃ j : 'L, SETSPEC `GEN%PVAR%1` (IN i s ∧ IN j (t i)) (i, j))) (GABS (λ f : prod('K, 'L) -> 'A, ∀ i : 'K, ∀ j : 'L, GEQ (f (i, j)) (x i j)))
  #|thm RING_SUM_SUPERSET = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ u v : 'K -> bool, SUBSET u v ∧ (∀ x : 'K, IN x v ∧ ¬IN x u ==> f x = ring_0 r) ==> ring_sum r v f = ring_sum r u f
  #|thm RING_SUM_RESTRICT_SET = |- ∀ P : 'K -> bool, ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f = ring_sum r s (λ x : 'K, COND (P x) (f x) (ring_0 r))
  #|thm RING_SUM_CASES = |- ∀ r : ring('A), ∀ s P : 'K -> bool, ∀ f g : 'K -> 'A, FINITE s ==> ring_sum r s (λ x : 'K, COND (P x) (f x) (g x)) = ring_add r (ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f) (ring_sum r (GSPEC (λ `GEN%PVAR%2` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬P x) x)) g)
  #|thm RING_SUM_IMAGE = |- ∀ r : ring('A), ∀ f : 'K -> 'L, ∀ g : 'L -> 'A, ∀ s : 'K -> bool, (∀ x y : 'K, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> ring_sum r (IMAGE f s) g = ring_sum r s (o g f)
  #|thm RING_SUM_EQ_GENERAL_INVERSES = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ t : 'L -> bool, ∀ f : 'K -> 'A, ∀ g : 'L -> 'A, ∀ h : 'K -> 'L, ∀ k : 'L -> 'K, (∀ y : 'L, IN y t ==> IN (k y) s ∧ h (k y) = y) ∧ (∀ x : 'K, IN x s ==> IN (h x) t ∧ k (h x) = x ∧ g (h x) = f x) ==> ring_sum r s f = ring_sum r t g
  #|thm RING_SUM_OFFSET = |- ∀ p : num, ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, ring_sum r (`..` (m + p) (n + p)) f = ring_sum r (`..` m n) (λ i : num, f (i + p))
  #|thm RING_SUM_CONST = |- ∀ r : ring('A), ∀ c : 'A, ∀ s : 'B -> bool, FINITE s ∧ IN c (ring_carrier r) ==> ring_sum r s (λ i : 'B, c) = ring_mul r (ring_of_num r (CARD s)) c
  #|thm RING_SUM_IMAGE_GEN = |- ∀ r : ring('A), ∀ f : 'K -> 'B, ∀ g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ==> ring_sum r s g = ring_sum r (IMAGE f s) (λ y : 'B, ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g)
  #|thm RING_BINOMIAL_THEOREM = |- ∀ r : ring('A), ∀ n : num, ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_pow r (ring_add r x y) n = ring_sum r (`..` 0 n) (λ k : num, ring_mul r (ring_of_num r (binom (n, k))) (ring_mul r (ring_pow r x k) (ring_pow r y (n - k))))
  #|thm RING_BINOMIAL_FRESHMAN = |- ∀ r : ring('A), ∀ x y : 'A, prime (ring_char r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_pow r (ring_add r x y) (ring_char r) = ring_add r (ring_pow r x (ring_char r)) (ring_pow r y (ring_char r))
  #|thm RING_SUM_DIFFS = |- ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n + 1 ==> IN (f i) (ring_carrier r)) ==> ring_sum r (`..` m n) (λ k : num, ring_sub r (f k) (f (k + 1))) = COND (m <= n) (ring_sub r (f m) (f (n + 1))) (ring_0 r)
  #|thm RING_SUM_DIFFS_ALT = |- ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n + 1 ==> IN (f i) (ring_carrier r)) ==> ring_sum r (`..` m n) (λ k : num, ring_sub r (f (k + 1)) (f k)) = COND (m <= n) (ring_sub r (f (n + 1)) (f m)) (ring_0 r)
  #|thm RING_GEOM_SERIES_GEN = |- ∀ r : ring('A), ∀ x y : 'A, ∀ n : num, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> ring_mul r (ring_sub r x y) (ring_sum r (`..` 0 n) (λ i : num, ring_mul r (ring_pow r x i) (ring_pow r y (n - i)))) = ring_sub r (ring_pow r x (SUC n)) (ring_pow r y (SUC n))
  #|thm RING_GEOM_SERIES = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> ring_mul r (ring_sub r x (ring_1 r)) (ring_sum r (`..` 0 n) (λ i : num, ring_pow r x i)) = ring_sub r (ring_pow r x (SUC n)) (ring_1 r)
  #|thm ring_product = |- ∀ s : 'K -> bool, ∀ r : ring('A), ∀ f : 'K -> 'A, ring_product r s f = iterate (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_mul r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r)))))) (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) (ring_carrier r)) x)) f
  #|thm NEUTRAL_RING_MUL = |- ∀ r : ring('A), neutral (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_mul r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r)))))) = ring_1 r
  #|thm MONOIDAL_RING_MUL = |- ∀ r : ring('A), monoidal (λ x y : 'A, COND (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_mul r x y) (COND (IN x (ring_carrier r)) y (COND (IN y (ring_carrier r)) x (`@` (λ z : 'A, ¬IN z (ring_carrier r))))))
  #|thm RING_PRODUCT = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, IN (ring_product r s f) (ring_carrier r)
  #|thm RING_PRODUCT_RESTRICT = [r : ring('?2)] |- ∀ s : '?1 -> bool, ∀ f : '?1 -> '?2, ring_product r (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ a : '?1, SETSPEC `GEN%PVAR%1` (IN a s ∧ IN (f a) (ring_carrier r)) a)) f = ring_product r s f
  #|thm RING_PRODUCT_SUPPORT = [r : ring('A)] |- ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ a : 'K, SETSPEC `GEN%PVAR%1` (IN a s ∧ ¬(f a = ring_1 r)) a)) f = ring_product r s f
  #|thm RING_PRODUCT_TRIVIAL = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, INFINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ IN (f i) (ring_carrier r) ∧ ¬(f i = ring_1 r)) i)) ==> ring_product r k f = ring_1 r
  #|thm RING_PRODUCT_CLAUSES = |- (∀ r : ring('A), ∀ f : 'K -> 'A, ring_product r EMPTY['K] f = ring_1 r) ∧ (∀ r : ring('A), ∀ x : 'K, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ==> ring_product r (INSERT x s) f = COND (IN (f x) (ring_carrier r) ==> IN x s) (ring_product r s f) (ring_mul r (f x) (ring_product r s f)))
  #|thm RING_PRODUCT_SING = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ a : 'K, ring_product r (INSERT a EMPTY['K]) f = COND (IN (f a) (ring_carrier r)) (f a) (ring_1 r)
  #|thm RING_PRODUCT_CLAUSES_NUMSEG_ALT = |- (∀ r : ring('A), ∀ m : num, ∀ f : num -> 'A, ring_product r (`..` m 0) f = COND (m = 0 ∧ IN (f 0) (ring_carrier r)) (f 0) (ring_1 r)) ∧ (∀ r : ring('A), ∀ m n : num, ∀ f : num -> 'A, ring_product r (`..` m (SUC n)) f = COND (m <= SUC n ∧ IN (f (SUC n)) (ring_carrier r)) (ring_mul r (f (SUC n)) (ring_product r (`..` m n) f)) (ring_product r (`..` m n) f))
  #|thm RING_PRODUCT_CLAUSES_NUMSEG = |- (∀ r : ring('A), ∀ m : num, ∀ f : num -> 'A, ring_product r (`..` m 0) f = COND (m = 0 ∧ IN (f 0) (ring_carrier r)) (f 0) (ring_1 r)) ∧ (∀ r : ring('A), ∀ m n : num, ∀ f : num -> 'A, ring_product r (`..` m (SUC n)) f = COND (m <= SUC n ∧ IN (f (SUC n)) (ring_carrier r)) (ring_mul r (ring_product r (`..` m n) f) (f (SUC n))) (ring_product r (`..` m n) f))
  #|thm RING_PRODUCT_CLAUSES_LEFT = |- ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, m <= n ==> ring_product r (`..` m n) f = COND (IN (f m) (ring_carrier r)) (ring_mul r (f m) (ring_product r (`..` (m + 1) n) f)) (ring_product r (`..` (m + 1) n) f)
  #|thm RING_PRODUCT_UNION = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE s ∧ FINITE t ∧ DISJOINT s t ==> ring_product r (UNION s t) f = ring_mul r (ring_product r s f) (ring_product r t f)
  #|thm RING_PRODUCT_INCL_EXCL = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE s ∧ FINITE t ==> ring_mul r (ring_product r s f) (ring_product r t f) = ring_mul r (ring_product r (UNION s t) f) (ring_product r (INTER s t) f)
  #|thm RING_PRODUCT_CLOSED = |- ∀ r : ring('A), ∀ P : 'A -> bool, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, P (ring_1 r) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P x ∧ P y ==> P (ring_mul r x y)) ∧ (∀ a : 'K, IN a s ==> P (f a)) ==> P (ring_product r s f)
  #|thm RING_PRODUCT_RELATED = |- ∀ r : ring('A), ∀ R : 'A -> 'A -> bool, ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, R (ring_1 r) (ring_1 r) ∧ (∀ x y x' y' : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN x' (ring_carrier r) ∧ IN y' (ring_carrier r) ∧ R x y ∧ R x' y' ==> R (ring_mul r x x') (ring_mul r y y')) ∧ FINITE s ∧ (∀ a : 'K, IN a s ==> (IN (f a) (ring_carrier r) <=> IN (g a) (ring_carrier r)) ∧ R (f a) (g a)) ==> R (ring_product r s f) (ring_product r s g)
  #|thm RING_PRODUCT_EQ_1 = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, (∀ a : 'K, IN a s ∧ IN (f a) (ring_carrier r) ==> f a = ring_1 r) ==> ring_product r s f = ring_1 r
  #|thm RING_PRODUCT_1 = |- ∀ r : ring('A), ∀ s : 'K -> bool, ring_product r s (λ i : 'K, ring_1 r) = ring_1 r
  #|thm RING_PRODUCT_0 = |- ∀ r : ring('A), ∀ s : 'K -> bool, ring_product r s (λ i : 'K, ring_0 r) = COND (s = EMPTY['K] ∨ INFINITE s) (ring_1 r) (ring_0 r)
  #|thm RING_PRODUCT_MUL = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ a : 'K, IN a s ==> IN (f a) (ring_carrier r) ∧ IN (g a) (ring_carrier r)) ==> ring_product r s (λ x : 'K, ring_mul r (f x) (g x)) = ring_mul r (ring_product r s f) (ring_product r s g)
  #|thm RING_PRODUCT_EQ = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, (∀ a : 'K, IN a s ==> f a = g a) ==> ring_product r s f = ring_product r s g
  #|thm RING_PRODUCT_DELTA = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ i : 'K, ∀ a : 'A, ring_product r s (λ j : 'K, COND (j = i) a (ring_1 r)) = COND (IN i s ∧ IN a (ring_carrier r)) a (ring_1 r)
  #|thm RING_PRODUCT_CONST = |- ∀ r : ring('A), ∀ x : 'A, ∀ s : 'K -> bool, FINITE s ∧ IN x (ring_carrier r) ==> ring_product r s (λ i : 'K, x) = ring_pow r x (CARD s)
  #|thm RING_PRODUCT_LMUL = |- ∀ r : ring('A), ∀ x : 'A, ∀ s : 'A -> bool, FINITE s ∧ IN x (ring_carrier r) ∧ (∀ y : 'A, IN y s ==> IN y (ring_carrier r)) ==> ring_product r s (λ y : 'A, ring_mul r x y) = ring_mul r (ring_pow r x (CARD s)) (ring_product r s (λ y : 'A, y))
  #|thm RING_PRODUCT_SWAP = |- ∀ r : ring('A), ∀ f : 'K -> 'L -> 'A, ∀ s : 'K -> bool, ∀ t : 'L -> bool, FINITE s ∧ FINITE t ∧ (∀ i : 'K, ∀ j : 'L, IN i s ∧ IN j t ==> IN (f i j) (ring_carrier r)) ==> ring_product r s (λ i : 'K, ring_product r t (f i)) = ring_product r t (λ j : 'L, ring_product r s (λ i : 'K, f i j))
  #|thm RING_PRODUCT_REFLECT = |- ∀ r : ring('A), ∀ x : num -> 'A, ∀ m n : num, (∀ i : num, m <= i ∧ i <= n ==> IN (x i) (ring_carrier r)) ==> ring_product r (`..` m n) x = COND (n < m) (ring_1 r) (ring_product r (`..` 0 (n - m)) (λ i : num, x (n - i)))
  #|thm RING_PRODUCT_SUPERSET = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ u v : 'K -> bool, SUBSET u v ∧ (∀ x : 'K, IN x v ∧ ¬IN x u ==> f x = ring_1 r) ==> ring_product r v f = ring_product r u f
  #|thm RING_PRODUCT_RESTRICT_SET = |- ∀ P : 'K -> bool, ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f = ring_product r s (λ x : 'K, COND (P x) (f x) (ring_1 r))
  #|thm RING_PRODUCT_CASES = |- ∀ r : ring('A), ∀ s P : 'K -> bool, ∀ f g : 'K -> 'A, FINITE s ==> ring_product r s (λ x : 'K, COND (P x) (f x) (g x)) = ring_mul r (ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x)) f) (ring_product r (GSPEC (λ `GEN%PVAR%2` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%2` (IN x s ∧ ¬P x) x)) g)
  #|thm RING_PRODUCT_IMAGE = |- ∀ r : ring('A), ∀ f : 'K -> 'L, ∀ g : 'L -> 'A, ∀ s : 'K -> bool, (∀ x y : 'K, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> ring_product r (IMAGE f s) g = ring_product r s (o g f)
  #|thm RING_PRODUCT_EQ_GENERAL_INVERSES = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ t : 'L -> bool, ∀ f : 'K -> 'A, ∀ g : 'L -> 'A, ∀ h : 'K -> 'L, ∀ k : 'L -> 'K, (∀ y : 'L, IN y t ==> IN (k y) s ∧ h (k y) = y) ∧ (∀ x : 'K, IN x s ==> IN (h x) t ∧ k (h x) = x ∧ g (h x) = f x) ==> ring_product r s f = ring_product r t g
  #|thm RING_PRODUCT_OFFSET = |- ∀ p : num, ∀ r : ring('A), ∀ f : num -> 'A, ∀ m n : num, ring_product r (`..` (m + p) (n + p)) f = ring_product r (`..` m n) (λ i : num, f (i + p))
  #|thm RING_PRODUCT_IMAGE_GEN = |- ∀ r : ring('A), ∀ f : 'K -> 'B, ∀ g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ==> ring_product r s g = ring_product r (IMAGE f s) (λ y : 'B, ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x s ∧ f x = y) x)) g)
  #|thm RING_PRODUCT_NSUM = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ e : 'K -> num, ∀ a : 'A, FINITE s ∧ IN a (ring_carrier r) ==> ring_pow r a (nsum s e) = ring_product r s (λ i : 'K, ring_pow r a (e i))
  #|thm ring_divides = |- ∀ b : 'A, ∀ r : ring('A), ∀ a : 'A, ring_divides r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∃ x : 'A, IN x (ring_carrier r) ∧ b = ring_mul r a x)
  #|thm ring_zerodivisor = |- ∀ a : 'A, ∀ r : ring('A), ring_zerodivisor r a <=> IN a (ring_carrier r) ∧ (∃ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ring_mul r a x = ring_0 r)
  #|thm ring_regular = |- ∀ r : ring('A), ∀ a : 'A, ring_regular r a <=> IN a (ring_carrier r) ∧ ¬ring_zerodivisor r a
  #|thm ring_nilpotent = |- ∀ a : 'A, ∀ r : ring('A), ring_nilpotent r a <=> IN a (ring_carrier r) ∧ (∃ n : num, ¬(n = 0) ∧ ring_pow r a n = ring_0 r)
  #|thm ring_unit = |- ∀ a : 'A, ∀ r : ring('A), ring_unit r a <=> IN a (ring_carrier r) ∧ (∃ x : 'A, IN x (ring_carrier r) ∧ ring_mul r a x = ring_1 r)
  #|thm ring_associates = |- ∀ r : ring('A), ∀ b a : 'A, ring_associates r a b <=> ring_divides r a b ∧ ring_divides r b a
  #|thm ring_coprime = |- ∀ a b : 'A, ∀ r : ring('A), ring_coprime r (a, b) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∀ d : 'A, ring_divides r d a ∧ ring_divides r d b ==> ring_unit r d)
  #|thm ring_inv = |- ∀ a : 'A, ∀ r : ring('A), ring_inv r a = COND (ring_unit r a) (`@` (λ x : 'A, IN x (ring_carrier r) ∧ ring_mul r a x = ring_1 r)) (ring_0 r)
  #|thm ring_div = |- ∀ a : 'A, ∀ r : ring('A), ∀ b : 'A, ring_div r a b = ring_mul r a (ring_inv r b)
  #|thm RING_DIVIDES_ALT = |- ∀ r : ring('A), ∀ a b : 'A, ring_divides r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∃ x : 'A, IN x (ring_carrier r) ∧ b = ring_mul r x a)
  #|thm RING_DIVIDES_IN_CARRIER = |- ∀ r : ring('A), ∀ a b : 'A, ring_divides r a b ==> IN a (ring_carrier r) ∧ IN b (ring_carrier r)
  #|thm RING_ZERODIVISOR_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_zerodivisor r a ==> IN a (ring_carrier r)
  #|thm RING_REGULAR_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_regular r a ==> IN a (ring_carrier r)
  #|thm RING_NILPOTENT_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_nilpotent r a ==> IN a (ring_carrier r)
  #|thm RING_UNIT_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> IN a (ring_carrier r)
  #|thm RING_ASSOCIATES_IN_CARRIER = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> IN a (ring_carrier r) ∧ IN a' (ring_carrier r)
  #|thm RING_COPRIME_IN_CARRIER = |- ∀ r : ring('A), ∀ a b : 'A, ring_coprime r (a, b) ==> IN a (ring_carrier r) ∧ IN b (ring_carrier r)
  #|thm RING_INV = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> IN (ring_inv r a) (ring_carrier r)
  #|thm RING_MUL_RINV = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> ring_mul r a (ring_inv r a) = ring_1 r
  #|thm RING_MUL_LINV = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> ring_mul r (ring_inv r a) a = ring_1 r
  #|thm RING_DIV = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> IN (ring_div r a b) (ring_carrier r)
  #|thm RING_CLAUSES = |- (∀ r : ring('A), IN (ring_0 r) (ring_carrier r)) ∧ (∀ r : ring('A), IN (ring_1 r) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ n : num, IN (ring_of_num r n) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> IN (ring_neg r x) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> IN (ring_inv r x) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_add r x y) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_sub r x y) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_mul r x y) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IN (ring_div r x y) (ring_carrier r)) ∧ (∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> IN (ring_pow r x n) (ring_carrier r))
  #|thm RING_RINV_UNIQUE = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_mul r a b = ring_1 r ==> ring_inv r a = b
  #|thm RING_LINV_UNIQUE = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_mul r a b = ring_1 r ==> ring_inv r b = a
  #|thm RING_INV_1 = |- ∀ r : ring('A), ring_inv r (ring_1 r) = ring_1 r
  #|thm RING_DIV_1 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_div r x (ring_1 r) = x
  #|thm RING_1_DIV = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_div r (ring_1 r) x = ring_inv r x
  #|thm RING_INV_ZERO = |- ∀ r : ring('A), ∀ x : 'A, ¬ring_unit r x ==> ring_inv r x = ring_0 r
  #|thm RING_INV_MUL = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_inv r (ring_mul r a b) = ring_mul r (ring_inv r a) (ring_inv r b)
  #|thm RING_INV_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> ring_inv r (ring_pow r x n) = ring_pow r (ring_inv r x) n
  #|thm RING_POW_INV = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> ring_pow r (ring_inv r x) n = ring_inv r (ring_pow r x n)
  #|thm RING_INV_INV = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> ring_inv r (ring_inv r a) = a
  #|thm RING_MUL_RINV_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_mul r x (ring_inv r x) = ring_1 r <=> ring_unit r x)
  #|thm RING_MUL_LINV_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_mul r (ring_inv r x) x = ring_1 r <=> ring_unit r x)
  #|thm RING_UNIT_DIVIDES = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a <=> ring_divides r a (ring_1 r)
  #|thm RING_UNIT_0 = |- ∀ r : ring('A), ring_unit r (ring_0 r) <=> trivial_ring r
  #|thm RING_INV_0 = |- ∀ r : ring('A), ring_inv r (ring_0 r) = ring_0 r
  #|thm RING_UNIT_1 = |- ∀ r : ring('A), ring_unit r (ring_1 r)
  #|thm RING_UNIT_NEG = |- ∀ r : ring('A), ∀ x : 'A, ring_unit r x ==> ring_unit r (ring_neg r x)
  #|thm RING_UNIT_NEG_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_unit r (ring_neg r x) <=> ring_unit r x)
  #|thm RING_UNIT_INV = |- ∀ r : ring('A), ∀ x : 'A, ring_unit r x ==> ring_unit r (ring_inv r x)
  #|thm RING_UNIT_MUL = |- ∀ r : ring('A), ∀ x y : 'A, ring_unit r x ∧ ring_unit r y ==> ring_unit r (ring_mul r x y)
  #|thm RING_UNIT_DIV = |- ∀ r : ring('A), ∀ x y : 'A, ring_unit r x ∧ ring_unit r y ==> ring_unit r (ring_div r x y)
  #|thm RING_MUL_IMP_UNITS = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_mul r a b = ring_1 r ==> ring_unit r a ∧ ring_unit r b
  #|thm RING_UNIT_MUL_EQ = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_unit r (ring_mul r x y) <=> ring_unit r x ∧ ring_unit r y)
  #|thm RING_UNIT_POW = |- ∀ r : ring('A), ∀ a : 'A, ∀ n : num, ring_unit r a ==> ring_unit r (ring_pow r a n)
  #|thm RING_UNIT_POW_EQ = |- ∀ r : ring('A), ∀ a : 'A, ∀ n : num, IN a (ring_carrier r) ==> (ring_unit r (ring_pow r a n) <=> n = 0 ∨ ring_unit r a)
  #|thm RING_UNIT_DIVIDES_ANY = |- ∀ r : ring('A), ∀ a b : 'A, ring_unit r a ∧ IN b (ring_carrier r) ==> ring_divides r a b
  #|thm RING_UNIT_DIVISOR = |- ∀ r : ring('A), ∀ u v : 'A, ring_unit r u ∧ ring_divides r v u ==> ring_unit r v
  #|thm RING_UNIT_PRODUCT = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, FINITE k ==> (ring_unit r (ring_product r k f) <=> (∀ i : 'K, IN i k ∧ IN (f i) (ring_carrier r) ==> ring_unit r (f i)))
  #|thm RING_MUL_LCANCEL = |- ∀ r : ring('A), ∀ a x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_unit r a ∧ ring_mul r a x = ring_mul r a y ==> x = y
  #|thm RING_MUL_RCANCEL = |- ∀ r : ring('A), ∀ a x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_unit r a ∧ ring_mul r x a = ring_mul r y a ==> x = y
  #|thm RING_DIVIDES_REFL = |- ∀ r : ring('A), ∀ a : 'A, ring_divides r a a <=> IN a (ring_carrier r)
  #|thm RING_DIVIDES_TRANS = |- ∀ r : ring('A), ∀ a b c : 'A, ring_divides r a b ∧ ring_divides r b c ==> ring_divides r a c
  #|thm RING_DIVIDES_MORE_DIVISORS = |- ∀ r : ring('A), ∀ a b : 'A, ring_divides r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∀ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ==> ring_divides r d b)
  #|thm RING_DIVIDES_ANTISYM = |- ∀ r : ring('A), ∀ a b : 'A, ring_divides r a b ∧ ring_divides r b a <=> ring_associates r a b
  #|thm RING_DIVIDES_ASSOCIATES = |- ∀ r : ring('A), ∀ a b : 'A, ring_associates r a b ==> ring_divides r a b
  #|thm RING_DIVIDES_0 = |- ∀ r : ring('A), ∀ a : 'A, ring_divides r a (ring_0 r) <=> IN a (ring_carrier r)
  #|thm RING_DIVIDES_ZERO = |- ∀ r : ring('A), ∀ a : 'A, ring_divides r (ring_0 r) a <=> a = ring_0 r
  #|thm RING_DIVIDES_1 = |- ∀ r : ring('A), ∀ a : 'A, ring_divides r (ring_1 r) a <=> IN a (ring_carrier r)
  #|thm RING_DIVIDES_ONE = |- ∀ r : ring('A), ∀ a : 'A, ring_divides r a (ring_1 r) <=> ring_unit r a
  #|thm RING_UNIT_DIVIDES_ALL = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a <=> (∀ b : 'A, IN b (ring_carrier r) ==> ring_divides r a b)
  #|thm RING_DIVIDES_ADD = |- ∀ r : ring('A), ∀ a b d : 'A, ring_divides r d a ∧ ring_divides r d b ==> ring_divides r d (ring_add r a b)
  #|thm RING_DIVIDES_SUB = |- ∀ r : ring('A), ∀ a b d : 'A, ring_divides r d a ∧ ring_divides r d b ==> ring_divides r d (ring_sub r a b)
  #|thm RING_DIVIDES_LNEG = |- ∀ r : ring('A), ∀ a d : 'A, ring_divides r d a ==> ring_divides r (ring_neg r d) a
  #|thm RING_DIVIDES_NEG = |- ∀ r : ring('A), ∀ a d : 'A, ring_divides r d a ==> ring_divides r d (ring_neg r a)
  #|thm RING_DIVIDES_NEG_EQ = |- (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_divides r (ring_neg r x) y <=> ring_divides r x y)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_divides r x (ring_neg r y) <=> ring_divides r x y))
  #|thm RING_DIVIDES_RMUL = |- ∀ r : ring('A), ∀ a b d : 'A, ring_divides r d a ∧ IN b (ring_carrier r) ==> ring_divides r d (ring_mul r a b)
  #|thm RING_DIVIDES_LMUL = |- ∀ r : ring('A), ∀ a b d : 'A, IN a (ring_carrier r) ∧ ring_divides r d b ==> ring_divides r d (ring_mul r a b)
  #|thm RING_DIVIDES_LMUL_REV = |- ∀ r : ring('A), ∀ d a x : 'A, IN x (ring_carrier r) ∧ IN d (ring_carrier r) ∧ ring_divides r (ring_mul r x d) a ==> ring_divides r d a
  #|thm RING_DIVIDES_RMUL_REV = |- ∀ r : ring('A), ∀ d a x : 'A, IN x (ring_carrier r) ∧ IN d (ring_carrier r) ∧ ring_divides r (ring_mul r d x) a ==> ring_divides r d a
  #|thm RING_DIVIDES_MUL2 = |- ∀ r : ring('A), ∀ a b c d : 'A, ring_divides r a b ∧ ring_divides r c d ==> ring_divides r (ring_mul r a c) (ring_mul r b d)
  #|thm RING_DIVIDES_LMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, IN a (ring_carrier r) ∧ ring_divides r b c ==> ring_divides r (ring_mul r a b) (ring_mul r a c)
  #|thm RING_DIVIDES_RMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, ring_divides r a b ∧ IN c (ring_carrier r) ==> ring_divides r (ring_mul r a c) (ring_mul r b c)
  #|thm RING_DIVIDES_SUB_POW = |- ∀ r : ring('A), ∀ a b : 'A, ∀ n : num, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(n = 0) ==> ring_divides r (ring_sub r a b) (ring_sub r (ring_pow r a n) (ring_pow r b n))
  #|thm RING_DIVIDES_PRODUCTS = |- ∀ r : ring('A), ∀ f g : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ i : 'K, IN i s ==> ring_divides r (f i) (g i)) ==> ring_divides r (ring_product r s f) (ring_product r s g)
  #|thm RING_DIVIDES_PRODUCT_SUBSET = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s t : 'K -> bool, FINITE t ∧ SUBSET s t ==> ring_divides r (ring_product r s f) (ring_product r t f)
  #|thm RING_ASSOCIATES_REFL = |- ∀ r : ring('A), ∀ a : 'A, ring_associates r a a <=> IN a (ring_carrier r)
  #|thm RING_ASSOCIATES_SYM = |- ∀ r : ring('A), ∀ a b : 'A, ring_associates r a b <=> ring_associates r b a
  #|thm RING_ASSOCIATES_TRANS = |- ∀ r : ring('A), ∀ a b c : 'A, ring_associates r a b ∧ ring_associates r b c ==> ring_associates r a c
  #|thm RING_ASSOCIATES_SAME_DIVISORS = |- ∀ r : ring('A), ∀ a b : 'A, ring_associates r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∀ d : 'A, IN d (ring_carrier r) ==> (ring_divides r d a <=> ring_divides r d b))
  #|thm RING_ASSOCIATES_0 = |- (∀ r : ring('A), ∀ a : 'A, ring_associates r a (ring_0 r) <=> a = ring_0 r) ∧ (∀ r : ring('A), ∀ a : 'A, ring_associates r (ring_0 r) a <=> a = ring_0 r)
  #|thm RING_ASSOCIATES_1 = |- (∀ r : ring('A), ∀ a : 'A, ring_associates r a (ring_1 r) <=> ring_unit r a) ∧ (∀ r : ring('A), ∀ a : 'A, ring_associates r (ring_1 r) a <=> ring_unit r a)
  #|thm RING_ASSOCIATES_LNEG = |- ∀ r : ring('A), ∀ a d : 'A, ring_associates r d a ==> ring_associates r (ring_neg r d) a
  #|thm RING_ASSOCIATES_NEG = |- ∀ r : ring('A), ∀ a d : 'A, ring_associates r d a ==> ring_associates r d (ring_neg r a)
  #|thm RING_ASSOCIATES_NEG_EQ = |- (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_associates r (ring_neg r x) y <=> ring_associates r x y)) ∧ (∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_associates r x (ring_neg r y) <=> ring_associates r x y))
  #|thm RING_ASSOCIATES_MUL = |- ∀ r : ring('?1), ∀ a a' b b' : '?1, ring_associates r a a' ∧ ring_associates r b b' ==> ring_associates r (ring_mul r a b) (ring_mul r a' b')
  #|thm RING_ASSOCIATES_POW = |- ∀ r : ring('A), ∀ a a' : 'A, ∀ n : num, ring_associates r a a' ==> ring_associates r (ring_pow r a n) (ring_pow r a' n)
  #|thm RING_ASSOCIATES_PRODUCT = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f g : 'K -> 'A, FINITE k ∧ (∀ i : 'K, IN i k ==> ring_associates r (f i) (g i)) ==> ring_associates r (ring_product r k f) (ring_product r k g)
  #|thm RING_ZERODIVISOR_0 = |- ∀ r : ring('A), ring_zerodivisor r (ring_0 r) <=> ¬trivial_ring r
  #|thm RING_REGULAR_0 = |- ∀ r : ring('A), ring_regular r (ring_0 r) <=> trivial_ring r
  #|thm RING_ZERODIVISOR_1 = |- ∀ r : ring('A), ¬ring_zerodivisor r (ring_1 r)
  #|thm RING_REGULAR_1 = |- ∀ r : ring('A), ring_regular r (ring_1 r)
  #|thm RING_ZERODIVISOR_LMUL = |- ∀ r : ring('A), ∀ a x : 'A, IN a (ring_carrier r) ∧ ring_zerodivisor r x ==> ring_zerodivisor r (ring_mul r a x)
  #|thm RING_ZERODIVISOR_RMUL = |- ∀ r : ring('A), ∀ x a : 'A, ring_zerodivisor r x ∧ IN a (ring_carrier r) ==> ring_zerodivisor r (ring_mul r x a)
  #|thm RING_ZERODIVISOR_MUL = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_zerodivisor r (ring_mul r x y) <=> ring_zerodivisor r x ∨ ring_zerodivisor r y)
  #|thm RING_ZERODIVISOR_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> (ring_zerodivisor r (ring_pow r x n) <=> ¬(n = 0) ∧ ring_zerodivisor r x)
  #|thm RING_REGULAR_MUL_EQ = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_regular r (ring_mul r x y) <=> ring_regular r x ∧ ring_regular r y)
  #|thm RING_REGULAR_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> (ring_regular r (ring_pow r x n) <=> n = 0 ∨ ring_regular r x)
  #|thm RING_REGULAR_MUL = |- ∀ r : ring('A), ∀ x y : 'A, ring_regular r x ∧ ring_regular r y ==> ring_regular r (ring_mul r x y)
  #|thm RING_ZERODIVISOR_NEG = |- ∀ r : ring('A), ∀ x : 'A, ring_zerodivisor r x ==> ring_zerodivisor r (ring_neg r x)
  #|thm RING_ZERODIVISOR_NEG_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_zerodivisor r (ring_neg r x) <=> ring_zerodivisor r x)
  #|thm RING_REGULAR_NEG = |- ∀ r : ring('A), ∀ x : 'A, ring_regular r x ==> ring_regular r (ring_neg r x)
  #|thm RING_REGULAR_NEG_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_regular r (ring_neg r x) <=> ring_regular r x)
  #|thm RING_ZERODIVISOR_IMP_NONUNIT = |- ∀ r : ring('A), ∀ x : 'A, ring_zerodivisor r x ==> ¬ring_unit r x
  #|thm RING_UNIT_IMP_REGULAR = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> ring_regular r a
  #|thm RING_DIVIDES_UNIT = |- ∀ r : ring('A), ∀ u v : 'A, ring_unit r u ==> (ring_divides r v u <=> ring_unit r v)
  #|thm RING_COPRIME_REFL = |- ∀ r : ring('A), ∀ a : 'A, ring_coprime r (a, a) <=> ring_unit r a
  #|thm RING_COPRIME_SYM = |- ∀ r : ring('A), ∀ a b : 'A, ring_coprime r (a, b) <=> ring_coprime r (b, a)
  #|thm RING_COPRIME_0 = |- (∀ r : ring('A), ∀ a : 'A, ring_coprime r (ring_0 r, a) <=> ring_unit r a) ∧ (∀ r : ring('A), ∀ a : 'A, ring_coprime r (a, ring_0 r) <=> ring_unit r a)
  #|thm RING_COPRIME_00 = |- ∀ r : ring('A), ring_coprime r (ring_0 r, ring_0 r) <=> trivial_ring r
  #|thm RING_COPRIME_DIVISORS = |- ∀ r : ring('A), ∀ a b d e : 'A, ring_divides r d a ∧ ring_divides r e b ∧ ring_coprime r (a, b) ==> ring_coprime r (d, e)
  #|thm RING_COPRIME_UNIT = |- (∀ r : ring('A), ∀ a b : 'A, ring_unit r a ∧ IN b (ring_carrier r) ==> ring_coprime r (a, b)) ∧ (∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ ring_unit r b ==> ring_coprime r (a, b))
  #|thm RING_ASSOCIATES_RMUL = |- ∀ r : ring('A), ∀ a u : 'A, IN a (ring_carrier r) ∧ ring_unit r u ==> ring_associates r a (ring_mul r a u)
  #|thm RING_ASSOCIATES_LMUL = |- ∀ r : ring('A), ∀ a u : 'A, ring_unit r u ∧ IN a (ring_carrier r) ==> ring_associates r a (ring_mul r u a)
  #|thm RING_ASSOCIATES_DIVIDES = |- ∀ r : ring('A), ∀ a b a' b' : 'A, ring_associates r a a' ∧ ring_associates r b b' ==> (ring_divides r a b <=> ring_divides r a' b')
  #|thm RING_ASSOCIATES_ASSOCIATES = |- ∀ r : ring('A), ∀ a b a' b' : 'A, ring_associates r a a' ∧ ring_associates r b b' ==> (ring_associates r a b <=> ring_associates r a' b')
  #|thm RING_ASSOCIATES_UNIT = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (ring_unit r a <=> ring_unit r a')
  #|thm RING_ASSOCIATES_EQ_0 = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (a = ring_0 r <=> a' = ring_0 r)
  #|thm RING_ASSOCIATES_COPRIME = |- ∀ r : ring('A), ∀ a b a' b' : 'A, ring_associates r a a' ∧ ring_associates r b b' ==> (ring_coprime r (a, b) <=> ring_coprime r (a', b'))
  #|thm RING_ASSOCIATES_ZERODIVISOR = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (ring_zerodivisor r a <=> ring_zerodivisor r a')
  #|thm RING_ASSOCIATES_REGULAR = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (ring_regular r a <=> ring_regular r a')
  #|thm RING_ASSOCIATES_NILPOTENT = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (ring_nilpotent r a <=> ring_nilpotent r a')
  #|thm RING_NILPOTENT_0 = |- ∀ r : ring('?1), ring_nilpotent r (ring_0 r)
  #|thm RING_NILPOTENT_1 = |- ∀ r : ring('A), ring_nilpotent r (ring_1 r) <=> trivial_ring r
  #|thm RING_NILPOTENT = |- ∀ r : ring('A), ∀ a : 'A, ring_nilpotent r a <=> IN a (ring_carrier r) ∧ (∃ n : num, ring_pow r a n = ring_0 r)
  #|thm RING_NILPOTENT_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ∧ ¬(n = 0) ==> (ring_nilpotent r (ring_pow r x n) <=> ring_nilpotent r x)
  #|thm RING_NILPOTENT_IMP_ZERODIVISOR = |- ∀ r : ring('A), ∀ a : 'A, ¬trivial_ring r ∧ ring_nilpotent r a ==> ring_zerodivisor r a
  #|thm RING_NILPOTENT_NEG = |- ∀ r : ring('A), ∀ x : 'A, ring_nilpotent r x ==> ring_nilpotent r (ring_neg r x)
  #|thm RING_NILPOTENT_NEG_EQ = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_nilpotent r (ring_neg r x) <=> ring_nilpotent r x)
  #|thm RING_UNIT_IDEMPOTENT_EQ_1 = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ∧ ring_mul r a a = a <=> a = ring_1 r
  #|thm subring_of = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r <=> SUBSET s (ring_carrier r) ∧ IN (ring_0 r) s ∧ IN (ring_1 r) s ∧ (∀ x : 'A, IN x s ==> IN (ring_neg r x) s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> IN (ring_add r x y) s) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> IN (ring_mul r x y) s)
  #|thm subring_generated = |- ∀ s : 'A -> bool, ∀ r : ring('A), subring_generated r s = ring (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ h : 'A -> bool, SETSPEC `GEN%PVAR%1` (subring_of h r ∧ SUBSET (INTER (ring_carrier r) s) h) h)), ring_0 r, ring_1 r, ring_neg r, ring_add r, ring_mul r)
  #|thm IN_SUBRING_0 = |- ∀ r : ring('A), ∀ h : 'A -> bool, subring_of h r ==> IN (ring_0 r) h
  #|thm IN_SUBRING_1 = |- ∀ r : ring('A), ∀ h : 'A -> bool, subring_of h r ==> IN (ring_1 r) h
  #|thm IN_SUBRING_NEG = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x : 'A, subring_of h r ∧ IN x h ==> IN (ring_neg r x) h
  #|thm IN_SUBRING_ADD = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, subring_of h r ∧ IN x h ∧ IN y h ==> IN (ring_add r x y) h
  #|thm IN_SUBRING_MUL = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, subring_of h r ∧ IN x h ∧ IN y h ==> IN (ring_mul r x y) h
  #|thm IN_SUBRING_SUB = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, subring_of h r ∧ IN x h ∧ IN y h ==> IN (ring_sub r x y) h
  #|thm IN_SUBRING_POW = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x : 'A, ∀ n : num, subring_of h r ∧ IN x h ==> IN (ring_pow r x n) h
  #|thm IN_SUBRING_NUM = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ n : num, subring_of s r ==> IN (ring_of_num r n) s
  #|thm IN_SUBRING_INT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ n : int, subring_of s r ==> IN (ring_of_int r n) s
  #|thm IN_SUBRING_SUM = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, subring_of h r ∧ (∀ a : 'K, IN a s ==> IN (f a) h) ==> IN (ring_sum r s f) h
  #|thm IN_SUBRING_PRODUCT = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, subring_of h r ∧ (∀ a : 'K, IN a s ==> IN (f a) h) ==> IN (ring_product r s f) h
  #|thm SUBRING_OF_INTERS = |- ∀ r : ring('A), ∀ gs : ('A -> bool) -> bool, (∀ g : 'A -> bool, IN g gs ==> subring_of g r) ∧ ¬(gs = EMPTY['A -> bool]) ==> subring_of (INTERS gs) r
  #|thm SUBRING_OF_INTER = |- ∀ r : ring('A), ∀ g h : 'A -> bool, subring_of g r ∧ subring_of h r ==> subring_of (INTER g h) r
  #|thm SUBRING_OF_UNIONS = |- ∀ r : ring('A), ∀ u : ('A -> bool) -> bool, ¬(u = EMPTY['A -> bool]) ∧ (∀ h : 'A -> bool, IN h u ==> subring_of h r) ∧ (∀ g h : 'A -> bool, IN g u ∧ IN h u ==> SUBSET g h ∨ SUBSET h g) ==> subring_of (UNIONS u) r
  #|thm SUBRING_OF_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r ==> SUBSET s (ring_carrier r)
  #|thm SUBRING_OF_IMP_NONEMPTY = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r ==> ¬(s = EMPTY['A])
  #|thm CARRIER_SUBRING_OF = |- ∀ r : ring('A), subring_of (ring_carrier r) r
  #|thm PRIME_SUBRING = |- ∀ r : ring('A), subring_of (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : int, SETSPEC `GEN%PVAR%1` (IN x UNIV[int]) (ring_of_int r x))) r
  #|thm PRIME_SUBRING_MINIMAL = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r ==> SUBSET (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : int, SETSPEC `GEN%PVAR%1` (IN x UNIV[int]) (ring_of_int r x))) s
  #|thm SUBRING_GENERATED = |- (∀ r : ring('A), ∀ s : 'A -> bool, ring_carrier (subring_generated r s) = INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ h : 'A -> bool, SETSPEC `GEN%PVAR%1` (subring_of h r ∧ SUBSET (INTER (ring_carrier r) s) h) h))) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_0 (subring_generated r s) = ring_0 r) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_1 (subring_generated r s) = ring_1 r) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_neg (subring_generated r s) = ring_neg r) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_add (subring_generated r s) = ring_add r) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_mul (subring_generated r s) = ring_mul r)
  #|thm SUBRING_GENERATED_EQ = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_generated r s = r <=> ring_carrier (subring_generated r s) = ring_carrier r
  #|thm RING_SUB_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_sub (subring_generated r s) = ring_sub r
  #|thm RING_POW_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_pow (subring_generated r s) = ring_pow r
  #|thm RING_OF_NUM_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_of_num (subring_generated r s) = ring_of_num r
  #|thm RING_OF_INT_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_of_int (subring_generated r s) = ring_of_int r
  #|thm RING_0_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, IN (ring_0 r) (ring_carrier (subring_generated r s))
  #|thm RING_1_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, IN (ring_1 r) (ring_carrier (subring_generated r s))
  #|thm RING_NEG_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x (ring_carrier (subring_generated r s)) ==> IN (ring_neg r x) (ring_carrier (subring_generated r s))
  #|thm RING_ADD_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x y : 'A, IN x (ring_carrier (subring_generated r s)) ∧ IN y (ring_carrier (subring_generated r s)) ==> IN (ring_add r x y) (ring_carrier (subring_generated r s))
  #|thm RING_MUL_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x y : 'A, IN x (ring_carrier (subring_generated r s)) ∧ IN y (ring_carrier (subring_generated r s)) ==> IN (ring_mul r x y) (ring_carrier (subring_generated r s))
  #|thm RING_POW_IN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, ∀ n : num, IN x (ring_carrier (subring_generated r s)) ==> IN (ring_pow r x n) (ring_carrier (subring_generated r s))
  #|thm SUBRING_GENERATED_RESTRICT = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_generated r s = subring_generated r (INTER (ring_carrier r) s)
  #|thm SUBRING_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of (ring_carrier (subring_generated r s)) r
  #|thm SUBRING_GENERATED_MONO = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s t ==> SUBSET (ring_carrier (subring_generated r s)) (ring_carrier (subring_generated r t))
  #|thm SUBRING_GENERATED_MINIMAL = |- ∀ r : ring('A), ∀ h s : 'A -> bool, SUBSET s h ∧ subring_of h r ==> SUBSET (ring_carrier (subring_generated r s)) h
  #|thm SUBRINGS_GENERATED_EQ = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier (subring_generated r t)) ∧ SUBSET t (ring_carrier (subring_generated r s)) ==> subring_generated r s = subring_generated r t
  #|thm SUBRING_GENERATED_INDUCT = |- ∀ r : ring('A), ∀ P s : 'A -> bool, (∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> P x) ∧ P (ring_0 r) ∧ P (ring_1 r) ∧ (∀ x : 'A, P x ==> P (ring_neg r x)) ∧ (∀ x y : 'A, P x ∧ P y ==> P (ring_add r x y)) ∧ (∀ x y : 'A, P x ∧ P y ==> P (ring_mul r x y)) ==> (∀ x : 'A, IN x (ring_carrier (subring_generated r s)) ==> P x)
  #|thm SUBRING_GENERATED_INDUCT_STRONG = |- ∀ r : ring('A), ∀ P s : 'A -> bool, (∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> P x) ∧ P (ring_0 r) ∧ P (ring_1 r) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ P x ==> P (ring_neg r x)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P x ∧ P y ==> P (ring_add r x y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P x ∧ P y ==> P (ring_mul r x y)) ==> (∀ x : 'A, IN x (ring_carrier (subring_generated r s)) ==> P x)
  #|thm RING_CARRIER_SUBRING_GENERATED_SUBSET = |- ∀ r : ring('A), ∀ h : 'A -> bool, SUBSET (ring_carrier (subring_generated r h)) (ring_carrier r)
  #|thm SUBRING_OF_SUBRING_GENERATED_EQ = |- ∀ r : ring('A), ∀ h k : 'A -> bool, subring_of h (subring_generated r k) <=> subring_of h r ∧ SUBSET h (ring_carrier (subring_generated r k))
  #|thm SUBRING_GENERATED_SUPERSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_generated r s = r <=> SUBSET (ring_carrier r) (ring_carrier (subring_generated r s))
  #|thm FINITE_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, FINITE (ring_carrier r) ==> FINITE (ring_carrier (subring_generated r s))
  #|thm SUBRING_GENERATED_SUBSET_CARRIER = |- ∀ r : ring('A), ∀ h : 'A -> bool, SUBSET (INTER (ring_carrier r) h) (ring_carrier (subring_generated r h))
  #|thm SUBSET_CARRIER_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET s t ==> SUBSET s (ring_carrier (subring_generated r t))
  #|thm CARRIER_SUBRING_GENERATED_SUBRING = |- ∀ r : ring('A), ∀ h : 'A -> bool, subring_of h r ==> ring_carrier (subring_generated r h) = h
  #|thm SUBRING_GENERATED_MINIMAL_EQ = |- ∀ r : ring('A), ∀ h s : 'A -> bool, subring_of h r ==> (SUBSET (ring_carrier (subring_generated r s)) h <=> SUBSET (INTER (ring_carrier r) s) h)
  #|thm SUBRING_OF_SUBRING_GENERATED_SUBRING_EQ = |- ∀ r : ring('A), ∀ h k : 'A -> bool, subring_of k r ==> (subring_of h (subring_generated r k) <=> subring_of h r ∧ SUBSET h k)
  #|thm SUBRING_GENERATED_RING_CARRIER = |- ∀ r : ring('A), subring_generated r (ring_carrier r) = r
  #|thm SUBRING_OF_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ g h : 'A -> bool, subring_of g r ∧ SUBSET g h ==> subring_of g (subring_generated r h)
  #|thm SUBRING_GENERATED_SUBSET_CARRIER_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> SUBSET s (ring_carrier (subring_generated r s))
  #|thm SUBRING_GENERATED_REFL = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET (ring_carrier r) s ==> subring_generated r s = r
  #|thm SUBRING_GENERATED_INC = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (ring_carrier r) ∧ IN x s ==> IN x (ring_carrier (subring_generated r s))
  #|thm SUBRING_GENERATED_INC_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> IN x (ring_carrier (subring_generated r s))
  #|thm SUBRING_OF_SUBRING_GENERATED_REV = |- ∀ r : ring('A), ∀ g h : 'A -> bool, subring_of g (subring_generated r h) ==> subring_of g r
  #|thm TRIVIAL_RING_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, trivial_ring (subring_generated r s) <=> trivial_ring r
  #|thm SUBRING_GENERATED_BY_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_generated r (ring_carrier (subring_generated r s)) = subring_generated r s
  #|thm SUBRING_GENERATED_INSERT_ZERO = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_generated r (INSERT (ring_0 r) s) = subring_generated r s
  #|thm RING_CARRIER_SUBRING_GENERATED_MONO = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET (ring_carrier (subring_generated (subring_generated r s) t)) (ring_carrier (subring_generated r t))
  #|thm SUBRING_GENERATED_IDEMPOT_GEN = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier (subring_generated r t)) ==> subring_generated (subring_generated r t) s = subring_generated r s
  #|thm SUBRING_GENERATED_IDEMPOT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s t ==> subring_generated (subring_generated r t) s = subring_generated r s
  #|thm SUBRING_GENERATED_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s t : 'A -> bool, subring_of s r ∧ subring_of t r ==> subring_generated (subring_generated r s) t = subring_generated r (INTER s t)
  #|thm SUBRING_GENERATED_BY_SUBRING_GENERATED_IDEMPOT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s t ==> subring_generated (subring_generated r t) (ring_carrier (subring_generated r s)) = subring_generated r s
  #|thm SUBRING_GENERATED_UNION_LEFT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, subring_generated r (UNION (ring_carrier (subring_generated r s)) t) = subring_generated r (UNION s t)
  #|thm SUBRING_GENERATED_UNION_RIGHT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, subring_generated r (UNION s (ring_carrier (subring_generated r t))) = subring_generated r (UNION s t)
  #|thm SUBRING_GENERATED_UNION = |- ∀ r : ring('A), ∀ s t : 'A -> bool, subring_generated r (UNION (ring_carrier (subring_generated r s)) (ring_carrier (subring_generated r t))) = subring_generated r (UNION s t)
  #|thm RING_CHAR_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_char (subring_generated r s) = ring_char r
  #|thm IN_SUBRING_GENERATED_FINITARY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x (ring_carrier (subring_generated r s)) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ IN x (ring_carrier (subring_generated r t)))
  #|thm SUBRING_GENERATED_FINITARY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_carrier (subring_generated r s) = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (FINITE t ∧ SUBSET t s) (ring_carrier (subring_generated r t))))
  #|thm SUBSET_SUBRING_GENERATED_FINITARY = |- ∀ r : ring('A), ∀ s u : 'A -> bool, FINITE u ∧ SUBSET u (ring_carrier (subring_generated r s)) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ SUBSET u (ring_carrier (subring_generated r t)))
  #|thm SUBRING_GENERATED_PRIME_SUBRING = |- ∀ r : ring('A), subring_generated r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : int, SETSPEC `GEN%PVAR%1` (IN x UNIV[int]) (ring_of_int r x))) = subring_generated r (INSERT (ring_0 r) EMPTY['A])
  #|thm RING_CARRIER_SUBRING_GENERATED_0 = |- ∀ r : ring('A), ring_carrier (subring_generated r (INSERT (ring_0 r) EMPTY['A])) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : int, SETSPEC `GEN%PVAR%1` (IN x UNIV[int]) (ring_of_int r x))
  #|thm ring_ideal = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j <=> SUBSET j (ring_carrier r) ∧ IN (ring_0 r) j ∧ (∀ x : 'A, IN x j ==> IN (ring_neg r x) j) ∧ (∀ x y : 'A, IN x j ∧ IN y j ==> IN (ring_add r x y) j) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y j ==> IN (ring_mul r x y) j)
  #|thm RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j <=> SUBSET j (ring_carrier r) ∧ IN (ring_0 r) j ∧ (∀ x y : 'A, IN x j ∧ IN y j ==> IN (ring_add r x y) j) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y j ==> IN (ring_mul r x y) j)
  #|thm RING_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_ideal r s ==> SUBSET s (ring_carrier r)
  #|thm RING_IDEAL_IMP_NONEMPTY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_ideal r s ==> ¬(s = EMPTY['A])
  #|thm RING_IDEAL_0 = |- ∀ r : ring('A), ring_ideal r (INSERT (ring_0 r) EMPTY['A])
  #|thm IN_RING_IDEAL_0 = |- ∀ r : ring('A), ∀ h : 'A -> bool, ring_ideal r h ==> IN (ring_0 r) h
  #|thm IN_RING_IDEAL_NEG = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x : 'A, ring_ideal r h ∧ IN x h ==> IN (ring_neg r x) h
  #|thm IN_RING_IDEAL_ADD = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, ring_ideal r h ∧ IN x h ∧ IN y h ==> IN (ring_add r x y) h
  #|thm IN_RING_IDEAL_SUB = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, ring_ideal r h ∧ IN x h ∧ IN y h ==> IN (ring_sub r x y) h
  #|thm IN_RING_IDEAL_MUL = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, ring_ideal r h ∧ IN x h ∧ IN y h ==> IN (ring_mul r x y) h
  #|thm IN_RING_IDEAL_LMUL = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, ring_ideal r h ∧ IN x (ring_carrier r) ∧ IN y h ==> IN (ring_mul r x y) h
  #|thm IN_RING_IDEAL_RMUL = |- ∀ r : ring('A), ∀ h : 'A -> bool, ∀ x y : 'A, ring_ideal r h ∧ IN x h ∧ IN y (ring_carrier r) ==> IN (ring_mul r x y) h
  #|thm RING_MULTIPLE_IN_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a b : 'A, ring_ideal r j ∧ IN a j ∧ ring_divides r a b ==> IN b j
  #|thm RING_POW_IN_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, ∀ n : num, ring_ideal r j ∧ IN x j ∧ ¬(n = 0) ==> IN (ring_pow r x n) j
  #|thm IN_RING_IDEAL_SUM = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ring_ideal r j ∧ (∀ i : 'K, IN i s ==> IN (f i) j) ==> IN (ring_sum r s f) j
  #|thm RING_ASSOCIATES_IN_IDEAL = |- ∀ r : ring('?1), ∀ j : '?1 -> bool, ∀ a a' : '?1, ring_ideal r j ∧ ring_associates r a a' ==> (IN a j <=> IN a' j)
  #|thm RING_IDEAL_INTERS = |- ∀ r : ring('A), ∀ gs : ('A -> bool) -> bool, (∀ g : 'A -> bool, IN g gs ==> ring_ideal r g) ∧ ¬(gs = EMPTY['A -> bool]) ==> ring_ideal r (INTERS gs)
  #|thm RING_IDEAL_INTER = |- ∀ r : ring('A), ∀ g h : 'A -> bool, ring_ideal r g ∧ ring_ideal r h ==> ring_ideal r (INTER g h)
  #|thm RING_IDEAL_UNIONS = |- ∀ r : ring('A), ∀ u : ('A -> bool) -> bool, ¬(u = EMPTY['A -> bool]) ∧ (∀ h : 'A -> bool, IN h u ==> ring_ideal r h) ∧ (∀ g h : 'A -> bool, IN g u ∧ IN h u ==> SUBSET g h ∨ SUBSET h g) ==> ring_ideal r (UNIONS u)
  #|thm RING_IDEAL_EQ_CARRIER = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (j = ring_carrier r <=> IN (ring_1 r) j)
  #|thm RING_IDEAL_EQ_CARRIER_UNIT = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (j = ring_carrier r <=> (∃ u : 'A, ring_unit r u ∧ IN u j))
  #|thm TRIVIAL_RING_IDEAL = |- ∀ r : ring('A), ring_ideal r (INSERT (ring_0 r) EMPTY['A])
  #|thm RING_IDEAL_CARRIER = |- ∀ r : ring('A), ring_ideal r (ring_carrier r)
  #|thm RING_IDEAL_SUBRING_GENERATED_EQ = |- ∀ r : ring('A), ∀ s j : 'A -> bool, subring_of s r ∧ ring_ideal r j ==> (ring_ideal (subring_generated r s) j <=> SUBSET j s)
  #|thm RING_IDEAL_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s j : 'A -> bool, subring_of s r ∧ ring_ideal r j ∧ SUBSET j s ==> ring_ideal (subring_generated r s) j
  #|thm RING_SUBRING_INTER_IDEAL = |- ∀ r : ring('A), ∀ s j : 'A -> bool, subring_of s r ∧ ring_ideal r j ==> ring_ideal (subring_generated r s) (INTER s j)
  #|thm RING_IDEAL_INTER_SUBRING = |- ∀ r : ring('A), ∀ s j : 'A -> bool, subring_of s r ∧ ring_ideal r j ==> ring_ideal (subring_generated r s) (INTER j s)
  #|thm ring_setneg = |- ∀ s : 'A -> bool, ∀ r : ring('A), ring_setneg r s = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s) (ring_neg r x))
  #|thm ring_setadd = |- ∀ s t : 'A -> bool, ∀ r : ring('A), ring_setadd r s t = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (ring_add r x y))
  #|thm ring_setmul = |- ∀ s t : 'A -> bool, ∀ r : ring('A), ring_setmul r s t = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (ring_mul r x y))
  #|thm RING_NEG_IN_SETNEG = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x s ==> IN (ring_neg r x) (ring_setneg r s)
  #|thm RING_ADD_IN_SETADD = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ x y : 'A, IN x s ∧ IN y t ==> IN (ring_add r x y) (ring_setadd r s t)
  #|thm RING_MUL_IN_SETMUL = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ x y : 'A, IN x s ∧ IN y t ==> IN (ring_mul r x y) (ring_setmul r s t)
  #|thm RING_SETNEG_MONO = |- ∀ r : ring('A), ∀ s s' : 'A -> bool, SUBSET s s' ==> SUBSET (ring_setneg r s) (ring_setneg r s')
  #|thm RING_SETADD_MONO = |- ∀ r : ring('A), ∀ s t s' t' : 'A -> bool, SUBSET s s' ∧ SUBSET t t' ==> SUBSET (ring_setadd r s t) (ring_setadd r s' t')
  #|thm RING_SETMUL_MONO = |- ∀ r : ring('A), ∀ s t s' t' : 'A -> bool, SUBSET s s' ∧ SUBSET t t' ==> SUBSET (ring_setmul r s t) (ring_setmul r s' t')
  #|thm SUBRING_OF_SETWISE = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r <=> SUBSET s (ring_carrier r) ∧ IN (ring_0 r) s ∧ IN (ring_1 r) s ∧ SUBSET (ring_setneg r s) s ∧ SUBSET (ring_setadd r s s) s ∧ SUBSET (ring_setmul r s s) s
  #|thm RING_IDEAL_SETWISE = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j <=> SUBSET j (ring_carrier r) ∧ IN (ring_0 r) j ∧ SUBSET (ring_setneg r j) j ∧ SUBSET (ring_setadd r j j) j ∧ SUBSET (ring_setmul r (ring_carrier r) j) j
  #|thm RING_SETNEG_EQ_EMPTY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_setneg r s = EMPTY['A] <=> s = EMPTY['A]
  #|thm RING_SETADD_EQ_EMPTY = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ring_setadd r s t = EMPTY['A] <=> s = EMPTY['A] ∨ t = EMPTY['A]
  #|thm RING_SETMUL_EQ_EMPTY = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ring_setmul r s t = EMPTY['A] <=> s = EMPTY['A] ∨ t = EMPTY['A]
  #|thm RING_SETNEG_SING = |- ∀ r : ring('A), ∀ x : 'A, ring_setneg r (INSERT x EMPTY['A]) = INSERT (ring_neg r x) EMPTY['A]
  #|thm RING_SETADD_SING = |- ∀ r : ring('A), ∀ x y : 'A, ring_setadd r (INSERT x EMPTY['A]) (INSERT y EMPTY['A]) = INSERT (ring_add r x y) EMPTY['A]
  #|thm RING_SETMUL_SING = |- ∀ r : ring('A), ∀ x y : 'A, ring_setmul r (INSERT x EMPTY['A]) (INSERT y EMPTY['A]) = INSERT (ring_mul r x y) EMPTY['A]
  #|thm RING_SETNEG = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> SUBSET (ring_setneg r s) (ring_carrier r)
  #|thm RING_SETADD = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ring_setadd r s t) (ring_carrier r)
  #|thm RING_SETMUL = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ring_setmul r s t) (ring_carrier r)
  #|thm RING_SETADD_SYM = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setadd r s t = ring_setadd r t s
  #|thm RING_SETMUL_SYM = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setmul r s t = ring_setmul r t s
  #|thm RING_SETADD_LZERO = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> ring_setadd r (INSERT (ring_0 r) EMPTY['A]) s = s
  #|thm RING_SETADD_RZERO = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> ring_setadd r s (INSERT (ring_0 r) EMPTY['A]) = s
  #|thm RING_SETMUL_LID = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> ring_setmul r (INSERT (ring_1 r) EMPTY['A]) s = s
  #|thm RING_SETMUL_RID = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> ring_setmul r s (INSERT (ring_1 r) EMPTY['A]) = s
  #|thm RING_SETADD_ASSOC = |- ∀ r : ring('A), ∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setadd r s (ring_setadd r t u) = ring_setadd r (ring_setadd r s t) u
  #|thm RING_SETMUL_ASSOC = |- ∀ r : ring('A), ∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setmul r s (ring_setmul r t u) = ring_setmul r (ring_setmul r s t) u
  #|thm RING_SETADD_AC = |- ∀ r : ring('A), (∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setadd r s t = ring_setadd r t s) ∧ (∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setadd r (ring_setadd r s t) u = ring_setadd r s (ring_setadd r t u)) ∧ (∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setadd r s (ring_setadd r t u) = ring_setadd r t (ring_setadd r s u))
  #|thm RING_SETMUL_AC = |- ∀ r : ring('A), (∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setmul r s t = ring_setmul r t s) ∧ (∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setmul r (ring_setmul r s t) u = ring_setmul r s (ring_setmul r t u)) ∧ (∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> ring_setmul r s (ring_setmul r t u) = ring_setmul r t (ring_setmul r s u))
  #|thm RING_SETADD_SUPERSET_LEFT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ IN (ring_0 r) t ==> SUBSET s (ring_setadd r s t)
  #|thm RING_SETADD_SUPERSET_RIGHT = |- ∀ r : ring('A), ∀ s t : 'A -> bool, IN (ring_0 r) s ∧ SUBSET t (ring_carrier r) ==> SUBSET t (ring_setadd r s t)
  #|thm RING_SETNEG_SETADD = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setneg r (ring_setadd r s t) = ring_setadd r (ring_setneg r s) (ring_setneg r t)
  #|thm RING_SETADD_LDISTRIB = |- ∀ r : ring('A), ∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> SUBSET (ring_setmul r s (ring_setadd r t u)) (ring_setadd r (ring_setmul r s t) (ring_setmul r s u))
  #|thm RING_SETADD_RDISTRIB = |- ∀ r : ring('A), ∀ s t u : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ∧ SUBSET u (ring_carrier r) ==> SUBSET (ring_setmul r (ring_setadd r s t) u) (ring_setadd r (ring_setmul r s u) (ring_setmul r t u))
  #|thm RING_SETNEG_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_setneg r j = j
  #|thm RING_SETNEG_SUBRING = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r ==> ring_setneg r s = s
  #|thm RING_SETADD_LSUBSET = |- ∀ r : ring('A), ∀ j s : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s j ∧ ¬(s = EMPTY['A]) ==> ring_setadd r s j = j
  #|thm RING_SETADD_RSUBSET = |- ∀ r : ring('A), ∀ j s : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s j ∧ ¬(s = EMPTY['A]) ==> ring_setadd r j s = j
  #|thm RING_SETADD_LSUBSET_EQ = |- ∀ r : ring('A), ∀ j s : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s (ring_carrier r) ==> (ring_setadd r s j = j <=> SUBSET s j ∧ ¬(s = EMPTY['A]))
  #|thm RING_SETADD_RSUBSET_EQ = |- ∀ r : ring('A), ∀ j s : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s (ring_carrier r) ==> (ring_setadd r j s = j <=> SUBSET s j ∧ ¬(s = EMPTY['A]))
  #|thm RING_SETADD_SUBRING = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ∨ subring_of j r ==> ring_setadd r j j = j
  #|thm RING_SETMUL_SUBRING = |- ∀ r : ring('A), ∀ s : 'A -> bool, subring_of s r ==> ring_setmul r s s = s
  #|thm RING_SETADD_SUBSET_IDEAL = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, ring_ideal r j ∧ SUBSET s j ∧ SUBSET t j ==> SUBSET (ring_setadd r s t) j
  #|thm RING_SETADD_IDEAL_LEFT = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setadd r (ring_setadd r j s) (ring_setadd r j t) = ring_setadd r j (ring_setadd r s t)
  #|thm RING_SETADD_IDEAL_RIGHT = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, (ring_ideal r j ∨ subring_of j r) ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> ring_setadd r (ring_setadd r s j) (ring_setadd r t j) = ring_setadd r (ring_setadd r s t) j
  #|thm RING_SETMUL_IDEAL_LEFT = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, ring_ideal r j ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ring_setmul r (ring_setadd r j s) (ring_setadd r j t)) (ring_setadd r j (ring_setmul r s t))
  #|thm RING_SETMUL_IDEAL_RIGHT = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, ring_ideal r j ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ring_setmul r (ring_setadd r s j) (ring_setadd r t j)) (ring_setadd r (ring_setmul r s t) j)
  #|thm RING_SETMUL_SUBSET_IDEAL = |- ∀ r : ring('A), ∀ j s t : 'A -> bool, ring_ideal r j ∧ (SUBSET s j ∧ SUBSET t (ring_carrier r) ∨ SUBSET s (ring_carrier r) ∧ SUBSET t j) ==> SUBSET (ring_setmul r s t) j
  #|thm RING_SETADD_LCANCEL = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ x : 'A, IN x (ring_carrier r) ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> (ring_setadd r (INSERT x EMPTY['A]) s = ring_setadd r (INSERT x EMPTY['A]) t <=> s = t)
  #|thm RING_SETADD_RCANCEL = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ x : 'A, IN x (ring_carrier r) ∧ SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> (ring_setadd r s (INSERT x EMPTY['A]) = ring_setadd r t (INSERT x EMPTY['A]) <=> s = t)
  #|thm RING_SETADD_LCANCEL_SET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> (ring_setadd r j (INSERT x EMPTY['A]) = ring_setadd r j (INSERT y EMPTY['A]) <=> IN (ring_sub r x y) j)
  #|thm RING_SETADD_RCANCEL_SET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> (ring_setadd r (INSERT x EMPTY['A]) j = ring_setadd r (INSERT y EMPTY['A]) j <=> IN (ring_sub r x y) j)
  #|thm RING_IDEAL_SETADD = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ ring_ideal r k ==> ring_ideal r (ring_setadd r j k)
  #|thm SUBRING_SETADD_LEFT = |- ∀ r : ring('A), ∀ j s : 'A -> bool, ring_ideal r j ∧ subring_of s r ==> subring_of (ring_setadd r j s) r
  #|thm SUBRING_SETADD_RIGHT = |- ∀ r : ring('A), ∀ j s : 'A -> bool, ring_ideal r j ∧ subring_of s r ==> subring_of (ring_setadd r s j) r
  #|thm RING_IDEAL_QUOTIENT = |- ∀ r : ring('A), ∀ i j : 'A -> bool, ring_ideal r i ∧ ring_ideal r j ==> ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ SUBSET (ring_setmul r (INSERT x EMPTY['A]) j) i) x))
  #|thm RING_IDEAL_QUOTIENT_RMUL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a : 'A, ring_ideal r j ∧ IN a (ring_carrier r) ==> ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (ring_mul r x a) j) x))
  #|thm RING_IDEAL_QUOTIENT_LMUL = |- ∀ r : ring('A), ∀ a : 'A, ∀ j : 'A -> bool, IN a (ring_carrier r) ∧ ring_ideal r j ==> ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (ring_mul r a x) j) x))
  #|thm RING_COMAXIMAL = |- ∀ r : ring('?1), ∀ j k : '?1 -> bool, ring_ideal r j ∧ ring_ideal r k ==> (ring_setadd r j k = ring_carrier r <=> (∃ a b : '?1, IN a j ∧ IN b k ∧ ring_add r a b = ring_1 r))
  #|thm ideal_generated = |- ∀ r : ring('A), ∀ s : 'A -> bool, ideal_generated r s = INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (ring_ideal r j ∧ SUBSET (INTER (ring_carrier r) s) j) j))
  #|thm IDEAL_GENERATED_RESTRICT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ideal_generated r s = ideal_generated r (INTER (ring_carrier r) s)
  #|thm RING_IDEAL_IDEAL_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_ideal r (ideal_generated r s)
  #|thm IDEAL_GENERATED_NONEMPTY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ¬(ideal_generated r s = EMPTY['A])
  #|thm IDEAL_GENERATED_MONO = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s t ==> SUBSET (ideal_generated r s) (ideal_generated r t)
  #|thm IDEAL_GENERATED_MINIMAL = |- ∀ r : ring('A), ∀ h s : 'A -> bool, SUBSET s h ∧ ring_ideal r h ==> SUBSET (ideal_generated r s) h
  #|thm IDEAL_GENERATED_INDUCT = |- ∀ r : ring('A), ∀ P s : 'A -> bool, (∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> P x) ∧ P (ring_0 r) ∧ (∀ x : 'A, P x ==> P (ring_neg r x)) ∧ (∀ x y : 'A, P x ∧ P y ==> P (ring_add r x y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ P y ==> P (ring_mul r x y)) ==> (∀ x : 'A, IN x (ideal_generated r s) ==> P x)
  #|thm IDEAL_GENERATED_INDUCT_STRONG = |- ∀ r : ring('A), ∀ P s : 'A -> bool, (∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> P x) ∧ P (ring_0 r) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P x ∧ P y ==> P (ring_add r x y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ P y ==> P (ring_mul r x y)) ==> (∀ x : 'A, IN x (ideal_generated r s) ==> P x)
  #|thm IDEAL_GENERATED_SUBSET = |- ∀ r : ring('A), ∀ h : 'A -> bool, SUBSET (ideal_generated r h) (ring_carrier r)
  #|thm FINITE_IDEAL_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, FINITE (ring_carrier r) ==> FINITE (ideal_generated r s)
  #|thm IDEAL_GENERATED_SUBSET_CARRIER = |- ∀ r : ring('A), ∀ h : 'A -> bool, SUBSET (INTER (ring_carrier r) h) (ideal_generated r h)
  #|thm IDEAL_GENERATED_MINIMAL_EQ = |- ∀ r : ring('A), ∀ h s : 'A -> bool, ring_ideal r h ==> (SUBSET (ideal_generated r s) h <=> SUBSET (INTER (ring_carrier r) s) h)
  #|thm IDEALS_GENERATED_SUBSET = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET (ideal_generated r s) (ideal_generated r t) <=> SUBSET (INTER (ring_carrier r) s) (ideal_generated r t)
  #|thm IDEAL_GENERATED_RING_IDEAL = |- ∀ r : ring('A), ∀ h : 'A -> bool, ring_ideal r h ==> ideal_generated r h = h
  #|thm IDEAL_GENERATED_RING_IDEAL_EQ = |- ∀ r : ring('A), ∀ h : 'A -> bool, ideal_generated r h = h <=> ring_ideal r h
  #|thm IDEAL_GENERATED_RING_CARRIER = |- ∀ r : ring('A), ideal_generated r (ring_carrier r) = ring_carrier r
  #|thm IDEAL_GENERATED_SUBSET_CARRIER_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET s (ring_carrier r) ==> SUBSET s (ideal_generated r s)
  #|thm IDEAL_GENERATED_REFL = |- ∀ r : ring('A), ∀ s : 'A -> bool, SUBSET (ring_carrier r) s ==> ideal_generated r s = ring_carrier r
  #|thm IDEAL_GENERATED_INC = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, SUBSET s (ring_carrier r) ∧ IN x s ==> IN x (ideal_generated r s)
  #|thm IDEAL_GENERATED_INC_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> IN x (ideal_generated r s)
  #|thm IDEAL_GENERATED_BY_IDEAL_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ideal_generated r (ideal_generated r s) = ideal_generated r s
  #|thm IDEAL_GENERATED_INSERT_ZERO = |- ∀ r : ring('A), ∀ s : 'A -> bool, ideal_generated r (INSERT (ring_0 r) s) = ideal_generated r s
  #|thm IDEAL_GENERATED_0 = |- ∀ r : ring('A), ideal_generated r (INSERT (ring_0 r) EMPTY['A]) = INSERT (ring_0 r) EMPTY['A]
  #|thm IDEAL_GENERATED_EMPTY = |- ∀ r : ring('A), ideal_generated r EMPTY['A] = INSERT (ring_0 r) EMPTY['A]
  #|thm IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> ideal_generated r (INSERT a EMPTY['A]) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_divides r a x) x)
  #|thm IDEAL_GENERATED_SING_ALT = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> ideal_generated r (INSERT a EMPTY['A]) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r)) (ring_mul r a x))
  #|thm IN_IDEAL_GENERATED_SING_EQ = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ==> (IN y (ideal_generated r (INSERT x EMPTY['A])) <=> ring_divides r x y)
  #|thm IN_IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ x y : 'A, ring_divides r x y ==> IN y (ideal_generated r (INSERT x EMPTY['A]))
  #|thm IN_IDEAL_GENERATED_SELF = |- ∀ r : ring('A), ∀ x : 'A, IN x (ideal_generated r (INSERT x EMPTY['A])) <=> IN x (ring_carrier r)
  #|thm IDEAL_GENERATED_SING_EQ_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> (ideal_generated r (INSERT a EMPTY['A]) = ring_carrier r <=> ring_unit r a)
  #|thm SUBSET_IDEALS_GENERATED_SING = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (SUBSET (ideal_generated r (INSERT a EMPTY['A])) (ideal_generated r (INSERT b EMPTY['A])) <=> ring_divides r b a)
  #|thm IDEALS_GENERATED_SING_EQ = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ideal_generated r (INSERT a EMPTY['A]) = ideal_generated r (INSERT b EMPTY['A]) <=> ring_associates r b a)
  #|thm PSUBSET_IDEALS_GENERATED_SING = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (PSUBSET (ideal_generated r (INSERT a EMPTY['A])) (ideal_generated r (INSERT b EMPTY['A])) <=> ring_divides r b a ∧ ¬ring_divides r a b)
  #|thm IDEAL_GENERATED_EQ_0 = |- ∀ r : ring('A), ∀ a : 'A, ideal_generated r (INSERT a EMPTY['A]) = INSERT (ring_0 r) EMPTY['A] <=> IN a (ring_carrier r) ==> a = ring_0 r
  #|thm IDEAL_GENERATED_SING_SETMUL_RIGHT = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> ideal_generated r (INSERT a EMPTY['A]) = ring_setmul r (INSERT a EMPTY['A]) (ring_carrier r)
  #|thm IDEAL_GENERATED_SING_SETMUL_LEFT = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> ideal_generated r (INSERT a EMPTY['A]) = ring_setmul r (ring_carrier r) (INSERT a EMPTY['A])
  #|thm RING_SETMUL_IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_setmul r (ideal_generated r (INSERT a EMPTY['A])) (ideal_generated r (INSERT b EMPTY['A])) = ideal_generated r (INSERT (ring_mul r a b) EMPTY['A])
  #|thm IDEAL_GENERATED_UNION = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ideal_generated r (UNION s t) = ring_setadd r (ideal_generated r s) (ideal_generated r t)
  #|thm IDEAL_GENERATED_INSERT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ideal_generated r (INSERT a s) = ring_setadd r (ideal_generated r (INSERT a EMPTY['A])) (ideal_generated r s)
  #|thm IDEAL_GENERATED_2 = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ideal_generated r (INSERT a (INSERT b EMPTY['A])) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN y (ring_carrier r)) (ring_add r (ring_mul r a x) (ring_mul r b y)))
  #|thm IDEAL_GENERATED_SETADD_SUBSET = |- ∀ r : ring('A), ∀ s t : 'A -> bool, SUBSET s (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ideal_generated r (ring_setadd r s t)) (ideal_generated r (UNION s t))
  #|thm RING_SCALE_SETMUL = |- ∀ r : ring('A), ∀ s : '?1, ∀ a : 'A, IMAGE (ring_mul r a) = ring_setmul r (INSERT a EMPTY['A])
  #|thm RING_IDEAL_SCALE = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a : 'A, ring_ideal r j ∧ IN a (ring_carrier r) ==> ring_ideal r (IMAGE (ring_mul r a) j)
  #|thm IDEAL_GENERATED_SCALE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, SUBSET s (ring_carrier r) ∧ IN a (ring_carrier r) ==> ideal_generated r (IMAGE (ring_mul r a) s) = IMAGE (ring_mul r a) (ideal_generated r s)
  #|thm IDEAL_GENERATED_FINITARY = |- ∀ r : ring('A), ∀ j : 'A -> bool, ideal_generated r j = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%1` (FINITE k ∧ SUBSET k j) (ideal_generated r k)))
  #|thm IDEAL_GENERATED_FINITARY_ALT = |- ∀ r : ring('A), ∀ j : 'A -> bool, ideal_generated r j = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%1` (FINITE k ∧ SUBSET k j ∧ SUBSET k (ring_carrier r)) (ideal_generated r k)))
  #|thm IDEAL_GENERATED_FINITE_IMAGE = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, FINITE k ∧ SUBSET (IMAGE f k) (ring_carrier r) ==> ideal_generated r (IMAGE f k) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ c : 'K -> 'A, SETSPEC `GEN%PVAR%1` (∀ i : 'K, IN i k ==> IN (c i) (ring_carrier r)) (ring_sum r k (λ i : 'K, ring_mul r (c i) (f i))))
  #|thm IDEAL_GENERATED_FINITE = |- ∀ r : ring('A), ∀ k : 'A -> bool, FINITE k ∧ SUBSET k (ring_carrier r) ==> ideal_generated r k = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ c : 'A -> 'A, SETSPEC `GEN%PVAR%1` (∀ i : 'A, IN i k ==> IN (c i) (ring_carrier r)) (ring_sum r k (λ i : 'A, ring_mul r (c i) i)))
  #|thm IDEAL_GENERATED_EXPLICIT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ideal_generated r s = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ k : 'A -> bool, ∃ c : 'A -> 'A, SETSPEC `GEN%PVAR%1` (FINITE k ∧ SUBSET k s ∧ SUBSET k (ring_carrier r) ∧ (∀ i : 'A, IN i k ==> IN (c i) (ring_carrier r))) (ring_sum r k (λ i : 'A, ring_mul r (c i) i)))
  #|thm integral_domain = |- ∀ r : ring('A), integral_domain r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_mul r x y = ring_0 r ==> x = ring_0 r ∨ y = ring_0 r)
  #|thm field = |- ∀ r : ring('A), field r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> (∃ y : 'A, IN y (ring_carrier r) ∧ ring_mul r x y = ring_1 r))
  #|thm INTEGRAL_DOMAIN_IMP_NONTRIVIAL_RING = |- ∀ r : ring('A), integral_domain r ==> ¬trivial_ring r
  #|thm FIELD_IMP_NONTRIVIAL_RING = |- ∀ r : ring('A), field r ==> ¬trivial_ring r
  #|thm INTEGRAL_DOMAIN_NONTRIVIAL = |- ∀ r : ring('A), integral_domain r ==> ¬(ring_1 r = ring_0 r)
  #|thm FIELD_NONTRIVIAL = |- ∀ f : ring('A), field f ==> ¬(ring_1 f = ring_0 f)
  #|thm INTEGRAL_DOMAIN_EQ_NO_ZERODIVISORS = |- ∀ r : ring('A), integral_domain r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ x : 'A, ring_zerodivisor r x ==> x = ring_0 r)
  #|thm INTEGRAL_DOMAIN_EQ_ALL_REGULAR = |- ∀ r : ring('A), integral_domain r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ x : 'A, ring_regular r x <=> IN x (ring_carrier r) ∧ ¬(x = ring_0 r))
  #|thm INTEGRAL_DOMAIN_ZERODIVISOR = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_zerodivisor r a <=> a = ring_0 r)
  #|thm INTEGRAL_DOMAIN_REGULAR = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_regular r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r))
  #|thm INTEGRAL_DOMAIN_MUL_EQ_0 = |- ∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_mul r a b = ring_0 r <=> a = ring_0 r ∨ b = ring_0 r)
  #|thm INTEGRAL_DOMAIN_POW_EQ_0 = |- ∀ r : ring('A), ∀ a : 'A, ∀ n : num, integral_domain r ∧ IN a (ring_carrier r) ==> (ring_pow r a n = ring_0 r <=> a = ring_0 r ∧ ¬(n = 0))
  #|thm INTEGRAL_DOMAIN_NILPOTENT = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_nilpotent r a <=> a = ring_0 r)
  #|thm INTEGRAL_DOMAIN_PRODUCT_EQ_0 = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, integral_domain r ∧ FINITE k ==> (ring_product r k f = ring_0 r <=> (∃ i : 'K, IN i k ∧ f i = ring_0 r))
  #|thm INTEGRAL_DOMAIN_MUL_LCANCEL = |- ∀ r : ring('A), ∀ a x y : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_mul r a x = ring_mul r a y ==> x = y
  #|thm INTEGRAL_DOMAIN_MUL_LCANCEL_EQ = |- ∀ r : ring('A), ∀ a x y : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_mul r a x = ring_mul r a y <=> a = ring_0 r ∨ x = y)
  #|thm INTEGRAL_DOMAIN_MUL_RCANCEL = |- ∀ r : ring('A), ∀ a x y : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_mul r x a = ring_mul r y a ==> x = y
  #|thm INTEGRAL_DOMAIN_MUL_RCANCEL_EQ = |- ∀ r : ring('A), ∀ a x y : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_mul r x a = ring_mul r y a <=> x = y ∨ a = ring_0 r)
  #|thm INTEGRAL_DOMAIN_DIVIDES_LMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_divides r (ring_mul r a b) (ring_mul r a c) <=> a = ring_0 r ∨ ring_divides r b c)
  #|thm INTEGRAL_DOMAIN_DIVIDES_RMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_divides r (ring_mul r a c) (ring_mul r b c) <=> ring_divides r a b ∨ c = ring_0 r)
  #|thm INTEGRAL_DOMAIN_ASSOCIATES_LMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_associates r (ring_mul r a b) (ring_mul r a c) <=> a = ring_0 r ∨ ring_associates r b c)
  #|thm INTEGRAL_DOMAIN_ASSOCIATES_RMUL2 = |- ∀ r : ring('A), ∀ a b c : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_associates r (ring_mul r a c) (ring_mul r b c) <=> ring_associates r a b ∨ c = ring_0 r)
  #|thm INTEGRAL_DOMAIN_MUL_EQ_SELF = |- (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_mul r a b = b <=> a = ring_1 r ∨ b = ring_0 r)) ∧ (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_mul r a b = a <=> a = ring_0 r ∨ b = ring_1 r))
  #|thm INTEGRAL_DOMAIN_DIVIDES_MUL_SELF = |- (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_divides r (ring_mul r a b) b <=> ring_unit r a ∨ b = ring_0 r)) ∧ (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_divides r (ring_mul r a b) a <=> a = ring_0 r ∨ ring_unit r b))
  #|thm INTEGRAL_DOMAIN_DIVIDES_ASSOCIATES_MUL_SELF = |- (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_associates r (ring_mul r a b) b <=> ring_unit r a ∨ b = ring_0 r)) ∧ (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_associates r (ring_mul r a b) a <=> a = ring_0 r ∨ ring_unit r b)) ∧ (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_associates r b (ring_mul r a b) <=> ring_unit r a ∨ b = ring_0 r)) ∧ (∀ r : ring('A), ∀ a b : 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_associates r a (ring_mul r a b) <=> a = ring_0 r ∨ ring_unit r b))
  #|thm FIELD_EQ_ALL_UNITS = |- ∀ r : ring('A), field r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> ring_unit r x)
  #|thm FIELD_EQ_ALL_DIVIDE_1 = |- ∀ r : ring('A), field r <=> ¬(ring_1 r = ring_0 r) ∧ (∀ a : 'A, IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> ring_divides r a (ring_1 r))
  #|thm FIELD_UNIT = |- ∀ r : ring('A), ∀ a : 'A, field r ==> (ring_unit r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r))
  #|thm FIELD_MUL_LINV = |- ∀ r : ring('A), ∀ a : 'A, field r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> ring_mul r (ring_inv r a) a = ring_1 r
  #|thm FIELD_MUL_RINV = |- ∀ r : ring('A), ∀ a : 'A, field r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> ring_mul r a (ring_inv r a) = ring_1 r
  #|thm FIELD_DIVIDES = |- ∀ r : ring('A), ∀ a b : 'A, field r ==> (ring_divides r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (a = ring_0 r ==> b = ring_0 r))
  #|thm FIELD_ASSOCIATES = |- ∀ r : ring('A), ∀ a b : 'A, field r ==> (ring_associates r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (a = ring_0 r <=> b = ring_0 r))
  #|thm FIELD_COPRIME = |- ∀ r : ring('A), ∀ a b : 'A, field r ==> (ring_coprime r (a, b) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(a = ring_0 r ∧ b = ring_0 r))
  #|thm FIELD_IMP_INTEGRAL_DOMAIN = |- ∀ r : ring('A), field r ==> integral_domain r
  #|thm FIELD_ZERODIVISOR = |- ∀ r : ring('A), ∀ a : 'A, field r ==> (ring_zerodivisor r a <=> a = ring_0 r)
  #|thm FIELD_REGULAR = |- ∀ r : ring('A), ∀ a : 'A, field r ==> (ring_regular r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r))
  #|thm FIELD_NILPOTENT = |- ∀ r : ring('A), ∀ a : 'A, field r ==> (ring_nilpotent r a <=> a = ring_0 r)
  #|thm FIELD_MUL_EQ_0 = |- ∀ r : ring('A), ∀ a b : 'A, field r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_mul r a b = ring_0 r <=> a = ring_0 r ∨ b = ring_0 r)
  #|thm FIELD_POW_EQ_0 = |- ∀ r : ring('A), ∀ a : 'A, ∀ n : num, field r ∧ IN a (ring_carrier r) ==> (ring_pow r a n = ring_0 r <=> a = ring_0 r ∧ ¬(n = 0))
  #|thm FIELD_PRODUCT_EQ_0 = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ f : 'K -> 'A, field r ∧ FINITE k ==> (ring_product r k f = ring_0 r <=> (∃ i : 'K, IN i k ∧ f i = ring_0 r))
  #|thm FINITE_INTEGRAL_DOMAIN_IMP_FIELD = |- ∀ r : ring('A), FINITE (ring_carrier r) ∧ integral_domain r ==> field r
  #|thm FINITE_INTEGRAL_DOMAIN_EQ_FIELD = |- ∀ r : ring('A), FINITE (ring_carrier r) ==> (integral_domain r <=> field r)
  #|thm INTEGRAL_DOMAIN_CHAR = |- ∀ r : ring('A), integral_domain r ==> ring_char r = 0 ∨ prime (ring_char r)
  #|thm RING_CHAR_DIVIDES_MUL = |- ∀ r : ring('A), ∀ m n : num, integral_domain r ∨ field r ==> (num_divides (ring_char r) (m * n) <=> num_divides (ring_char r) m ∨ num_divides (ring_char r) n)
  #|thm RING_CHAR_DIVIDES_PRIME = |- ∀ r : ring('A), ∀ p : num, (integral_domain r ∨ field r) ∧ prime p ==> (num_divides (ring_char r) p <=> ring_char r = p)
  #|thm FINITE_INTEGRAL_DOMAIN_CHAR = |- ∀ r : ring('A), integral_domain r ∧ FINITE (ring_carrier r) ==> prime (ring_char r)
  #|thm INTEGRAL_DOMAIN_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, integral_domain r ==> integral_domain (subring_generated r s)
  #|thm INTEGRAL_DOMAIN_ASSOCIATES = |- ∀ r : ring('A), ∀ a b : 'A, integral_domain r ==> (ring_associates r a b <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∃ u : 'A, ring_unit r u ∧ ring_mul r a u = b))
  #|thm INTEGRAL_DOMAIN_10 = |- ∀ r : ring('A), ring_carrier r = INSERT (ring_0 r) (INSERT (ring_1 r) EMPTY['A]) ==> (integral_domain r <=> ¬(ring_1 r = ring_0 r))
  #|thm FIELD_10 = |- ∀ r : ring('A), ring_carrier r = INSERT (ring_0 r) (INSERT (ring_1 r) EMPTY['A]) ==> (field r <=> ¬(ring_1 r = ring_0 r))
  #|thm ring_homomorphism = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f <=> SUBSET (IMAGE f (ring_carrier r)) (ring_carrier r') ∧ f (ring_0 r) = ring_0 r' ∧ f (ring_1 r) = ring_1 r' ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f (ring_neg r x) = ring_neg r' (f x)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_add r x y) = ring_add r' (f x) (f y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_mul r x y) = ring_mul r' (f x) (f y))
  #|thm ring_monomorphism = |- ∀ r' : ring('B), ∀ r : ring('A), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ f x = f y ==> x = y)
  #|thm ring_epimorphism = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ring_epimorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ IMAGE f (ring_carrier r) = ring_carrier r'
  #|thm ring_endomorphism = |- ∀ r : ring('A), ∀ f : 'A -> 'A, ring_endomorphism r f <=> ring_homomorphism (r, r) f
  #|thm ring_isomorphisms = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g) <=> ring_homomorphism (r, r') f ∧ ring_homomorphism (r', r) g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ∧ (∀ y : 'B, IN y (ring_carrier r') ==> f (g y) = y)
  #|thm ring_isomorphism = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> (∃ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g))
  #|thm ring_automorphism = |- ∀ r : ring('A), ∀ f : 'A -> 'A, ring_automorphism r f <=> ring_isomorphism (r, r) f
  #|thm RING_HOMOMORPHISM_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f f' : 'A -> 'B, ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_homomorphism (r, r') f'
  #|thm RING_MONOMORPHISM_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f f' : 'A -> 'B, ring_monomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_monomorphism (r, r') f'
  #|thm RING_EPIMORPHISM_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f f' : 'A -> 'B, ring_epimorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_epimorphism (r, r') f'
  #|thm RING_ENDOMORPHISM_EQ = |- ∀ r : ring('A), ∀ f f' : 'A -> 'A, ring_endomorphism r f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_endomorphism r f'
  #|thm RING_ISOMORPHISMS_EQ = [f' : 'A -> 'B, g' : 'B -> 'A] |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g) ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ∧ (∀ y : 'B, IN y (ring_carrier r') ==> g' y = g y) ==> ring_isomorphisms (r, r') (f', g')
  #|thm RING_ISOMORPHISM_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f f' : 'A -> 'B, ring_isomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_isomorphism (r, r') f'
  #|thm RING_AUTOMORPHISM_EQ = |- ∀ r : ring('A), ∀ f f' : 'A -> 'A, ring_automorphism r f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f' x = f x) ==> ring_automorphism r f'
  #|thm RING_ISOMORPHISMS_SYM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g) <=> ring_isomorphisms (r', r) (g, f)
  #|thm RING_ISOMORPHISMS_IMP_ISOMORPHISM = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphisms (r, r') (f, g) ==> ring_isomorphism (r, r') f
  #|thm RING_ISOMORPHISMS_IMP_ISOMORPHISM_ALT = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphisms (r, r') (f, g) ==> ring_isomorphism (r', r) g
  #|thm RING_HOMOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f <=> SUBSET (IMAGE f (ring_carrier r)) (ring_carrier r') ∧ f (ring_1 r) = ring_1 r' ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_add r x y) = ring_add r' (f x) (f y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_mul r x y) = ring_mul r' (f x) (f y))
  #|thm RING_ISOMORPHISMS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g) <=> ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ∧ (∀ y : 'B, IN y (ring_carrier r') ==> IN (g y) (ring_carrier r) ∧ f (g y) = y)
  #|thm RING_HOMOMORPHISM_IN_CARRIER = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x : 'A, ring_homomorphism (r, r') f ∧ IN x (ring_carrier r) ==> IN (f x) (ring_carrier r')
  #|thm RING_HOMOMORPHISM_0 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> f (ring_0 r) = ring_0 r'
  #|thm RING_HOMOMORPHISM_1 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> f (ring_1 r) = ring_1 r'
  #|thm RING_HOMOMORPHISM_NEG = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x : 'A, IN x (ring_carrier r) ==> f (ring_neg r x) = ring_neg r' (f x))
  #|thm RING_HOMOMORPHISM_ADD = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_add r x y) = ring_add r' (f x) (f y))
  #|thm RING_HOMOMORPHISM_MUL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_mul r x y) = ring_mul r' (f x) (f y))
  #|thm RING_HOMOMORPHISM_SUB = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_sub r x y) = ring_sub r' (f x) (f y))
  #|thm RING_HOMOMORPHISM_POW = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> f (ring_pow r x n) = ring_pow r' (f x) n)
  #|thm RING_HOMOMORPHISM_INV = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ x : 'A, ring_unit r x ==> f (ring_inv r x) = ring_inv r' (f x))
  #|thm FIELD_HOMOMORPHISM_INV = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, field r ∧ ring_homomorphism (r, r') f ==> (∀ x : 'A, IN x (ring_carrier r) ==> f (ring_inv r x) = ring_inv r' (f x))
  #|thm FIELD_HOMOMORPHISM_DIV = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, field r ∧ ring_homomorphism (r, r') f ==> (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_div r x y) = ring_div r' (f x) (f y))
  #|thm RING_HOMOMORPHISM_RING_OF_NUM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ n : num, f (ring_of_num r n) = ring_of_num r' n)
  #|thm RING_HOMOMORPHISM_RING_OF_INT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ n : int, f (ring_of_int r n) = ring_of_int r' n)
  #|thm RING_CHAR_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> num_divides (ring_char r') (ring_char r)
  #|thm RING_HOMOMORPHISM_SUM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ h : 'K -> 'A, ∀ k : 'K -> bool, FINITE k ∧ (∀ i : 'K, IN i k ==> IN (h i) (ring_carrier r)) ==> f (ring_sum r k h) = ring_sum r' k (o f h))
  #|thm RING_HOMOMORPHISM_PRODUCT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> (∀ h : 'K -> 'A, ∀ k : 'K -> bool, FINITE k ∧ (∀ i : 'K, IN i k ==> IN (h i) (ring_carrier r)) ==> f (ring_product r k h) = ring_product r' k (o f h))
  #|thm RING_MONOMORPHISM_SUM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> (∀ h : 'K -> 'A, ∀ k : 'K -> bool, (∀ i : 'K, IN i k ==> IN (h i) (ring_carrier r)) ==> f (ring_sum r k h) = ring_sum r' k (o f h))
  #|thm RING_MONOMORPHISM_PRODUCT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> (∀ h : 'K -> 'A, ∀ k : 'K -> bool, (∀ i : 'K, IN i k ==> IN (h i) (ring_carrier r)) ==> f (ring_product r k h) = ring_product r' k (o f h))
  #|thm RING_MONOMORPHISM_SUM_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ h : 'K -> 'A, ∀ k : 'K -> bool, ring_monomorphism (r, r') f ==> f (ring_sum r k h) = ring_sum r' (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ IN (h i) (ring_carrier r)) i)) (o f h)
  #|thm RING_MONOMORPHISM_PRODUCT_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ h : 'K -> 'A, ∀ k : 'K -> bool, ring_monomorphism (r, r') f ==> f (ring_product r k h) = ring_product r' (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ IN (h i) (ring_carrier r)) i)) (o f h)
  #|thm RING_HOMOMORPHISMS_EQ_FROM_SUBRING_GENERATED = |- ∀ f g : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ring_homomorphism (r, r') f ∧ ring_homomorphism (r, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ IN x s ==> f x = g x) ==> (∀ x : 'A, IN x (ring_carrier (subring_generated r s)) ==> f x = g x)
  #|thm RING_MONOMORPHISM_IMP_HOMOMORPHISM = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ring_monomorphism (r, r') f ==> ring_homomorphism (r, r') f
  #|thm RING_EPIMORPHISM_IMP_HOMOMORPHISM = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ring_epimorphism (r, r') f ==> ring_homomorphism (r, r') f
  #|thm RING_MONOMORPHISM_INJECTIVE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x y : 'A, ring_monomorphism (r, r') f ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (f x = f y <=> x = y)
  #|thm RING_MONOMORPHISM_EQ_0 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x : 'A, ring_monomorphism (r, r') f ∧ IN x (ring_carrier r) ==> (f x = ring_0 r' <=> x = ring_0 r)
  #|thm RING_HOMOMORPHISM_ID = |- ∀ r : ring('A), ring_homomorphism (r, r) (λ x : 'A, x)
  #|thm RING_HOMOMORPHISM_I = |- ∀ r : ring('A), ring_homomorphism (r, r) I['A]
  #|thm RING_MONOMORPHISM_ID = |- ∀ r : ring('A), ring_monomorphism (r, r) (λ x : 'A, x)
  #|thm RING_MONOMORPHISM_I = |- ∀ r : ring('A), ring_monomorphism (r, r) I['A]
  #|thm RING_EPIMORPHISM_ID = |- ∀ r : ring('A), ring_epimorphism (r, r) (λ x : 'A, x)
  #|thm RING_EPIMORPHISM_I = |- ∀ r : ring('A), ring_epimorphism (r, r) I['A]
  #|thm RING_ISOMORPHISMS_ID = |- ∀ r : ring('A), ring_isomorphisms (r, r) (λ x : 'A, x, λ x : 'A, x)
  #|thm RING_ISOMORPHISMS_I = |- ∀ r : ring('A), ring_isomorphisms (r, r) (I['A], I['A])
  #|thm RING_ISOMORPHISM_ID = |- ∀ r : ring('A), ring_isomorphism (r, r) (λ x : 'A, x)
  #|thm RING_ISOMORPHISM_I = |- ∀ r : ring('A), ring_isomorphism (r, r) I['A]
  #|thm RING_AUTOMORPHISM_ID = |- ∀ r : ring('A), ring_automorphism r (λ x : 'A, x)
  #|thm RING_AUTOMORPHISM_I = |- ∀ r : ring('A), ring_automorphism r I['A]
  #|thm RING_HOMOMORPHISM_COMPOSE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ring_homomorphism (r1, r2) f ∧ ring_homomorphism (r2, r3) g ==> ring_homomorphism (r1, r3) (o g f)
  #|thm RING_MONOMORPHISM_COMPOSE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ring_monomorphism (r1, r2) f ∧ ring_monomorphism (r2, r3) g ==> ring_monomorphism (r1, r3) (o g f)
  #|thm RING_MONOMORPHISM_COMPOSE_REV = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (A, B) f ∧ ring_homomorphism (B, C) g ∧ ring_monomorphism (A, C) (o g f) ==> ring_monomorphism (A, B) f
  #|thm RING_EPIMORPHISM_COMPOSE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ring_epimorphism (r1, r2) f ∧ ring_epimorphism (r2, r3) g ==> ring_epimorphism (r1, r3) (o g f)
  #|thm RING_EPIMORPHISM_COMPOSE_REV = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (A, B) f ∧ ring_homomorphism (B, C) g ∧ ring_epimorphism (A, C) (o g f) ==> ring_epimorphism (B, C) g
  #|thm RING_MONOMORPHISM_LEFT_INVERTIBLE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ==> ring_monomorphism (r, r') f
  #|thm RING_EPIMORPHISM_RIGHT_INVERTIBLE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_homomorphism (r, r') f ∧ ring_homomorphism (r', r) g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ==> ring_epimorphism (r', r) g
  #|thm RING_HOMOMORPHISM_INTO_SUBRING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'B -> bool, ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ SUBSET (IMAGE f (ring_carrier r)) h ==> ring_homomorphism (r, subring_generated r' h) f
  #|thm RING_HOMOMORPHISM_INTO_SUBRING_EQ_GEN = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ring_homomorphism (r, subring_generated r' s) f <=> ring_homomorphism (r, r') f ∧ SUBSET (IMAGE f (ring_carrier r)) (ring_carrier (subring_generated r' s))
  #|thm RING_HOMOMORPHISM_INTO_SUBRING_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'B -> bool, ∀ f : 'A -> 'B, subring_of h r' ==> (ring_homomorphism (r, subring_generated r' h) f <=> ring_homomorphism (r, r') f ∧ SUBSET (IMAGE f (ring_carrier r)) h)
  #|thm RING_HOMOMORPHISM_FROM_SUBRING_GENERATED = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ring_homomorphism (r, r') f ==> ring_homomorphism (subring_generated r s, r') f
  #|thm RING_MONOMORPHISM_FROM_SUBRING_GENERATED = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ring_monomorphism (r, r') f ==> ring_monomorphism (subring_generated r s, r') f
  #|thm RING_HOMOMORPHISM_INCLUSION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_homomorphism (subring_generated r s, r) (λ x : 'A, x)
  #|thm RING_MONOMORPHISM_INCLUSION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_monomorphism (subring_generated r s, r) (λ x : 'A, x)
  #|thm RING_HOMOMORPHISM_BETWEEN_SUBRINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ SUBSET (IMAGE f s) t ==> ring_homomorphism (subring_generated r s, subring_generated r' t) f
  #|thm RING_HOMOMORPHISM_BETWEEN_SUBRINGS_ALT = |- ∀ r : ring('A), ∀ s : ring('B), ∀ g : 'A -> bool, ∀ h : 'B -> bool, ∀ f : 'A -> 'B, ring_homomorphism (r, s) f ∧ SUBSET (IMAGE f (INTER (ring_carrier r) g)) h ==> ring_homomorphism (subring_generated r g, subring_generated s h) f
  #|thm RING_MONOMORPHISM_INTO_SUBRING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ SUBSET (IMAGE f (ring_carrier r)) s ==> ring_monomorphism (r, subring_generated r' s) f
  #|thm RING_MONOMORPHISM_BETWEEN_SUBRINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ SUBSET (IMAGE f s) t ==> ring_monomorphism (subring_generated r s, subring_generated r' t) f
  #|thm RING_MONOMORPHISM_INTO_SUPERRING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ t : 'B -> bool, ∀ f : 'A -> 'B, ring_monomorphism (r, subring_generated r' t) f ==> ring_monomorphism (r, r') f
  #|thm RING_SUM_SUBRING_GENERATED_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ k : 'K -> bool, ∀ f : 'K -> 'A, ring_sum (subring_generated r s) k f = ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x k ∧ IN (f x) (ring_carrier (subring_generated r s))) x)) f
  #|thm RING_SUM_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ k : 'K -> bool, ∀ f : 'K -> 'A, subring_of s r ==> ring_sum (subring_generated r s) k f = ring_sum r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x k ∧ IN (f x) s) x)) f
  #|thm RING_PRODUCT_SUBRING_GENERATED_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ k : 'K -> bool, ∀ f : 'K -> 'A, ring_product (subring_generated r s) k f = ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x k ∧ IN (f x) (ring_carrier (subring_generated r s))) x)) f
  #|thm RING_PRODUCT_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ k : 'K -> bool, ∀ f : 'K -> 'A, subring_of s r ==> ring_product (subring_generated r s) k f = ring_product r (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ x : 'K, SETSPEC `GEN%PVAR%1` (IN x k ∧ IN (f x) s) x)) f
  #|thm SUBRING_GENERATED_BY_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ring_homomorphism (r, r') f ∧ SUBSET s (ring_carrier r) ==> ring_carrier (subring_generated r' (IMAGE f s)) = IMAGE f (ring_carrier (subring_generated r s))
  #|thm RING_EPIMORPHISM_BETWEEN_SUBRINGS = [s : 'A -> bool] |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ SUBSET s (ring_carrier r) ==> ring_epimorphism (subring_generated r s, subring_generated r' (IMAGE f s)) f
  #|thm RING_ISOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ IMAGE f (ring_carrier r) = ring_carrier r' ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ f x = f y ==> x = y)
  #|thm RING_ISOMORPHISM_SUBSET = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ SUBSET (ring_carrier r') (IMAGE f (ring_carrier r)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ f x = f y ==> x = y)
  #|thm SUBRING_OF_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ h : 'A -> bool, ring_homomorphism (r, r') f ∧ subring_of h r ==> subring_of (IMAGE f h) r'
  #|thm RING_IDEAL_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_epimorphism (r, r') f ∧ ring_ideal r j ==> ring_ideal r' (IMAGE f j)
  #|thm SUBRING_OF_HOMOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ h : 'B -> bool, ring_homomorphism (r, r') f ∧ subring_of h r' ==> subring_of (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) h) x)) r
  #|thm SUBRING_OF_EPIMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ h : 'B -> bool, ring_epimorphism (r, r') f ∧ subring_of h r' ==> subring_of (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) h) x)) r ∧ IMAGE f (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ IN (f x) h) x)) = h
  #|thm SUBRING_OF_HOMOMORPHIC_EQUALITIES = [g : 'A -> 'B] |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ ring_homomorphism (r, r') g ==> subring_of (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ f x = g x) x)) r
  #|thm SUBRING_OF_FIXPOINTS = |- ∀ r : ring('A), ∀ f : 'A -> 'A, ring_endomorphism r f ==> subring_of (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ f x = x) x)) r
  #|thm RING_IDEAL_HOMOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'B -> bool, ring_homomorphism (r, r') f ∧ ring_ideal r' j ==> ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) j) x))
  #|thm IDEAL_GENERATED_BY_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ring_homomorphism (r, r') f ∧ SUBSET s (ring_carrier r) ==> SUBSET (IMAGE f (ideal_generated r s)) (ideal_generated r' (IMAGE f s))
  #|thm IDEAL_GENERATED_BY_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ring_epimorphism (r, r') f ∧ SUBSET s (ring_carrier r) ==> ideal_generated r' (IMAGE f s) = IMAGE f (ideal_generated r s)
  #|thm RING_MONOMORPHISM_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ ring_epimorphism (r, r') f <=> ring_isomorphism (r, r') f
  #|thm SUBRING_MONOMORPHISM_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ ring_epimorphism (r, subring_generated r' s) f <=> ring_isomorphism (r, subring_generated r' s) f
  #|thm RING_ISOMORPHISM_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_epimorphism (r, r') f ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ f x = f y ==> x = y)
  #|thm RING_ISOMORPHISM_MONOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_monomorphism (r, r') f ∧ IMAGE f (ring_carrier r) = ring_carrier r'
  #|thm RING_ISOMORPHISM_MONOMORPHISM_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_monomorphism (r, r') f ∧ SUBSET (ring_carrier r') (IMAGE f (ring_carrier r))
  #|thm RING_ISOMORPHISM_IMP_MONOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f ==> ring_monomorphism (r, r') f
  #|thm RING_ISOMORPHISM_IMP_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f ==> ring_epimorphism (r, r') f
  #|thm RING_ISOMORPHISM_IMP_HOMOMORPHISM = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphism (r, r') f ==> ring_homomorphism (r, r') f
  #|thm RING_AUTOMORPHISM_IMP_ENDOMORPHISM = |- ∀ r : ring('A), ∀ f : 'A -> 'A, ring_automorphism r f ==> ring_endomorphism r f
  #|thm RING_ISOMORPHISMS_ISOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ring_isomorphisms (r, r') (f, g) <=> ring_isomorphism (r, r') f ∧ ring_isomorphism (r', r) g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ∧ (∀ y : 'B, IN y (ring_carrier r') ==> f (g y) = y)
  #|thm RING_ISOMORPHISM_EQ_MONOMORPHISM_FINITE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, FINITE (ring_carrier r) ∧ FINITE (ring_carrier r') ∧ CARD (ring_carrier r) = CARD (ring_carrier r') ==> (ring_isomorphism (r, r') f <=> ring_monomorphism (r, r') f)
  #|thm RING_ISOMORPHISM_EQ_EPIMORPHISM_FINITE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, FINITE (ring_carrier r) ∧ FINITE (ring_carrier r') ∧ CARD (ring_carrier r) = CARD (ring_carrier r') ==> (ring_isomorphism (r, r') f <=> ring_epimorphism (r, r') f)
  #|thm RING_ISOMORPHISMS_BETWEEN_SUBRINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ g : 'A -> bool, ∀ h : 'B -> bool, ∀ f : 'A -> 'B, ∀ f' : 'B -> 'A, ring_isomorphisms (r, r') (f, f') ∧ SUBSET (IMAGE f g) h ∧ SUBSET (IMAGE f' h) g ==> ring_isomorphisms (subring_generated r g, subring_generated r' h) (f, f')
  #|thm RING_ISOMORPHISMS_BETWEEN_SUBRINGS_ALT = |- ∀ r : ring('A), ∀ s : ring('B), ∀ g : 'A -> bool, ∀ h : 'B -> bool, ∀ f : 'A -> 'B, ∀ f' : 'B -> 'A, ring_isomorphisms (r, s) (f, f') ∧ SUBSET (IMAGE f (INTER (ring_carrier r) g)) h ∧ SUBSET (IMAGE f' (INTER (ring_carrier s) h)) g ==> ring_isomorphisms (subring_generated r g, subring_generated s h) (f, f')
  #|thm RING_ISOMORPHISM_BETWEEN_SUBRINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ g : 'A -> bool, ∀ h : 'B -> bool, ∀ f : 'A -> 'B, ring_isomorphism (r, r') f ∧ SUBSET g (ring_carrier r) ∧ IMAGE f g = h ==> ring_isomorphism (subring_generated r g, subring_generated r' h) f
  #|thm RING_ISOMORPHISMS_COMPOSE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f1 : 'A -> 'B, ∀ f2 : 'B -> 'C, ∀ g1 : 'B -> 'A, ∀ g2 : 'C -> 'B, ring_isomorphisms (r1, r2) (f1, g1) ∧ ring_isomorphisms (r2, r3) (f2, g2) ==> ring_isomorphisms (r1, r3) (o f2 f1, o g1 g2)
  #|thm RING_ISOMORPHISM_COMPOSE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ring_isomorphism (r1, r2) f ∧ ring_isomorphism (r2, r3) g ==> ring_isomorphism (r1, r3) (o g f)
  #|thm RING_ISOMORPHISM_COMPOSE_REV = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (A, B) f ∧ ring_homomorphism (B, C) g ∧ ring_isomorphism (A, C) (o g f) ==> ring_monomorphism (A, B) f ∧ ring_epimorphism (B, C) g
  #|thm RING_EPIMORPHISM_ISOMORPHISM_COMPOSE_REV = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_epimorphism (A, B) f ∧ ring_homomorphism (B, C) g ∧ ring_isomorphism (A, C) (o g f) ==> ring_isomorphism (A, B) f ∧ ring_isomorphism (B, C) g
  #|thm RING_MONOMORPHISM_ISOMORPHISM_COMPOSE_REV = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (A, B) f ∧ ring_monomorphism (B, C) g ∧ ring_isomorphism (A, C) (o g f) ==> ring_isomorphism (A, B) f ∧ ring_isomorphism (B, C) g
  #|thm RING_ISOMORPHISM_INVERSE = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (f x) = x) ==> ring_isomorphism (r', r) g
  #|thm RING_HOMOMORPHISM_FROM_TRIVIAL_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r ==> (ring_homomorphism (r, r') f <=> trivial_ring r' ∧ IMAGE f (ring_carrier r) = INSERT (ring_0 r') EMPTY['B])
  #|thm RING_MONOMORPHISM_FROM_TRIVIAL_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r ==> (ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f)
  #|thm RING_MONOMORPHISM_TO_TRIVIAL_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r' ==> (ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ trivial_ring r)
  #|thm RING_EPIMORPHISM_FROM_TRIVIAL_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r ==> (ring_epimorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ trivial_ring r')
  #|thm RING_EPIMORPHISM_TO_TRIVIAL_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r' ==> (ring_epimorphism (r, r') f <=> ring_homomorphism (r, r') f)
  #|thm TRIVIAL_RING_MONOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ trivial_ring r' ==> trivial_ring r
  #|thm TRIVIAL_RING_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ trivial_ring r ==> trivial_ring r'
  #|thm TRIVIAL_RING_MONOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> (trivial_ring r <=> trivial_ring r')
  #|thm RING_NILPOTENT_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_homomorphism (r, r') f ∧ ring_nilpotent r a ==> ring_nilpotent r' (f a)
  #|thm RING_NILPOTENT_MONOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_monomorphism (r, r') f ∧ IN a (ring_carrier r) ==> (ring_nilpotent r' (f a) <=> ring_nilpotent r a)
  #|thm RING_CHAR_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> ring_char r = ring_char r'
  #|thm isomorphic_ring = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' <=> (∃ f : 'A -> 'B, ring_isomorphism (r, r') f)
  #|thm RING_ISOMORPHISM_IMP_ISOMORPHIC = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f ==> isomorphic_ring r r'
  #|thm ISOMORPHIC_RING_REFL = |- ∀ r : ring('A), isomorphic_ring r r
  #|thm ISOMORPHIC_RING_EQ = |- ∀ r r' : ring('A), r = r' ==> isomorphic_ring r r'
  #|thm ISOMORPHIC_RING_SYM = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' <=> isomorphic_ring r' r
  #|thm ISOMORPHIC_RING_TRANS = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), isomorphic_ring r1 r2 ∧ isomorphic_ring r2 r3 ==> isomorphic_ring r1 r3
  #|thm ISOMORPHIC_RING_TRIVIALITY = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (trivial_ring r <=> trivial_ring r')
  #|thm ISOMORPHIC_TO_TRIVIAL_RING = |- (∀ r : ring('A), ∀ r' : ring('B), trivial_ring r ==> (isomorphic_ring r r' <=> trivial_ring r')) ∧ (∀ r : ring('A), ∀ r' : ring('B), trivial_ring r' ==> (isomorphic_ring r r' <=> trivial_ring r))
  #|thm ISOMORPHIC_TRIVIAL_RINGS = |- ∀ r : ring('A), ∀ r' : ring('B), trivial_ring r ∧ trivial_ring r' ==> isomorphic_ring r r'
  #|thm ISOMORPHIC_RING_SINGLETON_RING = |- (∀ r : ring('A), ∀ b : 'B, isomorphic_ring r (singleton_ring b) <=> trivial_ring r) ∧ (∀ a : 'A, ∀ r : ring('B), isomorphic_ring (singleton_ring a) r <=> trivial_ring r)
  #|thm CARD_LE_RING_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> `<=_c` (ring_carrier r) (ring_carrier r')
  #|thm CARD_LE_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ==> `<=_c` (ring_carrier r') (ring_carrier r)
  #|thm CARD_EQ_RING_ISOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f ==> `=_c` (ring_carrier r) (ring_carrier r')
  #|thm ISOMORPHIC_RING_CARD_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> `=_c` (ring_carrier r) (ring_carrier r')
  #|thm ISOMORPHIC_RING_FINITENESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (FINITE (ring_carrier r) <=> FINITE (ring_carrier r'))
  #|thm ISOMORPHIC_RING_INFINITENESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (INFINITE (ring_carrier r) <=> INFINITE (ring_carrier r'))
  #|thm FINITE_RING_MONOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ FINITE (ring_carrier r') ==> FINITE (ring_carrier r)
  #|thm FINITE_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ FINITE (ring_carrier r) ==> FINITE (ring_carrier r')
  #|thm CARD_EQ_RING_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ==> `=_c` (IMAGE f (ring_carrier r)) (ring_carrier r)
  #|thm ISOMORPHIC_RING_SIZE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ n : num, isomorphic_ring r r' ==> (HAS_SIZE (ring_carrier r) n <=> HAS_SIZE (ring_carrier r') n)
  #|thm ISOMORPHIC_RING_CARD = |- ∀ G : ring('A), ∀ H : ring('B), isomorphic_ring G H ∧ (FINITE (ring_carrier G) ∨ FINITE (ring_carrier H)) ==> CARD (ring_carrier G) = CARD (ring_carrier H)
  #|thm ISOMORPHIC_RING_CHAR = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> ring_char r = ring_char r'
  #|thm ISOMORPHIC_TRANSPORT_OF_RING = |- ∀ f : 'A -> 'B, ∀ r : ring('A), (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ f x = f y ==> x = y) ==> (∃ r' : ring('B), ring_isomorphism (r, r') f)
  #|thm ISOMORPHIC_COPY_OF_RING = |- ∀ r : ring('A), ∀ s : 'B -> bool, (∃ r' : ring('B), ring_carrier r' = s ∧ isomorphic_ring r r') <=> `=_c` (ring_carrier r) s
  #|thm ISOMORPHIC_SUBCOPY_OF_RING = |- ∀ r : ring('A), ∀ s : 'B -> bool, `<=_c` (ring_carrier r) s ==> (∃ r' : ring('B), SUBSET (ring_carrier r') s ∧ isomorphic_ring r r')
  #|thm ring_kernel = |- ∀ r : ring('A), ∀ f : 'A -> 'B, ∀ r' : ring('B), ring_kernel (r, r') f = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ f x = ring_0 r') x)
  #|thm ring_image = |- ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ r : ring('A), ring_image (r, r') f = IMAGE f (ring_carrier r)
  #|thm RING_KERNEL_0 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> IN (ring_0 r) (ring_kernel (r, r') f)
  #|thm RING_KERNEL_NONEMPTY = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> ¬(ring_kernel (r, r') f = EMPTY['A])
  #|thm RING_KERNEL_SUBSET_CARRIER = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, SUBSET (ring_kernel (r, r') f) (ring_carrier r)
  #|thm RING_MONOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ ring_kernel (r, r') f = INSERT (ring_0 r) EMPTY['A]
  #|thm RING_MONOMORPHISM_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ f x = ring_0 r' ==> x = ring_0 r)
  #|thm RING_MONOMORPHISM_ALT_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x (ring_carrier r) ==> (f x = ring_0 r' <=> x = ring_0 r))
  #|thm RING_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ ring_image (r, r') f = ring_carrier r'
  #|thm RING_EPIMORPHISM_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ SUBSET (ring_carrier r') (ring_image (r, r') f)
  #|thm RING_ISOMORPHISM_RING_KERNEL_RING_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> ring_homomorphism (r, r') f ∧ ring_kernel (r, r') f = INSERT (ring_0 r) EMPTY['A] ∧ ring_image (r, r') f = ring_carrier r'
  #|thm RING_ISOMORPHISM_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_isomorphism (r, r') f <=> IMAGE f (ring_carrier r) = ring_carrier r' ∧ f (ring_1 r) = ring_1 r' ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_add r x y) = ring_add r' (f x) (f y)) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> f (ring_mul r x y) = ring_mul r' (f x) (f y)) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ f x = ring_0 r' ==> x = ring_0 r)
  #|thm CARD_EQ_RING_IMAGE_KERNEL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> `=_c` (`*_c` (ring_image (r, r') f) (ring_kernel (r, r') f)) (ring_carrier r)
  #|thm RING_IDEAL_RING_KERNEL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> ring_ideal r (ring_kernel (r, r') f)
  #|thm SUBRING_RING_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> subring_of (ring_image (r, r') f) r'
  #|thm RING_KERNEL_TO_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ∀ f : 'A -> 'B, ring_kernel (r, subring_generated r' s) f = ring_kernel (r, r') f
  #|thm RING_IMAGE_TO_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ∀ f : 'A -> 'B, ring_image (r, subring_generated r' s) f = ring_image (r, r') f
  #|thm RING_KERNEL_FROM_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ∀ f : 'A -> 'B, subring_of s r ==> ring_kernel (subring_generated r s, r') f = INTER (ring_kernel (r, r') f) s
  #|thm RING_IMAGE_FROM_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'A -> bool, ∀ f : 'A -> 'B, subring_of s r ==> ring_image (subring_generated r s, r') f = INTER (ring_image (r, r') f) (IMAGE f s)
  #|thm RING_ISOMORPHISM_ONTO_IMAGE = |- ∀ f : 'A -> 'B, ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphism (r, subring_generated r' (ring_image (r, r') f)) f <=> ring_monomorphism (r, r') f
  #|thm SUBRING_IMP_MONOMORPHIC_PROPERTY = |- ∀ P : ring('A) -> bool, ∀ Q : ring('B) -> bool, (∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (P r <=> Q r')) ∧ (∀ r : ring('B), ∀ s : 'B -> bool, Q r ==> Q (subring_generated r s)) ==> (∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ Q r' ==> P r)
  #|thm RING_KERNEL_FROM_TRIVIAL_RING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ trivial_ring r ==> ring_kernel (r, r') f = ring_carrier r
  #|thm RING_IMAGE_FROM_TRIVIAL_RING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ trivial_ring r ==> ring_image (r, r') f = INSERT (ring_0 r') EMPTY['B]
  #|thm RING_KERNEL_TO_TRIVIAL_RING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ trivial_ring r' ==> ring_kernel (r, r') f = ring_carrier r
  #|thm RING_IMAGE_TO_TRIVIAL_RING = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ trivial_ring r' ==> ring_image (r, r') f = ring_carrier r'
  #|thm RING_HOMOMORPHISM_PREIMAGE_IMAGE_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ring_homomorphism (r, r') f ∧ SUBSET s (ring_carrier r) ==> GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) (IMAGE f s)) x) = ring_setadd r s (ring_kernel (r, r') f)
  #|thm RING_HOMOMORPHISM_IMAGE_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ t : 'B -> bool, ring_homomorphism (r, r') f ==> IMAGE f (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) t) x)) = INTER t (ring_image (r, r') f)
  #|thm RING_HOMOMORPHISM_PREIMAGE_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ring_homomorphism (r, r') f ∧ SUBSET (ring_kernel (r, r') f) s ∧ (ring_ideal r s ∨ subring_of s r) ==> GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) (IMAGE f s)) x) = s
  #|thm RING_HOMOMORPHISM_IMAGE_PREIMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ t : 'B -> bool, ring_homomorphism (r, r') f ∧ SUBSET t (ring_image (r, r') f) ==> IMAGE f (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) t) x)) = t
  #|thm RING_EPIMORPHISM_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ k : 'B -> bool, ring_epimorphism (r, r') f ==> (ring_ideal r' k <=> (∃ j : 'A -> bool, ring_ideal r j ∧ SUBSET (ring_kernel (r, r') f) j ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ∧ IMAGE f j = k))
  #|thm RING_EPIMORPHISM_SUBRING_CORRESPONDENCE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ t : 'B -> bool, ring_epimorphism (r, r') f ==> (subring_of t r' <=> (∃ s : 'A -> bool, subring_of s r ∧ SUBSET (ring_kernel (r, r') f) s ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) t) x) = s ∧ IMAGE f s = t))
  #|thm RING_EPIMORPHISM_IDEAL_CORRESPONDENCE_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_epimorphism (r, r') f ==> (ring_ideal r j ∧ SUBSET (ring_kernel (r, r') f) j <=> (∃ k : 'B -> bool, ring_ideal r' k ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ∧ IMAGE f j = k))
  #|thm RING_EPIMORPHISM_SUBRING_CORRESPONDENCE_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_epimorphism (r, r') f ==> (subring_of j r ∧ SUBSET (ring_kernel (r, r') f) j <=> (∃ k : 'B -> bool, subring_of k r' ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ∧ IMAGE f j = k))
  #|thm RING_IDEAL_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_isomorphism (r, r') f ∧ SUBSET j (ring_carrier r) ==> (ring_ideal r' (IMAGE f j) <=> ring_ideal r j)
  #|thm RING_DIVIDES_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x y : 'A, ring_homomorphism (r, r') f ∧ ring_divides r x y ==> ring_divides r' (f x) (f y)
  #|thm RING_ASSOCIATES_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x y : 'A, ring_homomorphism (r, r') f ∧ ring_associates r x y ==> ring_associates r' (f x) (f y)
  #|thm RING_UNIT_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ u : 'A, ring_homomorphism (r, r') f ∧ ring_unit r u ==> ring_unit r' (f u)
  #|thm RING_DIVIDES_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x y : 'A, ring_isomorphism (r, r') f ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_divides r' (f x) (f y) <=> ring_divides r x y)
  #|thm RING_ASSOCIATES_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ x y : 'A, ring_isomorphism (r, r') f ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_associates r' (f x) (f y) <=> ring_associates r x y)
  #|thm RING_UNIT_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ u : 'A, ring_isomorphism (r, r') f ∧ IN u (ring_carrier r) ==> (ring_unit r' (f u) <=> ring_unit r u)
  #|thm RING_ZERODIVISOR_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_monomorphism (r, r') f ∧ ring_zerodivisor r a ==> ring_zerodivisor r' (f a)
  #|thm RING_ZERODIVISOR_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_isomorphism (r, r') f ∧ IN a (ring_carrier r) ==> (ring_zerodivisor r' (f a) <=> ring_zerodivisor r a)
  #|thm RING_REGULAR_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_isomorphism (r, r') f ∧ IN a (ring_carrier r) ==> (ring_regular r' (f a) <=> ring_regular r a)
  #|thm ISOMORPHIC_RING_INTEGRAL_DOMAINNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (integral_domain r <=> integral_domain r')
  #|thm INTEGRAL_DOMAIN_MONOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ integral_domain r' ==> integral_domain r
  #|thm FIELD_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ field r ∧ ¬trivial_ring r' ==> field r'
  #|thm ISOMORPHIC_RING_FIELDNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (field r <=> field r')
  #|thm RING_HOMOMORPHISM_EPIMORPHISM_FACTOR = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ r3 : ring('C), ∀ f : 'A -> 'B, ∀ g : 'A -> 'C, ring_epimorphism (r1, r2) f ∧ ring_homomorphism (r1, r3) g ∧ SUBSET (ring_kernel (r1, r2) f) (ring_kernel (r1, r3) g) ==> (∃ h : 'B -> 'C, ring_homomorphism (r2, r3) h ∧ (∀ x : 'A, IN x (ring_carrier r1) ==> h (f x) = g x))
  #|thm prod_ring = |- ∀ r : ring('A), ∀ r' : ring('B), prod_ring r r' = ring (CROSS (ring_carrier r) (ring_carrier r'), (ring_0 r, ring_0 r'), (ring_1 r, ring_1 r'), GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (ring_neg r x, ring_neg r' x')), GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_add r x y, ring_add r' x' y')))), GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_mul r x y, ring_mul r' x' y')))))
  #|thm PROD_RING = |- (∀ r : ring('A), ∀ r' : ring('B), ring_carrier (prod_ring r r') = CROSS (ring_carrier r) (ring_carrier r')) ∧ (∀ r : ring('A), ∀ r' : ring('B), ring_0 (prod_ring r r') = (ring_0 r, ring_0 r')) ∧ (∀ r : ring('A), ∀ r' : ring('B), ring_1 (prod_ring r r') = (ring_1 r, ring_1 r')) ∧ (∀ r : ring('A), ∀ r' : ring('B), ring_neg (prod_ring r r') = GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (ring_neg r x, ring_neg r' x'))) ∧ (∀ r : ring('A), ∀ r' : ring('B), ring_add (prod_ring r r') = GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_add r x y, ring_add r' x' y'))))) ∧ (∀ r : ring('A), ∀ r' : ring('B), ring_mul (prod_ring r r') = GABS (λ f : prod('A, 'B) -> prod('A, 'B) -> prod('A, 'B), ∀ x : 'A, ∀ x' : 'B, GEQ (f (x, x')) (GABS (λ f : prod('A, 'B) -> prod('A, 'B), ∀ y : 'A, ∀ y' : 'B, GEQ (f (y, y')) (ring_mul r x y, ring_mul r' x' y')))))
  #|thm RING_HOMOMORPHISM_PAIRWISE = |- ∀ f : 'A -> prod('B, 'C), ∀ r : ring('A), ∀ r' : ring('B), ∀ K : ring('C), ring_homomorphism (r, prod_ring r' K) f <=> ring_homomorphism (r, r') (o FST['B, 'C] f) ∧ ring_homomorphism (r, K) (o SND['B, 'C] f)
  #|thm RING_HOMOMORPHISM_PAIRED = |- ∀ f : 'A -> 'B, ∀ g : 'A -> 'C, ∀ r : ring('A), ∀ r' : ring('B), ∀ K : ring('C), ring_homomorphism (r, prod_ring r' K) (λ x : 'A, (f x, g x)) <=> ring_homomorphism (r, r') f ∧ ring_homomorphism (r, K) g
  #|thm RING_HOMOMORPHISM_DIAG = |- ∀ r : ring('A), ring_homomorphism (r, prod_ring r r) (λ x : 'A, (x, x))
  #|thm RING_MONOMORPHISM_DIAG = |- ∀ r : ring('A), ring_monomorphism (r, prod_ring r r) (λ x : 'A, (x, x))
  #|thm RING_HOMOMORPHISM_PAIRED2 = |- ∀ f : 'A -> 'B, ∀ g : 'C -> 'D, ∀ r : ring('A), ∀ r' : ring('B), ∀ r'' : ring('C), ∀ r''' : ring('D), ring_homomorphism (prod_ring r r'', prod_ring r' r''') (GABS (λ f : prod('A, 'C) -> prod('B, 'D), ∀ x : 'A, ∀ y : 'C, GEQ (f (x, y)) (var(f : 'A -> 'B) x, g y))) <=> ring_homomorphism (r, r') f ∧ ring_homomorphism (r'', r''') g
  #|thm RING_ISOMORPHISMS_PAIRED2 = |- ∀ f : 'A -> 'B, ∀ g : 'C -> 'D, ∀ f' : 'B -> 'A, ∀ g' : 'D -> 'C, ∀ r : ring('A), ∀ r' : ring('B), ∀ r'' : ring('C), ∀ r''' : ring('D), ring_isomorphisms (prod_ring r r'', prod_ring r' r''') (GABS (λ f : prod('A, 'C) -> prod('B, 'D), ∀ x : 'A, ∀ y : 'C, GEQ (f (x, y)) (var(f : 'A -> 'B) x, g y)), GABS (λ f : prod('B, 'D) -> prod('A, 'C), ∀ x : 'B, ∀ y : 'D, GEQ (f (x, y)) (f' x, g' y))) <=> ring_isomorphisms (r, r') (f, f') ∧ ring_isomorphisms (r'', r''') (g, g')
  #|thm RING_ISOMORPHISM_PAIRED2 = |- ∀ f : 'A -> 'B, ∀ g : 'C -> 'D, ∀ r : ring('A), ∀ r' : ring('B), ∀ r'' : ring('C), ∀ r''' : ring('D), ring_isomorphism (prod_ring r r'', prod_ring r' r''') (GABS (λ f : prod('A, 'C) -> prod('B, 'D), ∀ x : 'A, ∀ y : 'C, GEQ (f (x, y)) (var(f : 'A -> 'B) x, g y))) <=> ring_isomorphism (r, r') f ∧ ring_isomorphism (r'', r''') g
  #|thm ISOMORPHIC_RING_PROD_RINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : ring('C), ∀ s' : ring('D), isomorphic_ring r r' ∧ isomorphic_ring s s' ==> isomorphic_ring (prod_ring r s) (prod_ring r' s')
  #|thm RING_HOMOMORPHISM_OF_FST = |- ∀ f : 'A -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (prod_ring A B, C) (o f FST['A, 'B]) <=> ring_homomorphism (A, C) f
  #|thm RING_HOMOMORPHISM_OF_SND = |- ∀ f : 'B -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_homomorphism (prod_ring A B, C) (o f SND['A, 'B]) <=> ring_homomorphism (B, C) f
  #|thm RING_EPIMORPHISM_OF_FST = |- ∀ f : 'A -> 'C, ∀ A : ring('A), ∀ B : ring('B), ∀ C : ring('C), ring_epimorphism (prod_ring A B, C) (o f FST['A, 'B]) <=> ring_epimorphism (A, C) f
  #|thm RING_EPIMORPHISM_OF_SND = |- ∀ f : 'B -> 'C, ∀ A : ring('?1), ∀ B : ring('B), ∀ C : ring('C), ring_epimorphism (prod_ring A B, C) (o f SND['?1, 'B]) <=> ring_epimorphism (B, C) f
  #|thm RING_HOMOMORPHISM_FST = |- ∀ A : ring('A), ∀ B : ring('B), ring_homomorphism (prod_ring A B, A) FST['A, 'B]
  #|thm RING_HOMOMORPHISM_SND = |- ∀ A : ring('A), ∀ B : ring('B), ring_homomorphism (prod_ring A B, B) SND['A, 'B]
  #|thm RING_EPIMORPHISM_FST = |- ∀ A : ring('A), ∀ B : ring('B), ring_epimorphism (prod_ring A B, A) FST['A, 'B]
  #|thm RING_EPIMORPHISM_SND = |- ∀ A : ring('A), ∀ B : ring('B), ring_epimorphism (prod_ring A B, B) SND['A, 'B]
  #|thm RING_ISOMORPHISM_FST = |- ∀ G : ring('A), ∀ H : ring('B), ring_isomorphism (prod_ring G H, G) FST['A, 'B] <=> trivial_ring H
  #|thm RING_ISOMORPHISM_SND = |- ∀ G : ring('A), ∀ H : ring('B), ring_isomorphism (prod_ring G H, H) SND['A, 'B] <=> trivial_ring G
  #|thm RING_ISOMORPHISMS_PROD_RING_SWAP = |- ∀ r : ring('A), ∀ r' : ring('B), ring_isomorphisms (prod_ring r r', prod_ring r' r) (GABS (λ f : prod('A, 'B) -> prod('B, 'A), ∀ x : 'A, ∀ y : 'B, GEQ (f (x, y)) (y, x)), GABS (λ f : prod('B, 'A) -> prod('A, 'B), ∀ y : 'B, ∀ x : 'A, GEQ (f (y, x)) (x, y)))
  #|thm ISOMORPHIC_RING_PROD_RING_SYM = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring (prod_ring r r') (prod_ring r' r)
  #|thm ISOMORPHIC_RING_PROD_RING_SWAP_LEFT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ K : ring('C), isomorphic_ring (prod_ring r r') K <=> isomorphic_ring (prod_ring r' r) K
  #|thm ISOMORPHIC_RING_PROD_RING_SWAP_RIGHT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ K : ring('C), isomorphic_ring r (prod_ring r' K) <=> isomorphic_ring r (prod_ring K r')
  #|thm ISOMORPHIC_PROD_TRIVIAL_RING = |- (∀ G : ring('A), ∀ H : ring('B), trivial_ring G ==> isomorphic_ring (prod_ring G H) H) ∧ (∀ G : ring('A), ∀ H : ring('B), trivial_ring H ==> isomorphic_ring (prod_ring G H) G) ∧ (∀ G : ring('A), ∀ H : ring('B), trivial_ring G ==> isomorphic_ring H (prod_ring G H)) ∧ (∀ G : ring('A), ∀ H : ring('B), trivial_ring H ==> isomorphic_ring G (prod_ring G H))
  #|thm TRIVIAL_PROD_RING = |- ∀ r : ring('A), ∀ r' : ring('B), trivial_ring (prod_ring r r') <=> trivial_ring r ∧ trivial_ring r'
  #|thm FINITE_PROD_RING = |- ∀ r : ring('A), ∀ r' : ring('B), FINITE (ring_carrier (prod_ring r r')) <=> FINITE (ring_carrier r) ∧ FINITE (ring_carrier r')
  #|thm CROSS_SUBRING_OF_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, subring_of (CROSS s1 s2) (prod_ring r1 r2) <=> subring_of s1 r1 ∧ subring_of s2 r2
  #|thm PROD_RING_SUBRING_GENERATED = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, subring_of s1 r1 ∧ subring_of s2 r2 ==> prod_ring (subring_generated r1 s1) (subring_generated r2 s2) = subring_generated (prod_ring r1 r2) (CROSS s1 s2)
  #|thm RING_IDEAL_CROSS = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, ring_ideal (prod_ring r1 r2) (CROSS s1 s2) <=> ring_ideal r1 s1 ∧ ring_ideal r2 s2
  #|thm RING_IDEAL_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ k : prod('A, 'B) -> bool, ring_ideal (prod_ring r1 r2) k <=> (∃ j1 : 'A -> bool, ∃ j2 : 'B -> bool, ring_ideal r1 j1 ∧ ring_ideal r2 j2 ∧ CROSS j1 j2 = k)
  #|thm IDEAL_GENERATED_PAIRWISE = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ t : prod('A, 'B) -> bool, SUBSET t (ring_carrier (prod_ring r1 r2)) ==> ideal_generated (prod_ring r1 r2) t = CROSS (ideal_generated r1 (IMAGE FST['A, 'B] t)) (ideal_generated r2 (IMAGE SND['A, 'B] t))
  #|thm IDEAL_GENERATED_CROSS = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, SUBSET s1 (ring_carrier r1) ∧ SUBSET s2 (ring_carrier r2) ==> ideal_generated (prod_ring r1 r2) (CROSS s1 s2) = COND (s1 = EMPTY['A] ∨ s2 = EMPTY['B]) (INSERT (ring_0 (prod_ring r1 r2)) EMPTY[prod('A, 'B)]) (CROSS (ideal_generated r1 s1) (ideal_generated r2 s2))
  #|thm RING_POW_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ∀ n : num, ring_pow (prod_ring r1 r2) (a, b) n = (ring_pow r1 a n, ring_pow r2 b n)
  #|thm RING_DIVIDES_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ∀ c : 'A, ∀ d : 'B, ring_divides (prod_ring r1 r2) (a, b) (c, d) <=> ring_divides r1 a c ∧ ring_divides r2 b d
  #|thm RING_OF_NUM_PROD_RING = |- ∀ r : ring('A), ∀ s : ring('B), ∀ n : num, ring_of_num (prod_ring r s) n = (ring_of_num r n, ring_of_num s n)
  #|thm RING_OF_INT_PROD_RING = |- ∀ r : ring('A), ∀ s : ring('B), ∀ n : int, ring_of_int (prod_ring r s) n = (ring_of_int r n, ring_of_int s n)
  #|thm RING_ASSOCIATES_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ∀ c : 'A, ∀ d : 'B, ring_associates (prod_ring r1 r2) (a, b) (c, d) <=> ring_associates r1 a c ∧ ring_associates r2 b d
  #|thm RING_ZERODIVISOR_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ring_zerodivisor (prod_ring r1 r2) (a, b) <=> ring_zerodivisor r1 a ∧ IN b (ring_carrier r2) ∨ IN a (ring_carrier r1) ∧ ring_zerodivisor r2 b
  #|thm RING_REGULAR_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ring_regular (prod_ring r1 r2) (a, b) <=> ring_regular r1 a ∧ ring_regular r2 b
  #|thm RING_NILPOTENT_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ a : 'A, ∀ b : 'B, ring_nilpotent (prod_ring r1 r2) (a, b) <=> ring_nilpotent r1 a ∧ ring_nilpotent r2 b
  #|thm product_ring = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), product_ring k r = ring (cartesian_product k (λ i : 'K, ring_carrier (r i)), RESTRICTION k (λ i : 'K, ring_0 (r i)), RESTRICTION k (λ i : 'K, ring_1 (r i)), λ x : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_neg (r i) (x i)), λ x y : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_add (r i) (x i) (y i)), λ x y : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_mul (r i) (x i) (y i)))
  #|thm PRODUCT_RING = |- (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_carrier (product_ring k r) = cartesian_product k (λ i : 'K, ring_carrier (r i))) ∧ (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_0 (product_ring k r) = RESTRICTION k (λ i : 'K, ring_0 (r i))) ∧ (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_1 (product_ring k r) = RESTRICTION k (λ i : 'K, ring_1 (r i))) ∧ (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_neg (product_ring k r) = (λ x : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_neg (r i) (x i)))) ∧ (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_add (product_ring k r) = (λ x y : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_add (r i) (x i) (y i)))) ∧ (∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ring_mul (product_ring k r) = (λ x y : 'K -> 'A, RESTRICTION k (λ i : 'K, ring_mul (r i) (x i) (y i))))
  #|thm TRIVIAL_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), trivial_ring (product_ring k r) <=> (∀ i : 'K, IN i k ==> trivial_ring (r i))
  #|thm ISOMORPHIC_RING_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ r' : 'K -> ring('B), ∀ k : 'K -> bool, (∀ i : 'K, IN i k ==> isomorphic_ring (r i) (r' i)) ==> isomorphic_ring (product_ring k r) (product_ring k r')
  #|thm RING_HOMOMORPHISM_COMPONENTWISE = |- ∀ r : ring('A), ∀ k : 'K -> bool, ∀ s : 'K -> ring('B), ∀ f : 'A -> 'K -> 'B, ring_homomorphism (r, product_ring k s) f <=> SUBSET (IMAGE f (ring_carrier r)) (EXTENSIONAL['K, 'B] k) ∧ (∀ i : 'K, IN i k ==> ring_homomorphism (r, s i) (λ x : 'A, f x i))
  #|thm RING_HOMOMORPHISM_COMPONENTWISE_UNIV = |- ∀ r : ring('A), ∀ s : 'K -> ring('B), ∀ f : 'A -> 'K -> 'B, ring_homomorphism (r, product_ring UNIV['K] s) f <=> (∀ i : 'K, ring_homomorphism (r, s i) (λ x : 'A, f x i))
  #|thm RING_PRODUCT_INJECTION = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ a : 'A, ∀ i : 'K, IN (RESTRICTION k (λ j : 'K, COND (j = i) a (ring_0 (r j)))) (ring_carrier (product_ring k r)) <=> IN i k ==> IN a (ring_carrier (r i))
  #|thm RING_HOMOMORPHISM_DIAGONAL = |- ∀ k : 'K -> bool, ∀ r : ring('A), ring_homomorphism (r, product_ring k (λ i : 'K, r)) (λ x : 'A, RESTRICTION k (λ i : 'K, x))
  #|thm RING_HOMOMORPHISM_DIAGONAL_UNIV = |- ∀ r : ring('A), ring_homomorphism (r, product_ring UNIV['K] (λ i : 'K, r)) (λ x : 'A, λ i : 'K, x)
  #|thm RING_MONOMORPHISM_DIAGONAL = |- ∀ k : 'K -> bool, ∀ r : ring('A), ring_monomorphism (r, product_ring k (λ i : 'K, r)) (λ x : 'A, RESTRICTION k (λ i : 'K, x)) <=> k = EMPTY['K] ==> trivial_ring r
  #|thm RING_MONOMORPHISM_DIAGONAL_UNIV = |- ∀ r : ring('A), ring_monomorphism (r, product_ring UNIV['K] (λ i : 'K, r)) (λ x : 'A, λ i : 'K, x)
  #|thm RING_HOMOMORPHISM_PRODUCT_PROJECTION = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ i : 'K, IN i k ==> ring_homomorphism (product_ring k r, r i) (λ x : 'K -> 'A, x i)
  #|thm RING_EPIMORPHISM_PRODUCT_PROJECTION = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ i : 'K, IN i k ==> ring_epimorphism (product_ring k r, r i) (λ x : 'K -> 'A, x i)
  #|thm RING_ISOMORPHISM_PRODUCT_PROJECTION = |- ∀ r : '?1 -> ring('?2), ∀ k : '?1, ring_isomorphism (product_ring (INSERT k EMPTY['?1]) r, r k) (λ x : '?1 -> '?2, x k)
  #|thm CARTESIAN_PRODUCT_SUBRING_OF_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ h : 'K -> 'A -> bool, ∀ r : 'K -> ring('A), subring_of (cartesian_product k h) (product_ring k r) <=> (∀ i : 'K, IN i k ==> subring_of (h i) (r i))
  #|thm PRODUCT_RING_SUBRING_GENERATED = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ h : 'K -> 'A -> bool, (∀ i : 'K, IN i k ==> subring_of (h i) (r i)) ==> product_ring k (λ i : 'K, subring_generated (r i) (h i)) = subring_generated (product_ring k r) (cartesian_product k h)
  #|thm FINITE_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), FINITE (ring_carrier (product_ring k r)) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) ∧ (∀ i : 'K, IN i k ==> FINITE (ring_carrier (r i)))
  #|thm RING_IDEAL_CARTESIAN_PRODUCT = |- ∀ k : 'K -> bool, ∀ h : 'K -> 'A -> bool, ∀ r : 'K -> ring('A), ring_ideal (product_ring k r) (cartesian_product k h) <=> (∀ i : 'K, IN i k ==> ring_ideal (r i) (h i))
  #|thm RING_SUM_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ t : 'L -> bool, ∀ f : 'L -> 'K -> 'A, FINITE t ∧ (∀ a : 'L, IN a t ==> IN (f a) (ring_carrier (product_ring k r))) ==> ring_sum (product_ring k r) t f = RESTRICTION k (λ i : 'K, ring_sum (r i) t (λ a : 'L, f a i))
  #|thm RING_IDEAL_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ t : ('K -> 'A) -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) ==> (ring_ideal (product_ring k r) t <=> (∃ j : 'K -> 'A -> bool, (∀ i : 'K, IN i k ==> ring_ideal (r i) (j i)) ∧ cartesian_product k j = t))
  #|thm IDEAL_GENERATED_COMPONENTWISE = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ t : ('K -> 'A) -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) ∧ SUBSET t (ring_carrier (product_ring k r)) ==> ideal_generated (product_ring k r) t = cartesian_product k (λ i : 'K, ideal_generated (r i) (IMAGE (λ x : 'K -> 'A, x i) t))
  #|thm IDEAL_GENERATED_CARTESIAN_PRODUCT = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ s : 'K -> 'A -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) ∧ (∀ i : 'K, IN i k ==> SUBSET (s i) (ring_carrier (r i))) ==> ideal_generated (product_ring k r) (cartesian_product k s) = COND (cartesian_product k s = EMPTY['K -> 'A]) (INSERT (ring_0 (product_ring k r)) EMPTY['K -> 'A]) (cartesian_product k (λ i : 'K, ideal_generated (r i) (s i)))
  #|thm RING_POW_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x : 'K -> 'A, ∀ n : num, ring_pow (product_ring k r) x n = RESTRICTION k (λ i : 'K, ring_pow (r i) (x i) n)
  #|thm RING_DIVIDES_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x y : 'K -> 'A, ring_divides (product_ring k r) x y <=> EXTENSIONAL k x ∧ EXTENSIONAL k y ∧ (∀ i : 'K, IN i k ==> ring_divides (r i) (x i) (y i))
  #|thm RING_ASSOCIATES_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x y : 'K -> 'A, ring_associates (product_ring k r) x y <=> EXTENSIONAL k x ∧ EXTENSIONAL k y ∧ (∀ i : 'K, IN i k ==> ring_associates (r i) (x i) (y i))
  #|thm RING_ZERODIVISOR_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x : 'K -> 'A, ring_zerodivisor (product_ring k r) x <=> IN x (ring_carrier (product_ring k r)) ∧ (∃ i : 'K, IN i k ∧ ring_zerodivisor (r i) (x i))
  #|thm RING_REGULAR_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x : 'K -> 'A, ring_regular (product_ring k r) x <=> EXTENSIONAL k x ∧ (∀ i : 'K, IN i k ==> ring_regular (r i) (x i))
  #|thm RING_NILPOTENT_PRODUCT_RING_GEN = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x : 'K -> 'A, ring_nilpotent (product_ring k r) x <=> EXTENSIONAL k x ∧ (∀ i : 'K, IN i k ==> ring_nilpotent (r i) (x i)) ∧ (∃ n : num, ¬(n = 0) ∧ (∀ i : 'K, IN i k ==> ring_pow (r i) (x i) n = ring_0 (r i)))
  #|thm RING_NILPOTENT_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), ∀ x : 'K -> 'A, FINITE k ==> (ring_nilpotent (product_ring k r) x <=> EXTENSIONAL k x ∧ (∀ i : 'K, IN i k ==> ring_nilpotent (r i) (x i)))
  #|thm ISOMORPHIC_PRODUCT_RING_DISJOINT_UNION = |- ∀ f : 'K -> ring('A), ∀ k l : 'K -> bool, DISJOINT k l ==> isomorphic_ring (product_ring (UNION k l) f) (prod_ring (product_ring k f) (product_ring l f))
  #|thm ISOMORPHIC_PRODUCT_RING_SING = |- ∀ r : 'K -> ring('A), ∀ k : 'K, isomorphic_ring (product_ring (INSERT k EMPTY['K]) r) (r k)
  #|thm ISOMORPHIC_PRODUCT_RING_SUPPORT = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), isomorphic_ring (product_ring (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) r) (product_ring k r)
  #|thm ISOMORPHIC_PRODUCT_RING_SYMDIFF = |- ∀ k l : 'K -> bool, ∀ r : 'K -> ring('A), (∀ i : 'K, IN i (UNION (DIFF k l) (DIFF l k)) ==> trivial_ring (r i)) ==> isomorphic_ring (product_ring k r) (product_ring l r)
  #|thm ISOMORPHIC_PRODUCT_RING_BIJECTIONS = |- ∀ s : 'K -> bool, ∀ r : 'K -> ring('A), ∀ t : 'L -> bool, ∀ r' : 'L -> ring('B), ∀ f : 'K -> 'L, ∀ g : 'L -> 'K, (∀ x : 'K, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'L, IN y t ==> IN (g y) s ∧ f (g y) = y) ∧ (∀ i : 'K, IN i s ==> isomorphic_ring (r i) (r' (f i))) ==> isomorphic_ring (product_ring s r) (product_ring t r')
  #|thm RING_ISOMORPHISMS_PRODUCT_RING_DISJOINT_UNION = |- ∀ f : 'K -> ring('A), ∀ k l : 'K -> bool, DISJOINT k l ==> ring_isomorphisms (product_ring (UNION k l) f, prod_ring (product_ring k f) (product_ring l f)) (λ f : 'K -> 'A, (RESTRICTION k f, RESTRICTION l f), GABS (λ f : prod('K -> 'A, 'K -> 'A) -> 'K -> 'A, ∀ f g : 'K -> 'A, GEQ (var(f : prod('K -> 'A, 'K -> 'A) -> 'K -> 'A) (f, g)) (λ x : 'K, COND (IN x k) (f x) (g x))))
  #|thm RING_ISOMORPHISM_PRODUCT_RING_DISJOINT_UNION = |- ∀ f : 'K -> ring('A), ∀ k l : 'K -> bool, DISJOINT k l ==> ring_isomorphism (product_ring (UNION k l) f, prod_ring (product_ring k f) (product_ring l f)) (λ f : 'K -> 'A, (RESTRICTION k f, RESTRICTION l f))
  #|thm ISOMORPHIC_PRODUCT_RING_INSERT = |- ∀ f : 'K -> ring('A), ∀ i : 'K, ∀ k : 'K -> bool, ¬IN i k ==> isomorphic_ring (product_ring (INSERT i k) f) (prod_ring (f i) (product_ring k f))
  #|thm RING_DIRECT_LIMIT = |- ∀ c : ring('A) -> bool, ¬(c = EMPTY[ring('A)]) ∧ (∀ r r' : ring('A), IN r c ∧ IN r' c ==> (∃ R : ring('A), IN R c ∧ ring_monomorphism (r, R) I['A] ∧ ring_monomorphism (r', R) I['A])) ==> (∃ R : ring('A), ring_carrier R = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ r : ring('A), SETSPEC `GEN%PVAR%1` (IN r c) (ring_carrier r))) ∧ (∀ r : ring('A), IN r c ==> ring_monomorphism (r, R) I['A]))
  #|thm ring_coset = |- ∀ j : 'A -> bool, ∀ r : ring('A), ring_coset r j = (λ a : 'A, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x j) (ring_add r a x)))
  #|thm RING_COSET_SETADD = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ring_coset r s a = ring_setadd r (INSERT a EMPTY['A]) s
  #|thm RING_COSET = |- ∀ r : ring('A), ∀ t : 'A -> bool, ∀ x : 'A, IN x (ring_carrier r) ∧ SUBSET t (ring_carrier r) ==> SUBSET (ring_coset r t x) (ring_carrier r)
  #|thm RING_COSET_0 = |- ∀ r : ring('A), ∀ t : 'A -> bool, SUBSET t (ring_carrier r) ==> ring_coset r t (ring_0 r) = t
  #|thm RING_COSET_TRIVIAL = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_coset r (INSERT (ring_0 r) EMPTY['A]) x = INSERT x EMPTY['A]
  #|thm RING_COSET_CARRIER = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_coset r (ring_carrier r) x = ring_carrier r
  #|thm RING_COSET_EQ = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_coset r j x = ring_coset r j y <=> IN (ring_sub r x y) j)
  #|thm RING_COSET_EQ_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ==> (ring_coset r j x = j <=> IN x j)
  #|thm RING_COSET_EQ_EMPTY = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, ring_coset r j x = EMPTY['A] <=> j = EMPTY['A]
  #|thm RING_COSET_NONEMPTY = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, ring_ideal r j ∨ subring_of j r ==> ¬(ring_coset r j x = EMPTY['A])
  #|thm IN_RING_COSET_SELF = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ==> IN x (ring_coset r j x)
  #|thm UNIONS_RING_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ∨ subring_of j r ==> UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r)) (ring_coset r j x))) = ring_carrier r
  #|thm RING_COSETS_EQ = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_coset r j x = ring_coset r j y <=> ¬DISJOINT (ring_coset r j x) (ring_coset r j y))
  #|thm IN_RING_COSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (IN x (ring_coset r j y) <=> ring_coset r j x = ring_coset r j y)
  #|thm RING_COSET_RELATIONAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_coset r j x y <=> ring_coset r j x = ring_coset r j y)
  #|thm DISJOINT_RING_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (DISJOINT (ring_coset r j x) (ring_coset r j y) <=> ¬(ring_coset r j x = ring_coset r j y))
  #|thm PAIRWISE_DISJOINT_RING_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ∨ subring_of j r ==> pairwise DISJOINT['A] (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r)) (ring_coset r j x)))
  #|thm IMAGE_RING_COSET_SWITCH = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> IMAGE (λ a : 'A, ring_add r (ring_sub r y x) a) (ring_coset r j x) = ring_coset r j y
  #|thm CARD_EQ_RING_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> `=_c` (ring_coset r j x) (ring_coset r j y)
  #|thm CARD_EQ_RING_COSET_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN x (ring_carrier r) ==> `=_c` (ring_coset r j x) j
  #|thm LAGRANGE_THEOREM_RING_EXPLICIT = |- ∀ r : ring('A), ∀ j : 'A -> bool, FINITE (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r)) (ring_coset r j x))) * CARD j = CARD (ring_carrier r)
  #|thm LAGRANGE_THEOREM_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, FINITE (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> num_divides (CARD j) (CARD (ring_carrier r))
  #|thm PRIME_SUBRING_FINITE = |- ∀ r : ring('A), ¬(ring_char r = 0) ==> GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : int, SETSPEC `GEN%PVAR%1` (IN x UNIV[int]) (ring_of_int r x)) = GSPEC (λ `GEN%PVAR%2` : 'A, ∃ n : num, SETSPEC `GEN%PVAR%2` (n < ring_char r) (ring_of_num r n))
  #|thm HAS_SIZE_PRIME_SUBRING = |- ∀ r : ring('A), ¬(ring_char r = 0) ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n))) (ring_char r)
  #|thm CARD_PRIME_SUBRING = |- ∀ r : ring('A), ¬(ring_char r = 0) ==> CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n))) = ring_char r
  #|thm FINITE_PRIME_SUBRING = |- ∀ r : ring('A), FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n))) <=> ¬(ring_char r = 0)
  #|thm RING_CHAR_DIVIDES_ORDER = |- ∀ r : ring('A), FINITE (ring_carrier r) ==> num_divides (ring_char r) (CARD (ring_carrier r))
  #|thm CARD_DIVIDES_RING_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ FINITE (ring_carrier r') ==> num_divides (CARD (ring_carrier r)) (CARD (ring_carrier r'))
  #|thm CARD_DIVIDES_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ FINITE (ring_carrier r) ==> num_divides (CARD (ring_carrier r')) (CARD (ring_carrier r))
  #|thm CARD_RING_COSETS_DIVIDES = |- ∀ r : ring('A), ∀ j : 'A -> bool, FINITE (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> num_divides (CARD (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r)) (ring_coset r j x)))) (CARD (ring_carrier r))
  #|thm RING_SETADD_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, ∀ t1 : 'A -> bool, ∀ t2 : 'B -> bool, ring_setadd (prod_ring r1 r2) (CROSS s1 s2) (CROSS t1 t2) = CROSS (ring_setadd r1 s1 t1) (ring_setadd r2 s2 t2)
  #|thm RING_COSET_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), ∀ s1 : 'A -> bool, ∀ s2 : 'B -> bool, ∀ x1 : 'A, ∀ x2 : 'B, ring_coset (prod_ring r1 r2) (CROSS s1 s2) (x1, x2) = CROSS (ring_coset r1 s1 x1) (ring_coset r2 s2 x2)
  #|thm RING_SETADD_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, ∀ s t : 'K -> 'A -> bool, ring_setadd (product_ring k r) (cartesian_product k s) (cartesian_product k t) = cartesian_product k (λ i : 'K, ring_setadd (r i) (s i) (t i))
  #|thm RING_COSET_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ j : 'K -> 'A -> bool, ∀ x : 'K -> 'A, ∀ k : 'K -> bool, ring_coset (product_ring k r) (cartesian_product k j) x = cartesian_product k (λ i : 'K, ring_coset (r i) (j i) (x i))
  #|thm RING_SETNEG_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_setneg (subring_generated r s) = ring_setneg r
  #|thm RING_SETADD_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_setadd (subring_generated r s) = ring_setadd r
  #|thm RING_SETNEG_COSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a : 'A, IN a (ring_carrier r) ∧ (ring_ideal r j ∨ subring_of j r) ==> ring_setneg r (ring_coset r j a) = ring_coset r j (ring_neg r a)
  #|thm RING_SETADD_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a b : 'A, (ring_ideal r j ∨ subring_of j r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_setadd r (ring_coset r j a) (ring_coset r j b) = ring_coset r j (ring_add r a b)
  #|thm RING_SETMUL_COSETS = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_ideal r j ==> SUBSET (ring_setmul r (ring_coset r j a) (ring_coset r j b)) (ring_coset r j (ring_mul r a b))
  #|thm RING_COSET_IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ a x : 'A, IN a (ring_carrier r) ∧ IN x (ring_carrier r) ==> ring_coset r (ideal_generated r (INSERT a EMPTY['A])) x = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ y : 'A, SETSPEC `GEN%PVAR%1` (IN y (ring_carrier r) ∧ ring_divides r a (ring_sub r x y)) y)
  #|thm RING_COSET_IDEAL_GENERATED_SING_EQ = |- ∀ r : ring('A), ∀ a x y : 'A, IN a (ring_carrier r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (ring_coset r (ideal_generated r (INSERT a EMPTY['A])) x = ring_coset r (ideal_generated r (INSERT a EMPTY['A])) y <=> ring_divides r a (ring_sub r x y))
  #|thm quotient_ring = |- ∀ r : ring('A), ∀ j : 'A -> bool, quotient_ring r j = ring (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r)) (ring_coset r j a)), ring_coset r j (ring_0 r), ring_coset r j (ring_1 r), ring_setneg r, ring_setadd r, λ s t : 'A -> bool, ring_setadd r (ring_setmul r s t) j)
  #|thm RING_HOMOMORPHISM_RING_COSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_homomorphism (r, quotient_ring r j) (ring_coset r j)
  #|thm QUOTIENT_RING = |- (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_carrier (quotient_ring r j) = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r)) (ring_coset r j a))) ∧ (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_0 (quotient_ring r j) = ring_coset r j (ring_0 r)) ∧ (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_1 (quotient_ring r j) = ring_coset r j (ring_1 r)) ∧ (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_neg (quotient_ring r j) = ring_setneg r) ∧ (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_add (quotient_ring r j) = ring_setadd r) ∧ (∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_mul (quotient_ring r j) = (λ s t : 'A -> bool, ring_setadd r (ring_setmul r s t) j))
  #|thm RING_EPIMORPHISM_RING_COSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_epimorphism (r, quotient_ring r j) (ring_coset r j)
  #|thm QUOTIENT_RING_CARRIER = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_carrier (quotient_ring r j) = GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r)) (ring_coset r j a))
  #|thm QUOTIENT_RING_0 = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_0 (quotient_ring r j) = j
  #|thm QUOTIENT_RING_1 = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_1 (quotient_ring r j) = ring_coset r j (ring_1 r)
  #|thm QUOTIENT_RING_NEG = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a : 'A, ring_ideal r j ∧ IN a (ring_carrier r) ==> ring_neg (quotient_ring r j) (ring_coset r j a) = ring_coset r j (ring_neg r a)
  #|thm QUOTIENT_RING_ADD = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a b : 'A, ring_ideal r j ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_add (quotient_ring r j) (ring_coset r j a) (ring_coset r j b) = ring_coset r j (ring_add r a b)
  #|thm QUOTIENT_RING_MUL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ a b : 'A, ring_ideal r j ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_mul (quotient_ring r j) (ring_coset r j a) (ring_coset r j b) = ring_coset r j (ring_mul r a b)
  #|thm RING_KERNEL_RING_COSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_kernel (r, quotient_ring r j) (ring_coset r j) = j
  #|thm CARD_LE_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> `<=_c` (ring_carrier (quotient_ring r j)) (ring_carrier r)
  #|thm CARD_QUOTIENT_RING_DIVIDES = |- ∀ r : ring('A), ∀ j : 'A -> bool, FINITE (ring_carrier r) ∧ ring_ideal r j ==> num_divides (CARD (ring_carrier (quotient_ring r j))) (CARD (ring_carrier r))
  #|thm QUOTIENT_RING_UNIVERSAL_EXPLICIT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ j : 'A -> bool, ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ ring_ideal r j ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_coset r j x = ring_coset r j y ==> f x = f y) ==> (∃ g : ('A -> bool) -> 'B, ring_homomorphism (quotient_ring r j, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (ring_coset r j x) = f x))
  #|thm QUOTIENT_RING_UNIVERSAL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ j : 'A -> bool, ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ ring_ideal r j ∧ SUBSET j (ring_kernel (r, r') f) ==> (∃ g : ('A -> bool) -> 'B, ring_homomorphism (quotient_ring r j, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (ring_coset r j x) = f x))
  #|thm QUOTIENT_RING_UNIVERSAL_EPIMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ j : 'A -> bool, ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ ring_ideal r j ∧ SUBSET j (ring_kernel (r, r') f) ==> (∃ g : ('A -> bool) -> 'B, ring_epimorphism (quotient_ring r j, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (ring_coset r j x) = f x))
  #|thm FIRST_RING_ISOMORPHISM_THEOREM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ==> isomorphic_ring (quotient_ring r (ring_kernel (r, r') f)) (subring_generated r' (ring_image (r, r') f))
  #|thm FIRST_RING_EPIMORPHISM_THEOREM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ==> isomorphic_ring (quotient_ring r (ring_kernel (r, r') f)) r'
  #|thm SECOND_RING_ISOMORPHISM_THEOREM = |- ∀ r : ring('A), ∀ s j : 'A -> bool, subring_of s r ∧ ring_ideal r j ==> ring_ideal (subring_generated r (ring_setadd r s j)) j ∧ ring_ideal (subring_generated r s) (INTER s j) ∧ isomorphic_ring (quotient_ring (subring_generated r (ring_setadd r s j)) j) (quotient_ring (subring_generated r s) (INTER s j))
  #|thm THIRD_RING_ISOMORPHISM_THEOREM = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ ring_ideal r k ∧ SUBSET j k ==> isomorphic_ring (quotient_ring (quotient_ring r j) (IMAGE (ring_coset r j) k)) (quotient_ring r k)
  #|thm QUOTIENT_RING_SUBRING_CORRESPONDENCE = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ t : ('A -> bool) -> bool, ring_ideal r j ==> (subring_of t (quotient_ring r j) <=> (∃ s : 'A -> bool, subring_of s r ∧ SUBSET j s ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (ring_coset r j x) t) x) = s ∧ IMAGE (ring_coset r j) s = t))
  #|thm QUOTIENT_RING_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ k : ('A -> bool) -> bool, ring_ideal r j ==> (ring_ideal (quotient_ring r j) k <=> (∃ i : 'A -> bool, ring_ideal r i ∧ SUBSET j i ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (ring_coset r j x) k) x) = i ∧ IMAGE (ring_coset r j) i = k))
  #|thm FIRST_RING_ISOMORPHISM_THEOREM_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ∀ k : 'B -> bool, ring_epimorphism (r, r') f ∧ ring_ideal r' k ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ==> isomorphic_ring (quotient_ring r j) (quotient_ring r' k)
  #|thm FIRST_RING_ISOMORPHISM_THEOREM_GEN_ALT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ∀ k : 'B -> bool, ring_epimorphism (r, r') f ∧ ring_ideal r j ∧ SUBSET (ring_kernel (r, r') f) j ∧ IMAGE f j = k ==> isomorphic_ring (quotient_ring r j) (quotient_ring r' k)
  #|thm ring_prime = |- ∀ r : ring('A), ∀ p : 'A, ring_prime r p <=> IN p (ring_carrier r) ∧ ¬(p = ring_0 r) ∧ ¬ring_unit r p ∧ (∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_divides r p (ring_mul r a b) ==> ring_divides r p a ∨ ring_divides r p b)
  #|thm ring_irreducible = |- ∀ p : 'A, ∀ r : ring('A), ring_irreducible r p <=> IN p (ring_carrier r) ∧ ¬(p = ring_0 r) ∧ ¬ring_unit r p ∧ (∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_mul r a b = p ==> ring_unit r a ∨ ring_unit r b)
  #|thm RING_PRIME_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_prime r a ==> IN a (ring_carrier r)
  #|thm RING_IRREDUCIBLE_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_irreducible r a ==> IN a (ring_carrier r)
  #|thm RING_PRIME_NEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_prime r (ring_neg r x) <=> ring_prime r x)
  #|thm RING_IRREDUCIBLE_NEG = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_irreducible r (ring_neg r x) <=> ring_irreducible r x)
  #|thm RING_PRIME_IMP_NONTRIVIAL_RING = |- ∀ r : ring('A), ∀ p : 'A, ring_prime r p ==> ¬trivial_ring r
  #|thm RING_IRREDUCIBLE_IMP_NONTRIVIAL_RING = |- ∀ r : ring('A), ∀ p : 'A, ring_irreducible r p ==> ¬trivial_ring r
  #|thm FIELD_PRIME = |- ∀ r : ring('A), ∀ a : 'A, field r ==> ¬ring_prime r a
  #|thm FIELD_IRREDUCIBLE = |- ∀ r : ring('A), ∀ a : 'A, field r ==> ¬ring_irreducible r a
  #|thm RING_ASSOCIATES_PRIME = |- ∀ r : ring('A), ∀ a a' : 'A, ring_associates r a a' ==> (ring_prime r a <=> ring_prime r a')
  #|thm RING_NONUNIT_DIVIDES_IRREDUCIBLE = |- ∀ r : ring('A), ∀ p q : 'A, ¬ring_unit r p ∧ ring_irreducible r q ∧ ring_divides r p q ==> ring_associates r p q
  #|thm RING_PRIME_DIVIDES_IRREDUCIBLE = |- ∀ r : ring('A), ∀ p q : 'A, ring_prime r p ∧ ring_irreducible r q ∧ ring_divides r p q ==> ring_prime r q
  #|thm RING_PRIME_DIVIDES_MUL = |- ∀ r : ring('A), ∀ p a b : 'A, ring_prime r p ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_divides r p (ring_mul r a b) <=> ring_divides r p a ∨ ring_divides r p b)
  #|thm RING_PRIME_DIVIDES_POW = |- ∀ r : ring('A), ∀ p x : 'A, ∀ n : num, ring_prime r p ∧ IN x (ring_carrier r) ∧ ring_divides r p (ring_pow r x n) ==> ring_divides r p x
  #|thm RING_PRIME_DIVIDES_PRODUCT = |- ∀ r : ring('A), ∀ p : 'A, ∀ k : 'K -> bool, ∀ f : 'K -> 'A, ring_prime r p ∧ FINITE k ∧ (∀ i : 'K, IN i k ==> IN (f i) (ring_carrier r)) ==> (ring_divides r p (ring_product r k f) <=> (∃ i : 'K, IN i k ∧ ring_divides r p (f i)))
  #|thm INTEGRAL_DOMAIN_PRIME_IMP_IRREDUCIBLE = |- ∀ r : ring('A), ∀ p : 'A, integral_domain r ∧ ring_prime r p ==> ring_irreducible r p
  #|thm INTEGRAL_DOMAIN_IRREDUCIBLE = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_irreducible r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ ¬ring_unit r a ∧ (∀ d : 'A, ring_divides r d a ==> ring_unit r d ∨ ring_divides r a d))
  #|thm INTEGRAL_DOMAIN_IRREDUCIBLE_ALT = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_irreducible r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ ¬ring_unit r a ∧ (∀ d : 'A, ring_divides r d a ==> ring_unit r d ∨ ring_associates r d a))
  #|thm INTEGRAL_DOMAIN_IRREDUCIBLE_DIVISORS = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ==> (ring_irreducible r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ ¬ring_unit r a ∧ (∀ b c : 'A, IN b (ring_carrier r) ∧ IN c (ring_carrier r) ∧ ring_mul r b c = a ==> ring_divides r a b ∨ ring_divides r a c))
  #|thm RING_ASSOCIATES_IRREDUCIBLE = |- ∀ r : ring('A), ∀ a a' : 'A, integral_domain r ∧ ring_associates r a a' ==> (ring_irreducible r a <=> ring_irreducible r a')
  #|thm INTEGRAL_DOMAIN_DIVIDES_PRIME_LMUL = |- ∀ r : ring('A), ∀ p a b : 'A, integral_domain r ∧ ring_prime r p ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬ring_divides r p a ==> (ring_divides r a (ring_mul r p b) <=> ring_divides r a b)
  #|thm INTEGRAL_DOMAIN_DIVIDES_PRIME_RMUL = |- ∀ r : ring('A), ∀ p a b : 'A, integral_domain r ∧ ring_prime r p ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬ring_divides r p a ==> (ring_divides r a (ring_mul r b p) <=> ring_divides r a b)
  #|thm RING_IRREDUCIBLE_DIVIDES_OR_COPRIME = |- ∀ r : ring('A), ∀ p a : 'A, ring_irreducible r p ∧ IN a (ring_carrier r) ==> ring_divides r p a ∨ ring_coprime r (p, a)
  #|thm RING_IRREDUCIBLE_COPRIME_EQ = |- ∀ r : ring('A), ∀ p a : 'A, ring_irreducible r p ==> (ring_coprime r (p, a) <=> IN a (ring_carrier r) ∧ ¬ring_divides r p a)
  #|thm RING_IRREDUCIBLES_COPRIME_OR_ASSOCIATES = |- ∀ r : ring('A), ∀ p q : 'A, ring_irreducible r p ∧ ring_irreducible r q ==> ring_coprime r (p, q) ∨ ring_associates r p q
  #|thm INTEGRAL_DOMAIN_PRIME_DIVIDES_OR_COPRIME = |- ∀ r : ring('A), ∀ p a : 'A, integral_domain r ∧ ring_prime r p ∧ IN a (ring_carrier r) ==> ring_divides r p a ∨ ring_coprime r (p, a)
  #|thm INTEGRAL_DOMAIN_PRIME_COPRIME_EQ = |- ∀ r : ring('A), ∀ p a : 'A, integral_domain r ∧ ring_prime r p ==> (ring_coprime r (p, a) <=> IN a (ring_carrier r) ∧ ¬ring_divides r p a)
  #|thm INTEGRAL_DOMAIN_PRIMES_COPRIME_OR_ASSOCIATES = |- ∀ r : ring('A), ∀ p q : 'A, integral_domain r ∧ ring_prime r p ∧ ring_prime r q ==> ring_coprime r (p, q) ∨ ring_associates r p q
  #|thm INTEGRAL_DOMAIN_PRIMES_DIVIDES_EQ_ASSOCIATES = |- ∀ r : ring('A), ∀ p q : 'A, integral_domain r ∧ ring_prime r p ∧ ring_prime r q ==> (ring_divides r p q <=> ring_associates r p q)
  #|thm RING_PRIME_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_isomorphism (r, r') f ∧ IN a (ring_carrier r) ==> (ring_prime r' (f a) <=> ring_prime r a)
  #|thm RING_IRREDUCIBLE_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ a : 'A, ring_isomorphism (r, r') f ∧ IN a (ring_carrier r) ==> (ring_irreducible r' (f a) <=> ring_irreducible r a)
  #|thm RING_PRIME_MUL_DIVIDES = |- ∀ r : ring('A), ∀ a b x : 'A, ring_prime r a ∧ ¬ring_divides r a b ∧ ring_divides r a x ∧ ring_divides r b x ==> ring_divides r (ring_mul r a b) x
  #|thm RING_PRIME_MUL_DIVIDES_EQ = |- ∀ r : ring('A), ∀ p q x : 'A, ring_prime r p ∧ IN q (ring_carrier r) ∧ ¬ring_divides r p q ==> (ring_divides r (ring_mul r p q) x <=> ring_divides r p x ∧ ring_divides r q x)
  #|thm RING_PRIME_PRODUCT_DIVIDES = |- ∀ r : ring('A), ∀ p : 'K -> 'A, ∀ s : 'K -> bool, ∀ x : 'A, FINITE s ∧ IN x (ring_carrier r) ∧ (∀ i : 'K, IN i s ==> ring_prime r (p i)) ∧ pairwise (λ i j : 'K, ¬ring_divides r (p i) (p j)) s ==> (ring_divides r (ring_product r s p) x <=> (∀ i : 'K, IN i s ==> ring_divides r (p i) x))
  #|thm INTEGRAL_DOMAIN_PRIME_PRODUCT_DIVIDES = |- ∀ r : ring('A), ∀ p : 'K -> 'A, ∀ s : 'K -> bool, ∀ x : 'A, integral_domain r ∧ FINITE s ∧ IN x (ring_carrier r) ∧ (∀ i : 'K, IN i s ==> ring_prime r (p i)) ∧ pairwise (λ i j : 'K, ¬ring_associates r (p i) (p j)) s ==> (ring_divides r (ring_product r s p) x <=> (∀ i : 'K, IN i s ==> ring_divides r (p i) x))
  #|thm RING_DIVIDES_PRIMEFACTS_INJECTION = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_divides r (ring_product r s f) (ring_product r t g) ==> (∃ h : 'K -> 'L, SUBSET (IMAGE h s) t ∧ (∀ i j : 'K, IN i s ∧ IN j s ∧ h i = h j ==> i = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i))))
  #|thm RING_DIVIDES_PRIMEFACTS_INJECTION_EQ = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ==> (ring_divides r (ring_product r s f) (ring_product r t g) <=> (∃ h : 'K -> 'L, SUBSET (IMAGE h s) t ∧ (∀ i j : 'K, IN i s ∧ IN j s ∧ h i = h j ==> i = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i)))))
  #|thm RING_DIVIDES_PRIMEFACTS_LE = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_divides r (ring_product r s f) (ring_product r t g) ==> CARD s <= CARD t
  #|thm RING_ASSOCIATES_PRIMEFACTS_BIJECTION = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_associates r (ring_product r s f) (ring_product r t g) ==> (∃ h : 'K -> 'L, IMAGE h s = t ∧ (∀ i j : 'K, IN i s ∧ IN j s ∧ h i = h j ==> i = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i))))
  #|thm RING_ASSOCIATES_PRIMEFACTS_BIJECTIONS = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_associates r (ring_product r s f) (ring_product r t g) ==> (∃ h : 'K -> 'L, ∃ k : 'L -> 'K, IMAGE h s = t ∧ IMAGE k t = s ∧ (∀ i : 'K, IN i s ==> k (h i) = i) ∧ (∀ j : 'L, IN j t ==> h (k j) = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i))) ∧ (∀ j : 'L, IN j t ==> ring_associates r (g j) (f (k j))))
  #|thm RING_ASSOCIATES_PRIMEFACTS_BIJECTIONS_EQ = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ==> (ring_associates r (ring_product r s f) (ring_product r t g) <=> (∃ h : 'K -> 'L, ∃ k : 'L -> 'K, IMAGE h s = t ∧ IMAGE k t = s ∧ (∀ i : 'K, IN i s ==> k (h i) = i) ∧ (∀ j : 'L, IN j t ==> h (k j) = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i))) ∧ (∀ j : 'L, IN j t ==> ring_associates r (g j) (f (k j)))))
  #|thm RING_ASSOCIATES_PRIMEFACTS_BIJECTION_EQ = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ==> (ring_associates r (ring_product r s f) (ring_product r t g) <=> (∃ h : 'K -> 'L, IMAGE h s = t ∧ (∀ i j : 'K, IN i s ∧ IN j s ∧ h i = h j ==> i = j) ∧ (∀ i : 'K, IN i s ==> ring_associates r (f i) (g (h i)))))
  #|thm RING_ASSOCIATES_PRIMEFACTS_EQ = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_associates r (ring_product r s f) (ring_product r t g) ==> CARD s = CARD t
  #|thm RING_DIVIDES_PRIMEFACTS_LT = |- ∀ r : ring('A), ∀ s : 'K -> bool, ∀ f : 'K -> 'A, ∀ t : 'L -> bool, ∀ g : 'L -> 'A, integral_domain r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_prime r (f i)) ∧ FINITE t ∧ (∀ j : 'L, IN j t ==> ring_irreducible r (g j)) ∧ ring_divides r (ring_product r s f) (ring_product r t g) ∧ ¬ring_divides r (ring_product r t g) (ring_product r s f) ==> CARD s < CARD t
  #|thm ring_squarefree = |- ∀ a : 'A, ∀ r : ring('A), ring_squarefree r a <=> IN a (ring_carrier r) ∧ (∀ q : 'A, IN q (ring_carrier r) ∧ ring_divides r (ring_pow r q 2) a ==> ring_unit r q)
  #|thm RING_SQUAREFREE_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, ring_squarefree r a ==> IN a (ring_carrier r)
  #|thm RING_UNIT_IMP_SQUAREFREE = |- ∀ r : ring('A), ∀ a : 'A, ring_unit r a ==> ring_squarefree r a
  #|thm RING_SQUAREFREE_1 = |- ∀ r : ring('A), ring_squarefree r (ring_1 r)
  #|thm RING_SQUAREFREE_DIVISOR = |- ∀ r : ring('A), ∀ d a : 'A, ring_squarefree r a ∧ ring_divides r d a ==> ring_squarefree r d
  #|thm RING_SQUAREFREE_ASSOCIATES = |- ∀ r : ring('A), ∀ a b : 'A, ring_associates r a b ==> (ring_squarefree r a <=> ring_squarefree r b)
  #|thm RING_SQUAREFREE_0 = |- ∀ r : ring('A), ring_squarefree r (ring_0 r) <=> trivial_ring r
  #|thm RING_SQUAREFREE_IMP_NONZERO = |- ∀ r : ring('A), ∀ a : 'A, ¬trivial_ring r ∧ ring_squarefree r a ==> ¬(a = ring_0 r)
  #|thm RING_IRREDUCIBLE_IMP_SQUAREFREE = |- ∀ r : ring('A), ∀ a : 'A, ring_irreducible r a ==> ring_squarefree r a
  #|thm RING_PRIME_IMP_SQUAREFREE = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ∧ ring_prime r a ==> ring_squarefree r a
  #|thm RING_SQUAREFREE_IMP_NO_PRIME_SQUARE = |- ∀ r : ring('A), ∀ a p : 'A, ring_squarefree r a ∧ ring_prime r p ==> ¬ring_divides r (ring_pow r p 2) a
  #|thm RING_SQUAREFREE_COPRIME = |- ∀ r : ring('A), ∀ a : 'A, ring_squarefree r a <=> IN a (ring_carrier r) ∧ (∀ b c : 'A, IN b (ring_carrier r) ∧ IN c (ring_carrier r) ∧ ring_mul r b c = a ==> ring_coprime r (b, c))
  #|thm RING_SQUAREFREE_COPRIME_DIVISORS = |- ∀ r : ring('A), ∀ a : 'A, ring_squarefree r a <=> IN a (ring_carrier r) ∧ (∀ b c : 'A, IN b (ring_carrier r) ∧ IN c (ring_carrier r) ∧ ring_divides r (ring_mul r b c) a ==> ring_coprime r (b, c))
  #|thm RING_SQUAREFREE_MUL_IMP = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_squarefree r (ring_mul r a b) ==> ring_coprime r (a, b) ∧ ring_squarefree r a ∧ ring_squarefree r b
  #|thm RING_SQUAREFREE_POW = |- ∀ r : ring('A), ∀ a : 'A, ∀ k : num, IN a (ring_carrier r) ==> (ring_squarefree r (ring_pow r a k) <=> ring_unit r a ∨ k = 0 ∨ ring_squarefree r a ∧ k = 1)
  #|thm ring_multsys = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s <=> SUBSET s (ring_carrier r) ∧ IN (ring_1 r) s ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> IN (ring_mul r x y) s)
  #|thm RING_MULTSYS = |- (∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, ring_multsys r s ∧ IN x s ==> IN x (ring_carrier r)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> IN (ring_1 r) s) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ x y : 'A, ring_multsys r s ∧ IN x s ∧ IN y s ==> IN (ring_mul r x y) s)
  #|thm RING_MULTSYS_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> SUBSET s (ring_carrier r)
  #|thm RING_MULTSYS_IMP_NONEMPTY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ¬(s = EMPTY['A])
  #|thm RING_MULYSYS_1 = |- ∀ r : ring('A), ring_multsys r (INSERT (ring_1 r) EMPTY['A])
  #|thm RING_MULYSYS_CARRIER = |- ∀ r : ring('A), ring_multsys r (ring_carrier r)
  #|thm RING_MULTSYS_REGULAR = |- ∀ r : ring('A), ring_multsys r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a))
  #|thm RING_MULTSYS_NONZERO = |- ∀ r : ring('A), ring_multsys r (DIFF (ring_carrier r) (INSERT (ring_0 r) EMPTY['A])) <=> integral_domain r
  #|thm RING_MULTSYS_POWERS = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_multsys r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (ring_pow r x n)))
  #|thm RING_MULTSYS_UNITS = |- ∀ r : ring('A), ring_multsys r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ u : 'A, SETSPEC `GEN%PVAR%1` (ring_unit r u) u))
  #|thm RING_MULTSYS_IDEMPOT = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ∧ ring_mul r x x = x ==> ring_multsys r (INSERT (ring_1 r) (INSERT x EMPTY['A]))
  #|thm RING_MULTSYS_INTERS = |- ∀ r : ring('?1), ∀ gs : ('?1 -> bool) -> bool, (∀ g : '?1 -> bool, IN g gs ==> ring_multsys r g) ∧ ¬(gs = EMPTY['?1 -> bool]) ==> ring_multsys r (INTERS gs)
  #|thm RING_MULTSYS_INTER = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ring_multsys r s ∧ ring_multsys r t ==> ring_multsys r (INTER s t)
  #|thm RING_POW_IN_MULTSYS = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ x : 'A, ∀ n : num, ring_multsys r s ∧ IN x s ==> IN (ring_pow r x n) s
  #|thm RING_MULTSYS_NILPOTENT_EXISTS = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ((∃ x : 'A, ring_nilpotent r x ∧ IN x s) <=> IN (ring_0 r) s)
  #|thm ring_localequiv = |- ∀ s : '?1 -> bool, ∀ a b' a' b : '?1, ∀ r : ring('?1), ring_localequiv r s (a, b) (a', b') <=> IN a (ring_carrier r) ∧ IN a' (ring_carrier r) ∧ IN b s ∧ IN b' s ∧ (∃ u : '?1, IN u s ∧ ring_mul r u (ring_sub r (ring_mul r a b') (ring_mul r a' b)) = ring_0 r)
  #|thm RING_LOCALEQUIV = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b a' b' : 'A, ring_multsys r s ==> (ring_localequiv r s (a, b) (a', b') <=> IN a (ring_carrier r) ∧ IN a' (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN b' (ring_carrier r) ∧ IN b s ∧ IN b' s ∧ (∃ u : 'A, IN u s ∧ ring_mul r u (ring_sub r (ring_mul r a b') (ring_mul r a' b)) = ring_0 r))
  #|thm `RING_LOCALEQUIV_REFL#v1` = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ==> (ring_localequiv r s (a, b) (a, b) <=> IN a (ring_carrier r) ∧ IN b s)
  #|thm RING_LOCALEQUIV_SYM = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b a' b' : 'A, ring_multsys r s ==> (ring_localequiv r s (a, b) (a', b') <=> ring_localequiv r s (a', b') (a, b))
  #|thm RING_LOCALEQUIV_TRANS = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b a' b' a'' b'' : 'A, ring_multsys r s ∧ ring_localequiv r s (a, b) (a', b') ∧ ring_localequiv r s (a', b') (a'', b'') ==> ring_localequiv r s (a, b) (a'', b'')
  #|thm RING_LOCALEQUIV_EQUIV = |- ∀ r : ring('?1), ∀ s : '?1 -> bool, ∀ a b a' b' : '?1, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN a' (ring_carrier r) ∧ IN b s ∧ IN b' s ==> (ring_localequiv r s (a, b) (a', b') <=> ring_localequiv r s (a, b) = ring_localequiv r s (a', b'))
  #|thm RING_LOCALEQUIV_NEG = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b a' b' : 'A, ring_multsys r s ∧ ring_localequiv r s (a, b) (a', b') ==> ring_localequiv r s (ring_neg r a, b) (ring_neg r a', b')
  #|thm RING_LOCALEQUIV_ADD = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a1 b1 a1' b1' a2 b2 a2' b2' : 'A, ring_multsys r s ∧ ring_localequiv r s (a1, b1) (a1', b1') ∧ ring_localequiv r s (a2, b2) (a2', b2') ==> ring_localequiv r s (ring_add r (ring_mul r a1 b2) (ring_mul r a2 b1), ring_mul r b1 b2) (ring_add r (ring_mul r a1' b2') (ring_mul r a2' b1'), ring_mul r b1' b2')
  #|thm RING_LOCALEQUIV_MUL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a1 b1 a1' b1' a2 b2 a2' b2' : 'A, ring_multsys r s ∧ ring_localequiv r s (a1, b1) (a1', b1') ∧ ring_localequiv r s (a2, b2) (a2', b2') ==> ring_localequiv r s (ring_mul r a1 a2, ring_mul r b1 b2) (ring_mul r a1' a2', ring_mul r b1' b2')
  #|thm ring_localization = |- ∀ s : 'A -> bool, ∀ r : ring('A), ring_localization r s = ring (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r) ∧ IN b s) (ring_localequiv r s (a, b))), ring_localequiv r s (ring_0 r, ring_1 r), ring_localequiv r s (ring_1 r, ring_1 r), `@` (λ f : (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b s ==> f (ring_localequiv r s (a, b)) = ring_localequiv r s (ring_neg r a, b)), `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> f (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_add r (ring_mul r a1 b2) (ring_mul r a2 b1), ring_mul r b1 b2)), `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> f (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_mul r a1 a2, ring_mul r b1 b2)))
  #|thm RING_LOCALIZATION = |- (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_carrier (ring_localization r s) = GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r) ∧ IN b s) (ring_localequiv r s (a, b)))) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_0 (ring_localization r s) = ring_localequiv r s (ring_0 r, ring_1 r)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_1 (ring_localization r s) = ring_localequiv r s (ring_1 r, ring_1 r)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_neg (ring_localization r s) = `@` (λ f : (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b s ==> f (ring_localequiv r s (a, b)) = ring_localequiv r s (ring_neg r a, b))) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_add (ring_localization r s) = `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> f (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_add r (ring_mul r a1 b2) (ring_mul r a2 b1), ring_mul r b1 b2))) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_mul (ring_localization r s) = `@` (λ f : (prod('A, 'A) -> bool) -> (prod('A, 'A) -> bool) -> prod('A, 'A) -> bool, ∀ a1 b1 a2 b2 : 'A, IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> f (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_mul r a1 a2, ring_mul r b1 b2)))
  #|thm RING_LOCALIZATION_NEG = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> ring_neg (ring_localization r s) (ring_localequiv r s (a, b)) = ring_localequiv r s (ring_neg r a, b)
  #|thm RING_LOCALIZATION_ADD = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a1 b1 a2 b2 : 'A, ring_multsys r s ∧ IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> ring_add (ring_localization r s) (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_add r (ring_mul r a1 b2) (ring_mul r a2 b1), ring_mul r b1 b2)
  #|thm RING_LOCALIZATION_MUL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a1 b1 a2 b2 : 'A, ring_multsys r s ∧ IN a1 (ring_carrier r) ∧ IN b1 s ∧ IN a2 (ring_carrier r) ∧ IN b2 s ==> ring_mul (ring_localization r s) (ring_localequiv r s (a1, b1)) (ring_localequiv r s (a2, b2)) = ring_localequiv r s (ring_mul r a1 a2, ring_mul r b1 b2)
  #|thm RING_LOCALIZATION_CARRIER = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_carrier (ring_localization r s) = GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a (ring_carrier r) ∧ IN b s) (ring_localequiv r s (a, b)))
  #|thm RING_LOCALIZATION_0 = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_0 (ring_localization r s) = ring_localequiv r s (ring_0 r, ring_1 r)
  #|thm RING_LOCALIZATION_1 = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_1 (ring_localization r s) = ring_localequiv r s (ring_1 r, ring_1 r)
  #|thm RING_LOCALEQUIV_REFL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ring_multsys r s ∧ IN a s ==> ring_localequiv r s (a, a) = ring_1 (ring_localization r s)
  #|thm TRIVIAL_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> (trivial_ring (ring_localization r s) <=> IN (ring_0 r) s)
  #|thm RING_LOCALEQUIV_IN_CARRIER = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> IN (ring_localequiv r s (a, b)) (ring_carrier (ring_localization r s))
  #|thm RING_UNIT_LOCALEQUIV = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a s ∧ IN b s ==> ring_unit (ring_localization r s) (ring_localequiv r s (a, b))
  #|thm RING_UNIT_LOCALEQUIV_EQ = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN (ring_mul r x y) s ==> IN x s ∧ IN y s) ∧ IN a (ring_carrier r) ∧ IN b s ==> (ring_unit (ring_localization r s) (ring_localequiv r s (a, b)) <=> IN a s)
  #|thm RING_UNIT_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ c : prod('A, 'A) -> bool, ring_multsys r s ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN (ring_mul r x y) s ==> IN x s ∧ IN y s) ==> (ring_unit (ring_localization r s) c <=> (∃ a b : 'A, IN a s ∧ IN b s ∧ c = ring_localequiv r s (a, b)))
  #|thm RING_LOCALEQUIV_EQ_0_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> (ring_localequiv r s (a, b) = ring_0 (ring_localization r s) <=> (∃ c : 'A, IN c s ∧ ring_mul r c a = ring_0 r))
  #|thm RING_IDEAL_LOCALIZATION = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_multsys r s ∧ ring_ideal r j ==> ring_ideal (ring_localization r s) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a j ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm ring_fractionate = |- ∀ s : 'A -> bool, ∀ r : ring('A), ring_fractionate r s = (λ x : 'A, ring_localequiv r s (x, ring_1 r))
  #|thm RING_FRACTIONATE_IN_CARRIER = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ==> IN (ring_fractionate r s a) (ring_carrier (ring_localization r s))
  #|thm RING_UNIT_FRACTIONATE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ring_multsys r s ∧ IN a s ==> ring_unit (ring_localization r s) (ring_fractionate r s a)
  #|thm RING_FRACTIONATE_EQ_0_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ==> (ring_fractionate r s a = ring_0 (ring_localization r s) <=> (∃ c : 'A, IN c s ∧ ring_mul r c a = ring_0 r))
  #|thm RING_HOMOMORPHISM_FRACTIONATE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> ring_homomorphism (r, ring_localization r s) (ring_fractionate r s)
  #|thm RING_MONOMORPHISM_FRACTIONATE_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> (ring_monomorphism (r, ring_localization r s) (ring_fractionate r s) <=> SUBSET s (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a)))
  #|thm RING_ISOMORPHISM_FRACTIONATE_GEN = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ==> (ring_isomorphism (r, ring_localization r s) (ring_fractionate r s) <=> SUBSET s (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_unit r a) a)))
  #|thm RING_LOCALIZATION_UNCHANGED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ∧ SUBSET s (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_unit r x) x)) ==> isomorphic_ring (ring_localization r s) r
  #|thm RING_LOCALIZATION_UNIVERSAL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_multsys r s ∧ ring_homomorphism (r, r') f ∧ (∀ x : 'A, IN x s ==> ring_unit r' (f x)) ==> (∃ g : (prod('A, 'A) -> bool) -> 'B, ring_homomorphism (ring_localization r s, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (ring_fractionate r s x) = f x))
  #|thm RING_LOCALEQUIV_SPLIT_EXPLICIT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> ring_localequiv r s (a, b) = ring_mul (ring_localization r s) (ring_fractionate r s a) (ring_localequiv r s (ring_1 r, b))
  #|thm RING_LOCALEQUIV_SPLIT = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> ring_localequiv r s (a, b) = ring_div (ring_localization r s) (ring_fractionate r s a) (ring_fractionate r s b)
  #|thm LOCALEQUIV_MUL_RCANCEL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> ring_mul (ring_localization r s) (ring_fractionate r s b) (ring_localequiv r s (a, b)) = ring_fractionate r s a
  #|thm LOCALEQUIV_MUL_LCANCEL = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ IN a (ring_carrier r) ∧ IN b s ==> ring_mul (ring_localization r s) (ring_localequiv r s (a, b)) (ring_fractionate r s b) = ring_fractionate r s a
  #|thm RING_LOCALIZATION_HOMOMORPHISM_UNIQUE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ r' : ring('B), ∀ f g : (prod('A, 'A) -> bool) -> 'B, ring_multsys r s ∧ ring_homomorphism (ring_localization r s, r') f ∧ ring_homomorphism (ring_localization r s, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> f (ring_fractionate r s x) = g (ring_fractionate r s x)) ==> (∀ y : prod('A, 'A) -> bool, IN y (ring_carrier (ring_localization r s)) ==> f y = g y)
  #|thm RING_LOCALIZATION_UNIQUE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ r' : ring('B), ∀ alpha : 'A -> 'B, ring_multsys r s ∧ ring_homomorphism (r, r') alpha ∧ (∀ x : 'A, IN x s ==> ring_unit r' (alpha x)) ∧ (∀ y : 'B, IN y (ring_carrier r') ==> (∃ a b : 'A, IN a (ring_carrier r) ∧ IN b s ∧ ring_mul r' y (alpha b) = alpha a)) ∧ (∀ x : 'A, IN x (ring_carrier r) ==> (alpha x = ring_0 r' <=> (∃ c : 'A, IN c s ∧ ring_mul r c x = ring_0 r))) ==> isomorphic_ring r' (ring_localization r s)
  #|thm IDEAL_LOCALIZATION_CONTRACTION = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ∀ x : 'A, ring_multsys r s ∧ ring_ideal r j ∧ IN x (ring_carrier r) ==> (IN (ring_fractionate r s x) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a j ∧ IN b s) (ring_localequiv r s (a, b)))) <=> (∃ c : 'A, IN c s ∧ IN (ring_mul r c x) j))
  #|thm IDEAL_GENERATED_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s u : 'A -> bool, ring_multsys r s ∧ SUBSET u (ring_carrier r) ==> ideal_generated (ring_localization r s) (IMAGE (ring_fractionate r s) u) = GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a (ideal_generated r u) ∧ IN b s) (ring_localequiv r s (a, b)))
  #|thm fraction_ring = |- ∀ r : ring('A), fraction_ring r = ring_localization r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a))
  #|thm RING_LOCALEQUIV_EQ_0 = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ ring_regular r b ==> (ring_localequiv r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r x) x)) (a, b) = ring_0 (fraction_ring r) <=> a = ring_0 r)
  #|thm RING_FRACTIONATE_EQ_0 = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r x) x)) a = ring_0 (fraction_ring r) <=> a = ring_0 r)
  #|thm RING_MONOMORPHISM_FRACTIONATE = |- ∀ r : ring('A), ring_monomorphism (r, fraction_ring r) (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a)))
  #|thm FRACTION_RING_UNIVERSAL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ (∀ x : 'A, ring_regular r x ==> ring_unit r' (f x)) ==> (∃ g : (prod('A, 'A) -> bool) -> 'B, ring_homomorphism (fraction_ring r, r') g ∧ (∀ x : 'A, IN x (ring_carrier r) ==> g (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a)) x) = f x))
  #|thm RING_UNIT_FRACTION_RING = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ ring_regular r b ==> (ring_unit (fraction_ring r) (ring_localequiv r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r x) x)) (a, b)) <=> ring_regular r a)
  #|thm RING_ZERODIVISOR_FRACTION_RING = |- ∀ r : ring('A), ∀ a b : 'A, IN a (ring_carrier r) ∧ ring_regular r b ==> (ring_zerodivisor (fraction_ring r) (ring_localequiv r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r x) x)) (a, b)) <=> ring_zerodivisor r a)
  #|thm FRACTION_RING_UNIT_EQ_REGULAR = |- ∀ r : ring('A), ∀ a : prod('A, 'A) -> bool, ring_unit (fraction_ring r) a <=> ring_regular (fraction_ring r) a
  #|thm FRACTION_RING_UNIT_OR_ZERODIVISOR = |- ∀ r : ring('A), ∀ a : prod('A, 'A) -> bool, IN a (ring_carrier (fraction_ring r)) ==> ring_unit (fraction_ring r) a ∨ ring_zerodivisor (fraction_ring r) a
  #|thm TRIVIAL_FRACTION_RING = |- ∀ r : ring('A), trivial_ring (fraction_ring r) <=> trivial_ring r
  #|thm FRACTION_FIELD = |- ∀ r : ring('A), field (fraction_ring r) <=> integral_domain r
  #|thm FRACTION_DOMAIN = |- ∀ r : ring('A), integral_domain (fraction_ring r) <=> integral_domain r
  #|thm INTEGRAL_DOMAIN_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, integral_domain r ∧ ring_multsys r s ∧ ¬IN (ring_0 r) s ==> integral_domain (ring_localization r s)
  #|thm proper_ideal = |- ∀ j : 'A -> bool, ∀ r : ring('A), proper_ideal r j <=> ring_ideal r j ∧ PSUBSET j (ring_carrier r)
  #|thm principal_ideal = |- ∀ r : ring('A), ∀ j : 'A -> bool, principal_ideal r j <=> (∃ a : 'A, IN a (ring_carrier r) ∧ ideal_generated r (INSERT a EMPTY['A]) = j)
  #|thm finitely_generated_ideal = |- ∀ r : ring('A), ∀ j : 'A -> bool, finitely_generated_ideal r j <=> (∃ s : 'A -> bool, FINITE s ∧ SUBSET s (ring_carrier r) ∧ ideal_generated r s = j)
  #|thm prime_ideal = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j <=> proper_ideal r j ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN (ring_mul r x y) j ==> IN x j ∨ IN y j)
  #|thm maximal_ideal = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j <=> proper_ideal r j ∧ ¬(∃ j' : 'A -> bool, proper_ideal r j' ∧ PSUBSET j j')
  #|thm PID = |- ∀ r : ring('A), PID r <=> integral_domain r ∧ (∀ j : 'A -> bool, ring_ideal r j ==> principal_ideal r j)
  #|thm noetherian_ring = |- ∀ r : ring('A), noetherian_ring r <=> (∀ j : 'A -> bool, ring_ideal r j ==> finitely_generated_ideal r j)
  #|thm PROPER_IMP_RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j ==> ring_ideal r j
  #|thm PROPER_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, proper_ideal r s ==> SUBSET s (ring_carrier r)
  #|thm PROPER_IDEAL_IMP_PSUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, proper_ideal r s ==> PSUBSET s (ring_carrier r)
  #|thm PRINCIPAL_IMP_RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, principal_ideal r j ==> ring_ideal r j
  #|thm PRINCIPAL_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, principal_ideal r s ==> SUBSET s (ring_carrier r)
  #|thm FINITELY_GENERATED_IMP_RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, finitely_generated_ideal r j ==> ring_ideal r j
  #|thm FINITELY_GENERATED_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, finitely_generated_ideal r s ==> SUBSET s (ring_carrier r)
  #|thm FINITELY_GENERATED_IDEAL_SUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, finitely_generated_ideal r j <=> (∃ s : 'A -> bool, FINITE s ∧ SUBSET s j ∧ SUBSET s (ring_carrier r) ∧ ideal_generated r s = j)
  #|thm PRIME_IMP_PROPER_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> proper_ideal r j
  #|thm PRIME_IMP_RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> ring_ideal r j
  #|thm PRIME_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> SUBSET j (ring_carrier r)
  #|thm PRIME_IDEAL_IMP_PSUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> PSUBSET j (ring_carrier r)
  #|thm MAXIMAL_IMP_PROPER_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j ==> proper_ideal r j
  #|thm MAXIMAL_IMP_RING_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j ==> ring_ideal r j
  #|thm MAXIMAL_IDEAL_IMP_SUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j ==> SUBSET j (ring_carrier r)
  #|thm MAXIMAL_IDEAL_IMP_PSUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j ==> PSUBSET j (ring_carrier r)
  #|thm PROPER_IDEAL_0 = |- ∀ r : ring('A), proper_ideal r (INSERT (ring_0 r) EMPTY['A]) <=> ¬trivial_ring r
  #|thm PRINCIPAL_IMP_FINITELY_GENERATED_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, principal_ideal r j ==> finitely_generated_ideal r j
  #|thm PID_IMP_INTEGRAL_DOMAIN = |- ∀ r : ring('A), PID r ==> integral_domain r
  #|thm PID_IMP_NOETHERIAN_RING = |- ∀ r : ring('A), PID r ==> noetherian_ring r
  #|thm PRINCIPAL_IDEAL_ALT = |- ∀ r : ring('A), ∀ j : 'A -> bool, principal_ideal r j <=> (∃ a : 'A, ideal_generated r (INSERT a EMPTY['A]) = j)
  #|thm PRINCIPAL_IDEAL_IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ a : 'A, principal_ideal r (ideal_generated r (INSERT a EMPTY['A]))
  #|thm PRINCIPAL_IDEAL_0 = |- ∀ r : ring('A), principal_ideal r (INSERT (ring_0 r) EMPTY['A])
  #|thm FINITELY_GENERATED_IDEAL_0 = |- ∀ r : ring('A), finitely_generated_ideal r (INSERT (ring_0 r) EMPTY['A])
  #|thm PRINCIPAL_IDEAL_CARRIER = |- ∀ r : ring('A), principal_ideal r (ring_carrier r)
  #|thm FINITELY_GENERATED_IDEAL_CARRIER = |- ∀ r : ring('A), finitely_generated_ideal r (ring_carrier r)
  #|thm PROPER_IDEAL_ALT = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j <=> ring_ideal r j ∧ ¬(j = ring_carrier r)
  #|thm NONPRINCIPAL_IMP_PROPER_IDEAL = [j : 'A -> bool] |- ∀ r : ring('A), ring_ideal r j ∧ ¬principal_ideal r j ==> proper_ideal r j
  #|thm NONFINITELY_GENERATED_IMP_PROPER_IDEAL = [j : 'A -> bool] |- ∀ r : ring('A), ring_ideal r j ∧ ¬finitely_generated_ideal r j ==> proper_ideal r j
  #|thm FINITELY_GENERATED_IDEAL_ALT = |- ∀ r : ring('A), ∀ j : 'A -> bool, finitely_generated_ideal r j <=> (∃ s : 'A -> bool, FINITE s ∧ ideal_generated r s = j)
  #|thm FINITELY_GENERATED_IDEAL_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, FINITE s ==> finitely_generated_ideal r (ideal_generated r s)
  #|thm FINITELY_GENERATED_IDEAL_SETADD = |- ∀ r : ring('A), ∀ j k : 'A -> bool, finitely_generated_ideal r j ∧ finitely_generated_ideal r k ==> finitely_generated_ideal r (ring_setadd r j k)
  #|thm PROPER_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j <=> ring_ideal r j ∧ ¬IN (ring_1 r) j
  #|thm PROPER_IDEAL_UNIT = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j <=> ring_ideal r j ∧ DISJOINT j (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ u : 'A, SETSPEC `GEN%PVAR%1` (ring_unit r u) u))
  #|thm PROPER_IDEAL_SUBSET_NONUNITS = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j ==> SUBSET j (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x))
  #|thm PROPER_IDEAL_UNIONS = |- ∀ r : ring('A), ∀ u : ('A -> bool) -> bool, ¬(u = EMPTY['A -> bool]) ∧ (∀ h : 'A -> bool, IN h u ==> proper_ideal r h) ∧ (∀ g h : 'A -> bool, IN g u ∧ IN h u ==> SUBSET g h ∨ SUBSET h g) ==> proper_ideal r (UNIONS u)
  #|thm PROPER_IDEAL_EXISTS = |- ∀ r : ring('A), (∃ j : 'A -> bool, proper_ideal r j) <=> ¬trivial_ring r
  #|thm FINITELY_GENERATED_IDEAL_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_epimorphism (r, r') f ∧ finitely_generated_ideal r j ==> finitely_generated_ideal r' (IMAGE f j)
  #|thm PRINCIPAL_IDEAL_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_epimorphism (r, r') f ∧ principal_ideal r j ==> principal_ideal r' (IMAGE f j)
  #|thm FINITELY_GENERATED_IDEAL_LOCALIZATION = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_multsys r s ∧ finitely_generated_ideal r j ==> finitely_generated_ideal (ring_localization r s) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a j ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm PRINCIPAL_IDEAL_LOCALIZATION = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_multsys r s ∧ principal_ideal r j ==> principal_ideal (ring_localization r s) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a j ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm PROPER_IDEAL_HOMOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'B -> bool, ring_homomorphism (r, r') f ∧ proper_ideal r' j ==> proper_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) j) x))
  #|thm PROPER_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ∀ k : 'B -> bool, ring_homomorphism (r, r') f ∧ ring_ideal r' k ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ==> (proper_ideal r j <=> proper_ideal r' k)
  #|thm PROPER_IDEAL_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_isomorphism (r, r') f ∧ SUBSET j (ring_carrier r) ==> (proper_ideal r' (IMAGE f j) <=> proper_ideal r j)
  #|thm PRIME_IDEAL_HOMOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'B -> bool, ring_homomorphism (r, r') f ∧ prime_ideal r' j ==> prime_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) j) x))
  #|thm RING_1_NOT_IN_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> ¬IN (ring_1 r) j
  #|thm RING_UNIT_NOT_IN_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, prime_ideal r j ∧ ring_unit r x ==> ¬IN x j
  #|thm RING_MUL_IN_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x y : 'A, prime_ideal r j ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> (IN (ring_mul r x y) j <=> IN x j ∨ IN y j)
  #|thm RING_POW_IN_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, ∀ n : num, prime_ideal r j ∧ IN x (ring_carrier r) ==> (IN (ring_pow r x n) j <=> ¬(n = 0) ∧ IN x j)
  #|thm MAXIMAL_SUPERIDEAL_EXISTS = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j ==> (∃ j' : 'A -> bool, maximal_ideal r j' ∧ SUBSET j j')
  #|thm MAXIMAL_IDEAL_EXISTS = |- ∀ r : ring('A), (∃ j : 'A -> bool, maximal_ideal r j) <=> ¬trivial_ring r
  #|thm RING_MULTSYS_NONPRIME = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> ring_multsys r (DIFF (ring_carrier r) j)
  #|thm RING_MULTSYS_NONPRIME_EQ = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (ring_multsys r (DIFF (ring_carrier r) j) <=> prime_ideal r j)
  #|thm RING_SATURATED_MULTSYS_NONPRIME = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> ring_multsys r (DIFF (ring_carrier r) j) ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ IN (ring_mul r x y) (DIFF (ring_carrier r) j) ==> IN x (DIFF (ring_carrier r) j) ∧ IN y (DIFF (ring_carrier r) j))
  #|thm MAXIMAL_EXCLUDING_IMP_PRIME_IDEAL = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_multsys r s ∧ ring_ideal r j ∧ DISJOINT j s ∧ (∀ j' : 'A -> bool, ring_ideal r j' ∧ PSUBSET j j' ==> ¬DISJOINT j' s) ==> prime_ideal r j
  #|thm MAXIMAL_IMP_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j ==> prime_ideal r j
  #|thm MAXIMAL_AMONG_PRIME_IDEALS = |- ∀ r : ring('A), ∀ j : 'A -> bool, maximal_ideal r j <=> prime_ideal r j ∧ ¬(∃ j' : 'A -> bool, prime_ideal r j' ∧ PSUBSET j j')
  #|thm PRIME_IDEAL_0 = |- ∀ r : ring('A), prime_ideal r (INSERT (ring_0 r) EMPTY['A]) <=> integral_domain r
  #|thm MAXIMAL_IDEAL_0 = |- ∀ r : ring('A), maximal_ideal r (INSERT (ring_0 r) EMPTY['A]) <=> field r
  #|thm PRIME_SUPERIDEAL_EXISTS = |- ∀ r : ring('A), ∀ j : 'A -> bool, proper_ideal r j ==> (∃ j' : 'A -> bool, prime_ideal r j' ∧ SUBSET j j')
  #|thm PRIME_IDEAL_EXISTS = |- ∀ r : ring('A), (∃ j : 'A -> bool, prime_ideal r j) <=> ¬trivial_ring r
  #|thm PRIME_SUPERIDEAL_EXCLUDING_EXISTS = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_ideal r j ∧ ring_multsys r s ∧ DISJOINT j s ==> (∃ j' : 'A -> bool, prime_ideal r j' ∧ SUBSET j j' ∧ DISJOINT j' s)
  #|thm PRIME_IDEAL_EXCLUDING_EXISTS = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ∧ ¬IN (ring_0 r) s ==> (∃ j : 'A -> bool, prime_ideal r j ∧ DISJOINT j s)
  #|thm MAXIMAL_NONFG_IMP_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ∧ ¬finitely_generated_ideal r j ∧ (∀ j' : 'A -> bool, ring_ideal r j' ∧ PSUBSET j j' ==> finitely_generated_ideal r j') ==> prime_ideal r j
  #|thm PRIME_IDEAL_SING = |- ∀ r : ring('A), ∀ a : 'A, prime_ideal r (ideal_generated r (INSERT a EMPTY['A])) <=> COND (¬IN a (ring_carrier r) ∨ a = ring_0 r) (integral_domain r) (ring_prime r a)
  #|thm RING_PRIME_IDEAL = |- ∀ r : ring('A), ∀ a : 'A, ring_prime r a <=> IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ prime_ideal r (ideal_generated r (INSERT a EMPTY['A]))
  #|thm PROPER_IDEAL_IDEAL_GENERATED_SING = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> (proper_ideal r (ideal_generated r (INSERT a EMPTY['A])) <=> ¬ring_unit r a)
  #|thm MAXIMAL_CONTAINING_IDEAL_EXISTS = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ∧ ¬ring_unit r a ==> (∃ j : 'A -> bool, maximal_ideal r j ∧ IN a j)
  #|thm UNIONS_MAXIMAL_IDEALS = |- ∀ r : ring('A), UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (maximal_ideal r j) j)) = GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)
  #|thm UNIONS_PROPER_IDEALS = |- ∀ r : ring('A), UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (proper_ideal r j) j)) = GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)
  #|thm UNIONS_PRIME_IDEALS = |- ∀ r : ring('A), UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (prime_ideal r j) j)) = GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)
  #|thm PROPER_IDEAL_NONUNITS = |- ∀ r : ring('A), proper_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)) <=> ring_ideal r (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x))
  #|thm MAXIMAL_IDEAL_NONUNITS = |- ∀ r : ring('A), maximal_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)) <=> ring_ideal r (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x))
  #|thm PRIME_IDEAL_NONUNITS = |- ∀ r : ring('A), prime_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)) <=> ring_ideal r (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x))
  #|thm RING_IDEAL_NONUNITS = |- ∀ r : ring('A), ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x)) <=> ¬trivial_ring r ∧ (∀ x y : 'A, IN x (ring_carrier r) ∧ ¬ring_unit r x ∧ IN y (ring_carrier r) ∧ ¬ring_unit r y ==> ¬ring_unit r (ring_add r x y))
  #|thm RING_IRREDUCIBLE_IMP_MAXIMAL_PRINCIPAL_IDEAL = |- ∀ r : ring('A), ∀ p : 'A, ring_irreducible r p ==> proper_ideal r (ideal_generated r (INSERT p EMPTY['A])) ∧ ¬(∃ j : 'A -> bool, principal_ideal r j ∧ proper_ideal r j ∧ PSUBSET (ideal_generated r (INSERT p EMPTY['A])) j)
  #|thm RING_IRREDUCIBLE_EQ_MAXIMAL_PRINCIPAL_IDEAL = |- ∀ r : ring('A), ∀ p : 'A, integral_domain r ==> (ring_irreducible r p <=> IN p (ring_carrier r) ∧ ¬(p = ring_0 r) ∧ proper_ideal r (ideal_generated r (INSERT p EMPTY['A])) ∧ ¬(∃ j : 'A -> bool, principal_ideal r j ∧ proper_ideal r j ∧ PSUBSET (ideal_generated r (INSERT p EMPTY['A])) j))
  #|thm MAXIMAL_IDEAL_SING_IMP_IRREDUCIBLE = |- ∀ r : ring('A), ∀ p : 'A, integral_domain r ∧ IN p (ring_carrier r) ∧ ¬(p = ring_0 r) ∧ maximal_ideal r (ideal_generated r (INSERT p EMPTY['A])) ==> ring_irreducible r p
  #|thm RING_IRREDUCIBLE_EQ_MAXIMAL_IDEAL = |- ∀ r : ring('A), ∀ p : 'A, PID r ==> (ring_irreducible r p <=> IN p (ring_carrier r) ∧ ¬(p = ring_0 r) ∧ maximal_ideal r (ideal_generated r (INSERT p EMPTY['A])))
  #|thm MAXIMAL_IDEAL_SING = |- ∀ r : ring('A), ∀ p : 'A, PID r ==> (maximal_ideal r (ideal_generated r (INSERT p EMPTY['A])) <=> COND (¬IN p (ring_carrier r) ∨ p = ring_0 r) (field r) (ring_irreducible r p))
  #|thm PID_IRREDUCIBLE_EQ_PRIME = |- ∀ r : ring('A), ∀ p : 'A, PID r ==> (ring_irreducible r p <=> ring_prime r p)
  #|thm FIELD_EQ_TRIVIAL_IDEALS = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, ring_ideal r j ==> j = INSERT (ring_0 r) EMPTY['A] ∨ j = ring_carrier r)
  #|thm FIELD_EQ_TRIVIAL_IDEALS_EQ = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, ring_ideal r j <=> j = INSERT (ring_0 r) EMPTY['A] ∨ j = ring_carrier r)
  #|thm FIELD_EQ_NO_PROPER_IDEALS = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, proper_ideal r j ==> j = INSERT (ring_0 r) EMPTY['A])
  #|thm FIELD_EQ_NO_PROPER_IDEALS_EQ = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, proper_ideal r j <=> j = INSERT (ring_0 r) EMPTY['A])
  #|thm FIELD_EQ_PROPER_IMP_MAXIMAL_IDEAL = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, proper_ideal r j ==> maximal_ideal r j)
  #|thm FIELD_EQ_PROPER_IMP_PRIME_IDEAL = |- ∀ r : ring('A), field r <=> ¬trivial_ring r ∧ (∀ j : 'A -> bool, proper_ideal r j ==> prime_ideal r j)
  #|thm FIELD_IMP_PID = |- ∀ r : ring('A), field r ==> PID r
  #|thm FIELD_IMP_NOETHERIAN_RING = |- ∀ r : ring('A), field r ==> noetherian_ring r
  #|thm PID_MAXIMAL_EQ_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, PID r ∧ ¬(j = INSERT (ring_0 r) EMPTY['A]) ==> (maximal_ideal r j <=> prime_ideal r j)
  #|thm PID_EQ_INTEGRAL_DOMAIN_PRIME_PRINCIPAL = |- ∀ r : ring('A), PID r <=> integral_domain r ∧ (∀ j : 'A -> bool, prime_ideal r j ==> principal_ideal r j)
  #|thm TRIVIAL_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (trivial_ring (quotient_ring r j) <=> ¬proper_ideal r j)
  #|thm INTEGRAL_DOMAIN_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (integral_domain (quotient_ring r j) <=> prime_ideal r j)
  #|thm FIELD_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (field (quotient_ring r j) <=> maximal_ideal r j)
  #|thm PRIME_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ∀ k : 'B -> bool, ring_epimorphism (r, r') f ∧ ring_ideal r' k ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ==> (prime_ideal r j <=> prime_ideal r' k)
  #|thm PRIME_IDEAL_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_isomorphism (r, r') f ∧ SUBSET j (ring_carrier r) ==> (prime_ideal r' (IMAGE f j) <=> prime_ideal r j)
  #|thm MAXIMAL_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ∀ k : 'B -> bool, ring_epimorphism (r, r') f ∧ ring_ideal r' k ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) k) x) = j ==> (maximal_ideal r j <=> maximal_ideal r' k)
  #|thm MAXIMAL_IDEAL_EPIMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'B -> bool, ring_epimorphism (r, r') f ∧ maximal_ideal r' j ==> maximal_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (f x) j) x))
  #|thm MAXIMAL_IDEAL_ISOMORPHIC_IMAGE_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ j : 'A -> bool, ring_isomorphism (r, r') f ∧ SUBSET j (ring_carrier r) ==> (maximal_ideal r' (IMAGE f j) <=> maximal_ideal r j)
  #|thm ISOMORPHIC_RING_PIDNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (PID r <=> PID r')
  #|thm FIELD_HOMOMORPHISM_IMP_MONOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_homomorphism (r, r') f ∧ field r ==> (∀ x : 'A, IN x (ring_carrier r) ==> f x = ring_0 r') ∨ ring_monomorphism (r, r') f
  #|thm FIELD_EPIMORPHISM_IMP_ISOMORPHISM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ field r ==> (∀ x : 'A, IN x (ring_carrier r) ==> f x = ring_0 r') ∨ ring_isomorphism (r, r') f
  #|thm RING_EPIMORPHISM_ONTO_FIELD_EXISTS = |- ∀ r : ring('A), ¬trivial_ring r ==> (∃ s : ring('A -> bool), ∃ f : 'A -> 'A -> bool, ring_epimorphism (r, s) f ∧ field s)
  #|thm FIELD_RING_HOMOMORPHISM_MONOMORPHISM = |- ∀ k : ring('A), ∀ l : ring('B), ∀ h : 'A -> 'B, field k ∧ ring_homomorphism (k, l) h ∧ ¬trivial_ring l ==> ring_monomorphism (k, l) h
  #|thm radical = |- ∀ r : ring('A), ∀ j : 'A -> bool, radical r j = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ (∃ n : num, ¬(n = 0) ∧ IN (ring_pow r x n) j)) x)
  #|thm RADICAL_SUBSET = |- ∀ r : ring('A), ∀ j : 'A -> bool, SUBSET j (radical r j) <=> SUBSET j (ring_carrier r)
  #|thm RADICAL_MONO = |- ∀ r : ring('A), ∀ j k : 'A -> bool, SUBSET j k ==> SUBSET (radical r j) (radical r k)
  #|thm RING_IDEAL_RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> ring_ideal r (radical r j)
  #|thm RADICAL_0 = |- ∀ r : ring('A), radical r (INSERT (ring_0 r) EMPTY['A]) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_nilpotent r x) x)
  #|thm RADICAL_RING_CARRIER = |- ∀ r : ring('A), radical r (ring_carrier r) = ring_carrier r
  #|thm RADICAL_ALT = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> radical r j = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ (∃ n : num, IN (ring_pow r x n) j)) x)
  #|thm RING_POW_IN_RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, ∀ n : num, ring_ideal r j ∧ IN x (ring_carrier r) ∧ ¬(n = 0) ==> (IN (ring_pow r x n) (radical r j) <=> IN x (radical r j))
  #|thm INTEGRAL_DOMAIN_NILRADICAL = |- ∀ r : ring('A), integral_domain r ==> radical r (INSERT (ring_0 r) EMPTY['A]) = INSERT (ring_0 r) EMPTY['A]
  #|thm FIELD_NILRADICAL = |- ∀ r : ring('A), field r ==> radical r (INSERT (ring_0 r) EMPTY['A]) = INSERT (ring_0 r) EMPTY['A]
  #|thm RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> radical r j = COND (j = ring_carrier r) (ring_carrier r) (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%1` (prime_ideal r k ∧ SUBSET j k) k)))
  #|thm RING_NILRADICAL = |- ∀ r : ring('A), radical r (INSERT (ring_0 r) EMPTY['A]) = COND (trivial_ring r) (INSERT (ring_0 r) EMPTY['A]) (INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (prime_ideal r j) j)))
  #|thm INTERS_PRIME_IDEALS = |- ∀ r : ring('A), ¬trivial_ring r ==> INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (prime_ideal r j) j)) = radical r (INSERT (ring_0 r) EMPTY['A])
  #|thm RADICAL_RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, radical r (radical r j) = radical r j
  #|thm RADICAL_EQ_CARRIER = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (radical r j = ring_carrier r <=> j = ring_carrier r)
  #|thm PROPER_RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, ring_ideal r j ==> (proper_ideal r (radical r j) <=> proper_ideal r j)
  #|thm RADICAL_UNIONS = |- ∀ r : ring('A), ∀ u : ('A -> bool) -> bool, radical r (UNIONS u) = UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ j : 'A -> bool, SETSPEC `GEN%PVAR%1` (IN j u) (radical r j)))
  #|thm RADICAL_UNION = |- ∀ r : ring('A), ∀ j k : 'A -> bool, radical r (UNION j k) = UNION (radical r j) (radical r k)
  #|thm RADICAL_INTER = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ ring_ideal r k ==> radical r (INTER j k) = INTER (radical r j) (radical r k)
  #|thm RADICAL_SETADD = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ ring_ideal r k ==> radical r (ring_setadd r (radical r j) (radical r k)) = radical r (ring_setadd r j k)
  #|thm COMAXIMAL_RADICALS = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ ring_ideal r k ==> (ring_setadd r (radical r j) (radical r k) = ring_carrier r <=> ring_setadd r j k = ring_carrier r)
  #|thm RADICAL_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> radical r j = j
  #|thm RADICAL_SUBSET_PRIME_IDEAL_EQ = |- ∀ r : ring('A), ∀ j k : 'A -> bool, SUBSET j (ring_carrier r) ∧ prime_ideal r k ==> (SUBSET (radical r j) k <=> SUBSET j k)
  #|thm RADICAL_IDEAL_PRIME_IDEAL_EQ = |- ∀ r : ring('A), ∀ j k : 'A -> bool, ring_ideal r j ∧ prime_ideal r k ==> (SUBSET (radical r j) k <=> SUBSET j k)
  #|thm PRIME_IDEAL_CONTAINS_NILPOTENTS = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> SUBSET (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (ring_nilpotent r x) x)) j
  #|thm RING_NILPOTENT_ADD = |- ∀ r : ring('A), ∀ x y : 'A, ring_nilpotent r x ∧ ring_nilpotent r y ==> ring_nilpotent r (ring_add r x y)
  #|thm RING_NILPOTENT_LMUL = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ ring_nilpotent r y ==> ring_nilpotent r (ring_mul r x y)
  #|thm RING_NILPOTENT_RMUL = |- ∀ r : ring('A), ∀ x y : 'A, ring_nilpotent r x ∧ IN y (ring_carrier r) ==> ring_nilpotent r (ring_mul r x y)
  #|thm RING_NILPOTENT_SUB = |- ∀ r : ring('A), ∀ x y : 'A, ring_nilpotent r x ∧ ring_nilpotent r y ==> ring_nilpotent r (ring_sub r x y)
  #|thm RING_NILPOTENT_SUM = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ i : 'K, IN i s ==> ring_nilpotent r (f i)) ==> ring_nilpotent r (ring_sum r s f)
  #|thm RING_ZERODIVISOR_NILPOTENT_CLAUSES = |- (∀ r : ring('A), ∀ w z : 'A, ring_zerodivisor r w ∧ ring_nilpotent r z ==> ring_zerodivisor r (ring_add r w z)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_nilpotent r z ∧ ring_zerodivisor r w ==> ring_zerodivisor r (ring_add r z w)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_zerodivisor r w ∧ ring_nilpotent r z ==> ring_zerodivisor r (ring_sub r w z)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_nilpotent r z ∧ ring_zerodivisor r w ==> ring_zerodivisor r (ring_sub r z w))
  #|thm RING_REGULAR_NILPOTENT_CLAUSES = |- (∀ r : ring('A), ∀ w z : 'A, ring_regular r w ∧ ring_nilpotent r z ==> ring_regular r (ring_add r w z)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_nilpotent r z ∧ ring_regular r w ==> ring_regular r (ring_add r z w)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_regular r w ∧ ring_nilpotent r z ==> ring_regular r (ring_sub r w z)) ∧ (∀ r : ring('A), ∀ w z : 'A, ring_nilpotent r z ∧ ring_regular r w ==> ring_regular r (ring_sub r z w))
  #|thm RING_UNIT_NILPOTENT_CLAUSES_1 = |- (∀ r : ring('A), ∀ z : 'A, ring_nilpotent r z ==> ring_unit r (ring_add r (ring_1 r) z)) ∧ (∀ r : ring('A), ∀ z : 'A, ring_nilpotent r z ==> ring_unit r (ring_add r z (ring_1 r))) ∧ (∀ r : ring('A), ∀ z : 'A, ring_nilpotent r z ==> ring_unit r (ring_sub r (ring_1 r) z)) ∧ (∀ r : ring('A), ∀ z : 'A, ring_nilpotent r z ==> ring_unit r (ring_sub r z (ring_1 r)))
  #|thm RING_UNIT_NILPOTENT_CLAUSES = |- (∀ r : ring('A), ∀ u z : 'A, ring_unit r u ∧ ring_nilpotent r z ==> ring_unit r (ring_add r u z)) ∧ (∀ r : ring('A), ∀ u z : 'A, ring_nilpotent r z ∧ ring_unit r u ==> ring_unit r (ring_add r z u)) ∧ (∀ r : ring('A), ∀ u z : 'A, ring_unit r u ∧ ring_nilpotent r z ==> ring_unit r (ring_sub r u z)) ∧ (∀ r : ring('A), ∀ u z : 'A, ring_nilpotent r z ∧ ring_unit r u ==> ring_unit r (ring_sub r z u))
  #|thm RING_NILPOTENT_UNIT = |- ∀ r : ring('A), ∀ x : 'A, ring_unit r x ∧ ring_nilpotent r x <=> trivial_ring r ∧ x = ring_0 r
  #|thm UNIQUE_PRIME_IDEAL = |- ∀ r : ring('A), (∃! j : 'A -> bool, prime_ideal r j) <=> ¬trivial_ring r ∧ (∀ x : 'A, IN x (ring_carrier r) ==> ring_unit r x ∨ ring_nilpotent r x)
  #|thm UFD = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ j : 'A -> bool, prime_ideal r j ∧ ¬(j = INSERT (ring_0 r) EMPTY['A]) ==> (∃ p : 'A, ring_prime r p ∧ IN p j))
  #|thm UFD_IMP_INTEGRAL_DOMAIN = |- ∀ r : ring('A), UFD r ==> integral_domain r
  #|thm PID_IMP_UFD = |- ∀ r : ring('A), PID r ==> UFD r
  #|thm FIELD_IMP_UFD = |- ∀ r : ring('A), field r ==> UFD r
  #|thm ISOMORPHIC_RING_UFDNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (UFD r <=> UFD r')
  #|thm UFD_EQ_PRIMEFACT = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_prime r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) x))
  #|thm UFD_EQ_PRIMEFACT_NONUNIT = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ¬ring_unit r x ==> (∃ n : num, ∃ p : num -> 'A, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n ==> ring_prime r (p i)) ∧ ring_product r (`..` 1 n) p = x))
  #|thm UFD_PRIME_FACTOR_EXISTS = |- ∀ r : ring('A), ∀ x : 'A, UFD r ∧ IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ¬ring_unit r x ==> (∃ p : 'A, ring_prime r p ∧ ring_divides r p x)
  #|thm UFD_IRREDUCIBLE_EQ_PRIME = |- ∀ r : ring('A), ∀ p : 'A, UFD r ==> (ring_irreducible r p <=> ring_prime r p)
  #|thm UFD_EQ_ATOMIC = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ p : 'A, ring_irreducible r p ==> ring_prime r p) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) x))
  #|thm UFD_EQ_ATOMIC_NONUNIT = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ p : 'A, ring_irreducible r p ==> ring_prime r p) ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ¬ring_unit r x ==> (∃ n : num, ∃ p : num -> 'A, 1 <= n ∧ (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_product r (`..` 1 n) p = x))
  #|thm UFD_EQ_UNIQUE_FACTORIZATION = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) x ∧ (∀ m : num, ∀ q : num -> 'A, (∀ j : num, 1 <= j ∧ j <= m ==> ring_irreducible r (q j)) ∧ ring_associates r (ring_product r (`..` 1 m) q) x ==> (∃ f : num -> num, IMAGE f (`..` 1 n) = `..` 1 m ∧ (∀ i j : num, 1 <= i ∧ i <= n ∧ 1 <= j ∧ j <= n ==> (f i = f j <=> i = j)) ∧ (∀ i : num, 1 <= i ∧ i <= n ==> ring_associates r (p i) (q (f i)))))))
  #|thm UFD_COPRIME = |- ∀ r : ring('A), ∀ a b : 'A, UFD r ==> (ring_coprime r (a, b) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(a = ring_0 r ∧ b = ring_0 r) ∧ (∀ p : 'A, ring_prime r p ==> ¬(ring_divides r p a ∧ ring_divides r p b)))
  #|thm UFD_PRIME_FACTOR_INDUCT = |- ∀ r : ring('A), ∀ P : 'A -> bool, UFD r ∧ P (ring_0 r) ∧ (∀ u : 'A, ring_unit r u ==> P u) ∧ (∀ p a : 'A, ring_prime r p ∧ IN a (ring_carrier r) ∧ P a ==> P (ring_mul r p a)) ==> (∀ a : 'A, IN a (ring_carrier r) ==> P a)
  #|thm UFD_IMP_GCD_EXISTS = |- ∀ r : ring('A), ∀ a b : 'A, UFD r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (∃ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d))
  #|thm PID_EQ_UFD_PRIME_MAXIMAL = |- ∀ r : ring('A), PID r <=> UFD r ∧ (∀ j : 'A -> bool, prime_ideal r j ∧ ¬(j = INSERT (ring_0 r) EMPTY['A]) ==> maximal_ideal r j)
  #|thm RING_DIVIDES_LOCALEQUIV = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ p a b : 'A, ring_multsys r s ∧ ring_divides r p a ∧ IN b s ==> ring_divides (ring_localization r s) (ring_fractionate r s p) (ring_localequiv r s (a, b))
  #|thm UFD_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, UFD r ∧ ring_multsys r s ∧ ¬IN (ring_0 r) s ==> UFD (ring_localization r s)
  #|thm PROPER_IDEAL_LOCALIZATION = |- ∀ r : ring('A), ∀ s j : 'A -> bool, ring_multsys r s ∧ ring_ideal r j ∧ INTER j s = EMPTY['A] ==> proper_ideal (ring_localization r s) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a j ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm RING_LOCALEQUIV_IN_LOCALIZED_IDEAL = |- ∀ r : ring('A), ∀ s p : 'A -> bool, ∀ a b : 'A, ring_multsys r s ∧ prime_ideal r p ∧ INTER p s = EMPTY['A] ∧ IN a (ring_carrier r) ∧ IN b s ==> (IN (ring_localequiv r s (a, b)) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a' b' : 'A, SETSPEC `GEN%PVAR%1` (IN a' p ∧ IN b' s) (ring_localequiv r s (a', b')))) <=> IN a p)
  #|thm PRIME_IDEAL_LOCALIZATION_CONTRACTION = |- ∀ r : ring('A), ∀ s p : 'A -> bool, ∀ x : 'A, ring_multsys r s ∧ prime_ideal r p ∧ INTER p s = EMPTY['A] ∧ IN x (ring_carrier r) ==> (IN (ring_fractionate r s x) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a p ∧ IN b s) (ring_localequiv r s (a, b)))) <=> IN x p)
  #|thm PRIME_IDEAL_LOCALIZATION = |- ∀ r : ring('A), ∀ s p : 'A -> bool, ring_multsys r s ∧ prime_ideal r p ∧ INTER p s = EMPTY['A] ==> prime_ideal (ring_localization r s) (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a p ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm PRIME_IDEAL_LOCALIZATION_EXISTS = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ q : (prod('A, 'A) -> bool) -> bool, ring_multsys r s ∧ prime_ideal (ring_localization r s) q ==> (∃ p : 'A -> bool, prime_ideal r p ∧ INTER p s = EMPTY['A] ∧ q = GSPEC (λ `GEN%PVAR%1` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%1` (IN a p ∧ IN b s) (ring_localequiv r s (a, b))))
  #|thm RING_LOCALIZATION_PRIME_IDEAL_CORRESPONDENCE = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ Q : (prod('A, 'A) -> bool) -> bool, ring_multsys r s ==> (prime_ideal (ring_localization r s) Q <=> (∃ p : 'A -> bool, prime_ideal r p ∧ INTER p s = EMPTY['A] ∧ GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ IN (ring_fractionate r s x) Q) x) = p ∧ GSPEC (λ `GEN%PVAR%2` : prod('A, 'A) -> bool, ∃ a b : 'A, SETSPEC `GEN%PVAR%2` (IN a p ∧ IN b s) (ring_localequiv r s (a, b))) = Q))
  #|thm euclidean_ring = |- ∀ r : ring('A), euclidean_ring r <=> (∃ n : 'A -> num, ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(b = ring_0 r) ==> (∃ q t : 'A, IN q (ring_carrier r) ∧ IN t (ring_carrier r) ∧ ring_add r (ring_mul r b q) t = a ∧ (t = ring_0 r ∨ n t < n b)))
  #|thm EUCLIDEAN_RING = |- ∀ r : ring('A), euclidean_ring r <=> (∃ n : 'A -> num, ∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(b = ring_0 r) ∧ n b <= n a ==> (∃ q : 'A, IN q (ring_carrier r) ∧ (ring_mul r b q = a ∨ n (ring_sub r a (ring_mul r b q)) < n a)))
  #|thm EUCLIDEAN_RING_ALT = |- ∀ r : ring('A), euclidean_ring r <=> (∃ n : 'A -> num, (∀ a b : 'A, ring_divides r a b ∧ (b = ring_0 r ==> a = ring_0 r) ==> n a <= n b) ∧ (∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ¬(b = ring_0 r) ==> (∃ q t : 'A, IN q (ring_carrier r) ∧ IN t (ring_carrier r) ∧ ring_add r (ring_mul r b q) t = a ∧ (t = ring_0 r ∨ n t < n b))))
  #|thm EUCLIDEAN_IMP_PRINCIPAL_IDEAL_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, euclidean_ring r ∧ ring_ideal r j ==> principal_ideal r j
  #|thm EUCLIDEAN_DOMAIN_IMP_PID = |- ∀ r : ring('A), integral_domain r ∧ euclidean_ring r ==> PID r
  #|thm EUCLIDEAN_RING_UNIVERSAL_SIDE_DIVISOR = |- ∀ r : ring('A), euclidean_ring r ∧ ¬trivial_ring r ∧ ¬field r ==> (∃ a : 'A, IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ∧ ¬ring_unit r a ∧ (∀ b : 'A, IN b (ring_carrier r) ==> (∃ u : 'A, (ring_unit r u ∨ u = ring_0 r) ∧ ring_divides r a (ring_sub r b u))))
  #|thm EUCLIDEAN_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ euclidean_ring r ==> euclidean_ring r'
  #|thm EUCLIDEAN_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, euclidean_ring r ∧ ring_ideal r j ==> euclidean_ring (quotient_ring r j)
  #|thm ISOMORPHIC_RING_EUCLIDEANNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (euclidean_ring r <=> euclidean_ring r')
  #|thm NOETHERIAN_RING = |- ∀ r : ring('A), noetherian_ring r <=> WF (λ j j' : 'A -> bool, ring_ideal r j ∧ ring_ideal r j' ∧ PSUBSET j' j)
  #|thm NOETHERIAN_RING_EQ_ACC = |- ∀ r : ring('A), noetherian_ring r <=> ¬(∃ j : num -> 'A -> bool, (∀ n : num, ring_ideal r (j n)) ∧ (∀ n : num, PSUBSET (j n) (j (n + 1))))
  #|thm NOETHERIAN_RING_EQ_MAXIMAL = |- ∀ r : ring('A), noetherian_ring r <=> (∀ u : ('A -> bool) -> bool, ¬(u = EMPTY['A -> bool]) ∧ (∀ j : 'A -> bool, IN j u ==> ring_ideal r j) ==> (∃ k : 'A -> bool, IN k u ∧ (∀ j : 'A -> bool, IN j u ==> ¬PSUBSET k j)))
  #|thm NOETHERIAN_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ noetherian_ring r ==> noetherian_ring r'
  #|thm NOETHERIAN_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, noetherian_ring r ∧ ring_ideal r j ==> noetherian_ring (quotient_ring r j)
  #|thm ISOMORPHIC_RING_NOETHERIANNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (noetherian_ring r <=> noetherian_ring r')
  #|thm NOETHERIAN_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), noetherian_ring (prod_ring r1 r2) <=> noetherian_ring r1 ∧ noetherian_ring r2
  #|thm NOETHERIAN_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, noetherian_ring (product_ring k r) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬trivial_ring (r i)) i)) ∧ (∀ i : 'K, IN i k ==> noetherian_ring (r i))
  #|thm NOETHERIAN_RING_EQ_FG_PRIME_IDEALS = |- ∀ r : ring('A), noetherian_ring r <=> (∀ j : 'A -> bool, prime_ideal r j ==> finitely_generated_ideal r j)
  #|thm NOETHERIAN_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ∧ noetherian_ring r ==> noetherian_ring (ring_localization r s)
  #|thm RING_ACCP = |- ∀ r : ring('A), WF (λ j j' : 'A -> bool, principal_ideal r j ∧ principal_ideal r j' ∧ PSUBSET j' j) <=> WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x)
  #|thm RING_DIVIDES_WF = |- ∀ r : ring('A), noetherian_ring r ∨ UFD r ==> WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x)
  #|thm RING_PRINCIPAL_IDEALS_WF = |- ∀ r : ring('A), noetherian_ring r ∨ UFD r ==> WF (λ j j' : 'A -> bool, principal_ideal r j ∧ principal_ideal r j' ∧ PSUBSET j' j)
  #|thm ACCP_RING_PROPER_DIVISOR_INDUCT = |- ∀ r : ring('A), ∀ P : 'A -> bool, WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x) ∧ (∀ a : 'A, IN a (ring_carrier r) ∧ (∀ d : 'A, ring_divides r d a ∧ ¬ring_divides r a d ==> P d) ==> P a) ==> (∀ a : 'A, IN a (ring_carrier r) ==> P a)
  #|thm RING_PROPER_DIVISOR_INDUCT = |- ∀ r : ring('A), ∀ P : 'A -> bool, (noetherian_ring r ∨ UFD r) ∧ (∀ a : 'A, IN a (ring_carrier r) ∧ (∀ d : 'A, ring_divides r d a ∧ ¬ring_divides r a d ==> P d) ==> P a) ==> (∀ a : 'A, IN a (ring_carrier r) ==> P a)
  #|thm ACCP_DOMAIN_ATOMIC = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ∧ WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x) ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) a)
  #|thm ACCP_DOMAIN_IRREDUCIBLE_FACTOR_EXISTS = |- ∀ r : ring('A), ∀ x : 'A, integral_domain r ∧ WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x) ∧ IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ¬ring_unit r x ==> (∃ p : 'A, ring_irreducible r p ∧ ring_divides r p x)
  #|thm NOETHERIAN_DOMAIN_ATOMIC = |- ∀ r : ring('A), ∀ a : 'A, integral_domain r ∧ (noetherian_ring r ∨ UFD r) ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) a)
  #|thm NOETHERIAN_DOMAIN_IRREDUCIBLE_FACTOR_EXISTS = |- ∀ r : ring('A), ∀ x : 'A, (integral_domain r ∧ noetherian_ring r ∨ UFD r) ∧ IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ∧ ¬ring_unit r x ==> (∃ p : 'A, ring_irreducible r p ∧ ring_divides r p x)
  #|thm UFD_EQ_ACCP = |- ∀ r : ring('A), UFD r <=> integral_domain r ∧ (∀ p : 'A, ring_irreducible r p ==> ring_prime r p) ∧ WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x)
  #|thm ring_gcd = |- ∀ a b : 'A, ∀ r : ring('A), ring_gcd r (a, b) = COND (IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_coprime r (a, b)) (ring_1 r) (COND (∃ d : 'A, IN d (IMAGE (ring_of_num r) UNIV[num]) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d)) (`@` (λ d : 'A, IN d (IMAGE (ring_of_num r) UNIV[num]) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d))) (COND (∃ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d)) (`@` (λ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d))) (`@` (λ d : 'A, ring_divides r d a ∧ ring_divides r d b ∧ ¬ring_unit r d))))
  #|thm RING_GCD_WORKS = |- ∀ r : ring('A), ∀ a b : 'A, IN (ring_gcd r (a, b)) (ring_carrier r) ∧ ring_divides r (ring_gcd r (a, b)) a ∧ ring_divides r (ring_gcd r (a, b)) b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' (ring_gcd r (a, b))) <=> (∃ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d))
  #|thm RING_GCD_UNIQUE = |- ∀ r : ring('A), ∀ a b d : 'A, ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d) ==> ring_associates r (ring_gcd r (a, b)) d
  #|thm RING_GCD_REFL = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> ring_associates r (ring_gcd r (a, a)) a
  #|thm RING_GCD = |- ∀ r : ring('A), ∀ a b : 'A, IN (ring_gcd r (a, b)) (ring_carrier r)
  #|thm RING_GCD_EQ = |- ∀ r : ring('A), ∀ a b a' b' : 'A, (∀ d : 'A, IN d (ring_carrier r) ==> (ring_divides r d a ∧ ring_divides r d b <=> ring_divides r d a' ∧ ring_divides r d b')) ==> ring_gcd r (a, b) = ring_gcd r (a', b')
  #|thm RING_GCD_SYM = |- ∀ r : ring('A), ∀ a b : 'A, ring_gcd r (a, b) = ring_gcd r (b, a)
  #|thm RING_GCD_DIVIDES = |- (∀ r : ring('A), ∀ a b : 'A, ring_divides r (ring_gcd r (a, b)) a <=> IN a (ring_carrier r)) ∧ (∀ r : ring('A), ∀ a b : 'A, ring_divides r (ring_gcd r (a, b)) b <=> IN b (ring_carrier r))
  #|thm RING_UNIT_GCD = |- ∀ r : ring('A), ∀ a b : 'A, ring_unit r (ring_gcd r (a, b)) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_coprime r (a, b)
  #|thm RING_GCD_EQ_1 = |- ∀ r : ring('A), ∀ a b : 'A, ring_gcd r (a, b) = ring_1 r <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_coprime r (a, b)
  #|thm UFD_DIVIDES_GCD = |- ∀ r : ring('A), ∀ a b d : 'A, UFD r ∧ ring_divides r d a ∧ ring_divides r d b ==> ring_divides r d (ring_gcd r (a, b))
  #|thm UFD_DIVIDES_GCD_EQ = |- ∀ r : ring('A), ∀ a b d : 'A, UFD r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_divides r d (ring_gcd r (a, b)) <=> ring_divides r d a ∧ ring_divides r d b)
  #|thm RING_GCD_00 = |- ∀ r : ring('A), ring_gcd r (ring_0 r, ring_0 r) = ring_0 r
  #|thm FIELD_GCD = |- ∀ r : ring('A), ∀ a b : 'A, field r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> ring_gcd r (a, b) = COND (a = ring_0 r ∧ b = ring_0 r) (ring_0 r) (ring_1 r)
  #|thm bezout_ring = |- ∀ r : ring('A), bezout_ring r <=> (∀ j : 'A -> bool, finitely_generated_ideal r j ==> principal_ideal r j)
  #|thm BEZOUT_RING_FINITELY_GENERATED_EQ_PRINCIPAL_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, bezout_ring r ==> (finitely_generated_ideal r j <=> principal_ideal r j)
  #|thm PID_IMP_BEZOUT_RING = |- ∀ r : ring('A), PID r ==> bezout_ring r
  #|thm FIELD_IMP_BEZOUT_RING = |- ∀ r : ring('A), field r ==> bezout_ring r
  #|thm BEZOUT_RING_2 = |- ∀ r : ring('A), bezout_ring r <=> (∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> principal_ideal r (ideal_generated r (INSERT a (INSERT b EMPTY['A]))))
  #|thm BEZOUT_RING_SETADD = |- ∀ r : ring('A), bezout_ring r <=> (∀ j k : 'A -> bool, principal_ideal r j ∧ principal_ideal r k ==> principal_ideal r (ring_setadd r j k))
  #|thm PID_EQ_NOETHERIAN_BEZOUT_DOMAIN = |- ∀ r : ring('A), PID r <=> integral_domain r ∧ noetherian_ring r ∧ bezout_ring r
  #|thm BEZOUT_RING_IMP_BEZOUT = |- ∀ r : ring('A), ∀ a b : 'A, bezout_ring r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (∃ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∃ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r (ring_mul r a x) (ring_mul r b y) = d))
  #|thm RING_IMP_GCD_EXISTS = |- ∀ r : ring('A), ∀ a b : 'A, (UFD r ∨ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (∃ d : 'A, IN d (ring_carrier r) ∧ ring_divides r d a ∧ ring_divides r d b ∧ (∀ d' : 'A, ring_divides r d' a ∧ ring_divides r d' b ==> ring_divides r d' d))
  #|thm BEZOUT_RING_IMP_GCD = |- ∀ r : ring('A), ∀ a b : 'A, bezout_ring r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (∃ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r (ring_mul r a x) (ring_mul r b y) = ring_gcd r (a, b))
  #|thm BEZOUT_RING = |- ∀ r : ring('A), bezout_ring r <=> (∀ a b : 'A, IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (∃ d x y : 'A, IN d (ring_carrier r) ∧ IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r (ring_mul r a x) (ring_mul r b y) = d ∧ ring_divides r d a ∧ ring_divides r d b))
  #|thm BEZOUT_RING_COPRIME = |- ∀ r : ring('A), ∀ a b : 'A, bezout_ring r ==> (ring_coprime r (a, b) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ (∃ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_add r (ring_mul r a x) (ring_mul r b y) = ring_1 r))
  #|thm BEZOUT_RING_COPRIME_COMAXIMAL = |- ∀ r : ring('A), ∀ a b : 'A, bezout_ring r ==> (ring_coprime r (a, b) <=> IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_setadd r (ideal_generated r (INSERT a EMPTY['A])) (ideal_generated r (INSERT b EMPTY['A])) = ring_carrier r)
  #|thm BEZOUT_RING_COMAXIMAL_COPRIME = |- ∀ r : ring('A), ∀ j k : 'A -> bool, bezout_ring r ∧ ring_ideal r j ∧ ring_ideal r k ==> (ring_setadd r j k = ring_carrier r <=> (∃ a b : 'A, IN a j ∧ IN b k ∧ ring_coprime r (a, b)))
  #|thm RING_DIVIDES_GCD = |- ∀ r : ring('A), ∀ a b d : 'A, (UFD r ∨ bezout_ring r) ∧ ring_divides r d a ∧ ring_divides r d b ==> ring_divides r d (ring_gcd r (a, b))
  #|thm RING_DIVIDES_GCD_EQ = |- ∀ r : ring('A), ∀ a b d : 'A, (UFD r ∨ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_divides r d (ring_gcd r (a, b)) <=> ring_divides r d a ∧ ring_divides r d b)
  #|thm BEZOUT_RING_IRREDUCIBLE_IMP_PRIME = |- ∀ r : ring('A), ∀ p : 'A, bezout_ring r ∧ ring_irreducible r p ==> ring_prime r p
  #|thm BEZOUT_DOMAIN_IRREDUCIBLE_EQ_PRIME = |- ∀ r : ring('A), ∀ p : 'A, integral_domain r ∧ bezout_ring r ==> (ring_irreducible r p <=> ring_prime r p)
  #|thm PID_EQ_ACCP_BEZOUT_DOMAIN = |- ∀ r : ring('A), PID r <=> integral_domain r ∧ bezout_ring r ∧ WF (λ x y : 'A, ring_divides r x y ∧ ¬ring_divides r y x)
  #|thm PID_EQ_UFD_BEZOUT_RING = |- ∀ r : ring('A), PID r <=> UFD r ∧ bezout_ring r
  #|thm PID_EQ_BEZOUT_ATOMIC = |- ∀ r : ring('A), PID r <=> integral_domain r ∧ bezout_ring r ∧ (∀ x : 'A, IN x (ring_carrier r) ∧ ¬(x = ring_0 r) ==> (∃ n : num, ∃ p : num -> 'A, (∀ i : num, 1 <= i ∧ i <= n ==> ring_irreducible r (p i)) ∧ ring_associates r (ring_product r (`..` 1 n) p) x))
  #|thm BEZOUT_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ bezout_ring r ==> bezout_ring r'
  #|thm BEZOUT_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, bezout_ring r ∧ ring_ideal r j ==> bezout_ring (quotient_ring r j)
  #|thm ISOMORPHIC_RING_BEZOUTNESS = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (bezout_ring r <=> bezout_ring r')
  #|thm RING_COPRIME_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ a b : 'A, ring_homomorphism (r, s) f ∧ bezout_ring r ∧ ring_coprime r (a, b) ==> ring_coprime s (f a, f b)
  #|thm BEZOUT_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ∧ bezout_ring r ==> bezout_ring (ring_localization r s)
  #|thm PID_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, ring_multsys r s ∧ PID r ∧ ¬IN (ring_0 r) s ==> PID (ring_localization r s)
  #|thm RING_GCD_LMUL = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> ring_associates r (ring_gcd r (ring_mul r c a, ring_mul r c b)) (ring_mul r c (ring_gcd r (a, b)))
  #|thm RING_GCD_RMUL = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> ring_associates r (ring_gcd r (ring_mul r a c, ring_mul r b c)) (ring_mul r (ring_gcd r (a, b)) c)
  #|thm RING_COPRIME_DIVPROD_LEFT = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_divides r c (ring_mul r a b) ∧ ring_coprime r (a, c) ==> ring_divides r c b
  #|thm RING_COPRIME_DIVPROD_RIGHT = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_divides r c (ring_mul r a b) ∧ ring_coprime r (b, c) ==> ring_divides r c a
  #|thm RING_DIVIDES_MUL = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ ring_coprime r (a, b) ∧ ring_divides r a c ∧ ring_divides r b c ==> ring_divides r (ring_mul r a b) c
  #|thm RING_DIVIDES_MUL_EQ = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ ring_coprime r (a, b) ==> (ring_divides r (ring_mul r a b) c <=> ring_divides r a c ∧ ring_divides r b c)
  #|thm RING_COPRIME_LMUL = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_coprime r (ring_mul r a b, c) <=> ring_coprime r (a, c) ∧ ring_coprime r (b, c))
  #|thm RING_COPRIME_RMUL = |- ∀ r : ring('A), ∀ a b c : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ IN c (ring_carrier r) ==> (ring_coprime r (a, ring_mul r b c) <=> ring_coprime r (a, b) ∧ ring_coprime r (a, c))
  #|thm RING_COPRIME_PRODUCT_EQ = |- ∀ r : ring('A), ∀ a : 'A, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> IN (f i) (ring_carrier r)) ==> (ring_coprime r (a, ring_product r s f) <=> (∀ i : 'K, IN i s ==> ring_coprime r (a, f i)))
  #|thm RING_COPRIME_PRODUCT = |- ∀ r : ring('A), ∀ a : 'A, ∀ f : 'K -> 'A, ∀ s : 'K -> bool, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> ring_coprime r (a, f i)) ==> ring_coprime r (a, ring_product r s f)
  #|thm RING_COPRIME_RPOW = |- ∀ r : ring('A), ∀ a b : 'A, ∀ n : num, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_coprime r (a, b) ==> ring_coprime r (a, ring_pow r b n)
  #|thm RING_COPRIME_LPOW = |- ∀ r : ring('A), ∀ a b : 'A, ∀ n : num, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ∧ ring_coprime r (a, b) ==> ring_coprime r (ring_pow r a n, b)
  #|thm RING_COPRIME_PRODUCT_DIVIDES_ALT = |- ∀ r : ring('A), ∀ p : 'K -> 'A, ∀ s : 'K -> bool, ∀ x : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ FINITE s ∧ IN x (ring_carrier r) ∧ pairwise (λ i j : 'K, ring_coprime r (p i, p j)) s ==> ((∀ i : 'K, IN i s ==> ring_divides r (p i) x) <=> (∀ i : 'K, IN i s ==> IN (p i) (ring_carrier r)) ∧ ring_divides r (ring_product r s p) x)
  #|thm RING_COPRIME_PRODUCT_DIVIDES = |- ∀ r : ring('A), ∀ p : 'K -> 'A, ∀ s : 'K -> bool, ∀ x : 'A, (UFD r ∨ integral_domain r ∧ bezout_ring r) ∧ FINITE s ∧ IN x (ring_carrier r) ∧ (∀ i : 'K, IN i s ==> IN (p i) (ring_carrier r)) ∧ pairwise (λ i j : 'K, ring_coprime r (p i, p j)) s ==> (ring_divides r (ring_product r s p) x <=> (∀ i : 'K, IN i s ==> ring_divides r (p i) x))
  #|thm RING_SQUAREFREE_GCD = |- ∀ r : ring('A), ∀ a b : 'A, ring_squarefree r a ∨ ring_squarefree r b ==> ring_squarefree r (ring_gcd r (a, b))
  #|thm RING_SQUAREFREE_PRIME_EQ = |- ∀ r : ring('A), ∀ a : 'A, UFD r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> (ring_squarefree r a <=> (∀ p : 'A, ring_prime r p ==> ¬ring_divides r (ring_pow r p 2) a))
  #|thm RING_SQUAREFREE_PRIME_DIVISOR_EQ = |- ∀ r : ring('A), ∀ a : 'A, UFD r ∧ IN a (ring_carrier r) ∧ ¬(a = ring_0 r) ==> (ring_squarefree r a <=> (∀ p : 'A, ring_prime r p ∧ ring_divides r p a ==> ¬ring_divides r (ring_pow r p 2) a))
  #|thm RING_SQUAREFREE_DIVIDES = |- ∀ r : ring('A), ∀ q n : 'A, UFD r ∧ ring_squarefree r q ∧ ¬(q = ring_0 r) ∧ IN n (ring_carrier r) ==> (ring_divides r q n <=> (∀ p : 'A, ring_prime r p ∧ ring_divides r p q ==> ring_divides r p n))
  #|thm RING_SQUAREFREE_DIVPOW = |- ∀ r : ring('A), ∀ a x : 'A, ∀ n : num, UFD r ∧ ring_squarefree r a ∧ IN x (ring_carrier r) ∧ ring_divides r a (ring_pow r x n) ==> ring_divides r a x
  #|thm RING_SQUAREFREE_DIVPOW_EQ = |- ∀ r : ring('A), ∀ a x : 'A, ∀ n : num, UFD r ∧ ring_squarefree r a ∧ IN x (ring_carrier r) ∧ ¬(n = 0) ==> (ring_divides r a (ring_pow r x n) <=> ring_divides r a x)
  #|thm RING_SQUAREFREE_DIVIDES_SQUARE = |- ∀ r : ring('A), ∀ a b : 'A, UFD r ∧ ring_squarefree r a ∧ IN b (ring_carrier r) ∧ ring_divides r a (ring_pow r b 2) ==> ring_divides r a b
  #|thm RING_SQUAREFREE_MUL_EQ = |- ∀ r : ring('A), ∀ a b : 'A, UFD r ∧ IN a (ring_carrier r) ∧ IN b (ring_carrier r) ==> (ring_squarefree r (ring_mul r a b) <=> ring_coprime r (a, b) ∧ ring_squarefree r a ∧ ring_squarefree r b)
  #|thm RING_SQUAREFREE_PRODUCT = |- ∀ r : ring('A), ∀ f : 'K -> 'A, ∀ s : 'K -> bool, UFD r ∧ FINITE s ∧ (∀ i : 'K, IN i s ==> IN (f i) (ring_carrier r)) ∧ ¬(ring_product r s f = ring_0 r) ==> (ring_squarefree r (ring_product r s f) <=> pairwise (λ i j : 'K, ring_coprime r (f i, f j)) s ∧ (∀ i : 'K, IN i s ==> ring_squarefree r (f i)))
  #|thm RING_SQUAREFREE_ALT = |- ∀ r : ring('A), ∀ a : 'A, UFD r ∧ IN a (ring_carrier r) ==> (ring_squarefree r a <=> ¬(a = ring_0 r) ∧ (∀ b : 'A, ∀ k : num, IN b (ring_carrier r) ∧ ring_divides r a (ring_pow r b k) ==> ring_divides r a b))
  #|thm RING_SQUAREFREE = |- ∀ r : ring('A), ∀ a : 'A, UFD r ∧ IN a (ring_carrier r) ==> (ring_squarefree r a <=> ¬(a = ring_0 r) ∧ (∀ b : 'A, IN b (ring_carrier r) ∧ ring_divides r a (ring_pow r b 2) ==> ring_divides r a b))
  #|thm RING_SQUAREFREE_DECOMPOSITION = |- ∀ r : ring('A), ∀ a : 'A, UFD r ∧ IN a (ring_carrier r) ==> (∃ s t : 'A, ring_squarefree r s ∧ IN t (ring_carrier r) ∧ ring_mul r s (ring_pow r t 2) = a)
  #|thm boolean_ring = |- ∀ r : ring('A), boolean_ring r <=> (∀ x : 'A, IN x (ring_carrier r) ==> ring_mul r x x = x)
  #|thm BOOLEAN_RING_SQUARE = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ∧ IN x (ring_carrier r) ==> ring_mul r x x = x
  #|thm BOOLEAN_RING_DOUBLE = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ∧ IN x (ring_carrier r) ==> ring_add r x x = ring_0 r
  #|thm BOOLEAN_RING_NEG = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ∧ IN x (ring_carrier r) ==> ring_neg r x = x
  #|thm BOOLEAN_RING_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, boolean_ring r ∧ IN x (ring_carrier r) ==> ring_pow r x n = COND (n = 0) (ring_1 r) x
  #|thm BOOLEAN_RING_OF_NUM = |- ∀ r : ring('A), ∀ n : num, boolean_ring r ==> ring_of_num r n = COND (ODD n) (ring_1 r) (ring_0 r)
  #|thm BOOLEAN_RING_CHAR = |- ∀ r : ring('A), boolean_ring r ==> ring_char r = COND (trivial_ring r) 1 2
  #|thm BOOLEAN_RING_UNIT = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> (ring_unit r x <=> x = ring_1 r)
  #|thm BOOLEAN_RING_ZERODIVISOR = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> (ring_zerodivisor r x <=> IN x (ring_carrier r) ∧ ¬(x = ring_1 r))
  #|thm BOOLEAN_RING_REGULAR = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> (ring_regular r x <=> x = ring_1 r)
  #|thm BOOLEAN_RING_IRREDUCIBLE = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> ¬ring_irreducible r x
  #|thm BOOLEAN_RING_DIVIDES = |- ∀ r : ring('A), ∀ x y : 'A, boolean_ring r ==> (ring_divides r x y <=> IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ ring_mul r x y = y)
  #|thm BOOLEAN_RING_NILPOTENT = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> (ring_nilpotent r x <=> x = ring_0 r)
  #|thm BOOLEAN_RING_RADICAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, boolean_ring r ∧ ring_ideal r j ==> radical r j = j
  #|thm TRIVIAL_IMP_BOOLEAN_RING = |- ∀ r : ring('A), trivial_ring r ==> boolean_ring r
  #|thm BOOLEAN_RING_10 = |- ∀ r : ring('A), ring_carrier r = INSERT (ring_0 r) (INSERT (ring_1 r) EMPTY['A]) ==> boolean_ring r
  #|thm BOOLEAN_RING_2 = |- ∀ r : ring('A), HAS_SIZE (ring_carrier r) 2 ==> boolean_ring r
  #|thm ISOMORPHIC_RING_BOOLEANNESS = |- ∀ r : ring('?1), ∀ r' : ring('?2), isomorphic_ring r r' ==> (boolean_ring r <=> boolean_ring r')
  #|thm BOOLEAN_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ boolean_ring r ==> boolean_ring r'
  #|thm BOOLEAN_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, boolean_ring r ∧ ring_ideal r j ==> boolean_ring (quotient_ring r j)
  #|thm BOOLEAN_RING_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, boolean_ring r ==> boolean_ring (subring_generated r s)
  #|thm BOOLEAN_RING_MONOMORPHIC_PREIMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_monomorphism (r, r') f ∧ boolean_ring r' ==> boolean_ring r
  #|thm BOOLEAN_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), boolean_ring (prod_ring r1 r2) <=> boolean_ring r1 ∧ boolean_ring r2
  #|thm BOOLEAN_PRODUCT_RING = |- ∀ k : 'K -> bool, ∀ r : 'K -> ring('A), boolean_ring (product_ring k r) <=> (∀ i : 'K, IN i k ==> boolean_ring (r i))
  #|thm BOOLEAN_IMP_BEZOUT_RING = |- ∀ r : ring('A), boolean_ring r ==> bezout_ring r
  #|thm BOOLEAN_RING_MAXIMAL_EQ_PRIME_IDEAL = |- ∀ r : ring('A), ∀ j : 'A -> bool, boolean_ring r ==> (maximal_ideal r j <=> prime_ideal r j)
  #|thm BOOLEAN_RING_MULTSYS = |- ∀ r : ring('A), ∀ x : 'A, boolean_ring r ==> (ring_multsys r (INSERT (ring_1 r) (INSERT x EMPTY['A])) <=> IN x (ring_carrier r))
  #|thm BOOLEAN_PROPER_IDEAL_COMPLEMENT = |- ∀ r : ring('A), ∀ j : 'A -> bool, ∀ x : 'A, boolean_ring r ∧ proper_ideal r j ∧ IN x j ==> (∃ y : 'A, IN y (DIFF (ring_carrier r) j) ∧ ring_mul r x y = ring_0 r)
  #|thm BOOLEAN_INTEGRAL_DOMAIN = |- ∀ r : ring('A), boolean_ring r ∧ integral_domain r <=> HAS_SIZE (ring_carrier r) 2
  #|thm local_ring = |- ∀ r : ring('A), local_ring r <=> (∃! j : 'A -> bool, maximal_ideal r j)
  #|thm LOCAL_IMP_NONTRIVIAL_RING = |- ∀ r : ring('A), local_ring r ==> ¬trivial_ring r
  #|thm LOCAL_RING_IDEAL_NONUNITS = |- ∀ r : ring('A), local_ring r <=> ring_ideal r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ¬ring_unit r x) x))
  #|thm FIELD_IMP_LOCAL_RING = |- ∀ r : ring('A), field r ==> local_ring r
  #|thm UNIQUE_PRIME_IDEAL_IMP_LOCAL_RING = |- ∀ r : ring('A), (∃! j : 'A -> bool, prime_ideal r j) ==> local_ring r
  #|thm LOCAL_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ local_ring r ∧ ¬trivial_ring r' ==> local_ring r'
  #|thm LOCAL_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, local_ring r ∧ proper_ideal r j ==> local_ring (quotient_ring r j)
  #|thm ISOMORPHIC_RING_LOCALITY = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (local_ring r <=> local_ring r')
  #|thm LOCAL_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ j : 'A -> bool, prime_ideal r j ==> local_ring (ring_localization r (DIFF (ring_carrier r) j))
  #|thm NOETHERIAN_LOCAL_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ p : 'A -> bool, noetherian_ring r ∧ prime_ideal r p ==> noetherian_ring (ring_localization r (DIFF (ring_carrier r) p)) ∧ local_ring (ring_localization r (DIFF (ring_carrier r) p))
  #|thm vnregular_ring = |- ∀ r : ring('A), vnregular_ring r <=> (∀ a : 'A, IN a (ring_carrier r) ==> (∃ x : 'A, IN x (ring_carrier r) ∧ ring_mul r a (ring_mul r x a) = a))
  #|thm FIELD_IMP_VNREGULAR_RING = |- ∀ r : ring('A), field r ==> vnregular_ring r
  #|thm BOOLEAN_IMP_VNREGULAR_RING = |- ∀ r : ring('A), boolean_ring r ==> vnregular_ring r
  #|thm VNREGULAR_RING_EPIMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ring_epimorphism (r, r') f ∧ vnregular_ring r ==> vnregular_ring r'
  #|thm VNREGULAR_QUOTIENT_RING = |- ∀ r : ring('A), ∀ j : 'A -> bool, vnregular_ring r ∧ ring_ideal r j ==> vnregular_ring (quotient_ring r j)
  #|thm ISOMORPHIC_RING_VNREGULARITY = |- ∀ r : ring('A), ∀ r' : ring('B), isomorphic_ring r r' ==> (vnregular_ring r <=> vnregular_ring r')
  #|thm VNREGULAR_PROD_RING = |- ∀ r1 : ring('A), ∀ r2 : ring('B), vnregular_ring (prod_ring r1 r2) <=> vnregular_ring r1 ∧ vnregular_ring r2
  #|thm VNREGULAR_PRODUCT_RING = |- ∀ r : 'K -> ring('A), ∀ k : 'K -> bool, vnregular_ring (product_ring k r) <=> (∀ i : 'K, IN i k ==> vnregular_ring (r i))
  #|thm VNREGULAR_IMP_REDUCED_RING = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, vnregular_ring r ∧ IN x (ring_carrier r) ∧ ring_pow r x n = ring_0 r ==> x = ring_0 r
  #|thm VNREGULAR_RING_NILPOTENT = |- ∀ r : ring('A), ∀ x : 'A, vnregular_ring r ==> (ring_nilpotent r x <=> x = ring_0 r)
  #|thm VNREGULAR_RING_REGULAR = |- ∀ r : ring('A), ∀ a : 'A, vnregular_ring r ==> (ring_regular r a <=> ring_unit r a)
  #|thm VNREGULAR_DOMAIN = |- ∀ r : ring('A), vnregular_ring r ∧ integral_domain r <=> field r
  #|thm VNREGULAR_RING_PRINCIPAL_IDEALS = |- ∀ r : ring('A), vnregular_ring r <=> (∀ j : 'A -> bool, principal_ideal r j ==> (∃ e : 'A, IN e (ring_carrier r) ∧ ring_mul r e e = e ∧ j = ideal_generated r (INSERT e EMPTY['A])))
  #|thm VNREGULAR_IMP_BEZOUT_RING = |- ∀ r : ring('A), vnregular_ring r ==> bezout_ring r
  #|thm VNREGULAR_RING_FINITELY_GENERATED_IDEALS = |- ∀ r : ring('A), vnregular_ring r <=> (∀ j : 'A -> bool, finitely_generated_ideal r j ==> (∃ e : 'A, IN e (ring_carrier r) ∧ ring_mul r e e = e ∧ j = ideal_generated r (INSERT e EMPTY['A])))
  #|thm VNREGULAR_RING_IDEAL_IDEMPOT = |- ∀ r : ring('A), ∀ j : 'A -> bool, vnregular_ring r ∧ ring_ideal r j ==> ring_setmul r j j = j
  #|thm VNREGULAR_RING = |- ∀ r : ring('A), vnregular_ring r <=> (∀ a : 'A, IN a (ring_carrier r) ==> (∃ x : 'A, IN x (ring_carrier r) ∧ ring_mul r a (ring_mul r x a) = a ∧ ring_mul r x (ring_mul r a x) = x))
  #|thm VNREGULAR_RING_ALT = |- ∀ r : ring('A), vnregular_ring r <=> (∀ a : 'A, IN a (ring_carrier r) ==> (∃! x : 'A, IN x (ring_carrier r) ∧ ring_mul r a (ring_mul r x a) = a ∧ ring_mul r x (ring_mul r a x) = x))
  #|thm VNREGULAR_RING_LOCALIZATION = |- ∀ r : ring('A), ∀ s : 'A -> bool, vnregular_ring r ∧ ring_multsys r s ==> vnregular_ring (ring_localization r s)
  #|thm VNREGULAR_FRACTION_RING = |- ∀ r : ring('A), vnregular_ring r ==> isomorphic_ring (fraction_ring r) r
  #|thm bool_ring = |- bool_ring = ring (UNIV[bool], F, T, I[bool], λ x y : bool, ¬(x <=> y), `/\\`)
  #|thm BOOL_RING = |- ring_carrier bool_ring = UNIV[bool] ∧ (ring_0 bool_ring <=> F) ∧ (ring_1 bool_ring <=> T) ∧ ring_neg bool_ring = I[bool] ∧ ring_add bool_ring = (λ x y : bool, ¬(x <=> y)) ∧ ring_mul bool_ring = `/\\`
  #|thm FIELD_BOOL_RING = |- field bool_ring
  #|thm NOT_TRIVIAL_BOOL_RING = |- ¬trivial_ring bool_ring
  #|thm BOOLEAN_RING_BOOL_RING = |- boolean_ring bool_ring
  #|thm INTEGRAL_DOMAIN_BOOL_RING = |- integral_domain bool_ring
  #|thm BOOL_RING_CARRIER_HAS_SIZE_2 = |- HAS_SIZE (ring_carrier bool_ring) 2
  #|thm ISOMORPHIC_RING_BOOL_RING = |- (∀ r : ring('A), isomorphic_ring r bool_ring <=> HAS_SIZE (ring_carrier r) 2) ∧ (∀ r : ring('A), isomorphic_ring bool_ring r <=> HAS_SIZE (ring_carrier r) 2)
  #|thm integer_ring = |- integer_ring = ring (UNIV[int], int_of_num 0, int_of_num 1, int_neg, int_add, int_mul)
  #|thm INTEGER_RING = |- ring_carrier integer_ring = UNIV[int] ∧ ring_0 integer_ring = int_of_num 0 ∧ ring_1 integer_ring = int_of_num 1 ∧ ring_neg integer_ring = int_neg ∧ ring_add integer_ring = int_add ∧ ring_mul integer_ring = int_mul
  #|thm INTEGER_RING_POW = |- ∀ q : int, ∀ n : num, ring_pow integer_ring q n = int_pow q n
  #|thm INTEGER_RING_UNIT = |- ∀ x : int, ring_unit integer_ring x <=> x = int_of_num 1 ∨ x = int_neg (int_of_num 1)
  #|thm INTEGER_RING_DIVIDES = |- ∀ a b : int, ring_divides integer_ring a b <=> int_divides a b
  #|thm NOT_TRIVIAL_INTEGER_RING = |- ¬trivial_ring integer_ring
  #|thm NOT_FIELD_INTEGER_RING = |- ¬field integer_ring
  #|thm RING_HOMOMORPHISM_INTEGER_RING_OF_INT = |- ∀ r : ring('A), ring_homomorphism (integer_ring, r) (ring_of_int r)
  #|thm RING_MONOMORPHISM_INTEGER_RING_OF_INT = |- ∀ r : ring('A), ring_monomorphism (integer_ring, r) (ring_of_int r) <=> ring_char r = 0
  #|thm INTEGRAL_DOMAIN_INTEGER_RING = |- integral_domain integer_ring
  #|thm EUCLIDEAN_INTEGER_RING = |- euclidean_ring integer_ring
  #|thm PID_INTEGER_RING = |- PID integer_ring
  #|thm UFD_INTEGER_RING = |- UFD integer_ring
  #|thm BEZOUT_INTEGER_RING = |- bezout_ring integer_ring
  #|thm INTEGER_RING_OF_NUM = |- ring_of_num integer_ring = int_of_num
  #|thm INTEGER_RING_OF_INT = |- ring_of_int integer_ring = I[int]
  #|thm INTEGER_RING_CHAR = |- ring_char integer_ring = 0
  #|thm INTEGER_RING_COPRIME = |- ring_coprime integer_ring = int_coprime
  #|thm INTEGER_RING_ASSOCIATES = |- ∀ x y : int, ring_associates integer_ring x y <=> x = y ∨ x = int_neg y
  #|thm INTEGER_RING_GCD = |- ring_gcd integer_ring = int_gcd
  #|thm INTEGER_RING_IDEAL_GENERATED_SING = |- ∀ n : int, ideal_generated integer_ring (INSERT n EMPTY[int]) = GSPEC (λ `GEN%PVAR%1` : int, ∃ x : int, SETSPEC `GEN%PVAR%1` (int_divides n x) x)
  #|thm INTEGER_RING_COSET_IDEAL_GENERATED_SING = |- ∀ n : int, ring_coset integer_ring (ideal_generated integer_ring (INSERT n EMPTY[int])) = int_mod n
  #|thm integer_mod_ring = |- ∀ n : num, integer_mod_ring n = COND (n = 0) integer_ring (ring (GSPEC (λ `GEN%PVAR%1` : int, ∃ m : int, SETSPEC `GEN%PVAR%1` (int_le (int_of_num 0) m ∧ int_lt m (int_of_num n)) m), int_of_num 0, rem (int_of_num 1) (int_of_num n), λ a : int, rem (int_neg a) (int_of_num n), λ a b : int, rem (int_add a b) (int_of_num n), λ a b : int, rem (int_mul a b) (int_of_num n)))
  #|thm INTEGER_MOD_RING = |- ring_carrier (integer_mod_ring 0) = UNIV[int] ∧ (∀ n : num, 0 < n ==> ring_carrier (integer_mod_ring n) = GSPEC (λ `GEN%PVAR%1` : int, ∃ m : int, SETSPEC `GEN%PVAR%1` (int_le (int_of_num 0) m ∧ int_lt m (int_of_num n)) m)) ∧ (∀ n : num, ring_0 (integer_mod_ring n) = int_of_num 0) ∧ (∀ n : num, ring_1 (integer_mod_ring n) = rem (int_of_num 1) (int_of_num n)) ∧ (∀ n : num, ring_neg (integer_mod_ring n) = (λ a : int, rem (int_neg a) (int_of_num n))) ∧ (∀ n : num, ring_add (integer_mod_ring n) = (λ a b : int, rem (int_add a b) (int_of_num n))) ∧ (∀ n : num, ring_mul (integer_mod_ring n) = (λ a b : int, rem (int_mul a b) (int_of_num n)))
  #|thm IN_INTEGER_MOD_RING_CARRIER = |- ∀ n : num, ∀ a : int, IN a (ring_carrier (integer_mod_ring n)) <=> int_of_num n = int_of_num 0 ∨ int_le (int_of_num 0) a ∧ int_lt a (int_of_num n)
  #|thm RING_CARRIER_INTEGER_MOD_RING = |- ∀ n : num, ring_carrier (integer_mod_ring n) = IMAGE (λ x : int, rem x (int_of_num n)) UNIV[int]
  #|thm INTEGER_MOD_RING_CARRIER_REM = |- ∀ n : num, ∀ x : int, IN (rem x (int_of_num n)) (ring_carrier (integer_mod_ring n))
  #|thm INTEGER_MOD_RING_TRIVIAL = |- integer_mod_ring 0 = integer_ring
  #|thm INTEGER_MOD_RING_SUB = |- ∀ n : num, ring_sub (integer_mod_ring n) = (λ a b : int, rem (int_sub a b) (int_of_num n))
  #|thm INTEGER_MOD_RING_POW = |- ∀ n : num, ∀ a : int, ∀ k : num, ring_pow (integer_mod_ring n) a k = rem (int_pow a k) (int_of_num n)
  #|thm INTEGER_MOD_RING_OF_NUM = |- ∀ n k : num, ring_of_num (integer_mod_ring n) k = rem (int_of_num k) (int_of_num n)
  #|thm INTEGER_MOD_RING_OF_INT = |- ∀ n : num, ∀ x : int, ring_of_int (integer_mod_ring n) x = rem x (int_of_num n)
  #|thm INTEGER_MOD_RING_CLAUSES = |- ring_carrier (integer_mod_ring 0) = UNIV[int] ∧ (∀ n : num, 0 < n ==> ring_carrier (integer_mod_ring n) = GSPEC (λ `GEN%PVAR%1` : int, ∃ m : int, SETSPEC `GEN%PVAR%1` (int_le (int_of_num 0) m ∧ int_lt m (int_of_num n)) m)) ∧ (∀ n : num, ring_0 (integer_mod_ring n) = int_of_num 0) ∧ (∀ n : num, ring_1 (integer_mod_ring n) = rem (int_of_num 1) (int_of_num n)) ∧ (∀ n : num, ring_neg (integer_mod_ring n) = (λ a : int, rem (int_neg a) (int_of_num n))) ∧ (∀ n : num, ring_add (integer_mod_ring n) = (λ a b : int, rem (int_add a b) (int_of_num n))) ∧ (∀ n : num, ring_sub (integer_mod_ring n) = (λ a b : int, rem (int_sub a b) (int_of_num n))) ∧ (∀ n : num, ring_mul (integer_mod_ring n) = (λ a b : int, rem (int_mul a b) (int_of_num n))) ∧ (∀ n : num, ring_pow (integer_mod_ring n) = (λ a : int, λ k : num, rem (int_pow a k) (int_of_num n))) ∧ (∀ n : num, ring_of_num (integer_mod_ring n) = (λ k : num, rem (int_of_num k) (int_of_num n))) ∧ (∀ n : num, ring_of_int (integer_mod_ring n) = (λ x : int, rem x (int_of_num n)))
  #|thm INTEGER_MOD_RING_CHAR = |- ∀ n : num, ring_char (integer_mod_ring n) = n
  #|thm INTEGER_MOD_RING_DIVIDES = |- ∀ n : num, ∀ a b : int, ring_divides (integer_mod_ring n) a b <=> IN a (ring_carrier (integer_mod_ring n)) ∧ IN b (ring_carrier (integer_mod_ring n)) ∧ int_divides (int_gcd (a, int_of_num n)) b
  #|thm INTEGER_MOD_RING_ASSOCIATES = |- ∀ n : num, ∀ x y : int, ring_associates (integer_mod_ring n) x y <=> IN x (ring_carrier (integer_mod_ring n)) ∧ IN y (ring_carrier (integer_mod_ring n)) ∧ int_gcd (x, int_of_num n) = int_gcd (y, int_of_num n)
  #|thm INTEGER_MOD_RING_UNIT = |- ∀ n : num, ∀ x : int, ring_unit (integer_mod_ring n) x <=> IN x (ring_carrier (integer_mod_ring n)) ∧ int_coprime (x, int_of_num n)
  #|thm TRIVIAL_INTEGER_MOD_RING = |- ∀ n : num, trivial_ring (integer_mod_ring n) <=> n = 1
  #|thm FINITE_INTEGER_MOD_RING = |- ∀ n : num, FINITE (ring_carrier (integer_mod_ring n)) <=> ¬(n = 0)
  #|thm CARD_INTEGER_MOD_RING = |- ∀ n : num, ¬(n = 0) ==> CARD (ring_carrier (integer_mod_ring n)) = n
  #|thm FIELD_INTEGER_MOD_RING = |- ∀ n : num, field (integer_mod_ring n) <=> prime n
  #|thm INTEGRAL_DOMAIN_INTEGER_MOD_RING = |- ∀ n : num, integral_domain (integer_mod_ring n) <=> n = 0 ∨ prime n
  #|thm RING_HOMOMORPHISM_INTEGER_MOD_RING_OF_INT = |- ∀ r : ring('A), ∀ p : num, ring_homomorphism (integer_mod_ring p, r) (ring_of_int r) <=> num_divides (ring_char r) p
  #|thm RING_MONOMORPHISM_INTEGER_MOD_RING_OF_INT = |- ∀ r : ring('A), ∀ p : num, ring_monomorphism (integer_mod_ring p, r) (ring_of_int r) <=> ring_char r = p
  #|thm RING_HOMOMORPHISM_FROM_INTEGER_MOD_RING = |- ∀ r : ring('A), ∀ p : num, (∃ f : int -> 'A, ring_homomorphism (integer_mod_ring p, r) f) <=> num_divides (ring_char r) p
  #|thm RING_MONOMORPHISM_FROM_INTEGER_MOD_RING = |- ∀ r : ring('A), ∀ p : num, (∃ f : int -> 'A, ring_monomorphism (integer_mod_ring p, r) f) <=> ring_char r = p
  #|thm RING_HOMOMORPHISM_INTEGER_MOD_RINGS = |- ∀ p : '?1, ∀ m n : num, ring_homomorphism (integer_mod_ring m, integer_mod_ring n) (λ x : int, rem x (int_of_num n)) <=> num_divides n m
  #|thm RING_HOMOMORPHISM_INTEGER_MOD_RINGS_POW = |- ∀ p i j : num, i <= j ==> ring_homomorphism (integer_mod_ring (EXP p j), integer_mod_ring (EXP p i)) (λ x : int, rem x (int_pow (int_of_num p) i))
  #|thm RING_HOMOMORPHISM_PROD_INTEGER_MOD_RING = |- ∀ m n : num, ring_homomorphism (integer_mod_ring (m * n), prod_ring (integer_mod_ring m) (integer_mod_ring n)) (λ a : int, (rem a (int_of_num m), rem a (int_of_num n)))
  #|thm RING_ISOMORPHISM_PROD_INTEGER_MOD_RING = |- ∀ m n : num, ring_isomorphism (integer_mod_ring (m * n), prod_ring (integer_mod_ring m) (integer_mod_ring n)) (λ a : int, (rem a (int_of_num m), rem a (int_of_num n))) <=> num_coprime (m, n)
  #|thm ISOMORPHIC_PROD_INTEGER_MOD_RING = |- ∀ m n : num, isomorphic_ring (integer_mod_ring (m * n)) (prod_ring (integer_mod_ring m) (integer_mod_ring n)) <=> num_coprime (m, n)
  #|thm VNREGULAR_INTEGER_MOD_RING = |- ∀ n : num, vnregular_ring (integer_mod_ring n) <=> squarefree n
  #|thm INTEGER_QUOTIENT_RING_ISOMORPHIC_MOD = [n : num] |- isomorphic_ring (quotient_ring integer_ring (ideal_generated integer_ring (INSERT (int_of_num n) EMPTY[int]))) (integer_mod_ring n)
  #|thm RING_ISOMORPHISM_PRIME_SUBRING = |- ∀ r : ring('A), ring_isomorphism (integer_mod_ring (ring_char r), subring_generated r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n)))) (ring_of_int r)
  #|thm ISOMORPHIC_PRIME_SUBRING = |- ∀ r : ring('A), isomorphic_ring (subring_generated r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n)))) (integer_mod_ring (ring_char r))
  #|thm FIELD_PRIME_SUBRING = |- ∀ r : ring('A), field (subring_generated r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%1` (IN n UNIV[int]) (ring_of_int r n)))) <=> prime (ring_char r)
  #|thm RING_INV_INTEGER_MOD_RING = |- ∀ n a : num, ring_inv (integer_mod_ring n) (int_of_num a) = COND ((n = 0 ∨ ¬(n = 1) ∧ a < n) ∧ num_coprime (a, n)) (int_of_num (inverse_mod n a)) (int_of_num 0)
  #|thm real_ring = |- real_ring = ring (UNIV[real], real_of_num 0, real_of_num 1, real_neg, real_add, real_mul)
  #|thm REAL_RING_CLAUSES = |- ring_carrier real_ring = UNIV[real] ∧ ring_0 real_ring = real_of_num 0 ∧ ring_1 real_ring = real_of_num 1 ∧ ring_neg real_ring = real_neg ∧ ring_add real_ring = real_add ∧ ring_mul real_ring = real_mul
  #|thm FIELD_REAL_RING = |- field real_ring
  #|thm INTEGRAL_DOMAIN_REAL_RING = |- integral_domain real_ring
  #|thm REAL_RING_OF_NUM = |- ring_of_num real_ring = real_of_num
  #|thm REAL_RING_OF_INT = |- ring_of_int real_ring = real_of_int
  #|thm REAL_RING_CHAR = |- ring_char real_ring = 0
  #|thm REAL_RING_SUB = |- ring_sub real_ring = real_sub
  #|thm REAL_RING_INV = |- ring_inv real_ring = real_inv
  #|thm REAL_RING_DIV = |- ring_div real_ring = real_div
  #|thm REAL_RING_POW = |- ring_pow real_ring = real_pow
  #|thm REAL_FIELD_CLAUSES = |- ring_carrier real_ring = UNIV[real] ∧ ring_0 real_ring = real_of_num 0 ∧ ring_1 real_ring = real_of_num 1 ∧ ring_neg real_ring = real_neg ∧ ring_add real_ring = real_add ∧ ring_mul real_ring = real_mul ∧ ring_of_num real_ring = real_of_num ∧ ring_sub real_ring = real_sub ∧ ring_inv real_ring = real_inv ∧ ring_div real_ring = real_div ∧ ring_pow real_ring = real_pow
  #|thm monomial_1 = |- monomial_1['V] = (λ i : 'V, 0)
  #|thm monomial_mul = |- ∀ m1 m2 : 'V -> num, monomial_mul m1 m2 = (λ i : 'V, m1 i + m2 i)
  #|thm monomial_div = |- ∀ m1 m2 : 'V -> num, monomial_div m1 m2 = (λ i : 'V, m1 i - m2 i)
  #|thm monomial_restrict = |- ∀ s : 'V -> bool, ∀ m : 'V -> num, monomial_restrict s m = (λ i : 'V, COND (IN i s) (m i) 0)
  #|thm monomial_divides = |- ∀ m1 m2 : 'V -> num, monomial_divides m1 m2 <=> (∀ i : 'V, m1 i <= m2 i)
  #|thm monomial_var = |- ∀ v : 'V, monomial_var v = (λ i : 'V, COND (i = v) 1 0)
  #|thm monomial_vars = |- ∀ m : 'V -> num, monomial_vars m = GSPEC (λ `GEN%PVAR%1` : 'V, ∃ i : 'V, SETSPEC `GEN%PVAR%1` (¬(m i = 0)) i)
  #|thm monomial_deg = |- ∀ m : 'V -> num, monomial_deg m = nsum (monomial_vars m) m
  #|thm monomial = |- ∀ m : 'V -> num, ∀ s : 'V -> bool, monomial s m <=> FINITE (monomial_vars m) ∧ SUBSET (monomial_vars m) s
  #|thm FINITE_MONOMIAL_VARS = |- ∀ m : 'V -> num, FINITE UNIV['V] ==> FINITE (monomial_vars m)
  #|thm FINITE_MONOMIAL_VARS_1 = |- ∀ m : `1` -> num, FINITE (monomial_vars m)
  #|thm MONOMIAL_DEG = |- ∀ m : 'V -> num, monomial_deg m = nsum UNIV['V] m
  #|thm MONOMIAL_VAR_1 = |- (∀ v : 'V, ¬(monomial_var v = monomial_1['V])) ∧ (∀ v : 'V, ¬(monomial_1['V] = monomial_var v))
  #|thm MONOMIAL_VARS_1 = |- monomial_vars monomial_1['V] = EMPTY['V]
  #|thm MONOMIAL_VARS_EQ_EMPTY = |- ∀ m : 'V -> num, monomial_vars m = EMPTY['V] <=> m = monomial_1['V]
  #|thm MONOMIAL_VARS_MUL = |- ∀ m1 m2 : 'V -> num, monomial_vars (monomial_mul m1 m2) = UNION (monomial_vars m1) (monomial_vars m2)
  #|thm MONOMIAL_VARS_VAR = |- ∀ v : 'V, monomial_vars (monomial_var v) = INSERT v EMPTY['V]
  #|thm MONOMIAL_VARS_RESTRICT = |- ∀ s : 'V -> bool, ∀ m : 'V -> num, monomial_vars (monomial_restrict s m) = INTER s (monomial_vars m)
  #|thm MONOMIAL_RESTRICT_EQ = |- ∀ m : 'V -> num, ∀ s : 'V -> bool, monomial s (monomial_restrict s m) <=> FINITE (INTER s (monomial_vars m))
  #|thm MONOMIAL_RESTRICT_REFL = |- ∀ s : 'V -> bool, ∀ m : 'V -> num, monomial s m ==> monomial_restrict s m = m
  #|thm MONOMIAL_MONO = |- ∀ s t : 'V -> bool, ∀ m : 'V -> num, monomial s m ∧ SUBSET s t ==> monomial t m
  #|thm MONOMIAL_UNIV = |- ∀ s : 'V -> bool, ∀ m : 'V -> num, monomial s m ==> monomial UNIV['V] m
  #|thm MONOMIAL_1 = |- ∀ s : 'V -> bool, monomial s monomial_1['V]
  #|thm MONOMIAL_MUL = |- ∀ s : 'V -> bool, ∀ m1 m2 : 'V -> num, monomial s (monomial_mul m1 m2) <=> monomial s m1 ∧ monomial s m2
  #|thm MONOMIAL_RESTRICT_MUL = |- ∀ m1 m2 : 'V -> num, ∀ s : 'V -> bool, monomial_restrict s (monomial_mul m1 m2) = monomial_mul (monomial_restrict s m1) (monomial_restrict s m2)
  #|thm MONOMIAL_MUL_RESTRICT = |- ∀ m : 'V -> num, ∀ u v : 'V -> bool, DISJOINT u v ==> monomial_mul (monomial_restrict u m) (monomial_restrict v m) = monomial_restrict (UNION u v) m
  #|thm MONOMIAL_DIVISOR = |- ∀ s : 'V -> bool, ∀ d m : 'V -> num, monomial s m ∧ monomial_divides d m ==> monomial s d
  #|thm MONOMIAL_VAR = |- ∀ s : 'V -> bool, ∀ v : 'V, monomial s (monomial_var v) <=> IN v s
  #|thm MONOMIAL_RESTRICT = |- ∀ s : 'V -> bool, ∀ m : 'V -> num, FINITE s ==> monomial s (monomial_restrict s m)
  #|thm MONOMIAL = [m : 'V -> num] |- monomial UNIV['V] m <=> FINITE (monomial_vars m)
  #|thm MONOMIAL_UNIV_1 = |- ∀ m : `1` -> num, monomial UNIV[`1`] m
  #|thm MONOMIAL_DEG_1 = |- monomial_deg monomial_1['V] = 0
  #|thm MONOMIAL_DEG_VAR = |- ∀ v : 'V, monomial_deg (monomial_var v) = 1
  #|thm MONOMIAL_DEG_EQ_0_ALT = |- ∀ m : 'V -> num, monomial UNIV['V] m ==> (monomial_deg m = 0 <=> m = monomial_1['V])
  #|thm MONOMIAL_DEG_EQ_0 = |- ∀ s : '?1 -> bool, ∀ m : '?1 -> num, monomial s m ==> (monomial_deg m = 0 <=> m = monomial_1['?1])
  #|thm MONOMIAL_DIV_DIVIDES = |- ∀ m d : 'V -> num, monomial_divides (monomial_div m d) m
  #|thm MONOMIAL_DIV = |- ∀ s : 'V -> bool, ∀ m d : 'V -> num, monomial s m ==> monomial s (monomial_div m d)
  #|thm MONOMIAL_DIVIDES_1 = |- ∀ m : 'V -> num, monomial_divides monomial_1['V] m
  #|thm MONOMIAL_DIVIDES_EXISTS = |- ∀ m1 m2 : 'V -> num, monomial_divides m1 m2 <=> (∃ m : 'V -> num, m2 = monomial_mul m1 m)
  #|thm MONOMIAL_VAR_DIVIDES_MUL = |- ∀ m1 m2 : 'V -> num, ∀ x : 'V, monomial_divides (monomial_var x) (monomial_mul m1 m2) <=> monomial_divides (monomial_var x) m1 ∨ monomial_divides (monomial_var x) m2
  #|thm MONOMIAL_MUL_EQ_VAR = |- ∀ m1 m2 : 'V -> num, ∀ x : 'V, monomial_mul m1 m2 = monomial_var x <=> m1 = monomial_var x ∧ m2 = monomial_1['V] ∨ m1 = monomial_1['V] ∧ m2 = monomial_var x
  #|thm MONOMIAL_DEG_MUL = |- ∀ m1 m2 : 'V -> num, monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ==> monomial_deg (monomial_mul m1 m2) = monomial_deg m1 + monomial_deg m2
  #|thm MONOMIAL_DEG_LE = |- ∀ m1 m2 : 'V -> num, monomial UNIV['V] m2 ∧ monomial_divides m1 m2 ==> monomial_deg m1 <= monomial_deg m2
  #|thm MONOMIAL_VAR_EQ = |- ∀ v w : 'V, monomial_var v = monomial_var w <=> v = w
  #|thm MONOMIAL_MUL_LID = |- ∀ m : 'V -> num, monomial_mul monomial_1['V] m = m
  #|thm MONOMIAL_MUL_RID = |- ∀ m : 'V -> num, monomial_mul m monomial_1['V] = m
  #|thm MONOMIAL_MUL_SYM = |- ∀ m1 m2 : 'V -> num, monomial_mul m1 m2 = monomial_mul m2 m1
  #|thm MONOMIAL_MUL_ASSOC = |- ∀ m1 m2 m3 : 'V -> num, monomial_mul m1 (monomial_mul m2 m3) = monomial_mul (monomial_mul m1 m2) m3
  #|thm MONOMIAL_MUL_AC = |- (∀ m1 m2 : '?1 -> num, monomial_mul m1 m2 = monomial_mul m2 m1) ∧ (∀ m1 m2 m3 : '?2 -> num, monomial_mul (monomial_mul m1 m2) m3 = monomial_mul m1 (monomial_mul m2 m3)) ∧ (∀ m1 m2 m3 : '?3 -> num, monomial_mul m1 (monomial_mul m2 m3) = monomial_mul m2 (monomial_mul m1 m3))
  #|thm MONOMIAL_MUL_EQ_1 = |- ∀ m1 m2 : 'V -> num, monomial_mul m1 m2 = monomial_1['V] <=> m1 = monomial_1['V] ∧ m2 = monomial_1['V]
  #|thm MONOMIAL_MUL_LCANCEL = |- ∀ m m1 m2 : 'V -> num, monomial_mul m m1 = monomial_mul m m2 <=> m1 = m2
  #|thm MONOMIAL_MUL_RCANCEL = |- ∀ m m1 m2 : 'V -> num, monomial_mul m1 m = monomial_mul m2 m <=> m1 = m2
  #|thm MONOMIAL_DIVIDES_REFL = |- ∀ m : 'V -> num, monomial_divides m m
  #|thm MONOMIAL_DIVIDES_TRANS = |- ∀ m1 m2 m3 : 'V -> num, monomial_divides m1 m2 ∧ monomial_divides m2 m3 ==> monomial_divides m1 m3
  #|thm MONOMIAL_DIVIDES_ANTISYM = |- ∀ m1 m2 : 'V -> num, monomial_divides m1 m2 ∧ monomial_divides m2 m1 <=> m1 = m2
  #|thm MONOMIAL_DIVIDES_LMUL = |- ∀ d m1 m2 : 'V -> num, monomial_divides d m2 ==> monomial_divides d (monomial_mul m1 m2)
  #|thm MONOMIAL_DIVIDES_RMUL = |- ∀ d m1 m2 : 'V -> num, monomial_divides d m1 ==> monomial_divides d (monomial_mul m1 m2)
  #|thm MONOMIAL_DIV_LMUL_EQ = |- ∀ m1 m2 : 'V -> num, monomial_mul m2 (monomial_div m1 m2) = m1 <=> monomial_divides m2 m1
  #|thm MONOMIAL_DIV_LMUL = |- ∀ m1 m2 : 'V -> num, monomial_divides m2 m1 ==> monomial_mul m2 (monomial_div m1 m2) = m1
  #|thm MONOMIAL_DIV_RMUL_EQ = |- ∀ m1 m2 : 'V -> num, monomial_mul (monomial_div m1 m2) m2 = m1 <=> monomial_divides m2 m1
  #|thm MONOMIAL_DIV_RMUL = |- ∀ m1 m2 : 'V -> num, monomial_divides m2 m1 ==> monomial_mul (monomial_div m1 m2) m2 = m1
  #|thm MONOMIAL_VAR_DIVIDES = |- ∀ m : 'V -> num, ∀ v : 'V, monomial_divides (monomial_var v) m <=> IN v (monomial_vars m)
  #|thm MONOMIAL_VARS_DIVISOR = |- ∀ d m : 'V -> num, monomial_divides d m ==> SUBSET (monomial_vars d) (monomial_vars m)
  #|thm MONOMIAL_FINITE_DIVISORS = |- ∀ m : 'V -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ d : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial_divides d m) d)) <=> FINITE (monomial_vars m)
  #|thm MONOMIAL_FINITE_DIVISORPAIRS = |- ∀ m : 'V -> num, FINITE (GSPEC (λ `GEN%PVAR%1` : prod('V -> num, 'V -> num), ∃ m1 m2 : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial_mul m1 m2 = m) (m1, m2))) <=> FINITE (monomial_vars m)
  #|thm MONOMIAL_INDUCT = |- ∀ s : 'V -> bool, ∀ P : ('V -> num) -> bool, P monomial_1['V] ∧ (∀ m : 'V -> num, ∀ v : 'V, monomial s m ∧ P m ∧ IN v s ==> P (monomial_mul (monomial_var v) m)) ==> (∀ m : 'V -> num, monomial s m ==> P m)
  #|thm MONOMIAL_VARS_UNIVARIATE = |- ∀ i : num, monomial_vars (λ v : `1`, i) = COND (i = 0) EMPTY[`1`] (INSERT one EMPTY[`1`])
  #|thm MONOMIAL_DEG_UNIVARIATE = |- ∀ i : num, monomial_deg (λ v : `1`, i) = i
  #|thm MONOMIAL_MUL_VAR_ONE = |- ∀ n : num, monomial_mul (monomial_var one) (λ v : `1`, n) = (λ v : `1`, n + 1)
  #|thm MONOMIAL_DEG_ONE = |- ∀ m : `1` -> num, monomial_deg m = m one
  #|thm ring_powerseries = |- ∀ p : ('?1 -> num) -> '?2, ∀ r : ring('?2), ring_powerseries r p <=> (∀ m : '?1 -> num, IN (p m) (ring_carrier r)) ∧ (∀ m : '?1 -> num, INFINITE (monomial_vars m) ==> p m = ring_0 r)
  #|thm ring_polynomial = |- ∀ p : ('?1 -> num) -> '?2, ∀ r : ring('?2), ring_polynomial r p <=> ring_powerseries r p ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : '?1 -> num, ∃ m : '?1 -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) m))
  #|thm RING_POLYNOMIAL_IMP_POWERSERIES = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> ring_powerseries r p
  #|thm poly_vars = |- ∀ p : ('?1 -> num) -> '?2, ∀ r : ring('?2), poly_vars r p = UNIONS (GSPEC (λ `GEN%PVAR%1` : '?1 -> bool, ∃ m : '?1 -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) (monomial_vars m)))
  #|thm poly_const = |- ∀ c : 'A, ∀ r : ring('A), poly_const['A, 'V] r c = (λ m : 'V -> num, COND (m = monomial_1['V]) c (ring_0 r))
  #|thm poly_0 = |- ∀ r : ring('A), poly_0['A, '?1] r = poly_const['A, '?1] r (ring_0 r)
  #|thm poly_1 = |- ∀ r : ring('A), poly_1['A, '?1] r = poly_const['A, '?1] r (ring_1 r)
  #|thm poly_neg = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, poly_neg r p = (λ m : 'V -> num, ring_neg r (p m))
  #|thm poly_add = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, poly_add r p1 p2 = (λ m : 'V -> num, ring_add r (p1 m) (p2 m))
  #|thm poly_sub = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, poly_sub r p1 p2 = (λ m : 'V -> num, ring_sub r (p1 m) (p2 m))
  #|thm poly_mul = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, poly_mul r p1 p2 = (λ m : 'V -> num, ring_sum r (GSPEC (λ `GEN%PVAR%1` : prod('V -> num, 'V -> num), ∃ m1 m2 : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial_mul m1 m2 = m) (m1, m2))) (GABS (λ f : prod('V -> num, 'V -> num) -> 'A, ∀ m1 m2 : 'V -> num, GEQ (f (m1, m2)) (ring_mul r (p1 m1) (p2 m2)))))
  #|thm poly_var = |- ∀ v : 'V, ∀ r : ring('A), poly_var r v = (λ m : 'V -> num, COND (m = monomial_var v) (ring_1 r) (ring_0 r))
  #|thm POLY_SUB = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, poly_sub r p q = poly_add r p (poly_neg r q)
  #|thm RING_POWERSERIES_MONOMIAL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, ring_powerseries r p ∧ ¬(p m = ring_0 r) ==> monomial UNIV['V] m
  #|thm RING_POLYNOMIAL_MONOMIAL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, ring_polynomial r p ∧ ¬(p m = ring_0 r) ==> monomial UNIV['V] m
  #|thm POLY_0 = |- ∀ r : ring('A), poly_0['A, 'V] r = (λ m : 'V -> num, ring_0 r)
  #|thm POLY_CONST_0 = |- ∀ r : ring('A), poly_const['A, 'V] r (ring_0 r) = poly_0['A, 'V] r
  #|thm POLY_CONST_1 = |- ∀ r : ring('A), poly_const['A, 'V] r (ring_1 r) = poly_1['A, 'V] r
  #|thm RING_POWERSERIES_CONST = |- ∀ r : ring('A), ∀ c : 'A, ring_powerseries r (poly_const['A, 'V] r c) <=> IN c (ring_carrier r)
  #|thm RING_POWERSERIES_VAR = |- ∀ r : ring('A), ∀ v : 'V, ring_powerseries r (poly_var r v)
  #|thm RING_POWERSERIES_0 = |- ∀ r : ring('A), ring_powerseries r (poly_0['A, 'V] r)
  #|thm RING_POWERSERIES_1 = |- ∀ r : ring('A), ring_powerseries r (poly_1['A, 'V] r)
  #|thm POLY_VAR_MONOMIAL_1 = |- ∀ r : ring('A), ∀ v : 'V, poly_var r v monomial_1['V] = ring_0 r
  #|thm RING_POWERSERIES_NEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> ring_powerseries r (poly_neg r p)
  #|thm RING_POWERSERIES_ADD = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> ring_powerseries r (poly_add r p1 p2)
  #|thm RING_POWERSERIES_SUB = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> ring_powerseries r (poly_sub r p1 p2)
  #|thm RING_POWERSERIES_MUL = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> ring_powerseries r (poly_mul r p1 p2)
  #|thm RING_POLYNOMIAL_CONST = |- ∀ r : ring('A), ∀ c : 'A, ring_polynomial r (poly_const['A, 'V] r c) <=> IN c (ring_carrier r)
  #|thm RING_POLYNOMIAL_VAR = |- ∀ r : ring('A), ∀ v : 'V, ring_polynomial r (poly_var r v)
  #|thm POLY_VAR_EQ_CONST = |- ∀ r : ring('A), ∀ v : 'V, ∀ c : 'A, poly_var r v = poly_const['A, 'V] r c <=> trivial_ring r ∧ c = ring_0 r
  #|thm RING_POLYNOMIAL_0 = |- ∀ r : ring('A), ring_polynomial r (poly_0['A, 'V] r)
  #|thm RING_POLYNOMIAL_1 = |- ∀ r : ring('A), ring_polynomial r (poly_1['A, 'V] r)
  #|thm RING_POLYNOMIAL_NEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> ring_polynomial r (poly_neg r p)
  #|thm RING_POLYNOMIAL_ADD = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_polynomial r p1 ∧ ring_polynomial r p2 ==> ring_polynomial r (poly_add r p1 p2)
  #|thm RING_POLYNOMIAL_SUB = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_polynomial r p1 ∧ ring_polynomial r p2 ==> ring_polynomial r (poly_sub r p1 p2)
  #|thm RING_POLYNOMIAL_MUL = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_polynomial r p1 ∧ ring_polynomial r p2 ==> ring_polynomial r (poly_mul r p1 p2)
  #|thm POLY_ADD_SYM = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> poly_add r p1 p2 = poly_add r p2 p1
  #|thm POLY_ADD_ASSOC = |- ∀ r : ring('A), ∀ p1 p2 p3 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ∧ ring_powerseries r p3 ==> poly_add r p1 (poly_add r p2 p3) = poly_add r (poly_add r p1 p2) p3
  #|thm POLY_ADD_LZERO = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_add r (poly_0['A, 'V] r) p = p
  #|thm POLY_ADD_RZERO = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_add r p (poly_0['A, 'V] r) = p
  #|thm POLY_ADD_LNEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_add r (poly_neg r p) p = poly_0['A, 'V] r
  #|thm POLY_MUL_SYM = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> poly_mul r p1 p2 = poly_mul r p2 p1
  #|thm POLY_ADD_LDISTRIB = |- ∀ r : ring('A), ∀ p1 p2 p3 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ∧ ring_powerseries r p3 ==> poly_mul r p1 (poly_add r p2 p3) = poly_add r (poly_mul r p1 p2) (poly_mul r p1 p3)
  #|thm POLY_MUL_LID = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_mul r (poly_1['A, 'V] r) p = p
  #|thm POLY_MUL_RID = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_mul r p (poly_1['A, 'V] r) = p
  #|thm POLY_MUL_ASSOC = |- ∀ r : ring('A), ∀ p1 p2 p3 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ∧ ring_powerseries r p3 ==> poly_mul r p1 (poly_mul r p2 p3) = poly_mul r (poly_mul r p1 p2) p3
  #|thm POWSER_MUL_0 = |- (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_mul r p (poly_0['A, 'V] r) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ q : ('V -> num) -> 'A, ring_powerseries r q ==> poly_mul r (poly_0['A, 'V] r) q = poly_0['A, 'V] r)
  #|thm POLY_MUL_0 = |- (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> poly_mul r p (poly_0['A, 'V] r) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ q : ('V -> num) -> 'A, ring_polynomial r q ==> poly_mul r (poly_0['A, 'V] r) q = poly_0['A, 'V] r)
  #|thm POWSER_MUL_MONOMIAL_1 = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_powerseries r p ∧ ring_powerseries r q ==> poly_mul r p q monomial_1['V] = ring_mul r (p monomial_1['V]) (q monomial_1['V])
  #|thm POLY_MUL_MONOMIAL_1 = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_mul r p q monomial_1['V] = ring_mul r (p monomial_1['V]) (q monomial_1['V])
  #|thm POWSER_MUL_CONST = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : ('V -> num) -> 'A, IN c (ring_carrier r) ∧ ring_powerseries r p ==> poly_mul r (poly_const['A, 'V] r c) p = (λ m : 'V -> num, ring_mul r c (p m))
  #|thm POLY_MUL_CONST = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : ('V -> num) -> 'A, IN c (ring_carrier r) ∧ ring_polynomial r p ==> poly_mul r (poly_const['A, 'V] r c) p = (λ m : 'V -> num, ring_mul r c (p m))
  #|thm POWSER_VAR_MUL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_powerseries r p ==> poly_mul r (poly_var r x) p = (λ m : 'V -> num, COND (monomial_divides (monomial_var x) m) (p (monomial_div m (monomial_var x))) (ring_0 r))
  #|thm POWSER_MUL_VAR = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_powerseries r p ==> poly_mul r p (poly_var r x) = (λ m : 'V -> num, COND (monomial_divides (monomial_var x) m) (p (monomial_div m (monomial_var x))) (ring_0 r))
  #|thm POLY_VAR_MUL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_polynomial r p ==> poly_mul r (poly_var r x) p = (λ m : 'V -> num, COND (monomial_divides (monomial_var x) m) (p (monomial_div m (monomial_var x))) (ring_0 r))
  #|thm POLY_MUL_VAR = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_polynomial r p ==> poly_mul r p (poly_var r x) = (λ m : 'V -> num, COND (monomial_divides (monomial_var x) m) (p (monomial_div m (monomial_var x))) (ring_0 r))
  #|thm POLY_VARS_CONST = |- ∀ r : ring('A), ∀ c : 'A, poly_vars r (poly_const['A, '?1] r c) = EMPTY['?1]
  #|thm POLY_VARS_0 = |- ∀ r : ring('A), poly_vars r (poly_0['A, '?1] r) = EMPTY['?1]
  #|thm POLY_VARS_1 = |- ∀ r : ring('A), poly_vars r (poly_1['A, '?1] r) = EMPTY['?1]
  #|thm POLY_VARS_VAR = |- ∀ r : ring('A), ∀ v : 'V, poly_vars r (poly_var r v) = COND (trivial_ring r) EMPTY['V] (INSERT v EMPTY['V])
  #|thm POLY_VARS_NEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_vars r (poly_neg r p) = poly_vars r p
  #|thm POLY_VARS_ADD = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> SUBSET (poly_vars r (poly_add r p1 p2)) (UNION (poly_vars r p1) (poly_vars r p2))
  #|thm POLY_VARS_MUL = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, ring_powerseries r p1 ∧ ring_powerseries r p2 ==> SUBSET (poly_vars r (poly_mul r p1 p2)) (UNION (poly_vars r p1) (poly_vars r p2))
  #|thm FINITE_POLYNOMIAL_VARS = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> FINITE (poly_vars r p)
  #|thm powser_ring = |- ∀ s : 'V -> bool, ∀ r : ring('A), powser_ring r s = ring (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_powerseries r p ∧ SUBSET (poly_vars r p) s) p), poly_0['A, 'V] r, poly_1['A, 'V] r, poly_neg['A, 'V] r, poly_add['A, 'V] r, poly_mul['A, 'V] r)
  #|thm poly_ring = |- ∀ s : 'V -> bool, ∀ r : ring('A), poly_ring r s = ring (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p ∧ SUBSET (poly_vars r p) s) p), poly_0['A, 'V] r, poly_1['A, 'V] r, poly_neg['A, 'V] r, poly_add['A, 'V] r, poly_mul['A, 'V] r)
  #|thm POWSER_RING = |- (∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (powser_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_powerseries r p ∧ SUBSET (poly_vars r p) s) p)) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_0 (powser_ring r s) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_1 (powser_ring r s) = poly_1['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_neg (powser_ring r s) = poly_neg['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_add (powser_ring r s) = poly_add['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_mul (powser_ring r s) = poly_mul['A, 'V] r)
  #|thm POLY_RING_SUBRING_OF_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, subring_of (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p ∧ SUBSET (poly_vars r p) s) p)) (powser_ring r s)
  #|thm POLY_RING_AS_SUBRING = |- ∀ r : ring('A), ∀ s : 'V -> bool, poly_ring r s = subring_generated (powser_ring r s) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p ∧ SUBSET (poly_vars r p) s) p))
  #|thm POLY_RING_AS_SUBRING_ALT = |- ∀ r : ring('A), ∀ s : 'V -> bool, poly_ring r s = subring_generated (powser_ring r s) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p) p))
  #|thm POLY_RING_AS_SUBRING_FINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, poly_ring r s = subring_generated (powser_ring r s) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (FINITE (GSPEC (λ `GEN%PVAR%2` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%2` (¬(p m = ring_0 r)) m))) p))
  #|thm POLY_CARRIER_SUBRING_OF_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, subring_of (ring_carrier (poly_ring r s)) (powser_ring r s)
  #|thm RING_MONOMORPHISM_POLY_POWSER = |- ∀ r : ring('?1), ∀ s : 'A -> bool, ring_monomorphism (poly_ring r s, powser_ring r s) (λ x : ('A -> num) -> '?1, x)
  #|thm POLY_RING = |- (∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (poly_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p ∧ SUBSET (poly_vars r p) s) p)) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_0 (poly_ring r s) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_1 (poly_ring r s) = poly_1['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_neg (poly_ring r s) = poly_neg['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_add (poly_ring r s) = poly_add['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_mul (poly_ring r s) = poly_mul['A, 'V] r)
  #|thm POLY_IN_POWSER_RING = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ==> IN p (ring_carrier (powser_ring r v))
  #|thm poly_pow = |- ∀ r : ring('A), poly_pow['A, 'V] r = ring_pow (powser_ring r UNIV['V])
  #|thm POLY_POW = |- (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, poly_pow r p 0 = poly_1['A, 'V] r) ∧ (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, poly_pow r p (SUC n) = poly_mul r p (poly_pow r p n))
  #|thm POLY_POW_ALT = |- ∀ r : ring('A), poly_pow['A, 'V] r = ring_pow (poly_ring r UNIV['V])
  #|thm RING_POWERSERIES_POW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_powerseries r p ==> ring_powerseries r (poly_pow r p n)
  #|thm RING_POLYNOMIAL_POW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> ring_polynomial r (poly_pow r p n)
  #|thm POLY_POW_1 = |- ∀ r : ring('A), ∀ n : num, poly_pow r (poly_1['A, 'V] r) n = poly_1['A, 'V] r
  #|thm POLY_POW_0 = |- ∀ r : ring('A), ∀ n : num, poly_pow r (poly_0['A, 'V] r) n = COND (n = 0) (poly_1['A, 'V] r) (poly_0['A, 'V] r)
  #|thm POLY_VARS_POW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_powerseries r p ==> SUBSET (poly_vars r (poly_pow r p n)) (poly_vars r p)
  #|thm POWSER_RING_CLAUSES = |- (∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (powser_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_powerseries r p ∧ SUBSET (poly_vars r p) s) p)) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_0 (powser_ring r s) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_1 (powser_ring r s) = poly_1['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_neg (powser_ring r s) = poly_neg['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_add (powser_ring r s) = poly_add['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_sub (powser_ring r s) = poly_sub['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_mul (powser_ring r s) = poly_mul['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_pow (powser_ring r s) = poly_pow['A, 'V] r)
  #|thm POWSER_CLAUSES = |- (∀ r : ring('A), GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_powerseries r p) p) = ring_carrier (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_0['A, 'V] r = ring_0 (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_1['A, 'V] r = ring_1 (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_neg['A, 'V] r = ring_neg (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_add['A, 'V] r = ring_add (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_sub['A, 'V] r = ring_sub (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_mul['A, 'V] r = ring_mul (powser_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_pow['A, 'V] r = ring_pow (powser_ring r UNIV['V]))
  #|thm POLY_RING_CLAUSES = |- (∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (poly_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p ∧ SUBSET (poly_vars r p) s) p)) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_0 (poly_ring r s) = poly_0['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_1 (poly_ring r s) = poly_1['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_neg (poly_ring r s) = poly_neg['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_add (poly_ring r s) = poly_add['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_sub (poly_ring r s) = poly_sub['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_mul (poly_ring r s) = poly_mul['A, 'V] r) ∧ (∀ r : ring('A), ∀ s : 'V -> bool, ring_pow (poly_ring r s) = poly_pow['A, 'V] r)
  #|thm POLY_CLAUSES = |- (∀ r : ring('A), GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (ring_polynomial r p) p) = ring_carrier (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_0['A, 'V] r = ring_0 (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_1['A, 'V] r = ring_1 (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_neg['A, 'V] r = ring_neg (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_add['A, 'V] r = ring_add (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_sub['A, 'V] r = ring_sub (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_mul['A, 'V] r = ring_mul (poly_ring r UNIV['V])) ∧ (∀ r : ring('A), poly_pow['A, 'V] r = ring_pow (poly_ring r UNIV['V]))
  #|thm POLY_SUBRING_GENERATED_CLAUSES = |- (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ring_0 (poly_ring (subring_generated r s) v) = ring_0 (poly_ring r v)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ring_1 (poly_ring (subring_generated r s) v) = ring_1 (poly_ring r v)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ring_neg (poly_ring (subring_generated r s) v) = ring_neg (poly_ring r v)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ring_add (poly_ring (subring_generated r s) v) = ring_add (poly_ring r v)) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ∀ p q : ('V -> num) -> 'A, (∀ m : 'V -> num, IN (p m) (ring_carrier (subring_generated r s))) ∧ (∀ m : 'V -> num, IN (q m) (ring_carrier (subring_generated r s))) ==> ring_mul (poly_ring (subring_generated r s) v) p q = ring_mul (poly_ring r v) p q) ∧ (∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ring_sub (poly_ring (subring_generated r s) v) = ring_sub (poly_ring r v))
  #|thm POLY_CONST_SUBRING_GENERATED = [a : '?1] |- ∀ r : ring('?1), ∀ s : '?1 -> bool, ∀ c : 'A, poly_const['?1, '?2] (subring_generated r s) a = poly_const['?1, '?2] r a
  #|thm POWSER_MONOMIAL_IN_CARRIER = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, IN p (ring_carrier (powser_ring r s)) ==> IN (p m) (ring_carrier r)
  #|thm POLY_MONOMIAL_IN_CARRIER = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, IN p (ring_carrier (poly_ring r s)) ==> IN (p m) (ring_carrier r)
  #|thm RING_POLYNOMIAL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p <=> IN p (ring_carrier (poly_ring r UNIV['V]))
  #|thm RING_POWERSERIES = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p <=> IN p (ring_carrier (powser_ring r UNIV['V]))
  #|thm IN_POLY_RING_CARRIER = [p : ('V -> num) -> 'A] |- ∀ r : ring('A), ∀ s : 'V -> bool, IN p (ring_carrier (poly_ring r s)) <=> ring_polynomial r p ∧ SUBSET (poly_vars r p) s
  #|thm RING_POLYNOMIAL_CARRIER_GEN = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, SUBSET (poly_vars r p) s ==> (ring_polynomial r p <=> IN p (ring_carrier (poly_ring r s)))
  #|thm RING_POLYNOMIAL_CARRIER = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p <=> IN p (ring_carrier (poly_ring r (poly_vars r p)))
  #|thm POLY_MONOMIALS_FINITE = [p : ('V -> num) -> 'A] |- ∀ r : ring('A), ∀ s : 'V -> bool, IN p (ring_carrier (poly_ring r s)) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) m))
  #|thm FINITE_POLY_VARS = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> FINITE (poly_vars r p)
  #|thm RING_CARRIER_POLY_RING_FINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (poly_ring r s) = INTER (ring_carrier (powser_ring r s)) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (FINITE (GSPEC (λ `GEN%PVAR%2` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%2` (¬(p m = ring_0 r)) m))) p))
  #|thm POWSER_RING_MONO = |- ∀ r : ring('A), ∀ s t : 'V -> bool, ∀ p : ('V -> num) -> 'A, SUBSET s t ∧ IN p (ring_carrier (powser_ring r s)) ==> IN p (ring_carrier (powser_ring r t))
  #|thm POLY_RING_MONO = |- ∀ r : ring('A), ∀ s t : 'V -> bool, ∀ p : ('V -> num) -> 'A, SUBSET s t ∧ IN p (ring_carrier (poly_ring r s)) ==> IN p (ring_carrier (poly_ring r t))
  #|thm POLY_RING_POLY_VARS = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r (poly_vars r p))) <=> ring_polynomial r p
  #|thm POLY_RING_IN_POLY_VARS = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ==> IN p (ring_carrier (poly_ring r (poly_vars r p)))
  #|thm POLY_RING_IN_FINITE_VARIABLES = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ==> (∃ w : 'V -> bool, FINITE w ∧ SUBSET w v ∧ IN p (ring_carrier (poly_ring r w)))
  #|thm IN_POLY_RING_SUBRING_GENERATED_FINITARY = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring (subring_generated r s) v)) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ IN p (ring_carrier (poly_ring (subring_generated r t) v)))
  #|thm POLY_VAR = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ i : 'V, IN (poly_var r i) (ring_carrier (poly_ring r s)) <=> trivial_ring r ∨ IN i s
  #|thm POLY_VAR_UNIV = |- ∀ r : ring('A), ∀ i : 'V, IN (poly_var r i) (ring_carrier (poly_ring r UNIV['V]))
  #|thm POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, IN (poly_const['A, 'V] r c) (ring_carrier (poly_ring r s)) <=> IN c (ring_carrier r)
  #|thm POWSER_VAR = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ i : 'V, IN (poly_var r i) (ring_carrier (powser_ring r s)) <=> trivial_ring r ∨ IN i s
  #|thm POWSER_VAR_UNIV = |- ∀ r : ring('A), ∀ i : 'V, IN (poly_var r i) (ring_carrier (powser_ring r UNIV['V]))
  #|thm POWSER_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, IN (poly_const['A, 'V] r c) (ring_carrier (powser_ring r s)) <=> IN c (ring_carrier r)
  #|thm POLY_CONST_NEG = |- ∀ r : ring('A), ∀ x : 'A, poly_const['A, 'V] r (ring_neg r x) = poly_neg r (poly_const['A, 'V] r x)
  #|thm POLY_CONST_ADD = |- ∀ r : ring('A), ∀ x y : 'A, poly_const['A, 'V] r (ring_add r x y) = poly_add r (poly_const['A, 'V] r x) (poly_const['A, 'V] r y)
  #|thm POLY_CONST_MUL = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> poly_const['A, 'V] r (ring_mul r x y) = poly_mul r (poly_const['A, 'V] r x) (poly_const['A, 'V] r y)
  #|thm RING_OF_NUM_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ n : num, ring_of_num (powser_ring r s) n = poly_const['A, 'V] r (ring_of_num r n)
  #|thm RING_OF_NUM_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ n : num, ring_of_num (poly_ring r s) n = poly_const['A, 'V] r (ring_of_num r n)
  #|thm POLY_CONST_OF_NUM = |- ∀ r : ring('A), ∀ n : num, poly_const['A, 'V] r (ring_of_num r n) = ring_of_num (poly_ring r UNIV['V]) n
  #|thm POLY_CONST_EQ = |- ∀ r : ring('A), ∀ x y : 'A, poly_const['A, 'V] r x = poly_const['A, 'V] r y <=> x = y
  #|thm POLY_CONST_EQ_0 = |- ∀ r : ring('A), ∀ x : 'A, poly_const['A, 'V] r x = poly_0['A, 'V] r <=> x = ring_0 r
  #|thm POLY_CONST_EQ_1 = |- ∀ r : ring('A), ∀ x : 'A, poly_const['A, 'V] r x = poly_1['A, 'V] r <=> x = ring_1 r
  #|thm POWSER_VAR_MUL_EQ_0 = |- (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_powerseries r p ==> (poly_mul r (poly_var r x) p = poly_0['A, 'V] r <=> p = poly_0['A, 'V] r)) ∧ (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_powerseries r p ==> (poly_mul r p (poly_var r x) = poly_0['A, 'V] r <=> p = poly_0['A, 'V] r))
  #|thm POWSER_VARPOW_MUL_EQ_0 = |- (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ∀ k : num, ring_powerseries r p ==> (poly_mul r (poly_pow r (poly_var r x) k) p = poly_0['A, 'V] r <=> p = poly_0['A, 'V] r)) ∧ (∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ∀ k : num, ring_powerseries r p ==> (poly_mul r p (poly_pow r (poly_var r x) k) = poly_0['A, 'V] r <=> p = poly_0['A, 'V] r))
  #|thm RING_HOMOMORPHISM_POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_homomorphism (r, poly_ring r s) (poly_const['A, 'V] r)
  #|thm RING_MONOMORPHISM_POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_monomorphism (r, poly_ring r s) (poly_const['A, 'V] r)
  #|thm RING_HOMOMORPHISM_POWSER_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_homomorphism (r, powser_ring r s) (poly_const['A, 'V] r)
  #|thm RING_MONOMORPHISM_POWSER_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_monomorphism (r, powser_ring r s) (poly_const['A, 'V] r)
  #|thm RING_HOMOMORPHISM_MONOMIAL_1 = |- ∀ r : ring('A), ∀ v : 'V -> bool, ring_homomorphism (poly_ring r v, r) (λ p : ('V -> num) -> 'A, p monomial_1['V])
  #|thm POWSER_SUM = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ f : 'K -> ('V -> num) -> 'A, ∀ k : 'K -> bool, FINITE k ∧ (∀ i : 'K, IN i k ==> IN (f i) (ring_carrier (powser_ring r s))) ==> ring_sum (powser_ring r s) k f = (λ m : 'V -> num, ring_sum r k (λ i : 'K, f i m))
  #|thm POLY_SUM = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ f : 'K -> ('V -> num) -> 'A, ∀ k : 'K -> bool, FINITE k ∧ (∀ i : 'K, IN i k ==> IN (f i) (ring_carrier (poly_ring r s))) ==> ring_sum (poly_ring r s) k f = (λ m : 'V -> num, ring_sum r k (λ i : 'K, f i m))
  #|thm POLY_RING_VAR_POW = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ i : 'V, ∀ k : num, ring_pow (poly_ring r s) (poly_var r i) k = (λ m : 'V -> num, COND (m = (λ j : 'V, COND (j = i) k 0)) (ring_1 r) (ring_0 r))
  #|thm POLY_RING_PRODUCT_VAR_POW = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ m : 'V -> num, ∀ k : 'V -> bool, FINITE k ∧ SUBSET k s ==> ring_product (poly_ring r s) k (λ i : 'V, ring_pow (poly_ring r s) (poly_var r i) (m i)) = (λ m' : 'V -> num, COND (m' = (λ i : 'V, COND (IN i k) (m i) 0)) (ring_1 r) (ring_0 r))
  #|thm POLY_RING_PRODUCT_VAR = |- ∀ r : ring('A), ∀ s k : 'V -> bool, FINITE k ∧ SUBSET k s ==> ring_product (poly_ring r s) k (poly_var['A, 'V] r) = (λ m : 'V -> num, COND (m = (λ i : 'V, COND (IN i k) 1 0)) (ring_1 r) (ring_0 r))
  #|thm POLY_RING_EXPAND = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> ring_sum (poly_ring r s) (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) m)) (λ m : 'V -> num, ring_mul (poly_ring r s) (poly_const['A, 'V] r (p m)) (ring_product (poly_ring r s) (monomial_vars m) (λ i : 'V, ring_pow (poly_ring r s) (poly_var r i) (m i)))) = p
  #|thm POLY_RING_INDUCT = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ P : (('V -> num) -> 'A) -> bool, (∀ c : 'A, IN c (ring_carrier r) ==> P (poly_const['A, 'V] r c)) ∧ (∀ i : 'V, IN i s ==> P (poly_var r i)) ∧ (∀ x y : ('V -> num) -> 'A, P x ∧ P y ==> P (ring_add (poly_ring r s) x y)) ∧ (∀ x y : ('V -> num) -> 'A, P x ∧ P y ==> P (ring_mul (poly_ring r s) x y)) ==> (∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> P p)
  #|thm POLY_RING_INDUCT_STRONG = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ P : (('V -> num) -> 'A) -> bool, (∀ c : 'A, IN c (ring_carrier r) ==> P (poly_const['A, 'V] r c)) ∧ (∀ i : 'V, IN i s ==> P (poly_var r i)) ∧ (∀ x y : ('V -> num) -> 'A, IN x (ring_carrier (poly_ring r s)) ∧ IN y (ring_carrier (poly_ring r s)) ∧ P x ∧ P y ==> P (ring_add (poly_ring r s) x y)) ∧ (∀ x y : ('V -> num) -> 'A, IN x (ring_carrier (poly_ring r s)) ∧ IN y (ring_carrier (poly_ring r s)) ∧ P x ∧ P y ==> P (ring_mul (poly_ring r s) x y)) ==> (∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> P p)
  #|thm POLY_RING_HOMOMORPHISM_UNIQUE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ f g : (('V -> num) -> 'A) -> 'B, ring_homomorphism (poly_ring r s, r') f ∧ ring_homomorphism (poly_ring r s, r') g ∧ (∀ c : 'A, IN c (ring_carrier r) ==> f (poly_const['A, 'V] r c) = g (poly_const['A, 'V] r c)) ∧ (∀ i : 'V, IN i s ==> f (poly_var r i) = g (poly_var r i)) ==> (∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> f p = g p)
  #|thm TRIVIAL_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, trivial_ring (powser_ring r s) <=> trivial_ring r
  #|thm TRIVIAL_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, trivial_ring (poly_ring r s) <=> trivial_ring r
  #|thm TRIVIAL_RING_POWSER_0 = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ∧ trivial_ring r ==> p = poly_0['A, 'V] r
  #|thm TRIVIAL_RING_POLY_0 = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ∧ trivial_ring r ==> p = poly_0['A, 'V] r
  #|thm RING_CARRIER_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (powser_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` ((∀ m : 'V -> num, IN (p m) (ring_carrier r)) ∧ (∀ m : 'V -> num, ¬monomial s m ==> p m = ring_0 r)) p)
  #|thm POWSER_MONOMIALS = [p : ('V -> num) -> 'A] |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ m : 'V -> num, IN p (ring_carrier (powser_ring r s)) ∧ ¬(p m = ring_0 r) ==> monomial s m
  #|thm RING_CARRIER_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_carrier (poly_ring r s) = GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` ((∀ m : 'V -> num, IN (p m) (ring_carrier r)) ∧ FINITE (GSPEC (λ `GEN%PVAR%2` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%2` (¬(p m = ring_0 r)) m)) ∧ (∀ m : 'V -> num, ¬monomial s m ==> p m = ring_0 r)) p)
  #|thm POLY_MONOMIALS = [p : ('V -> num) -> 'A] |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ m : 'V -> num, IN p (ring_carrier (poly_ring r s)) ∧ ¬(p m = ring_0 r) ==> monomial s m
  #|thm POLY_MONOMIALS_ALT = |- ∀ r : ring('A), ∀ t : 'V -> bool, ∀ q : ('V -> num) -> 'A, ∀ m : 'V -> num, IN q (ring_carrier (poly_ring r t)) ∧ ¬monomial t m ==> q m = ring_0 r
  #|thm POWSER_RING_EQ = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, IN p (ring_carrier (powser_ring r s)) ∧ IN q (ring_carrier (powser_ring r s)) ==> (p = q <=> (∀ m : 'V -> num, monomial s m ==> p m = q m))
  #|thm POWSER_RING_EQ_IMP = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, IN p (ring_carrier (powser_ring r s)) ∧ IN q (ring_carrier (powser_ring r s)) ∧ (∀ m : 'V -> num, monomial s m ==> p m = q m) ==> p = q
  #|thm POLY_RING_EQ = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ∧ IN q (ring_carrier (poly_ring r s)) ==> (p = q <=> (∀ m : 'V -> num, monomial s m ==> p m = q m))
  #|thm POLY_RING_EQ_IMP = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ∧ IN q (ring_carrier (poly_ring r s)) ∧ (∀ m : 'V -> num, monomial s m ==> p m = q m) ==> p = q
  #|thm poly_extend = |- ∀ r : ring('A), ∀ h : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ∀ r' : ring('B), ∀ x : 'V -> 'B, poly_extend (r, r') h x p = ring_sum r' (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) m)) (λ m : 'V -> num, ring_mul r' (h (p m)) (ring_product r' (monomial_vars m) (λ i : 'V, ring_pow r' (x i) (m i))))
  #|thm POLY_EXTEND_FROM_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ r' : ring('B), poly_extend['A, 'B, 'V] (subring_generated r s, r') = poly_extend['A, 'B, 'V] (r, r')
  #|thm POLY_EXTEND = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ∀ x : 'V -> 'B, IN (poly_extend (r, r') h x p) (ring_carrier r')
  #|thm POLY_EXTEND_SUPERSET = |- ∀ s : ('V -> num) -> bool, ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ∧ SUBSET (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (¬(p m = ring_0 r)) m)) s ==> poly_extend (r, r') h x p = ring_sum r' s (λ m : 'V -> num, ring_mul r' (h (p m)) (ring_product r' (monomial_vars m) (λ i : 'V, ring_pow r' (x i) (m i))))
  #|thm POLY_EXTEND_POLYNOMIAL = |- ∀ h : 'A -> 'B, ∀ r : ring('A), ∀ s : ring('B), ∀ v : 'V -> bool, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ∧ ring_homomorphism (r, s) h ==> poly_extend (r, s) h x p = ring_sum s (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial v m) m)) (λ m : 'V -> num, ring_mul s (h (p m)) (ring_product s (monomial_vars m) (λ i : 'V, ring_pow s (x i) (m i))))
  #|thm POLY_EXTEND_CONST = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ c : 'A, ring_homomorphism (r, r') h ∧ IN c (ring_carrier r) ==> poly_extend (r, r') h x (poly_const['A, 'V] r c) = h c
  #|thm POLY_EXTEND_0 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ==> poly_extend (r, r') h x (poly_0['A, 'V] r) = ring_0 r'
  #|thm POLY_EXTEND_1 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ==> poly_extend (r, r') h x (poly_1['A, 'V] r) = ring_1 r'
  #|thm POLY_EXTEND_VAR = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ i : 'V, ring_homomorphism (r, r') h ∧ IN (x i) (ring_carrier r') ==> poly_extend (r, r') h x (poly_var r i) = x i
  #|thm POLY_EXTEND_NEG = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, r') h ∧ ring_polynomial r p ==> poly_extend (r, r') h x (poly_neg r p) = ring_neg r' (poly_extend (r, r') h x p)
  #|thm POLY_EXTEND_ADD = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p1 p2 : ('V -> num) -> 'A, ring_homomorphism (r, r') h ∧ ring_polynomial r p1 ∧ ring_polynomial r p2 ==> poly_extend (r, r') h x (poly_add r p1 p2) = ring_add r' (poly_extend (r, r') h x p1) (poly_extend (r, r') h x p2)
  #|thm POLY_EXTEND_SUB = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p1 p2 : ('V -> num) -> 'A, ring_homomorphism (r, r') h ∧ ring_polynomial r p1 ∧ ring_polynomial r p2 ==> poly_extend (r, r') h x (poly_sub r p1 p2) = ring_sub r' (poly_extend (r, r') h x p1) (poly_extend (r, r') h x p2)
  #|thm POLY_EXTEND_MUL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p1 p2 : ('V -> num) -> 'A, ring_homomorphism (r, r') h ∧ ring_polynomial r p1 ∧ ring_polynomial r p2 ∧ (∀ i : 'V, IN i (UNION (poly_vars r p1) (poly_vars r p2)) ==> IN (x i) (ring_carrier r')) ==> poly_extend (r, r') h x (poly_mul r p1 p2) = ring_mul r' (poly_extend (r, r') h x p1) (poly_extend (r, r') h x p2)
  #|thm POLY_EXTEND_POW = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_homomorphism (r, r') h ∧ ring_polynomial r p ∧ (∀ i : 'V, IN i (poly_vars r p) ==> IN (x i) (ring_carrier r')) ==> poly_extend (r, r') h x (poly_pow r p n) = ring_pow r' (poly_extend (r, r') h x p) n
  #|thm RING_HOMOMORPHISM_POLY_EXTEND = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ∧ (∀ i : 'V, IN i s ==> IN (x i) (ring_carrier r')) ==> ring_homomorphism (poly_ring r s, r') (poly_extend (r, r') h x)
  #|thm POLY_EXTEND_RING_SUM = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ v : 'V -> bool, ∀ s : 'W -> bool, ∀ f : 'W -> ('V -> num) -> 'A, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ∧ (∀ i : 'V, IN i v ==> IN (x i) (ring_carrier r')) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r v))) ==> poly_extend (r, r') h x (ring_sum (poly_ring r v) s f) = ring_sum r' s (λ a : 'W, poly_extend (r, r') h x (f a))
  #|thm POLY_EXTEND_RING_PRODUCT = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ v : 'V -> bool, ∀ s : 'W -> bool, ∀ f : 'W -> ('V -> num) -> 'A, ∀ x : 'V -> 'B, ring_homomorphism (r, r') h ∧ (∀ i : 'V, IN i v ==> IN (x i) (ring_carrier r')) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r v))) ==> poly_extend (r, r') h x (ring_product (poly_ring r v) s f) = ring_product r' s (λ a : 'W, poly_extend (r, r') h x (f a))
  #|thm POLY_EXTEND_UNIQUE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ h : 'A -> 'B, ∀ x : 'V -> 'B, ∀ k : (('V -> num) -> 'A) -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, r') h ∧ ring_homomorphism (poly_ring r s, r') k ∧ (∀ a : 'A, IN a (ring_carrier r) ==> k (poly_const['A, 'V] r a) = h a) ∧ (∀ i : 'V, IN i s ==> k (poly_var r i) = x i) ∧ IN p (ring_carrier (poly_ring r s)) ==> poly_extend (r, r') h x p = k p
  #|thm POLY_EXTEND_EQ = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ h k : 'A -> 'B, ∀ x y : 'V -> 'B, ∀ p : ('V -> num) -> 'A, (∀ i : 'V, IN i s ==> IN (x i) (ring_carrier r')) ∧ (∀ a : 'A, IN a (ring_carrier r) ==> h a = k a) ∧ (∀ i : 'V, IN i s ==> x i = y i) ∧ IN p (ring_carrier (poly_ring r s)) ==> poly_extend (r, r') h x p = poly_extend (r, r') k y p
  #|thm POLY_EXTEND_ID = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ==> poly_extend (r, poly_ring r s) (poly_const['A, 'V] r) (poly_var['A, 'V] r) p = p
  #|thm POLY_EXTEND_COMPOSE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ r' : ring('B), ∀ t : 'W -> bool, ∀ r'' : ring('C), ∀ f : 'A -> 'B, ∀ g : 'B -> 'C, ∀ h : 'V -> 'W, ∀ k : 'W -> 'C, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, r') f ∧ ring_homomorphism (r', r'') g ∧ SUBSET (IMAGE h s) t ∧ SUBSET (IMAGE k t) (ring_carrier r'') ∧ IN p (ring_carrier (poly_ring r s)) ==> poly_extend (r', r'') g k (poly_extend (r, poly_ring r' t) (o (poly_const['B, 'W] r') f) (o (poly_var['B, 'W] r') h) p) = poly_extend (r, r'') (o g f) (o k h) p
  #|thm POLY_EXTEND_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ t : ring('C), ∀ h : 'A -> 'B, ∀ v : 'V -> bool, ∀ x : 'V -> 'B, ∀ f : 'B -> 'C, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) h ∧ ring_homomorphism (s, t) f ∧ SUBSET (IMAGE x v) (ring_carrier s) ∧ IN p (ring_carrier (poly_ring r v)) ==> f (poly_extend (r, s) h x p) = poly_extend (r, t) (o f h) (o f x) p
  #|thm POWSER_EXTEND_AT_0 = |- ∀ r : ring('A), ∀ s : ring('B), ∀ h : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) h ∧ ring_powerseries r p ==> poly_extend (r, s) h (λ x : 'V, ring_0 s) p = h (p monomial_1['V])
  #|thm POLY_EXTEND_AT_0 = |- ∀ r : ring('A), ∀ s : ring('B), ∀ v : 'V -> bool, ∀ h : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) h ∧ IN p (ring_carrier (poly_ring r v)) ==> poly_extend (r, s) h (λ x : 'V, ring_0 s) p = h (p monomial_1['V])
  #|thm RING_HOMOMORPHISM_POWSER_EXTEND_AT_0 = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ h : 'A -> 'B, ring_homomorphism (r, r') h ==> ring_homomorphism (powser_ring r s, r') (poly_extend (r, r') h (λ i : 'V, ring_0 r'))
  #|thm POLY_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'V -> bool, subring_generated (poly_ring r s) (UNION (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ c : 'A, SETSPEC `GEN%PVAR%1` (IN c (ring_carrier r)) (poly_const['A, 'V] r c))) (GSPEC (λ `GEN%PVAR%2` : ('V -> num) -> 'A, ∃ x : 'V, SETSPEC `GEN%PVAR%2` (IN x s) (poly_var r x)))) = poly_ring r s
  #|thm RING_HOMOMORPHISMS_EQ_FROM_POLY_RING = |- ∀ f g : (('V -> num) -> 'A) -> 'B, ∀ r : ring('A), ∀ v : 'V -> bool, ∀ r' : ring('B), ring_homomorphism (poly_ring r v, r') f ∧ ring_homomorphism (poly_ring r v, r') g ∧ (∀ c : 'A, IN c (ring_carrier r) ==> f (poly_const['A, 'V] r c) = g (poly_const['A, 'V] r c)) ∧ (∀ x : 'V, IN x v ==> f (poly_var r x) = g (poly_var r x)) ==> (∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ==> f p = g p)
  #|thm POLY_SUBRING_GENERATED_1 = |- ∀ r : ring('A), subring_generated (poly_ring r UNIV[`1`]) (INSERT (poly_var r one) (IMAGE (poly_const['A, `1`] r) (ring_carrier r))) = poly_ring r UNIV[`1`]
  #|thm IMAGE_POLY_EXTEND = |- ∀ f : 'A -> 'B, ∀ k : ring('A), ∀ l : ring('B), ∀ s : 'V -> bool, ∀ a : 'V -> 'B, ring_homomorphism (k, l) f ∧ (∀ i : 'V, IN i s ==> IN (a i) (ring_carrier l)) ==> IMAGE (poly_extend (k, l) f a) (ring_carrier (poly_ring k s)) = ring_carrier (subring_generated l (UNION (IMAGE a s) (IMAGE f (ring_carrier k))))
  #|thm IMAGE_POLY_EXTEND_1 = |- ∀ f : 'A -> 'B, ∀ k : ring('A), ∀ l : ring('B), ∀ a : 'B, ring_homomorphism (k, l) f ∧ IN a (ring_carrier l) ==> IMAGE (poly_extend (k, l) f (λ v : `1`, a)) (ring_carrier (poly_ring k UNIV[`1`])) = ring_carrier (subring_generated l (INSERT a (IMAGE f (ring_carrier k))))
  #|thm POLY_EXTEND_INTO_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'B -> bool, ∀ h : 'A -> 'B, ∀ v : 'V -> bool, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ∧ ring_homomorphism (r, subring_generated r' s) h ∧ (∀ i : 'V, IN i v ==> IN (x i) (ring_carrier (subring_generated r' s))) ==> poly_extend (r, subring_generated r' s) h x p = poly_extend (r, r') h x p
  #|thm RING_ISOMORPHISM_POWSER_RING_TRIVIAL = |- ∀ r : ring('A), ring_isomorphism (r, powser_ring r EMPTY['V]) (poly_const['A, 'V] r)
  #|thm RING_ISOMORPHISM_POLY_RING_TRIVIAL = |- ∀ r : ring('A), ring_isomorphism (r, poly_ring r EMPTY['V]) (poly_const['A, 'V] r)
  #|thm ISOMORPHIC_POWSER_RING_TRIVIAL = |- (∀ r : ring('A), isomorphic_ring (powser_ring r EMPTY['V]) r) ∧ (∀ r : ring('A), isomorphic_ring r (powser_ring r EMPTY['V]))
  #|thm ISOMORPHIC_POLY_RING_TRIVIAL = |- (∀ r : ring('A), isomorphic_ring (poly_ring r EMPTY['V]) r) ∧ (∀ r : ring('A), isomorphic_ring r (poly_ring r EMPTY['V]))
  #|thm RING_ISOMORPHISMS_POWSER_RINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ s' : 'W -> bool, ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ i : 'V -> 'W, ∀ j : 'W -> 'V, ring_isomorphisms (r, r') (f, g) ∧ (∀ x : 'V, IN x s ==> IN (i x) s' ∧ j (i x) = x) ∧ (∀ y : 'W, IN y s' ==> IN (j y) s ∧ i (j y) = y) ==> ring_isomorphisms (powser_ring r s, powser_ring r' s') (λ p : ('V -> num) -> 'A, λ m : 'W -> num, COND (SUBSET (monomial_vars m) s') (f (p (λ v : 'V, COND (IN v s) (m (i v)) 0))) (ring_0 r'), λ q : ('W -> num) -> 'B, λ m : 'V -> num, COND (SUBSET (monomial_vars m) s) (g (q (λ v : 'W, COND (IN v s') (m (j v)) 0))) (ring_0 r))
  #|thm ISOMORPHIC_POWSER_RINGS = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ r' : ring('B), ∀ s' : 'W -> bool, isomorphic_ring r r' ∧ `=_c` s s' ==> isomorphic_ring (powser_ring r s) (powser_ring r' s')
  #|thm RING_ISOMORPHISMS_POLY_RINGS = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ s : 'V -> bool, ∀ s' : 'W -> bool, ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ i : 'V -> 'W, ∀ j : 'W -> 'V, ring_isomorphisms (r, r') (f, g) ∧ (∀ x : 'V, IN x s ==> IN (i x) s' ∧ j (i x) = x) ∧ (∀ y : 'W, IN y s' ==> IN (j y) s ∧ i (j y) = y) ==> ring_isomorphisms (poly_ring r s, poly_ring r' s') (λ p : ('V -> num) -> 'A, λ m : 'W -> num, COND (SUBSET (monomial_vars m) s') (f (p (λ v : 'V, COND (IN v s) (m (i v)) 0))) (ring_0 r'), λ q : ('W -> num) -> 'B, λ m : 'V -> num, COND (SUBSET (monomial_vars m) s) (g (q (λ v : 'W, COND (IN v s') (m (j v)) 0))) (ring_0 r))
  #|thm ISOMORPHIC_POLY_RINGS = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ r' : ring('B), ∀ s' : 'W -> bool, isomorphic_ring r r' ∧ `=_c` s s' ==> isomorphic_ring (poly_ring r s) (poly_ring r' s')
  #|thm RING_ISOMORPHISMS_POWSER_POWSER_RING = |- ∀ r : ring('A), ∀ u v : 'V -> bool, DISJOINT u v ==> ring_isomorphisms (powser_ring (powser_ring r u) v, powser_ring r (UNION u v)) (λ p : ('V -> num) -> ('V -> num) -> 'A, λ m : 'V -> num, COND (monomial (UNION u v) m) (p (monomial_restrict v m) (monomial_restrict u m)) (ring_0 r), λ p : ('V -> num) -> 'A, λ m1 m2 : 'V -> num, COND (monomial v m1 ∧ monomial u m2) (p (monomial_mul m1 m2)) (ring_0 r))
  #|thm ISOMORPHIC_RING_POWSER_POWSER = |- ∀ r : ring('A), ∀ u v : 'V -> bool, DISJOINT u v ==> isomorphic_ring (powser_ring (powser_ring r u) v) (powser_ring r (UNION u v))
  #|thm ISOMORPHIC_RING_POWSER_POWSER_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ u : 'U -> bool, ∀ v : 'V -> bool, ∀ w : 'W -> bool, isomorphic_ring r r' ∧ `=_c` (`+_c` u v) w ==> isomorphic_ring (powser_ring (powser_ring r u) v) (powser_ring r' w)
  #|thm RING_CARRIER_POWSER_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> ring_carrier (powser_ring (subring_generated r s) v) = INTER (ring_carrier (powser_ring r v)) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))
  #|thm RING_CARRIER_POLY_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> ring_carrier (poly_ring (subring_generated r s) v) = INTER (ring_carrier (poly_ring r v)) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))
  #|thm RING_CARRIER_POWSER_SUBRING_GENERATED_MONO = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ v : 'V -> bool, SUBSET s t ==> SUBSET (ring_carrier (powser_ring (subring_generated r s) v)) (ring_carrier (powser_ring (subring_generated r t) v))
  #|thm RING_CARRIER_POLY_SUBRING_GENERATED_MONO = |- ∀ r : ring('A), ∀ s t : 'A -> bool, ∀ v : 'V -> bool, SUBSET s t ==> SUBSET (ring_carrier (poly_ring (subring_generated r s) v)) (ring_carrier (poly_ring (subring_generated r t) v))
  #|thm RING_CARRIER_POWSER_SUBRING_GENERATED_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, SUBSET (ring_carrier (powser_ring (subring_generated r s) v)) (ring_carrier (powser_ring r v))
  #|thm RING_CARRIER_POLY_SUBRING_GENERATED_SUBSET = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, SUBSET (ring_carrier (poly_ring (subring_generated r s) v)) (ring_carrier (poly_ring r v))
  #|thm SUBRING_POWSER_INTO_SUBRING = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> subring_of (INTER (ring_carrier (powser_ring r v)) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))) (powser_ring r v)
  #|thm SUBRING_POLY_INTO_SUBRING = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> subring_of (INTER (ring_carrier (poly_ring r v)) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))) (poly_ring r v)
  #|thm RING_ISOMORPHISMS_POWSER_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> ring_isomorphisms (powser_ring (subring_generated r s) v, subring_generated (powser_ring r v) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))) (I[('V -> num) -> 'A], I[('V -> num) -> 'A])
  #|thm ISOMORPHIC_RINGS_POWSER_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> isomorphic_ring (powser_ring (subring_generated r s) v) (subring_generated (powser_ring r v) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p)))
  #|thm RING_ISOMORPHISMS_POLY_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> ring_isomorphisms (poly_ring (subring_generated r s) v, subring_generated (poly_ring r v) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p))) (I[('V -> num) -> 'A], I[('V -> num) -> 'A])
  #|thm ISOMORPHIC_RINGS_POLY_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ v : 'V -> bool, subring_of s r ==> isomorphic_ring (poly_ring (subring_generated r s) v) (subring_generated (poly_ring r v) (GSPEC (λ `GEN%PVAR%1` : ('V -> num) -> 'A, ∃ p : ('V -> num) -> 'A, SETSPEC `GEN%PVAR%1` (∀ m : 'V -> num, IN (p m) s) p)))
  #|thm RING_ISOMORPHISMS_POLY_POLY_RING = |- ∀ r : ring('A), ∀ u v : 'V -> bool, DISJOINT u v ==> ring_isomorphisms (poly_ring (poly_ring r u) v, poly_ring r (UNION u v)) (λ p : ('V -> num) -> ('V -> num) -> 'A, λ m : 'V -> num, COND (monomial (UNION u v) m) (p (monomial_restrict v m) (monomial_restrict u m)) (ring_0 r), λ p : ('V -> num) -> 'A, λ m1 m2 : 'V -> num, COND (monomial v m1 ∧ monomial u m2) (p (monomial_mul m1 m2)) (ring_0 r))
  #|thm ISOMORPHIC_RING_POLY_POLY = |- ∀ r : ring('A), ∀ u v : 'V -> bool, DISJOINT u v ==> isomorphic_ring (poly_ring (poly_ring r u) v) (poly_ring r (UNION u v))
  #|thm ISOMORPHIC_RING_POLY_POLY_GEN = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ u : 'U -> bool, ∀ v : 'V -> bool, ∀ w : 'W -> bool, isomorphic_ring r r' ∧ `=_c` (`+_c` u v) w ==> isomorphic_ring (poly_ring (poly_ring r u) v) (poly_ring r' w)
  #|thm POLY_EXTEND_EXTEND = |- ∀ h : 'A -> 'B, ∀ r : ring('A), ∀ s : ring('B), ∀ u v : 'V -> bool, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r (UNION u v))) ∧ DISJOINT u v ∧ ring_homomorphism (r, s) h ==> poly_extend (poly_ring r u, s) (poly_extend (r, s) h x) x (λ m1 m2 : 'V -> num, COND (monomial v m1 ∧ monomial u m2) (p (monomial_mul m1 m2)) (ring_0 r)) = poly_extend (r, s) h x p
  #|thm poly_reindex = |- ∀ q : ('Y -> num) -> 'R, ∀ B : 'Y -> bool, ∀ A : 'X -> bool, ∀ f : 'X -> 'Y, ∀ r : ring('R), poly_reindex r q f A B = (λ m : 'X -> num, COND (SUBSET (monomial_vars m) A) (q (λ b : 'Y, COND (IN b B) (m (`@` (λ a : 'X, IN a A ∧ f a = b))) 0)) (ring_0 r))
  #|thm RING_ISOMORPHISMS_POWSER_REINDEX = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ t : 'W -> bool, ∀ i : 'V -> 'W, ∀ j : 'W -> 'V, (∀ x : 'V, IN x s ==> IN (i x) t ∧ j (i x) = x) ∧ (∀ y : 'W, IN y t ==> IN (j y) s ∧ i (j y) = y) ==> ring_isomorphisms (powser_ring r s, powser_ring r t) (λ p : ('V -> num) -> 'A, poly_reindex r p j t s, λ q : ('W -> num) -> 'A, poly_reindex r q i s t)
  #|thm RING_ISOMORPHISM_POWSER_REINDEX = |- ∀ r : ring('A), ∀ s : 'W -> bool, ∀ t : 'V -> bool, ∀ i : 'W -> 'V, BIJ i s t ==> ring_isomorphism (powser_ring r t, powser_ring r s) (λ q : ('V -> num) -> 'A, poly_reindex r q i s t)
  #|thm RING_ISOMORPHISMS_POLY_REINDEX = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ t : 'W -> bool, ∀ i : 'V -> 'W, ∀ j : 'W -> 'V, (∀ x : 'V, IN x s ==> IN (i x) t ∧ j (i x) = x) ∧ (∀ y : 'W, IN y t ==> IN (j y) s ∧ i (j y) = y) ==> ring_isomorphisms (poly_ring r s, poly_ring r t) (λ p : ('V -> num) -> 'A, poly_reindex r p j t s, λ q : ('W -> num) -> 'A, poly_reindex r q i s t)
  #|thm POLY_VARS_REINDEX = |- ∀ r : ring('R), ∀ A : 'X -> bool, ∀ B : 'Y -> bool, ∀ q : ('Y -> num) -> 'R, ∀ f : 'X -> 'Y, SUBSET (poly_vars r q) B ==> SUBSET (poly_vars r (poly_reindex r q f A B)) A
  #|thm RING_ISOMORPHISM_POLY_REINDEX = |- ∀ r : ring('A), ∀ s : 'W -> bool, ∀ t : 'V -> bool, ∀ i : 'W -> 'V, BIJ i s t ==> ring_isomorphism (poly_ring r t, poly_ring r s) (λ q : ('V -> num) -> 'A, poly_reindex r q i s t)
  #|thm POLY_REINDEX_CONST = |- ∀ r : ring('A), ∀ f : 'V -> 'W, ∀ s : 'V -> bool, ∀ t : 'W -> bool, ∀ a : 'A, BIJ f s t ==> poly_reindex r (poly_const['A, 'W] r a) f s t = poly_const['A, 'V] r a
  #|thm POLY_REINDEX_VAR = |- ∀ r : ring('A), ∀ f : 'V -> 'W, ∀ s : 'V -> bool, ∀ t : 'W -> bool, ∀ x : 'V, BIJ f s t ∧ IN x s ==> poly_reindex r (poly_var r (f x)) f s t = poly_var r x
  #|thm MONOMIALS_POLY_REINDEX = |- ∀ r : ring('R), ∀ A : 'X -> bool, ∀ B : 'Y -> bool, ∀ q : ('Y -> num) -> 'R, ∀ f : 'X -> 'Y, BIJ f A B ∧ SUBSET (poly_vars r q) B ==> GSPEC (λ `GEN%PVAR%1` : 'X -> num, ∃ m : 'X -> num, SETSPEC `GEN%PVAR%1` (¬(poly_reindex r q f A B m = ring_0 r)) m) = IMAGE (λ m : 'Y -> num, λ a : 'X, COND (IN a A) (m (f a)) 0) (GSPEC (λ `GEN%PVAR%2` : 'Y -> num, ∃ m : 'Y -> num, SETSPEC `GEN%PVAR%2` (¬(q m = ring_0 r)) m))
  #|thm POLY_EXTEND_REINDEX = |- ∀ h : 'R -> 'S, ∀ r : ring('R), ∀ s : ring('S), ∀ A : 'X -> bool, ∀ B : 'Y -> bool, ∀ q : ('Y -> num) -> 'R, ∀ f : 'X -> 'Y, ∀ c : 'Y -> 'S, BIJ f A B ∧ SUBSET (poly_vars r q) B ==> poly_extend (r, s) h (o c f) (poly_reindex r q f A B) = poly_extend (r, s) h c q
  #|thm RING_POWERSERIES_REINDEX = |- ∀ r : ring('R), ∀ A : 'X -> bool, ∀ B : 'Y -> bool, ∀ q : ('Y -> num) -> 'R, ∀ f : 'X -> 'Y, BIJ f A B ∧ ring_powerseries r q ==> ring_powerseries r (poly_reindex r q f A B)
  #|thm POLY_RING_HOMOMORPHISM_I = |- ∀ r : ring('A), ∀ t s : 'V -> bool, SUBSET t s ==> ring_homomorphism (poly_ring r t, poly_ring r s) I[('V -> num) -> 'A]
  #|thm POLY_CONST_DIVIDES_COEFFS = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r s)) ∧ (∀ m : 'V -> num, ring_divides r c (p m)) ==> ring_divides (poly_ring r s) (poly_const['A, 'V] r c) p
  #|thm POLY_CONST_DIVIDES_COEFFS_REV = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, ring_divides (poly_ring r s) (poly_const['A, 'V] r c) p ==> ring_divides r c (p m)
  #|thm POLY_CONST_DIVIDES_COEFFS_EQ = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, ∀ p : ('V -> num) -> 'A, ring_divides (poly_ring r s) (poly_const['A, 'V] r c) p <=> IN p (ring_carrier (poly_ring r s)) ∧ (∀ m : 'V -> num, ring_divides r c (p m))
  #|thm POLY_CONST_DIVIDES_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c d : 'A, ring_divides (poly_ring r s) (poly_const['A, 'V] r c) (poly_const['A, 'V] r d) <=> ring_divides r c d
  #|thm POSET_MONOMIAL_DIVIDES = |- poset monomial_divides['V]
  #|thm FLD_MONOMIAL_DIVIDES = |- fld monomial_divides['V] = UNIV['V -> num]
  #|thm COMPATIBLE_MONOMIAL_ORDER = |- ∀ `<<=` : ('V -> num) -> ('V -> num) -> bool, ∀ s : 'V -> bool, (∀ m : 'V -> num, monomial s m ==> `<<=` monomial_1['V] m) ∧ (∀ m n p : 'V -> num, monomial s m ∧ monomial s n ∧ monomial s p ∧ `<<=` n p ==> `<<=` (monomial_mul m n) (monomial_mul m p)) ==> (∀ m n : 'V -> num, monomial s m ∧ monomial s n ∧ monomial_divides m n ==> `<<=` m n)
  #|thm WQOSET_COMPATIBLE_MONOMIAL_ORDER = |- ∀ `<<=` : ('V -> num) -> ('V -> num) -> bool, ∀ s : 'V -> bool, FINITE s ∧ qoset `<<=` ∧ SUBSET (fld `<<=`) (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) ∧ (∀ m n : 'V -> num, monomial s m ∧ monomial s n ∧ monomial_divides m n ==> `<<=` m n) ==> wqoset `<<=`
  #|thm WF_COMPATIBLE_MONOMIAL_ORDER = |- ∀ `<<=` : ('V -> num) -> ('V -> num) -> bool, ∀ s : 'V -> bool, FINITE s ∧ qoset `<<=` ∧ SUBSET (fld `<<=`) (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) ∧ (∀ m n : 'V -> num, monomial s m ∧ monomial s n ∧ monomial_divides m n ==> `<<=` m n) ==> WF (strictly `<<=`)
  #|thm WOSET_COMPATIBLE_MONOMIAL_ORDER = |- ∀ `<<=` : ('V -> num) -> ('V -> num) -> bool, ∀ s : 'V -> bool, FINITE s ∧ toset `<<=` ∧ SUBSET (fld `<<=`) (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) ∧ (∀ m n : 'V -> num, monomial s m ∧ monomial s n ∧ monomial_divides m n ==> `<<=` m n) ==> woset `<<=`
  #|thm monomial_le = |- ∀ m1 m2 : 'V -> num, ∀ `<<=` : 'V -> 'V -> bool, monomial_le `<<=` m1 m2 <=> monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ∧ (∃ ma mb : 'V -> num, monomial UNIV['V] ma ∧ monomial UNIV['V] mb ∧ monomial_mul m1 ma = monomial_mul m2 mb ∧ (∀ i : 'V, IN i (monomial_vars mb) ==> (∃ j : 'V, IN j (monomial_vars ma) ∧ properly `<<=` i j)))
  #|thm monomial_lt = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, monomial_lt `<<=` m1 m2 <=> ¬(m1 = m2) ∧ monomial_le `<<=` m1 m2
  #|thm PROPERLY_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, properly (monomial_le `<<=`) = monomial_lt `<<=`
  #|thm MONOMIAL_LE_MONO = |- ∀ l l' : '?1 -> '?1 -> bool, (∀ x y : '?1, l x y ==> l' x y) ==> (∀ m n : '?1 -> num, monomial_le l m n ==> monomial_le l' m n)
  #|thm MONOMIAL_LT_MONO = |- ∀ l l' : '?1 -> '?1 -> bool, (∀ x y : '?1, l x y ==> l' x y) ==> (∀ m n : '?1 -> num, monomial_lt l m n ==> monomial_lt l' m n)
  #|thm MONOMIAL_LE_PROPERLY = |- ∀ `<<=` : 'V -> 'V -> bool, monomial_le (properly `<<=`) = monomial_le `<<=`
  #|thm MONOMIAL_LT_PROPERLY = |- ∀ `<<=` : 'V -> 'V -> bool, monomial_lt (properly `<<=`) = monomial_lt `<<=`
  #|thm MONOMIAL_LE_IMPROPERLY = |- ∀ `<<` : 'V -> 'V -> bool, monomial_le (λ x y : 'V, `<<` x y ∨ x = y) = monomial_le `<<`
  #|thm MONOMIAL_LT_IMPROPERLY = |- ∀ `<<` : 'V -> 'V -> bool, monomial_lt (λ x y : 'V, `<<` x y ∨ x = y) = monomial_lt `<<`
  #|thm MONOMIAL_LE_REFL = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m : 'V -> num, monomial_le `<<=` m m <=> monomial UNIV['V] m
  #|thm MONOMIAL_LT_REFL = |- ∀ `<<` : 'V -> 'V -> bool, ∀ m : 'V -> num, ¬monomial_lt `<<` m m
  #|thm MONOMIAL_LT_IMP_LE = |- ∀ `<<` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, monomial_lt `<<` m1 m2 ==> monomial_le `<<` m1 m2
  #|thm MONOMIAL_LE_LT = |- ∀ `<<` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, monomial_le `<<` m1 m2 <=> monomial_lt `<<` m1 m2 ∨ monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ∧ m1 = m2
  #|thm MONOMIAL_LE_TRANS = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 m3 : 'V -> num, monomial_le `<<=` m1 m2 ∧ monomial_le `<<=` m2 m3 ==> monomial_le `<<=` m1 m3
  #|thm QOSET_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, qoset (monomial_le `<<=`)
  #|thm FLD_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, fld (monomial_le `<<=`) = GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial UNIV['V] m) m)
  #|thm MONOMIAL_LE_LMUL = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m m1 m2 : 'V -> num, monomial_le `<<=` (monomial_mul m m1) (monomial_mul m m2) <=> monomial UNIV['V] m ∧ monomial_le `<<=` m1 m2
  #|thm MONOMIAL_LE_RMUL = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m m1 m2 : 'V -> num, monomial_le `<<=` (monomial_mul m1 m) (monomial_mul m2 m) <=> monomial UNIV['V] m ∧ monomial_le `<<=` m1 m2
  #|thm MONOMIAL_LT_LMUL = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m m1 m2 : 'V -> num, monomial_lt `<<=` (monomial_mul m m1) (monomial_mul m m2) <=> monomial UNIV['V] m ∧ monomial_lt `<<=` m1 m2
  #|thm MONOMIAL_LT_RMUL = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m m1 m2 : 'V -> num, monomial_lt `<<=` (monomial_mul m1 m) (monomial_mul m2 m) <=> monomial UNIV['V] m ∧ monomial_lt `<<=` m1 m2
  #|thm MONOMIAL_LE_MUL2 = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m1' m2 m2' : 'V -> num, monomial_le `<<=` m1 m1' ∧ monomial_le `<<=` m2 m2' ==> monomial_le `<<=` (monomial_mul m1 m2) (monomial_mul m1' m2')
  #|thm MONOMIAL_LE_DIVISOR = [`<<=` : 'V -> 'V -> bool] |- ∀ m d : 'V -> num, monomial UNIV['V] m ∧ monomial_divides d m ==> monomial_le `<<=` d m
  #|thm MONOMIAL_GE_1 = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m : 'V -> num, monomial_le `<<=` monomial_1['V] m <=> monomial UNIV['V] m
  #|thm MONOMIAL_LE_VARS = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ v w : 'V, `<<=` v w ==> monomial_le `<<=` (monomial_var v) (monomial_var w)
  #|thm MONOMIAL_LT_VARS = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ v w : 'V, properly `<<=` v w ==> monomial_lt `<<=` (monomial_var v) (monomial_var w)
  #|thm MONOMIAL_LE_POSET = |- ∀ `<<=` : 'V -> 'V -> bool, poset `<<=` ==> monomial_le `<<=` = (λ m1 m2 : 'V -> num, monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ∧ (∀ i : 'V, m2 i < m1 i ==> (∃ j : 'V, `<<=` i j ∧ m1 j < m2 j)))
  #|thm MONOMIAL_LE_ANTISYM = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, poset `<<=` ∧ monomial_le `<<=` m1 m2 ∧ monomial_le `<<=` m2 m1 ==> m1 = m2
  #|thm MONOMIAL_LET_ANTISYM = |- ∀ `<<=` : '?1 -> '?1 -> bool, ∀ m1 m2 : '?1 -> num, poset `<<=` ==> ¬(monomial_le `<<=` m1 m2 ∧ monomial_lt `<<=` m2 m1)
  #|thm MONOMIAL_LTE_ANTISYM = |- ∀ `<<=` : '?1 -> '?1 -> bool, ∀ m1 m2 : '?1 -> num, poset `<<=` ==> ¬(monomial_lt `<<=` m1 m2 ∧ monomial_le `<<=` m2 m1)
  #|thm MONOMIAL_LT_ANTISYM = |- ∀ `<<=` : '?1 -> '?1 -> bool, ∀ m1 m2 : '?1 -> num, poset `<<=` ==> ¬(monomial_lt `<<=` m1 m2 ∧ monomial_lt `<<=` m2 m1)
  #|thm MONOMIAL_LET_TRANS = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 m3 : 'V -> num, poset `<<=` ∧ monomial_le `<<=` m1 m2 ∧ monomial_lt `<<=` m2 m3 ==> monomial_lt `<<=` m1 m3
  #|thm MONOMIAL_LTE_TRANS = |- ∀ `<<=` : '?1 -> '?1 -> bool, ∀ m1 m2 m3 : '?1 -> num, poset `<<=` ∧ monomial_lt `<<=` m1 m2 ∧ monomial_le `<<=` m2 m3 ==> monomial_lt `<<=` m1 m3
  #|thm MONOMIAL_LT_TRANS = |- ∀ `<<=` : '?1 -> '?1 -> bool, ∀ m1 m2 m3 : '?1 -> num, poset `<<=` ∧ monomial_lt `<<=` m1 m2 ∧ monomial_lt `<<=` m2 m3 ==> monomial_lt `<<=` m1 m3
  #|thm MONOMIAL_LET_MUL2 = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m1' m2 m2' : 'V -> num, poset `<<=` ∧ monomial_le `<<=` m1 m1' ∧ monomial_lt `<<=` m2 m2' ==> monomial_lt `<<=` (monomial_mul m1 m2) (monomial_mul m1' m2')
  #|thm MONOMIAL_LTE_MUL2 = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m1' m2 m2' : 'V -> num, poset `<<=` ∧ monomial_lt `<<=` m1 m1' ∧ monomial_le `<<=` m2 m2' ==> monomial_lt `<<=` (monomial_mul m1 m2) (monomial_mul m1' m2')
  #|thm MONOMIAL_LT_MUL2 = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m1' m2 m2' : 'V -> num, poset `<<=` ∧ monomial_lt `<<=` m1 m1' ∧ monomial_lt `<<=` m2 m2' ==> monomial_lt `<<=` (monomial_mul m1 m2) (monomial_mul m1' m2')
  #|thm POSET_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, poset `<<=` ==> poset (monomial_le `<<=`)
  #|thm MONOMIAL_LE_VARS_EQ = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ v w : 'V, poset `<<=` ∧ fld `<<=` = UNIV['V] ==> (monomial_le `<<=` (monomial_var v) (monomial_var w) <=> `<<=` v w)
  #|thm MONOMIAL_LT_VARS_EQ = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ v w : 'V, poset `<<=` ==> (monomial_lt `<<=` (monomial_var v) (monomial_var w) <=> `<<=` v w ∧ ¬(v = w))
  #|thm MONOMIAL_LT_TOSET = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, toset `<<=` ∧ fld `<<=` = UNIV['V] ==> (monomial_lt `<<=` m1 m2 <=> monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ∧ (∃ i : 'V, m1 i < m2 i ∧ (∀ j : 'V, properly `<<=` i j ==> m1 j = m2 j)))
  #|thm MONOMIAL_LE_TOSET = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ m1 m2 : 'V -> num, toset `<<=` ∧ fld `<<=` = UNIV['V] ==> (monomial_le `<<=` m1 m2 <=> monomial UNIV['V] m1 ∧ monomial UNIV['V] m2 ∧ (m1 = m2 ∨ (∃ i : 'V, m1 i < m2 i ∧ (∀ j : 'V, properly `<<=` i j ==> m1 j = m2 j))))
  #|thm TOSET_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, toset `<<=` ∧ fld `<<=` = UNIV['V] ==> toset (monomial_le `<<=`)
  #|thm WF_MONOMIAL_LT = |- ∀ `<<` : 'V -> 'V -> bool, WF `<<` ==> WF (monomial_lt `<<`)
  #|thm WOSET_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, woset `<<=` ∧ fld `<<=` = UNIV['V] ==> woset (monomial_le `<<=`)
  #|thm EXISTS_FUN_FROM_1 = |- ∀ P : 'A -> (`1` -> 'A) -> bool, (∃ f : `1` -> 'A, P (f one) f) <=> (∃ z : 'A, P z (λ v : `1`, z))
  #|thm FORALL_FUN_FROM_1 = |- ∀ P : 'A -> (`1` -> 'A) -> bool, (∀ f : `1` -> 'A, P (f one) f) <=> (∀ z : 'A, P z (λ v : `1`, z))
  #|thm LAMBDA_1_EQ = [a : 'A, b : 'A] |- (λ v : `1`, a) = (λ v : `1`, b) <=> a = b
  #|thm FUN_ONE_NUM_EQ = |- ∀ f : `1` -> num, ∀ c : num, f = (λ v : `1`, c) <=> f one = c
  #|thm FUN_ONE_EQ_ONE = |- ∀ m : `1` -> num, m = (λ v : `1`, m one)
  #|thm FINITE_FUN_FROM_1 = |- ∀ P : (`1` -> num) -> bool, FINITE (GSPEC (λ `GEN%PVAR%1` : `1` -> num, ∃ m : `1` -> num, SETSPEC `GEN%PVAR%1` (P m) m)) <=> FINITE (GSPEC (λ `GEN%PVAR%2` : num, ∃ d : num, SETSPEC `GEN%PVAR%2` (P (λ v : `1`, d)) d))
  #|thm MONOMIAL_DIVISORS_1 = |- ∀ n : num, GSPEC (λ `GEN%PVAR%1` : prod(`1` -> num, `1` -> num), ∃ m1 m2 : `1` -> num, SETSPEC `GEN%PVAR%1` (monomial_mul m1 m2 = (λ v : `1`, n)) (m1, m2)) = IMAGE (λ i : num, (λ v : `1`, i, λ v : `1`, n - i)) (`..` 0 n)
  #|thm coeff = |- coeff['A] = (λ i : num, λ p : (`1` -> num) -> 'A, p (λ v : `1`, i))
  #|thm COEFF = |- ∀ i : num, ∀ p : (`1` -> num) -> 'A, coeff i p = p (λ v : `1`, i)
  #|thm COEFF_0 = |- ∀ p : (`1` -> num) -> 'A, coeff 0 p = p monomial_1[`1`]
  #|thm FUN_EQ_COEFF = |- ∀ p q : (`1` -> num) -> 'A, (∀ d : num, coeff d p = coeff d q) <=> p = q
  #|thm RING_POLYNOMIAL_POWERSERIES_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p <=> ring_powerseries r p ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ i : num, SETSPEC `GEN%PVAR%1` (¬(coeff i p = ring_0 r)) i))
  #|thm RING_POWERSERIES_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p <=> (∀ d : num, IN (coeff d p) (ring_carrier r))
  #|thm COEFF_IN_CARRIER = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, ring_powerseries r p ==> IN (coeff d p) (ring_carrier r)
  #|thm COEFF_IN_CARRIER_ALT = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, ring_polynomial r p ==> IN (coeff d p) (ring_carrier r)
  #|thm RING_POLYNOMIAL_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p <=> (∀ d : num, IN (coeff d p) (ring_carrier r)) ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (¬(coeff d p = ring_0 r)) d))
  #|thm COEFF_COMPOSE = |- ∀ h : 'A -> 'B, ∀ p : (`1` -> num) -> 'A, ∀ i : num, coeff i (o h p) = h (coeff i p)
  #|thm COEFF_POLY_CONST = |- ∀ r : ring('A), ∀ c : 'A, ∀ d : num, coeff d (poly_const['A, `1`] r c) = COND (d = 0) c (ring_0 r)
  #|thm COEFF_POLY_0 = |- ∀ r : ring('A), ∀ d : num, coeff d (poly_0['A, `1`] r) = ring_0 r
  #|thm COEFF_POLY_1 = |- ∀ r : ring('A), ∀ d : num, coeff d (poly_1['A, `1`] r) = COND (d = 0) (ring_1 r) (ring_0 r)
  #|thm COEFF_POLY_VAR = |- ∀ r : ring('?1), ∀ d : num, ∀ x : `1`, coeff d (poly_var r x) = COND (d = 1) (ring_1 r) (ring_0 r)
  #|thm COEFF_POLY_NEG = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_neg r p) = ring_neg r (coeff d p)
  #|thm COEFF_POLY_ADD = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_add r p q) = ring_add r (coeff d p) (coeff d q)
  #|thm COEFF_POLY_SUB = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_sub r p q) = ring_sub r (coeff d p) (coeff d q)
  #|thm COEFF_POLY_MUL_ALT = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_mul r p q) = ring_sum r (GSPEC (λ `GEN%PVAR%1` : prod(num, num), ∃ i j : num, SETSPEC `GEN%PVAR%1` (i + j = d) (i, j))) (GABS (λ f : prod(num, num) -> 'A, ∀ i j : num, GEQ (f (i, j)) (ring_mul r (coeff i p) (coeff j q))))
  #|thm COEFF_POLY_MUL = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_mul r p q) = ring_sum r (`..` 0 d) (λ a : num, ring_mul r (coeff a p) (coeff (d - a) q))
  #|thm COEFF_POLY_VARPOW = |- ∀ r : ring('A), ∀ x : `1`, ∀ k d : num, coeff d (poly_pow r (poly_var r x) k) = COND (d = k) (ring_1 r) (ring_0 r)
  #|thm COEFF_POLY_LMUL = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : (`1` -> num) -> 'A, ∀ d : num, IN c (ring_carrier r) ∧ ring_powerseries r p ==> coeff d (poly_mul r (poly_const['A, `1`] r c) p) = ring_mul r c (coeff d p)
  #|thm COEFF_POLY_RMUL = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : (`1` -> num) -> 'A, ∀ d : num, IN c (ring_carrier r) ∧ ring_powerseries r p ==> coeff d (poly_mul r p (poly_const['A, `1`] r c)) = ring_mul r (coeff d p) c
  #|thm COEFF_POLY_VAR_MUL = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : `1`, ∀ d : num, ring_powerseries r p ==> coeff d (poly_mul r (poly_var r x) p) = COND (d = 0) (ring_0 r) (coeff (d - 1) p)
  #|thm COEFF_POLY_MUL_VAR = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : `1`, ∀ d : num, ring_powerseries r p ==> coeff d (poly_mul r p (poly_var r x)) = COND (d = 0) (ring_0 r) (coeff (d - 1) p)
  #|thm COEFF_POLY_VARPOW_MUL = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : `1`, ∀ k d : num, ring_powerseries r p ==> coeff d (poly_mul r (poly_pow r (poly_var r x) k) p) = COND (d < k) (ring_0 r) (coeff (d - k) p)
  #|thm COEFF_POLY_MUL_VARPOW = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : `1`, ∀ k d : num, ring_powerseries r p ==> coeff d (poly_mul r p (poly_pow r (poly_var r x) k)) = COND (d < k) (ring_0 r) (coeff (d - k) p)
  #|thm POLY_MUL_UNIVARIATE = |- ∀ r : ring('R), ∀ p q : (`1` -> num) -> 'R, poly_mul r p q = (λ m : `1` -> num, ring_sum r (`..` 0 (m one)) (λ i : num, ring_mul r (coeff i p) (coeff (m one - i) q)))
  #|thm RING_POLYNOMIAL_SUBRING_COEFF = |- ∀ r : ring('A), ∀ G : 'A -> bool, ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ∧ (∀ d : num, IN (coeff d p) (ring_carrier (subring_generated r G))) ==> ring_polynomial (subring_generated r G) p
  #|thm FINITE_COEFF_SUPPORT = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> FINITE (GSPEC (λ `GEN%PVAR%1` : num, ∃ d : num, SETSPEC `GEN%PVAR%1` (¬(coeff d p = ring_0 r)) d))
  #|thm RING_POLYNOMIAL_COEFF_BOUND = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_powerseries r p ∧ (∀ d : num, ¬(coeff d p = ring_0 r) ==> d <= n) ==> ring_polynomial r p
  #|thm RING_POLYNOMIAL_COEFF_ZERO_FROM = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_powerseries r p ∧ (∀ d : num, n <= d ==> coeff d p = ring_0 r) ==> ring_polynomial r p
  #|thm poly_deg = |- ∀ p : ('V -> num) -> 'A, ∀ r : ring('A), poly_deg r p = minimal (λ d : num, ∀ m : 'V -> num, ¬(p m = ring_0 r) ==> monomial_deg m <= d)
  #|thm POLY_DEG_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ p : ('V -> num) -> 'A, poly_deg (subring_generated r s) p = poly_deg r p
  #|thm POLY_DEG_CONST = |- ∀ r : ring('A), ∀ c : 'A, poly_deg r (poly_const['A, 'V] r c) = 0
  #|thm POLY_DEG_0 = |- ∀ r : ring('A), poly_deg r (poly_0['A, 'V] r) = 0
  #|thm POLY_DEG_1 = |- ∀ r : ring('A), poly_deg r (poly_1['A, 'V] r) = 0
  #|thm POLY_DEG_LE_EQ = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (poly_deg r p <= n <=> (∀ m : 'V -> num, ¬(p m = ring_0 r) ==> monomial_deg m <= n))
  #|thm POLY_DEG_LE = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ∧ (∀ m : 'V -> num, ¬(p m = ring_0 r) ==> monomial_deg m <= n) ==> poly_deg r p <= n
  #|thm MONOMIAL_DEG_LE_POLY_DEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, ring_polynomial r p ∧ ¬(p m = ring_0 r) ==> monomial_deg m <= poly_deg r p
  #|thm POLY_DEG_GE_EQ = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (n <= poly_deg r p <=> n = 0 ∨ (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ n <= monomial_deg m))
  #|thm POLY_DEG_GE = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ m : 'V -> num, ∀ n : num, ring_polynomial r p ∧ ¬(p m = ring_0 r) ∧ n <= monomial_deg m ==> n <= poly_deg r p
  #|thm COEFF_ABOVE_DEG = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, ring_polynomial r p ∧ poly_deg r p < d ==> coeff d p = ring_0 r
  #|thm POLY_DEG_MONOMIAL_EXISTS = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ∧ ¬(p = poly_0['A, 'V] r) ==> (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ monomial_deg m = poly_deg r p)
  #|thm POLY_TOP_MONOMIAL_LE = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, toset `<<=` ∧ fld `<<=` = UNIV['V] ∧ ring_polynomial r p ∧ ¬(p = poly_0['A, 'V] r) ==> (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ monomial_deg m = poly_deg r p ∧ (∀ m' : 'V -> num, ¬(p m' = ring_0 r) ∧ monomial_deg m' = poly_deg r p ==> monomial_le `<<=` m' m))
  #|thm POLY_TOP_MONOMIAL_LT = |- ∀ `<<=` : 'V -> 'V -> bool, ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, toset `<<=` ∧ fld `<<=` = UNIV['V] ∧ ring_polynomial r p ∧ ¬(p = poly_0['A, 'V] r) ==> (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ monomial_deg m = poly_deg r p ∧ (∀ m' : 'V -> num, ¬(p m' = ring_0 r) ∧ monomial_deg m' = poly_deg r p ∧ ¬(m' = m) ==> monomial_lt `<<=` m' m))
  #|thm POLY_DEG_EQ_0_ALT = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> (poly_deg r p = 0 <=> p = poly_const['A, 'V] r (p monomial_1['V]))
  #|thm POLY_DEG_EQ_0 = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> (poly_deg r p = 0 <=> (∃ c : 'A, IN c (ring_carrier r) ∧ p = poly_const['A, 'V] r c))
  #|thm POLY_DEG_EQ = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (poly_deg r p = n <=> (∀ m : 'V -> num, ¬(p m = ring_0 r) ==> monomial_deg m <= n) ∧ (n = 0 ∨ (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ monomial_deg m = n)))
  #|thm POLY_DEG_UNIQUE = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ∧ (∀ m : 'V -> num, ¬(p m = ring_0 r) ==> monomial_deg m <= n) ∧ (n = 0 ∨ (∃ m : 'V -> num, ¬(p m = ring_0 r) ∧ monomial_deg m = n)) ==> poly_deg r p = n
  #|thm POLY_DEG_VAR = [v : 'V] |- ∀ r : ring('A), poly_deg r (poly_var r v) = COND (ring_1 r = ring_0 r) 0 1
  #|thm COEFF_NONZERO_LE_DEG = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, ring_polynomial r p ∧ ¬(coeff d p = ring_0 r) ==> d <= poly_deg r p
  #|thm COEFF_NONZERO_LE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n d : num, ring_polynomial r p ∧ poly_deg r p <= n ∧ ¬(coeff d p = ring_0 r) ==> d <= n
  #|thm POLY_DEG_LE_COEFF_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (poly_deg r p <= n <=> (∀ d : num, ¬(coeff d p = ring_0 r) ==> d <= n))
  #|thm POLY_DEG_LE_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_powerseries r p ∧ (∀ d : num, ¬(coeff d p = ring_0 r) ==> d <= n) ==> poly_deg r p <= n
  #|thm POLY_DEG_GE_COEFF_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (n <= poly_deg r p <=> n = 0 ∨ (∃ d : num, ¬(coeff d p = ring_0 r) ∧ n <= d))
  #|thm POLY_DEG_GE_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d n : num, ring_polynomial r p ∧ ¬(coeff d p = ring_0 r) ∧ n <= d ==> n <= poly_deg r p
  #|thm POLY_DEG_EQ_COEFF_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> (poly_deg r p = n <=> (∀ d : num, ¬(coeff d p = ring_0 r) ==> d <= n) ∧ (n = 0 ∨ ¬(coeff n p = ring_0 r)))
  #|thm POLY_DEG_EQ_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_powerseries r p ∧ (∀ d : num, ¬(coeff d p = ring_0 r) ==> d <= n) ∧ ¬(coeff n p = ring_0 r) ==> poly_deg r p = n
  #|thm POLY_DEG_EQ_FROM_LE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ∧ poly_deg r p <= n ∧ ¬(coeff n p = ring_0 r) ==> poly_deg r p = n
  #|thm COEFF_POWSER_SUM = |- ∀ r : ring('A), ∀ p : 'K -> (`1` -> num) -> 'A, ∀ d : num, ∀ s : 'K -> bool, FINITE s ∧ (∀ x : 'K, IN x s ==> ring_powerseries r (p x)) ==> coeff d (ring_sum (powser_ring r UNIV[`1`]) s p) = ring_sum r s (λ x : 'K, coeff d (p x))
  #|thm COEFF_POLY_SUM = |- ∀ r : ring('A), ∀ p : 'K -> (`1` -> num) -> 'A, ∀ d : num, ∀ s : 'K -> bool, FINITE s ∧ (∀ x : 'K, IN x s ==> ring_polynomial r (p x)) ==> coeff d (ring_sum (poly_ring r UNIV[`1`]) s p) = ring_sum r s (λ x : 'K, coeff d (p x))
  #|thm POLY_DEG_NEG = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_polynomial r p ==> poly_deg r (poly_neg r p) = poly_deg r p
  #|thm POLY_DEG_ADD_LE = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_deg r (poly_add r p q) <= MAX (poly_deg r p) (poly_deg r q)
  #|thm POLY_DEG_SUB_LE = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_deg r (poly_sub r p q) <= MAX (poly_deg r p) (poly_deg r q)
  #|thm POLY_DEG_ADD = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ ¬(poly_deg r p = poly_deg r q) ==> poly_deg r (poly_add r p q) = MAX (poly_deg r p) (poly_deg r q)
  #|thm POLY_DEG_SUB = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ ¬(poly_deg r p = poly_deg r q) ==> poly_deg r (poly_sub r p q) = MAX (poly_deg r p) (poly_deg r q)
  #|thm POLY_DEG_MUL_LE = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_deg r (poly_mul r p q) <= poly_deg r p + poly_deg r q
  #|thm POLY_DEG_POW_LE = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_polynomial r p ==> poly_deg r (poly_pow r p n) <= n * poly_deg r p
  #|thm POLY_DEG_MUL = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ring_polynomial r q ∧ (p = poly_0['A, 'V] r <=> q = poly_0['A, 'V] r) ==> poly_deg r (poly_mul r p q) = poly_deg r p + poly_deg r q
  #|thm POLY_DEG_CMUL = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ IN c (ring_carrier r) ∧ ¬(c = ring_0 r) ∧ ring_polynomial r p ==> poly_deg r (poly_mul r (poly_const['A, `1`] r c) p) = poly_deg r p
  #|thm POLY_MUL_LEADING_COEFF = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> coeff (poly_deg r p + poly_deg r q) (poly_mul r p q) = ring_mul r (coeff (poly_deg r p) p) (coeff (poly_deg r q) q)
  #|thm POLY_DEG_MUL_UNIVARIATE = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ ¬(ring_mul r (coeff (poly_deg r p) p) (coeff (poly_deg r q) q) = ring_0 r) ==> poly_deg r (poly_mul r p q) = poly_deg r p + poly_deg r q
  #|thm POLY_DEG_VAR_MUL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_polynomial r p ==> poly_deg r (poly_mul r (poly_var r x) p) = COND (p = poly_0['A, 'V] r) 0 (poly_deg r p + 1)
  #|thm POLY_DEG_MUL_VAR = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ring_polynomial r p ==> poly_deg r (poly_mul r p (poly_var r x)) = COND (p = poly_0['A, 'V] r) 0 (poly_deg r p + 1)
  #|thm POLY_DEG_VARPOW_MUL = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ∀ k : num, ring_polynomial r p ==> poly_deg r (poly_mul r (poly_pow r (poly_var r x) k) p) = COND (p = poly_0['A, 'V] r) 0 (poly_deg r p + k)
  #|thm POLY_DEG_MUL_VARPOW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V, ∀ k : num, ring_polynomial r p ==> poly_deg r (poly_mul r p (poly_pow r (poly_var r x) k)) = COND (p = poly_0['A, 'V] r) 0 (poly_deg r p + k)
  #|thm INTEGRAL_DOMAIN_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, integral_domain (poly_ring r s) <=> integral_domain r
  #|thm POLY_DEG_POW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, integral_domain r ∧ ring_polynomial r p ==> poly_deg r (poly_pow r p n) = n * poly_deg r p
  #|thm POLY_DEG_DIVIDES_LE = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ p q : ('V -> num) -> 'A, integral_domain r ∧ ring_divides (poly_ring r v) p q ∧ ¬(q = poly_0['A, 'V] r) ==> poly_deg r p <= poly_deg r q
  #|thm POLY_DEG_RING_ADD_LE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, ∀ n : num, IN p (ring_carrier (poly_ring r s)) ∧ IN q (ring_carrier (poly_ring r s)) ∧ poly_deg r p <= n ∧ poly_deg r q <= n ==> poly_deg r (ring_add (poly_ring r s) p q) <= n
  #|thm POLY_DEG_RING_SUB_LE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p q : ('V -> num) -> 'A, ∀ n : num, IN p (ring_carrier (poly_ring r s)) ∧ IN q (ring_carrier (poly_ring r s)) ∧ poly_deg r p <= n ∧ poly_deg r q <= n ==> poly_deg r (ring_sub (poly_ring r s) p q) <= n
  #|thm POLY_DEG_RING_SUM_LE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ f : 'K -> ('V -> num) -> 'A, ∀ k : 'K -> bool, ∀ n : num, FINITE k ∧ (∀ i : 'K, IN i k ==> IN (f i) (ring_carrier (poly_ring r s)) ∧ poly_deg r (f i) <= n) ==> poly_deg r (ring_sum (poly_ring r s) k f) <= n
  #|thm POLY_DEG_VAR_POW = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ i : 'V, ∀ k : num, poly_deg r (ring_pow (poly_ring r s) (poly_var r i) k) = COND (ring_1 r = ring_0 r) 0 k
  #|thm POLY_POLY_DEG_EQ_0 = |- ∀ r : ring('A), ∀ u v : 'V -> bool, ∀ p : ('V -> num) -> 'A, DISJOINT u v ∧ IN p (ring_carrier (poly_ring r (UNION u v))) ==> (poly_deg (poly_ring r u) (λ m1 m2 : 'V -> num, COND (monomial v m1 ∧ monomial u m2) (p (monomial_mul m1 m2)) (ring_0 r)) = 0 <=> SUBSET (poly_vars r p) u)
  #|thm POLY_VARS_MUL_EQ = |- ∀ r : ring('A), ∀ p1 p2 : ('V -> num) -> 'A, integral_domain r ∧ ring_polynomial r p1 ∧ ring_polynomial r p2 ∧ (p1 = poly_0['A, 'V] r <=> p2 = poly_0['A, 'V] r) ==> poly_vars r (poly_mul r p1 p2) = UNION (poly_vars r p1) (poly_vars r p2)
  #|thm POLY_VARS_POW_EQ = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ n : num, integral_domain r ∧ ring_polynomial r p ==> poly_vars r (poly_pow r p n) = COND (n = 0) EMPTY['V] (poly_vars r p)
  #|thm CARD_EQ_MONOMIALS_FINITE = |- ∀ s : 'V -> bool, FINITE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) UNIV[num]
  #|thm CARD_EQ_MONOMIALS_INFINITE = |- ∀ s : 'V -> bool, INFINITE s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) s
  #|thm CARD_EQ_MONOMIALS_COUNTABLE = |- ∀ s : 'V -> bool, COUNTABLE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'V -> num, ∃ m : 'V -> num, SETSPEC `GEN%PVAR%1` (monomial s m) m)) UNIV[num]
  #|thm CARD_EQ_POWSER_RING_COUNTABLE = |- ∀ r : ring('A), ∀ s : 'V -> bool, COUNTABLE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (ring_carrier (powser_ring r s)) (`^_c` (ring_carrier r) UNIV[num])
  #|thm CARD_EQ_POWSER_RING_FINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, FINITE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (ring_carrier (powser_ring r s)) (`^_c` (ring_carrier r) UNIV[num])
  #|thm CARD_EQ_POWSER_RING_INFINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, INFINITE s ==> `=_c` (ring_carrier (powser_ring r s)) (`^_c` (ring_carrier r) s)
  #|thm CARD_EQ_POLY_RING_COUNTABLE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ¬trivial_ring r ∧ COUNTABLE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (ring_carrier (poly_ring r s)) (`*_c` (ring_carrier r) UNIV[num])
  #|thm CARD_EQ_POLY_RING_FINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ¬trivial_ring r ∧ FINITE s ∧ ¬(s = EMPTY['V]) ==> `=_c` (ring_carrier (poly_ring r s)) (`*_c` (ring_carrier r) UNIV[num])
  #|thm CARD_EQ_POLY_RING_INFINITE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ¬trivial_ring r ∧ INFINITE s ==> `=_c` (ring_carrier (poly_ring r s)) (`*_c` (ring_carrier r) s)
  #|thm poly_evaluate = |- ∀ r : ring('A), ∀ x : 'V -> 'A, ∀ p : ('V -> num) -> 'A, poly_evaluate r p x = poly_extend (r, r) I['A] x p
  #|thm POLY_EVALUATE = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V -> 'A, IN (poly_evaluate r p x) (ring_carrier r)
  #|thm POLY_EVALUATE_0 = |- ∀ r : ring('A), ∀ x : 'V -> 'A, poly_evaluate r (poly_0['A, 'V] r) x = ring_0 r
  #|thm POLY_EVALUATE_1 = |- ∀ r : ring('A), ∀ x : 'V -> 'A, poly_evaluate r (poly_1['A, 'V] r) x = ring_1 r
  #|thm POLY_EVALUATE_VAR = |- ∀ r : ring('A), ∀ i : 'V, ∀ x : 'V -> 'A, IN (x i) (ring_carrier r) ==> poly_evaluate r (poly_var r i) x = x i
  #|thm POLY_EVALUATE_CONST = |- ∀ r : ring('A), ∀ a : 'A, ∀ x : 'V -> 'A, IN a (ring_carrier r) ==> poly_evaluate r (poly_const['A, 'V] r a) x = a
  #|thm POLY_EVALUATE_ADD = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ∀ x : 'V -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_evaluate r (poly_add r p q) x = ring_add r (poly_evaluate r p x) (poly_evaluate r q x)
  #|thm POLY_EVALUATE_SUB = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ∀ x : 'V -> 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_evaluate r (poly_sub r p q) x = ring_sub r (poly_evaluate r p x) (poly_evaluate r q x)
  #|thm POLY_EVALUATE_MUL = |- ∀ r : ring('A), ∀ p q : ('V -> num) -> 'A, ∀ x : 'V -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ (∀ i : 'V, IN i (UNION (poly_vars r p) (poly_vars r q)) ==> IN (x i) (ring_carrier r)) ==> poly_evaluate r (poly_mul r p q) x = ring_mul r (poly_evaluate r p x) (poly_evaluate r q x)
  #|thm POLY_EVALUATE_POW = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ∀ x : 'V -> 'A, ∀ n : num, ring_polynomial r p ∧ (∀ i : 'V, IN i (poly_vars r p) ==> IN (x i) (ring_carrier r)) ==> poly_evaluate r (poly_pow r p n) x = ring_pow r (poly_evaluate r p x) n
  #|thm POLY_EVALUATE_RING_SUM = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ s : 'W -> bool, ∀ f : 'W -> ('V -> num) -> 'A, ∀ x : 'V -> 'A, (∀ i : 'V, IN i v ==> IN (x i) (ring_carrier r)) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r v))) ==> poly_evaluate r (ring_sum (poly_ring r v) s f) x = ring_sum r s (λ a : 'W, poly_evaluate r (f a) x)
  #|thm POLY_EVALUATE_RING_PRODUCT = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ s : 'W -> bool, ∀ f : 'W -> ('V -> num) -> 'A, ∀ x : 'V -> 'A, (∀ i : 'V, IN i v ==> IN (x i) (ring_carrier r)) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r v))) ==> poly_evaluate r (ring_product (poly_ring r v) s f) x = ring_product r s (λ a : 'W, poly_evaluate r (f a) x)
  #|thm RING_HOMOMORPHISM_POLY_EVALUATE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ x : 'V -> 'A, SUBSET (IMAGE x s) (ring_carrier r) ==> ring_homomorphism (poly_ring r s, r) (λ p : ('V -> num) -> 'A, poly_evaluate r p x)
  #|thm RING_EPIMORPHISM_POLY_EVALUATE = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ x : 'V -> 'A, SUBSET (IMAGE x s) (ring_carrier r) ==> ring_epimorphism (poly_ring r s, r) (λ p : ('V -> num) -> 'A, poly_evaluate r p x)
  #|thm POLY_EVALUATE_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ x : 'V -> 'A, ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ∧ SUBSET (IMAGE x v) (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r v)) ==> f (poly_evaluate r p x) = poly_evaluate s (o f p) (o f x)
  #|thm POLY_EXTEND_EVALUATE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ x : 'V -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ==> poly_extend (r, s) f x p = poly_evaluate s (o f p) x
  #|thm POLY_EVALUATE_EQ = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ∀ x y : 'V -> 'A, (∀ i : 'V, IN i s ==> IN (x i) (ring_carrier r)) ∧ (∀ i : 'V, IN i s ==> x i = y i) ∧ IN p (ring_carrier (poly_ring r s)) ==> poly_evaluate r p x = poly_evaluate r p y
  #|thm POWSER_EVALUATE_AT_0 = |- ∀ r : ring('A), ∀ p : ('V -> num) -> 'A, ring_powerseries r p ==> poly_evaluate r p (λ x : 'V, ring_0 r) = p monomial_1['V]
  #|thm POLY_EVALUATE_AT_0 = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ p : ('V -> num) -> 'A, IN p (ring_carrier (poly_ring r v)) ==> poly_evaluate r p (λ x : 'V, ring_0 r) = p monomial_1['V]
  #|thm RING_HOMOMORPHISM_POWSER_EVALUATE_AT_0 = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_homomorphism (powser_ring r s, r) (λ p : ('V -> num) -> 'A, poly_evaluate r p (λ i : 'V, ring_0 r))
  #|thm RING_EPIMORPHISM_POWSER_EVALUATE_AT_0 = |- ∀ r : ring('A), ∀ s : 'V -> bool, ring_epimorphism (powser_ring r s, r) (λ p : ('V -> num) -> 'A, poly_evaluate r p (λ i : 'V, ring_0 r))
  #|thm POLY_EVALUATE_REINDEX = |- ∀ r : ring('R), ∀ A : 'X -> bool, ∀ B : 'Y -> bool, ∀ q : ('Y -> num) -> 'R, ∀ f : 'X -> 'Y, ∀ c : 'Y -> 'R, BIJ f A B ∧ SUBSET (poly_vars r q) B ==> poly_evaluate r (poly_reindex r q f A B) (o c f) = poly_evaluate r q c
  #|thm poly_eval = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : 'A, poly_eval r p x = poly_evaluate r p (λ v : `1`, x)
  #|thm POLY_EVAL = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : 'A, IN (poly_eval r p x) (ring_carrier r)
  #|thm POLY_EVAL_0 = |- ∀ r : ring('A), ∀ x : 'A, poly_eval r (poly_0['A, `1`] r) x = ring_0 r
  #|thm POLY_EVAL_1 = |- ∀ r : ring('A), ∀ x : 'A, poly_eval r (poly_1['A, `1`] r) x = ring_1 r
  #|thm POLY_EVAL_VAR = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> poly_eval r (poly_var r one) x = x
  #|thm POLY_EVAL_CONST = |- ∀ r : ring('A), ∀ a x : 'A, IN a (ring_carrier r) ==> poly_eval r (poly_const['A, `1`] r a) x = a
  #|thm POLY_EVAL_ADD = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ x : 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_eval r (poly_add r p q) x = ring_add r (poly_eval r p x) (poly_eval r q x)
  #|thm POLY_EVAL_SUB = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ x : 'A, ring_polynomial r p ∧ ring_polynomial r q ==> poly_eval r (poly_sub r p q) x = ring_sub r (poly_eval r p x) (poly_eval r q x)
  #|thm POLY_EVAL_MUL = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ∀ x : 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ IN x (ring_carrier r) ==> poly_eval r (poly_mul r p q) x = ring_mul r (poly_eval r p x) (poly_eval r q x)
  #|thm POLY_EVAL_POW = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ∀ x : 'A, ring_polynomial r p ∧ IN x (ring_carrier r) ==> poly_eval r (poly_pow r p n) x = ring_pow r (poly_eval r p x) n
  #|thm POLY_EVAL_RING_SUM = |- ∀ r : ring('A), ∀ s : 'W -> bool, ∀ f : 'W -> (`1` -> num) -> 'A, ∀ x : 'A, IN x (ring_carrier r) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r UNIV[`1`]))) ==> poly_eval r (ring_sum (poly_ring r UNIV[`1`]) s f) x = ring_sum r s (λ a : 'W, poly_eval r (f a) x)
  #|thm POLY_EVAL_RING_PRODUCT = |- ∀ r : ring('A), ∀ s : 'W -> bool, ∀ f : 'W -> (`1` -> num) -> 'A, ∀ x : 'A, IN x (ring_carrier r) ∧ FINITE s ∧ (∀ a : 'W, IN a s ==> IN (f a) (ring_carrier (poly_ring r UNIV[`1`]))) ==> poly_eval r (ring_product (poly_ring r UNIV[`1`]) s f) x = ring_product r s (λ a : 'W, poly_eval r (f a) x)
  #|thm RING_HOMOMORPHISM_POLY_EVAL = |- ∀ r : ring('A), ∀ s : `1` -> bool, ∀ x : 'A, IN x (ring_carrier r) ==> ring_homomorphism (poly_ring r s, r) (λ p : (`1` -> num) -> 'A, poly_eval r p x)
  #|thm RING_EPIMORPHISM_POLY_EVAL = |- ∀ r : ring('A), ∀ s : `1` -> bool, ∀ x : 'A, IN x (ring_carrier r) ==> ring_epimorphism (poly_ring r s, r) (λ p : (`1` -> num) -> 'A, poly_eval r p x)
  #|thm POLY_EVAL_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ x : 'A, ∀ f : 'A -> 'B, ∀ p : (`1` -> num) -> 'A, ring_homomorphism (r, s) f ∧ IN x (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> f (poly_eval r p x) = poly_eval s (o f p) (f x)
  #|thm POLY_EXTEND_UNIVARIATE = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ h : 'A -> 'B, ∀ x : `1` -> 'B, ∀ p : (`1` -> num) -> 'A, ring_homomorphism (r, r') h ∧ IN (x one) (ring_carrier r') ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> poly_extend (r, r') h x p = ring_sum r' (`..` 0 (poly_deg r p)) (λ i : num, ring_mul r' (h (coeff i p)) (ring_pow r' (x one) i))
  #|thm POLY_EVAL_EXPAND = |- ∀ r : ring('A), ∀ x : 'A, ∀ p : (`1` -> num) -> 'A, IN x (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> poly_eval r p x = ring_sum r (`..` 0 (poly_deg r p)) (λ i : num, ring_mul r (coeff i p) (ring_pow r x i))
  #|thm POLY_EXPAND = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> p = ring_sum (poly_ring r UNIV[`1`]) (`..` 0 (poly_deg r p)) (λ i : num, ring_mul (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r (coeff i p)) (ring_pow (poly_ring r UNIV[`1`]) (poly_var r one) i))
  #|thm POWSER_EVAL_AT_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p ==> poly_eval r p (ring_0 r) = coeff 0 p
  #|thm POLY_EVAL_AT_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> poly_eval r p (ring_0 r) = coeff 0 p
  #|thm RING_HOMOMORPHISM_POWSER_EVAL_AT_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_homomorphism (powser_ring r s, r) (λ p : (`1` -> num) -> 'A, poly_eval r p (ring_0 r))
  #|thm RING_EPIMORPHISM_POWSER_EVAL_AT_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_epimorphism (powser_ring r s, r) (λ p : (`1` -> num) -> 'A, poly_eval r p (ring_0 r))
  #|thm POWSER_RING_HOMOMORPHISM_COEFF_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_homomorphism (powser_ring r s, r) (coeff['A] 0)
  #|thm POLY_RING_HOMOMORPHISM_COEFF_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_homomorphism (poly_ring r s, r) (coeff['A] 0)
  #|thm POWSER_RING_EPIMORPHISM_COEFF_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_epimorphism (powser_ring r s, r) (coeff['A] 0)
  #|thm POLY_RING_EPIMORPHISM_COEFF_0 = |- ∀ r : ring('A), ∀ s : `1` -> bool, ring_epimorphism (poly_ring r s, r) (coeff['A] 0)
  #|thm POLY_EVAL_COEFF = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : 'A, ∀ n : num, ring_polynomial r p ∧ IN x (ring_carrier r) ∧ poly_deg r p <= n ==> poly_eval r p x = ring_sum r (`..` 0 n) (λ d : num, ring_mul r (coeff d p) (ring_pow r x d))
  #|thm IMAGE_POLY_EVAL = |- ∀ l : ring('A), ∀ k : 'A -> bool, ∀ a : 'A, subring_of k l ∧ IN a (ring_carrier l) ==> IMAGE (λ p : (`1` -> num) -> 'A, poly_eval l p a) (ring_carrier (poly_ring (subring_generated l k) UNIV[`1`])) = ring_carrier (subring_generated l (INSERT a k))
  #|thm POLY_VAR_DIVIDES_UNIVARIATE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_divides (poly_ring r UNIV[`1`]) (poly_var r one) p <=> ring_polynomial r p ∧ coeff 0 p = ring_0 r
  #|thm RING_POWERSERIES_COMPOSE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ∧ ring_powerseries r p ==> ring_powerseries s (o f p)
  #|thm IN_RING_POWERSERIES_CARRIER_COMPOSE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ v : 'V -> bool, ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ∧ IN p (ring_carrier (powser_ring r v)) ==> IN (o f p) (ring_carrier (powser_ring s v))
  #|thm RING_POLYNOMIAL_COMPOSE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ∧ ring_polynomial r p ==> ring_polynomial s (o f p)
  #|thm IN_RING_POLYNOMIAL_CARRIER_COMPOSE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : '?1 -> bool, ∀ p : ('?1 -> num) -> 'A, ring_homomorphism (r, s) f ∧ IN p (ring_carrier (poly_ring r v)) ==> IN (o f p) (ring_carrier (poly_ring s v))
  #|thm POLY_DEG_HOMOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, s) f ∧ ring_polynomial r p ==> poly_deg s (o f p) <= poly_deg r p
  #|thm POLY_DEG_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_monomorphism (r, s) f ∧ ring_polynomial r p ==> poly_deg s (o f p) = poly_deg r p
  #|thm POLY_EQ_0_MONOMORPHIC_IMAGE = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_monomorphism (r, s) f ∧ ring_polynomial r p ==> (o f p = poly_0['B, 'V] s <=> p = poly_0['A, 'V] r)
  #|thm RING_HOMOMORPHISM_POWSER_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_homomorphism (r, s) f ==> ring_homomorphism (powser_ring r v, powser_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_HOMOMORPHISM_POLY_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_homomorphism (r, s) f ==> ring_homomorphism (poly_ring r v, poly_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_MONOMORPHISM_POWSER_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_monomorphism (r, s) f ==> ring_monomorphism (powser_ring r v, powser_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_MONOMORPHISM_POLY_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_monomorphism (r, s) f ==> ring_monomorphism (poly_ring r v, poly_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_EPIMORPHISM_POWSER_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_epimorphism (r, s) f ==> ring_epimorphism (powser_ring r v, powser_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_EPIMORPHISM_POLY_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_epimorphism (r, s) f ==> ring_epimorphism (poly_ring r v, poly_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_ISOMORPHISM_POWSER_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_isomorphism (r, s) f ==> ring_isomorphism (powser_ring r v, powser_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm RING_ISOMORPHISM_POLY_RINGS = |- ∀ r : ring('A), ∀ s : ring('B), ∀ f : 'A -> 'B, ∀ v : 'V -> bool, ring_isomorphism (r, s) f ==> ring_isomorphism (poly_ring r v, poly_ring s v) (λ p : ('V -> num) -> 'A, o f p)
  #|thm POLY_COMPOSE_HOMOMORPHISM_VAR = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ i : 'V, ring_homomorphism (r, r') f ==> o f (poly_var r i) = poly_var r' i
  #|thm POLY_COMPOSE_HOMOMORPHISM_CONST = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ c : 'A, ring_homomorphism (r, r') f ∧ IN c (ring_carrier r) ==> o f (poly_const['A, 'V] r c) = poly_const['B, 'V] r' (f c)
  #|thm POLY_COMPOSE_HOMOMORPHISM_NEG = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ring_homomorphism (r, r') f ∧ ring_powerseries r p ==> o f (poly_neg r p) = poly_neg r' (o f p)
  #|thm POLY_COMPOSE_HOMOMORPHISM_MUL = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ p q : ('V -> num) -> 'A, ring_homomorphism (r, r') f ∧ ring_powerseries r p ∧ ring_powerseries r q ==> o f (poly_mul r p q) = poly_mul r' (o f p) (o f q)
  #|thm POLY_COMPOSE_HOMOMORPHISM_SUB = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ p q : ('V -> num) -> 'A, ring_homomorphism (r, r') f ∧ ring_powerseries r p ∧ ring_powerseries r q ==> o f (poly_sub r p q) = poly_sub r' (o f p) (o f q)
  #|thm POLY_COMPOSE_HOMOMORPHISM_ADD = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ p q : ('V -> num) -> 'A, ring_homomorphism (r, r') f ∧ ring_powerseries r p ∧ ring_powerseries r q ==> o f (poly_add r p q) = poly_add r' (o f p) (o f q)
  #|thm POLY_COMPOSE_HOMOMORPHISM_POW = |- ∀ r : ring('A), ∀ r' : ring('B), ∀ f : 'A -> 'B, ∀ p : ('V -> num) -> 'A, ∀ n : num, ring_homomorphism (r, r') f ∧ ring_powerseries r p ==> o f (poly_pow r p n) = poly_pow r' (o f p) n
  #|thm INTEGRAL_DOMAIN_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, integral_domain (powser_ring r s) <=> integral_domain r
  #|thm RING_UNIT_POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ c : 'A, ring_unit (poly_ring r s) (poly_const['A, 'V] r c) <=> ring_unit r c
  #|thm RING_UNIT_POLY_DOMAIN = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, integral_domain r ==> (ring_unit (poly_ring r s) p <=> (∃ c : 'A, ring_unit r c ∧ p = poly_const['A, 'V] r c))
  #|thm RING_NILPOTENT_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ring_nilpotent (poly_ring r s) p <=> IN p (ring_carrier (poly_ring r s)) ∧ (∀ m : 'V -> num, ring_nilpotent r (p m))
  #|thm RING_UNIT_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ring_unit (poly_ring r s) p <=> IN p (ring_carrier (poly_ring r s)) ∧ ring_unit r (p monomial_1['V]) ∧ (∀ m : 'V -> num, ¬(m = monomial_1['V]) ==> ring_nilpotent r (p m))
  #|thm RING_UNIT_POLY_RING_1 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_unit (poly_ring r UNIV[`1`]) p <=> IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_unit r (coeff 0 p) ∧ (∀ i : num, 0 < i ==> ring_nilpotent r (coeff i p))
  #|thm RING_UNIT_POLY_VAR = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ x : 'V, ring_unit (poly_ring r v) (poly_var r x) <=> trivial_ring r
  #|thm FIELD_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, field (poly_ring r s) <=> field r ∧ s = EMPTY['V]
  #|thm POLY_DEG_UNIT = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, integral_domain r ∧ ring_unit (poly_ring r s) p ==> poly_deg r p = 0
  #|thm POLY_DEG_EQ_0_UNIT = |- ∀ f : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, field f ∧ ring_polynomial f p ==> (poly_deg f p = 0 <=> ring_unit (poly_ring f s) p ∨ p = ring_0 (poly_ring f s))
  #|thm IRREDUCIBLE_IMP_POLY_DEG_NZ = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ ring_irreducible (poly_ring k UNIV[`1`]) p ==> ¬(poly_deg k p = 0)
  #|thm POLY_DEG_1_IMP_IRREDUCIBLE = |- ∀ f : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, field f ∧ IN p (ring_carrier (poly_ring f s)) ∧ poly_deg f p = 1 ==> ring_irreducible (poly_ring f s) p
  #|thm RING_UNIT_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : ('V -> num) -> 'A, ring_unit (powser_ring r s) p <=> IN p (ring_carrier (powser_ring r s)) ∧ ring_unit r (p monomial_1['V])
  #|thm LOCAL_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, local_ring r ==> local_ring (powser_ring r s)
  #|thm RING_PRIME_POLY_VAR_UNIVARIATE = |- ∀ r : ring('A), ring_prime (poly_ring r UNIV[`1`]) (poly_var r one) <=> integral_domain r
  #|thm RING_PRIME_POLY_VAR = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ x : 'V, ring_prime (poly_ring r v) (poly_var r x) <=> integral_domain r ∧ IN x v
  #|thm RING_IRREDUCIBLE_POLY_VAR = |- ∀ r : ring('A), ∀ v : 'V -> bool, ∀ x : 'V, integral_domain r ∧ IN x v ==> ring_irreducible (poly_ring r v) (poly_var r x)
  #|thm RING_PRIME_POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : 'A, ring_prime (poly_ring r s) (poly_const['A, 'V] r p) <=> ring_prime r p
  #|thm RING_IRREDUCIBLE_POLY_CONST = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ p : 'A, integral_domain r ==> (ring_irreducible (poly_ring r s) (poly_const['A, 'V] r p) <=> ring_irreducible r p)
  #|thm POLY_DEG_X_MINUS_A = |- ∀ r : ring('A), ∀ a : 'A, ¬trivial_ring r ∧ IN a (ring_carrier r) ==> poly_deg r (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) = 1
  #|thm POLY_X_MINUS_A_NONZERO = |- ∀ r : ring('A), ∀ a : 'A, ¬trivial_ring r ∧ IN a (ring_carrier r) ==> ¬(poly_sub r (poly_var r one) (poly_const['A, `1`] r a) = poly_0['A, `1`] r)
  #|thm POLY_X_MINUS_A_IN_CARRIER = |- ∀ r : ring('A), ∀ a : 'A, IN a (ring_carrier r) ==> IN (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) (ring_carrier (poly_ring r UNIV[`1`]))
  #|thm POLY_DIVIDES_X_MINUS_A = |- ∀ r : ring('A), ∀ a : 'A, ∀ p : (`1` -> num) -> 'A, IN a (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> ring_divides (poly_ring r UNIV[`1`]) (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) (poly_sub r p (poly_const['A, `1`] r (poly_eval r p a)))
  #|thm POLY_DIVIDES_X_MINUS_ROOT = |- ∀ r : ring('A), ∀ a : 'A, ∀ p : (`1` -> num) -> 'A, IN a (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ poly_eval r p a = ring_0 r ==> ring_divides (poly_ring r UNIV[`1`]) (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) p
  #|thm POLY_DIVIDES_X_MINUS_ROOT_EQ = |- ∀ r : ring('A), ∀ a : 'A, ∀ p : (`1` -> num) -> 'A, IN a (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> (ring_divides (poly_ring r UNIV[`1`]) (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) p <=> poly_eval r p a = ring_0 r)
  #|thm POLY_DEG_MUL_X_MINUS_A = |- ∀ r : ring('A), ∀ a : 'A, ∀ q : (`1` -> num) -> 'A, integral_domain r ∧ IN a (ring_carrier r) ∧ IN q (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(q = poly_0['A, `1`] r) ==> poly_deg r (poly_mul r (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) q) = poly_deg r q + 1
  #|thm POLY_ROOT_BOUND = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(p = ring_0 (poly_ring r UNIV[`1`])) ==> FINITE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ poly_eval r p x = ring_0 r) x)) ∧ CARD (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (IN x (ring_carrier r) ∧ poly_eval r p x = ring_0 r) x)) <= poly_deg r p
  #|thm INFINITE_INTEGRAL_DOMAIN_POLY_EVAL_ALL_ZERO = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ INFINITE (ring_carrier r) ∧ IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ (∀ x : 'A, IN x (ring_carrier r) ==> poly_eval r p x = ring_0 r) ==> p = ring_0 (poly_ring r UNIV[`1`])
  #|thm POLY_TOP_NONZERO = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(p = ring_0 (poly_ring r UNIV[`1`])) ==> ¬(coeff (poly_deg r p) p = ring_0 r)
  #|thm POLY_TOP_TAIL = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(p = ring_0 (poly_ring r UNIV[`1`])) ==> (∃ q : (`1` -> num) -> 'A, IN q (ring_carrier (poly_ring r UNIV[`1`])) ∧ (poly_deg r q < poly_deg r p ∨ q = ring_0 (poly_ring r UNIV[`1`])) ∧ ring_add (poly_ring r UNIV[`1`]) (ring_mul (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r (coeff (poly_deg r p) p)) (ring_pow (poly_ring r UNIV[`1`]) (poly_var r one) (poly_deg r p))) q = p)
  #|thm POLY_TOP_EQ_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> (coeff (poly_deg r p) p = ring_0 r <=> p = poly_0['A, `1`] r)
  #|thm POLY_DEG_LT_FROM_LE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ∧ (p = poly_0['A, `1`] r ==> 0 < n) ∧ poly_deg r p <= n ∧ coeff n p = ring_0 r ==> poly_deg r p < n
  #|thm POLY_DEG_DIVIDES_LE_UNIVARIATE = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_regular r (coeff (poly_deg r p) p) ∧ ring_divides (poly_ring r UNIV[`1`]) p q ∧ ¬(q = poly_0['A, `1`] r) ==> poly_deg r p <= poly_deg r q
  #|thm POLY_DIVISION_GEN = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_unit r (coeff (poly_deg r d) d) ==> (∃ q t : (`1` -> num) -> 'A, IN q (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN t (ring_carrier (poly_ring r UNIV[`1`])) ∧ (poly_deg r t < poly_deg r d ∨ t = ring_0 (poly_ring r UNIV[`1`])) ∧ ring_add (poly_ring r UNIV[`1`]) (ring_mul (poly_ring r UNIV[`1`]) q d) t = p)
  #|thm POLY_DIVISION = |- ∀ f : ring('A), ∀ p d : (`1` -> num) -> 'A, field f ∧ IN p (ring_carrier (poly_ring f UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring f UNIV[`1`])) ∧ ¬(d = ring_0 (poly_ring f UNIV[`1`])) ==> (∃ q t : (`1` -> num) -> 'A, IN q (ring_carrier (poly_ring f UNIV[`1`])) ∧ IN t (ring_carrier (poly_ring f UNIV[`1`])) ∧ (poly_deg f t < poly_deg f d ∨ t = ring_0 (poly_ring f UNIV[`1`])) ∧ ring_add (poly_ring f UNIV[`1`]) (ring_mul (poly_ring f UNIV[`1`]) q d) t = p)
  #|thm EUCLIDEAN_POLY_RING = |- ∀ f : ring('A), field f ==> euclidean_ring (poly_ring f UNIV[`1`])
  #|thm PID_POLY_RING = |- ∀ f : ring('A), field f ==> PID (poly_ring f UNIV[`1`])
  #|thm POLY_DEG_1_ROOT = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ IN p (ring_carrier (poly_ring k UNIV[`1`])) ∧ poly_deg k p = 1 ==> (∃ x : 'A, IN x (ring_carrier k) ∧ poly_eval k p x = ring_0 k)
  #|thm poly_div = |- ∀ d p : (`1` -> num) -> 'A, ∀ r : ring('A), poly_div r p d = COND (ring_unit r (coeff (poly_deg r d) d)) (`@` (λ q : (`1` -> num) -> 'A, IN q (ring_carrier (poly_ring r UNIV[`1`])) ∧ (∃ t : (`1` -> num) -> 'A, IN t (ring_carrier (poly_ring r UNIV[`1`])) ∧ (poly_deg r t < poly_deg r d ∨ t = ring_0 (poly_ring r UNIV[`1`])) ∧ ring_add (poly_ring r UNIV[`1`]) (ring_mul (poly_ring r UNIV[`1`]) q d) t = p))) (ring_0 (poly_ring r UNIV[`1`]))
  #|thm poly_rem = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, poly_rem r p d = ring_sub (poly_ring r UNIV[`1`]) p (ring_mul (poly_ring r UNIV[`1`]) (poly_div r p d) d)
  #|thm POLY_DIV_REM = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_unit r (coeff (poly_deg r d) d) ==> IN (poly_div r p d) (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN (poly_rem r p d) (ring_carrier (poly_ring r UNIV[`1`])) ∧ (poly_deg r (poly_rem r p d) < poly_deg r d ∨ poly_rem r p d = ring_0 (poly_ring r UNIV[`1`])) ∧ ring_add (poly_ring r UNIV[`1`]) (ring_mul (poly_ring r UNIV[`1`]) (poly_div r p d) d) (poly_rem r p d) = p
  #|thm POLY_DIV = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ==> IN (poly_div r p d) (ring_carrier (poly_ring r UNIV[`1`]))
  #|thm RING_POLYNOMIAL_DIV = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r d ==> ring_polynomial r (poly_div r p d)
  #|thm POLY_REM = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ==> IN (poly_rem r p d) (ring_carrier (poly_ring r UNIV[`1`]))
  #|thm RING_POLYNOMIAL_REM = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r d ==> ring_polynomial r (poly_rem r p d)
  #|thm POLY_DIV_REM_SIMP = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ==> ring_add (poly_ring r UNIV[`1`]) (ring_mul (poly_ring r UNIV[`1`]) (poly_div r p d) d) (poly_rem r p d) = p
  #|thm POLY_DEG_REM = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_unit r (coeff (poly_deg r d) d) ==> poly_deg r (poly_rem r p d) < poly_deg r d ∨ poly_rem r p d = ring_0 (poly_ring r UNIV[`1`])
  #|thm POLY_DEG_REM_ALT = |- ∀ k : ring('A), ∀ p d : (`1` -> num) -> 'A, field k ∧ IN p (ring_carrier (poly_ring k UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring k UNIV[`1`])) ∧ ¬(d = ring_0 (poly_ring k UNIV[`1`])) ==> poly_deg k (poly_rem k p d) < poly_deg k d ∨ poly_rem k p d = ring_0 (poly_ring k UNIV[`1`])
  #|thm POLY_DIVIDES_REM = |- ∀ r : ring('A), ∀ p d : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN d (ring_carrier (poly_ring r UNIV[`1`])) ==> ring_divides (poly_ring r UNIV[`1`]) d (ring_sub (poly_ring r UNIV[`1`]) p (poly_rem r p d))
  #|thm POLY_REM_UNIQUE = |- ∀ r : ring('A), ∀ p q t : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN q (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN t (ring_carrier (poly_ring r UNIV[`1`])) ==> (poly_rem r p q = t <=> COND (ring_unit r (coeff (poly_deg r q) q)) ((poly_deg r t < poly_deg r q ∨ t = ring_0 (poly_ring r UNIV[`1`])) ∧ ring_divides (poly_ring r UNIV[`1`]) q (ring_sub (poly_ring r UNIV[`1`]) p t)) (p = t))
  #|thm NOETHERIAN_POLY_RING_1 = |- ∀ r : ring('A), noetherian_ring (poly_ring r UNIV[`1`]) <=> noetherian_ring r
  #|thm NOETHERIAN_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, noetherian_ring (poly_ring r s) <=> noetherian_ring r ∧ (FINITE s ∨ trivial_ring r)
  #|thm KAPLANSKY_LEMMA = |- ∀ r : ring('A), ∀ j : ((`1` -> num) -> 'A) -> bool, prime_ideal (powser_ring r UNIV[`1`]) j ==> (finitely_generated_ideal (powser_ring r UNIV[`1`]) j <=> finitely_generated_ideal r (IMAGE (coeff['A] 0) j))
  #|thm NOETHERIAN_POWSER_RING_1 = |- ∀ r : ring('A), noetherian_ring (powser_ring r UNIV[`1`]) <=> noetherian_ring r
  #|thm NOETHERIAN_POWSER_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, noetherian_ring (powser_ring r s) <=> noetherian_ring r ∧ (FINITE s ∨ trivial_ring r)
  #|thm monic = |- ∀ p : (`1` -> num) -> 'A, ∀ r : ring('A), monic r p <=> coeff (poly_deg r p) p = ring_1 r
  #|thm MONIC_POLY_1 = |- ∀ r : ring('A), monic r (poly_1['A, `1`] r)
  #|thm MONIC_POLY_0 = |- ∀ r : ring('A), monic r (poly_0['A, `1`] r) <=> trivial_ring r
  #|thm MONIC_IMP_NONZERO = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ∧ monic r p ∧ ¬trivial_ring r ==> ¬(p = poly_0['A, `1`] r)
  #|thm MONIC_IN_TRIVIAL_RING = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p ∧ trivial_ring r ==> monic r p
  #|thm MONIC_POLY_CONST = |- ∀ r : ring('A), ∀ c : 'A, monic r (poly_const['A, `1`] r c) <=> c = ring_1 r
  #|thm MONIC_DEG_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ∧ monic r p ∧ poly_deg r p = 0 ==> p = poly_1['A, `1`] r
  #|thm MONIC_POLY_VAR = |- ∀ r : ring('A), monic r (poly_var r one)
  #|thm MONIC_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ p : (`1` -> num) -> 'A, monic (subring_generated r s) p <=> monic r p
  #|thm POLY_DEG_MUL_MONIC = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ monic r p ∧ monic r q ==> poly_deg r (poly_mul r p q) = poly_deg r p + poly_deg r q
  #|thm MONIC_POLY_MUL = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ monic r p ∧ monic r q ==> monic r (poly_mul r p q)
  #|thm MONIC_POLY_POW = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_polynomial r p ∧ monic r p ==> monic r (poly_pow r p n)
  #|thm MONIC_POLY_PRODUCT = |- ∀ r : ring('A), ∀ f : 'K -> (`1` -> num) -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ i : 'K, IN i s ==> ring_polynomial r (f i)) ∧ (∀ i : 'K, IN i s ==> monic r (f i)) ==> monic r (ring_product (poly_ring r UNIV[`1`]) s f)
  #|thm MONIC_ASSOCIATES_EQ = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ monic r p ∧ monic r q ∧ ring_associates (poly_ring r UNIV[`1`]) p q ==> p = q
  #|thm MONIC_CMUL = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ring_unit r (coeff (poly_deg r p) p) ==> monic r (poly_mul r (poly_const['A, `1`] r (ring_inv r (coeff (poly_deg r p) p))) p)
  #|thm FIELD_MONIC_ASSOCIATE = |- ∀ f : ring('A), ∀ p : (`1` -> num) -> 'A, field f ∧ ring_polynomial f p ∧ ¬(p = poly_0['A, `1`] f) ==> (∃ q : (`1` -> num) -> 'A, ring_polynomial f q ∧ monic f q ∧ ring_associates (poly_ring f UNIV[`1`]) p q ∧ poly_deg f q = poly_deg f p)
  #|thm FIELD_MONIC_IRREDUCIBLE_ASSOCIATE = |- ∀ f : ring('A), ∀ p : (`1` -> num) -> 'A, field f ∧ ring_irreducible (poly_ring f UNIV[`1`]) p ==> (∃ q : (`1` -> num) -> 'A, ring_polynomial f q ∧ monic f q ∧ ring_irreducible (poly_ring f UNIV[`1`]) q ∧ ring_associates (poly_ring f UNIV[`1`]) p q ∧ poly_deg f q = poly_deg f p)
  #|thm RING_COPRIME_DISTINCT_MONIC_IRREDUCIBLES = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ monic r p ∧ monic r q ∧ ring_irreducible (poly_ring r UNIV[`1`]) p ∧ ring_irreducible (poly_ring r UNIV[`1`]) q ∧ ¬(p = q) ==> ring_coprime (poly_ring r UNIV[`1`]) (p, q)
  #|thm POLY_DEG_DIVIDES_LE_MONIC = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_divides (poly_ring r UNIV[`1`]) p q ∧ monic r p ∧ ¬(q = poly_0['A, `1`] r) ==> poly_deg r p <= poly_deg r q
  #|thm poly_recip = |- ∀ p : (`1` -> num) -> 'A, ∀ r : ring('A), poly_recip r p = (λ m : `1` -> num, COND (m one <= poly_deg r p) (p (λ v : `1`, poly_deg r p - m one)) (ring_0 r))
  #|thm COEFF_POLY_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ i : num, coeff i (poly_recip r p) = COND (i <= poly_deg r p) (coeff (poly_deg r p - i) p) (ring_0 r)
  #|thm RING_POWERSERIES_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p ==> ring_powerseries r (poly_recip r p)
  #|thm RING_POLYNOMIAL_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> ring_polynomial r (poly_recip r p)
  #|thm POLY_RECIP_IN_CARRIER = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> IN (poly_recip r p) (ring_carrier (poly_ring r UNIV[`1`]))
  #|thm COEFF_0_POLY_RECIP_EQ_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> (coeff 0 (poly_recip r p) = ring_0 r <=> p = poly_0['A, `1`] r)
  #|thm POLY_DEG_RECIP_LE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> poly_deg r (poly_recip r p) <= poly_deg r p
  #|thm POLY_DEG_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ∧ ¬(coeff 0 p = ring_0 r) ==> poly_deg r (poly_recip r p) = poly_deg r p
  #|thm POLY_RECIP_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ∧ ¬(coeff 0 p = ring_0 r) ==> poly_recip r (poly_recip r p) = p
  #|thm POLY_VARPOW_RECIP_RECIP = |- ∀ r : ring('A), ∀ x : `1`, ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> poly_mul r (poly_pow r (poly_var r x) (poly_deg r p - poly_deg r (poly_recip r p))) (poly_recip r (poly_recip r p)) = p
  #|thm POLY_DIVIDES_RECIP_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> ring_divides (poly_ring r UNIV[`1`]) (poly_recip r (poly_recip r p)) p
  #|thm POLY_RECIP_CONST = |- ∀ r : ring('A), ∀ c : 'A, poly_recip r (poly_const['A, `1`] r c) = poly_const['A, `1`] r c
  #|thm RING_UNIT_POLY_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_unit (poly_ring r UNIV[`1`]) p ==> ring_unit (poly_ring r UNIV[`1`]) (poly_recip r p)
  #|thm RING_UNIT_POLY_RECIP_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ¬(coeff 0 p = ring_0 r) ==> (ring_unit (poly_ring r UNIV[`1`]) (poly_recip r p) <=> ring_unit (poly_ring r UNIV[`1`]) p)
  #|thm POLY_RECIP_0 = |- ∀ r : ring('A), poly_recip r (poly_0['A, `1`] r) = poly_0['A, `1`] r
  #|thm POLY_RECIP_EQ_0 = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> (poly_recip r p = poly_0['A, `1`] r <=> p = poly_0['A, `1`] r)
  #|thm POLY_RECIP_RECIP_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> (poly_recip r (poly_recip r p) = p <=> coeff 0 p = ring_0 r ==> p = poly_0['A, `1`] r)
  #|thm POLY_RECIP_1 = |- ∀ r : ring('A), poly_recip r (poly_1['A, `1`] r) = poly_1['A, `1`] r
  #|thm POLY_RECIP_NEG = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> poly_recip r (poly_neg r p) = poly_neg r (poly_recip r p)
  #|thm POLY_RECIP_MUL_GEN = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_polynomial r q ∧ (ring_mul r (coeff (poly_deg r p) p) (coeff (poly_deg r q) q) = ring_0 r ==> coeff (poly_deg r p) p = ring_0 r ∨ coeff (poly_deg r q) q = ring_0 r) ==> poly_recip r (poly_mul r p q) = poly_mul r (poly_recip r p) (poly_recip r q)
  #|thm POLY_RECIP_MUL = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ring_polynomial r q ==> poly_recip r (poly_mul r p q) = poly_mul r (poly_recip r p) (poly_recip r q)
  #|thm POLY_DIVIDES_RECIP = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ ring_divides (poly_ring r UNIV[`1`]) p q ==> ring_divides (poly_ring r UNIV[`1`]) (poly_recip r p) (poly_recip r q)
  #|thm POLY_DIVIDES_RECIP_GALOIS = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r q ∧ ring_divides (poly_ring r UNIV[`1`]) p (poly_recip r q) ==> ring_divides (poly_ring r UNIV[`1`]) (poly_recip r p) q
  #|thm POLY_DIVIDES_RECIP_EQ = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ring_polynomial r q ∧ ¬(coeff 0 p = ring_0 r) ==> (ring_divides (poly_ring r UNIV[`1`]) (poly_recip r p) (poly_recip r q) <=> ring_divides (poly_ring r UNIV[`1`]) p q)
  #|thm RING_PRIME_POLY_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ¬(coeff 0 p = ring_0 r) ∧ ring_prime (poly_ring r UNIV[`1`]) p ==> ring_prime (poly_ring r UNIV[`1`]) (poly_recip r p)
  #|thm RING_PRIME_POLY_RECIP_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ¬(coeff 0 p = ring_0 r) ==> (ring_prime (poly_ring r UNIV[`1`]) (poly_recip r p) <=> ring_prime (poly_ring r UNIV[`1`]) p)
  #|thm RING_IRREDUCIBLE_POLY_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ¬(coeff 0 p = ring_0 r) ∧ ring_irreducible (poly_ring r UNIV[`1`]) p ==> ring_irreducible (poly_ring r UNIV[`1`]) (poly_recip r p)
  #|thm RING_IRREDUCIBLE_POLY_RECIP_EQ = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_polynomial r p ∧ ¬(coeff 0 p = ring_0 r) ==> (ring_irreducible (poly_ring r UNIV[`1`]) (poly_recip r p) <=> ring_irreducible (poly_ring r UNIV[`1`]) p)
  #|thm POLY_EVAL_RECIP = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ x : 'A, ring_polynomial r p ∧ ring_unit r x ==> poly_eval r (poly_recip r p) x = ring_mul r (ring_pow r x (poly_deg r p)) (poly_eval r p (ring_inv r x))
  #|thm poly_deriv = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, poly_deriv r p = (λ m : `1` -> num, ring_mul r (ring_of_num r (SUC (m one))) (coeff (SUC (m one)) p))
  #|thm POLY_DERIV_SUBRING_GENERATED = |- ∀ r : ring('A), ∀ s : 'A -> bool, ∀ p : (`1` -> num) -> 'A, poly_deriv (subring_generated r s) p = poly_deriv r p
  #|thm COEFF_POLY_DERIV = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ d : num, coeff d (poly_deriv r p) = ring_mul r (ring_of_num r (d + 1)) (coeff (d + 1) p)
  #|thm RING_POWERSERIES_POLY_DERIV = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p ==> ring_powerseries r (poly_deriv r p)
  #|thm POWSER_DERIV_IN_CARRIER = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (powser_ring r UNIV[`1`])) ==> IN (poly_deriv r p) (ring_carrier (powser_ring r UNIV[`1`]))
  #|thm RING_POLYNOMIAL_POLY_DERIV = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> ring_polynomial r (poly_deriv r p)
  #|thm POLY_DERIV_IN_CARRIER = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, IN p (ring_carrier (poly_ring r UNIV[`1`])) ==> IN (poly_deriv r p) (ring_carrier (poly_ring r UNIV[`1`]))
  #|thm POLY_DEG_DERIV_LE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_polynomial r p ==> poly_deg r (poly_deriv r p) <= poly_deg r p - 1
  #|thm POLY_DEG_DERIV = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_char r = 0 ∧ ring_polynomial r p ==> poly_deg r (poly_deriv r p) = poly_deg r p - 1
  #|thm POLY_DERIV_NONZERO_CHAR0 = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain k ∧ ring_char k = 0 ∧ ring_polynomial k p ∧ 1 <= poly_deg k p ==> ¬(poly_deriv k p = poly_0['A, `1`] k)
  #|thm POLY_DERIV_CONST = |- ∀ r : ring('A), ∀ c : 'A, poly_deriv r (poly_const['A, `1`] r c) = poly_0['A, `1`] r
  #|thm POLY_DERIV_0 = |- ∀ r : ring('A), poly_deriv r (poly_0['A, `1`] r) = poly_0['A, `1`] r
  #|thm POLY_DERIV_1 = |- ∀ r : ring('A), poly_deriv r (poly_1['A, `1`] r) = poly_0['A, `1`] r
  #|thm POLY_DERIV_VAR = |- ∀ r : ring('A), poly_deriv r (poly_var r one) = poly_const['A, `1`] r (ring_1 r)
  #|thm POLY_DERIV_ADD = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_powerseries r p ∧ ring_powerseries r q ==> poly_deriv r (poly_add r p q) = poly_add r (poly_deriv r p) (poly_deriv r q)
  #|thm POLY_DERIV_NEG = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ring_powerseries r p ==> poly_deriv r (poly_neg r p) = poly_neg r (poly_deriv r p)
  #|thm POLY_DERIV_SUB = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_powerseries r p ∧ ring_powerseries r q ==> poly_deriv r (poly_sub r p q) = poly_sub r (poly_deriv r p) (poly_deriv r q)
  #|thm POLY_DERIV_CMUL = |- ∀ r : ring('A), ∀ c : 'A, ∀ p : (`1` -> num) -> 'A, IN c (ring_carrier r) ∧ ring_powerseries r p ==> poly_deriv r (poly_mul r (poly_const['A, `1`] r c) p) = poly_mul r (poly_const['A, `1`] r c) (poly_deriv r p)
  #|thm POLY_DERIV_HOMOMORPHIC_IMAGE = |- ∀ k : ring('A), ∀ l : ring('B), ∀ h : 'A -> 'B, ∀ p : (`1` -> num) -> 'A, ring_homomorphism (k, l) h ∧ ring_powerseries k p ==> poly_deriv l (o h p) = o h (poly_deriv k p)
  #|thm POLY_DERIV_MUL = |- ∀ r : ring('A), ∀ p q : (`1` -> num) -> 'A, ring_powerseries r p ∧ ring_powerseries r q ==> poly_deriv r (poly_mul r p q) = poly_add r (poly_mul r (poly_deriv r p) q) (poly_mul r p (poly_deriv r q))
  #|thm POLY_DERIV_SUM = |- ∀ r : ring('A), ∀ f : 'B -> (`1` -> num) -> 'A, ∀ s : 'B -> bool, FINITE s ∧ (∀ x : 'B, IN x s ==> ring_powerseries r (f x)) ==> poly_deriv r (ring_sum (powser_ring r UNIV[`1`]) s f) = ring_sum (powser_ring r UNIV[`1`]) s (λ x : 'B, poly_deriv r (f x))
  #|thm POLY_DERIV_PRODUCT = |- ∀ r : ring('A), ∀ f : 'K -> (`1` -> num) -> 'A, ∀ s : 'K -> bool, FINITE s ∧ (∀ x : 'K, IN x s ==> ring_powerseries r (f x)) ==> poly_deriv r (ring_product (powser_ring r UNIV[`1`]) s f) = ring_sum (powser_ring r UNIV[`1`]) s (λ x : 'K, poly_mul r (poly_deriv r (f x)) (ring_product (powser_ring r UNIV[`1`]) (DELETE s x) f))
  #|thm POLY_DERIV_POW = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ n : num, ring_powerseries r p ==> poly_deriv r (poly_pow r p n) = poly_mul r (poly_const['A, `1`] r (ring_of_num r n)) (poly_mul r (poly_deriv r p) (poly_pow r p (n - 1)))
  #|thm POLY_DERIV_VAR_POW = |- ∀ r : ring('A), ∀ n : num, poly_deriv r (poly_pow r (poly_var r one) n) = ring_mul (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r (ring_of_num r n)) (poly_pow r (poly_var r one) (n - 1))
  #|thm POLY_NONCONSTANT_IRREDUCIBLE_IMP_SEPARABLE = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, integral_domain r ∧ ring_char r = 0 ∧ ring_irreducible (poly_ring r UNIV[`1`]) p ∧ ¬(poly_deg r p = 0) ==> ring_coprime (poly_ring r UNIV[`1`]) (p, poly_deriv r p)
  #|thm POLY_IRREDUCIBLE_IMP_SEPARABLE = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ ring_char k = 0 ∧ ring_irreducible (poly_ring k UNIV[`1`]) p ==> ring_coprime (poly_ring k UNIV[`1`]) (p, poly_deriv k p)
  #|thm POLY_SQUARE_DIVIDES_DERIV = |- ∀ r : ring('A), ∀ p f : (`1` -> num) -> 'A, ring_polynomial r p ∧ ring_divides (poly_ring r UNIV[`1`]) (poly_pow r p 2) f ==> ring_divides (poly_ring r UNIV[`1`]) p (poly_deriv r f)
  #|thm REPEATED_ROOT_POLY_DERIV_ZERO = |- ∀ r : ring('A), ∀ p : (`1` -> num) -> 'A, ∀ a : 'A, IN a (ring_carrier r) ∧ ring_divides (poly_ring r UNIV[`1`]) (poly_pow r (poly_sub r (poly_var r one) (poly_const['A, `1`] r a)) 2) p ==> poly_eval r (poly_deriv r p) a = ring_0 r
  #|thm POLY_SEPARABLE_IMP_SQUAREFREE = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, ring_coprime (poly_ring k UNIV[`1`]) (p, poly_deriv k p) ==> ring_squarefree (poly_ring k UNIV[`1`]) p
  #|thm POLY_SQUARE_DIVIDES_DERIV_EQ = |- ∀ k : ring('A), ∀ p f : (`1` -> num) -> 'A, field k ∧ ring_char k = 0 ∧ ring_irreducible (poly_ring k UNIV[`1`]) p ==> (ring_divides (poly_ring k UNIV[`1`]) p f ∧ ring_divides (poly_ring k UNIV[`1`]) p (poly_deriv k f) <=> ring_divides (poly_ring k UNIV[`1`]) (poly_pow k p 2) f)
  #|thm POLY_SQUAREFREE_IMP_SEPARABLE = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ ring_char k = 0 ∧ ring_squarefree (poly_ring k UNIV[`1`]) p ==> ring_coprime (poly_ring k UNIV[`1`]) (p, poly_deriv k p)
  #|thm POLY_SEPARABLE_EQ_SQUAREFREE = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ ring_char k = 0 ==> (ring_coprime (poly_ring k UNIV[`1`]) (p, poly_deriv k p) <=> ring_squarefree (poly_ring k UNIV[`1`]) p)
  #|thm POLY_ROOT_COUNT_IMP_SQUAREFREE = |- ∀ k : ring('A), ∀ p : (`1` -> num) -> 'A, field k ∧ IN p (ring_carrier (poly_ring k UNIV[`1`])) ∧ ¬(p = ring_0 (poly_ring k UNIV[`1`])) ∧ CARD (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier k) ∧ poly_eval k p x = ring_0 k) x)) = poly_deg k p ==> ring_squarefree (poly_ring k UNIV[`1`]) p
  #|thm POLY_PRIMITIVE_CONST_CANCEL = |- ∀ r : ring('A), ∀ s : 'V -> bool, ∀ f a : ('V -> num) -> 'A, ∀ c : 'A, UFD r ∧ IN f (ring_carrier (poly_ring r s)) ∧ IN a (ring_carrier (poly_ring r s)) ∧ IN c (ring_carrier r) ∧ (∀ p : 'A, ring_prime r p ==> ¬ring_divides (poly_ring r s) (poly_const['A, 'V] r p) f) ∧ ring_divides (poly_ring r s) f (ring_mul (poly_ring r s) (poly_const['A, 'V] r c) a) ==> c = ring_0 r ∨ ring_divides (poly_ring r s) f a
  #|thm MAKE_PRIMITIVE_IN_IDEAL = |- ∀ r : ring('A), ∀ j : ((`1` -> num) -> 'A) -> bool, ∀ f : (`1` -> num) -> 'A, UFD r ∧ prime_ideal (poly_ring r UNIV[`1`]) j ∧ (∀ c : 'A, IN c (ring_carrier r) ∧ IN (poly_const['A, `1`] r c) j ==> c = ring_0 r) ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN f j ∧ ¬(f = ring_0 (poly_ring r UNIV[`1`])) ==> (∃ g : (`1` -> num) -> 'A, IN g (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN g j ∧ ¬(g = ring_0 (poly_ring r UNIV[`1`])) ∧ (∀ p : 'A, ring_prime r p ==> ¬ring_divides (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r p) g) ∧ poly_deg r g = poly_deg r f)
  #|thm POLY_MAKE_PRIMITIVE = |- ∀ r : ring('A), ∀ f : (`1` -> num) -> 'A, UFD r ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(f = ring_0 (poly_ring r UNIV[`1`])) ==> (∃ c : 'A, ∃ g : (`1` -> num) -> 'A, IN c (ring_carrier r) ∧ ¬(c = ring_0 r) ∧ IN g (ring_carrier (poly_ring r UNIV[`1`])) ∧ ¬(g = ring_0 (poly_ring r UNIV[`1`])) ∧ f = ring_mul (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r c) g ∧ poly_deg r g = poly_deg r f ∧ (∀ p : 'A, ring_prime r p ==> ¬ring_divides (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r p) g))
  #|thm RING_PRIME_POLY_RING_MONO = |- ∀ r : ring('A), ∀ t s : 'V -> bool, ∀ q : ('V -> num) -> 'A, SUBSET t s ∧ ring_prime (poly_ring r t) q ==> ring_prime (poly_ring r s) q
  #|thm UFD_POLY_RING = |- ∀ r : ring('A), ∀ s : 'V -> bool, UFD r ==> UFD (poly_ring r s)
  #|thm POLY_CLEAR_DENOMINATORS = |- ∀ r : ring('A), ∀ q : (`1` -> num) -> prod('A, 'A) -> bool, integral_domain r ∧ IN q (ring_carrier (poly_ring (fraction_ring r) UNIV[`1`])) ==> (∃ c : 'A, ∃ g : (`1` -> num) -> 'A, IN c (ring_carrier r) ∧ ¬(c = ring_0 r) ∧ IN g (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_mul (poly_ring (fraction_ring r) UNIV[`1`]) (poly_const[prod('A, 'A) -> bool, `1`] (fraction_ring r) (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a)) c)) q = o (ring_fractionate r (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%2` (ring_regular r a) a))) g)
  #|thm IRREDUCIBLE_PRIMITIVE_POLY_FRACTION_RING = |- ∀ r : ring('A), ∀ f : (`1` -> num) -> 'A, UFD r ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ 1 <= poly_deg r f ∧ (∀ p : 'A, ring_prime r p ==> ¬ring_divides (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r p) f) ==> (ring_irreducible (poly_ring r UNIV[`1`]) f <=> ring_irreducible (poly_ring (fraction_ring r) UNIV[`1`]) (o (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a))) f))
  #|thm EISENSTEIN_IRREDUCIBILITY_GEN = |- ∀ r : ring('A), ∀ p : 'A, ∀ f : (`1` -> num) -> 'A, integral_domain r ∧ ring_prime r p ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ 1 <= poly_deg r f ∧ ¬ring_divides r p (coeff (poly_deg r f) f) ∧ (∀ k : num, k < poly_deg r f ==> ring_divides r p (coeff k f)) ∧ ¬ring_divides r (ring_pow r p 2) (f monomial_1[`1`]) ==> (∀ g h : (`1` -> num) -> 'A, IN g (ring_carrier (poly_ring r UNIV[`1`])) ∧ IN h (ring_carrier (poly_ring r UNIV[`1`])) ∧ ring_mul (poly_ring r UNIV[`1`]) g h = f ==> poly_deg r g = 0 ∨ poly_deg r h = 0)
  #|thm EISENSTEIN_IRREDUCIBILITY = |- ∀ r : ring('A), ∀ p : 'A, ∀ f : (`1` -> num) -> 'A, UFD r ∧ ring_prime r p ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ 1 <= poly_deg r f ∧ ¬ring_divides r p (coeff (poly_deg r f) f) ∧ (∀ k : num, k < poly_deg r f ==> ring_divides r p (coeff k f)) ∧ ¬ring_divides r (ring_pow r p 2) (f monomial_1[`1`]) ∧ (∀ q : 'A, ring_prime r q ==> ¬ring_divides (poly_ring r UNIV[`1`]) (poly_const['A, `1`] r q) f) ==> ring_irreducible (poly_ring r UNIV[`1`]) f
  #|thm EISENSTEIN_IRREDUCIBILITY_FRACTION_RING = |- ∀ r : ring('A), ∀ p : 'A, ∀ f : (`1` -> num) -> 'A, UFD r ∧ ring_prime r p ∧ IN f (ring_carrier (poly_ring r UNIV[`1`])) ∧ 1 <= poly_deg r f ∧ ¬ring_divides r p (coeff (poly_deg r f) f) ∧ (∀ k : num, k < poly_deg r f ==> ring_divides r p (coeff k f)) ∧ ¬ring_divides r (ring_pow r p 2) (f monomial_1[`1`]) ==> ring_irreducible (poly_ring (fraction_ring r) UNIV[`1`]) (o (ring_fractionate r (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ a : 'A, SETSPEC `GEN%PVAR%1` (ring_regular r a) a))) f)
  #|thm RING_ORDER_DIVIDES = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, num_divides (ring_order r x) n <=> IN x (ring_carrier r) ==> ring_pow r x n = ring_1 r
  #|thm RING_POW_EQ_1 = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> (ring_pow r x n = ring_1 r <=> num_divides (ring_order r x) n)
  #|thm RING_ORDER_EQ_0 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_order r x = 0 <=> (∀ n : num, ring_pow r x n = ring_1 r <=> n = 0))
  #|thm RING_ORDER_EQ_1 = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> (ring_order r x = 1 <=> x = ring_1 r)
  #|thm RING_ORDER_UNIQUE = |- ∀ r : ring('A), ∀ x : 'A, ∀ d : num, IN x (ring_carrier r) ==> (ring_order r x = d <=> (∀ n : num, ring_pow r x n = ring_1 r <=> num_divides d n))
  #|thm RING_POW_RING_ORDER = |- ∀ r : ring('A), ∀ x : 'A, IN x (ring_carrier r) ==> ring_pow r x (ring_order r x) = ring_1 r
  #|thm RING_ORDER_1 = |- ∀ r : ring('A), ring_order r (ring_1 r) = 1
  #|thm RING_POW_GCD_EQ_1 = |- ∀ r : ring('A), ∀ x : 'A, ∀ m n : num, IN x (ring_carrier r) ==> (ring_pow r x (num_gcd (m, n)) = ring_1 r <=> ring_pow r x m = ring_1 r ∧ ring_pow r x n = ring_1 r)
  #|thm RING_POW_COPRIME_EQ_1 = |- ∀ r : ring('A), ∀ x : 'A, ∀ m n : num, IN x (ring_carrier r) ∧ num_coprime (m, n) ==> (ring_pow r x m = ring_1 r ∧ ring_pow r x n = ring_1 r <=> x = ring_1 r)
  #|thm RING_ORDER_MUL_DIVIDES_GEN = |- ∀ r : ring('A), ∀ x y : 'A, ∀ n : num, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ num_divides (ring_order r x) n ∧ num_divides (ring_order r y) n ==> num_divides (ring_order r (ring_mul r x y)) n
  #|thm RING_ORDER_MUL_DIVIDES = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> num_divides (ring_order r (ring_mul r x y)) (ring_order r x * ring_order r y)
  #|thm RING_ORDER_MUL_DIVIDES_LCM = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ==> num_divides (ring_order r (ring_mul r x y)) (num_lcm (ring_order r x, ring_order r y))
  #|thm RING_POW_MOD_ORDER_GEN = |- ∀ r : ring('A), ∀ x : 'A, ∀ d k : num, IN x (ring_carrier r) ∧ ring_pow r x d = ring_1 r ==> ring_pow r x k = ring_pow r x (MOD k d)
  #|thm RING_POW_MOD_ORDER = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> ring_pow r x (MOD n (ring_order r x)) = ring_pow r x n
  #|thm RING_ORDER_POW = |- ∀ r : ring('A), ∀ x : 'A, ∀ k : num, IN x (ring_carrier r) ∧ ¬(k = 0) ∧ num_divides k (ring_order r x) ==> ring_order r (ring_pow r x k) = DIV (ring_order r x) k
  #|thm RING_ORDER_POW_GEN = |- ∀ r : ring('A), ∀ x : 'A, ∀ k : num, IN x (ring_carrier r) ==> ring_order r (ring_pow r x k) = COND (k = 0) 1 (DIV (ring_order r x) (num_gcd (ring_order r x, k)))
  #|thm RING_ORDER_POW_DIVIDES = |- ∀ r : ring('A), ∀ x : 'A, ∀ n : num, IN x (ring_carrier r) ==> num_divides (ring_order r (ring_pow r x n)) (ring_order r x)
  #|thm RING_ORDER_UNIQUE_PRIME = |- ∀ r : ring('A), ∀ x : 'A, ∀ p : num, IN x (ring_carrier r) ∧ prime p ==> (ring_order r x = p <=> ¬(x = ring_1 r) ∧ ring_pow r x p = ring_1 r)
  #|thm RING_ORDER_MUL = |- ∀ r : ring('A), ∀ x y : 'A, IN x (ring_carrier r) ∧ IN y (ring_carrier r) ∧ num_coprime (ring_order r x, ring_order r y) ==> ring_order r (ring_mul r x y) = ring_order r x * ring_order r y
  #|thm RING_ENDOMORPHISM_FROBENIUS = |- ∀ r : ring('A), prime (ring_char r) ==> ring_endomorphism r (λ x : 'A, ring_pow r x (ring_char r))
  #|thm RING_MONOMORPHISM_FROBENIUS_GEN = |- ∀ r : ring('A), prime (ring_char r) ∧ (∀ x : 'A, ring_nilpotent r x ==> x = ring_0 r) ==> ring_monomorphism (r, r) (λ x : 'A, ring_pow r x (ring_char r))
  #|thm RING_MONOMORPHISM_FROBENIUS = |- ∀ r : ring('A), integral_domain r ∧ prime (ring_char r) ==> ring_monomorphism (r, r) (λ x : 'A, ring_pow r x (ring_char r))
  #|thm RING_AUTOMORPHISM_FROBENIUS = |- ∀ r : ring('A), field r ∧ FINITE (ring_carrier r) ==> ring_automorphism r (λ x : 'A, ring_pow r x (ring_char r))
  #|thm FROBENIUS_FIXED = |- ∀ r : ring('A), integral_domain r ∧ prime (ring_char r) ==> GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (ring_carrier r) ∧ ring_pow r x (ring_char r) = x) x) = GSPEC (λ `GEN%PVAR%2` : 'A, ∃ n : int, SETSPEC `GEN%PVAR%2` (IN n UNIV[int]) (ring_of_int r n))
  #|thm FIELD_INV_EQ_0 = |- ∀ f : ring('A), ∀ x : 'A, field f ∧ IN x (ring_carrier f) ==> (ring_inv f x = ring_0 f <=> x = ring_0 f)
  #|thm FIELD_DIV_EQ_0 = |- ∀ f : ring('A), ∀ x y : 'A, field f ∧ IN x (ring_carrier f) ∧ IN y (ring_carrier f) ==> (ring_div f x y = ring_0 f <=> x = ring_0 f ∨ y = ring_0 f)
  #|thm RING_PULL_DIV = |- ∀ f : ring('A), field f ==> (∀ x y : 'A, ∀ n : num, IN x (ring_carrier f) ∧ IN y (ring_carrier f) ==> ring_pow f (ring_div f x y) n = ring_div f (ring_pow f x n) (ring_pow f y n)) ∧ (∀ x1 y1 x2 y2 : 'A, IN x1 (ring_carrier f) ∧ IN x2 (ring_carrier f) ∧ IN y1 (ring_carrier f) ∧ IN y2 (ring_carrier f) ==> ring_div f (ring_div f x1 y1) (ring_div f x2 y2) = ring_div f (ring_mul f x1 y2) (ring_mul f x2 y1)) ∧ (∀ x1 x2 y : 'A, IN x1 (ring_carrier f) ∧ IN x2 (ring_carrier f) ∧ IN y (ring_carrier f) ∧ ¬(y = ring_0 f) ==> ring_add f (ring_div f x1 y) (ring_div f x2 y) = ring_div f (ring_add f x1 x2) y ∧ ring_sub f (ring_div f x1 y) (ring_div f x2 y) = ring_div f (ring_sub f x1 x2) y ∧ (ring_div f x1 y = ring_div f x2 y <=> x1 = x2) ∧ ring_add f (ring_div f x1 y) x2 = ring_div f (ring_add f x1 (ring_mul f x2 y)) y ∧ ring_add f x1 (ring_div f x2 y) = ring_div f (ring_add f (ring_mul f x1 y) x2) y ∧ ring_sub f (ring_div f x1 y) x2 = ring_div f (ring_sub f x1 (ring_mul f x2 y)) y ∧ ring_sub f x1 (ring_div f x2 y) = ring_div f (ring_sub f (ring_mul f x1 y) x2) y ∧ ring_mul f (ring_div f x1 y) x2 = ring_div f (ring_mul f x1 x2) y ∧ ring_mul f x1 (ring_div f x2 y) = ring_div f (ring_mul f x1 x2) y ∧ (ring_div f x1 y = x2 <=> x1 = ring_mul f x2 y) ∧ (x1 = ring_div f x2 y <=> ring_mul f x1 y = x2)) ∧ (∀ x y : 'A, IN x (ring_carrier f) ∧ IN y (ring_carrier f) ∧ ¬(x = ring_0 f) ∧ ¬(y = ring_0 f) ==> ¬(ring_mul f x y = ring_0 f)) ∧ (∀ x : 'A, ∀ n : num, IN x (ring_carrier f) ∧ ¬(x = ring_0 f) ==> ¬(ring_pow f x n = ring_0 f))
  #|
  #|state pair_def ring_carrier
  #|state pair_def ring_0
  #|state pair_def ring_1
  #|state pair_def ring_neg
  #|state pair_def ring_add
  #|state pair_def ring_mul
  #|state pair_def ring_sub
  #|state pair_def trivial_ring
  #|state pair_def singleton_ring
  #|state pair_def (|- ring_of_num['A] = `@` (λ ring_of_num : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))) -> ring('A) -> num -> 'A, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))), (∀ r : ring('A), ring_of_num _v1 r 0 = ring_0 r) ∧ (∀ n : num, ∀ r : ring('A), ring_of_num _v1 r (SUC n) = ring_add r (ring_of_num _v1 r n) (ring_1 r))) (114, 105, 110, 103, 95, 111, 102, 95, 110, 117, 109))
  #|state pair_def ring_of_int
  #|state pair_def (|- ring_char['A] = `@` (λ p : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ring('A) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ r : ring('A), ∀ n : num, ring_of_num r n = ring_0 r <=> num_divides (p _v1 r) n) (114, 105, 110, 103, 95, 99, 104, 97, 114))
  #|state pair_def (|- ring_pow['?1] = `@` (λ ring_pow : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))) -> ring('?1) -> '?1 -> num -> '?1, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))), (∀ x : '?1, ∀ r : ring('?1), ring_pow _v1 r x 0 = ring_1 r) ∧ (∀ r : ring('?1), ∀ x : '?1, ∀ n : num, ring_pow _v1 r x (SUC n) = ring_mul r x (ring_pow _v1 r x n))) (114, 105, 110, 103, 95, 112, 111, 119))
  #|state pair_def ring_sum
  #|state pair_def ring_product
  #|state pair_def ring_divides
  #|state pair_def ring_zerodivisor
  #|state pair_def ring_regular
  #|state pair_def ring_nilpotent
  #|state pair_def ring_unit
  #|state pair_def ring_associates
  #|state pair_def ring_coprime
  #|state pair_def ring_inv
  #|state pair_def ring_div
  #|state pair_def subring_of
  #|state pair_def subring_generated
  #|state pair_def ring_ideal
  #|state pair_def ring_setneg
  #|state pair_def ring_setadd
  #|state pair_def ring_setmul
  #|state pair_def ideal_generated
  #|state pair_def integral_domain
  #|state pair_def field
  #|state pair_def ring_homomorphism
  #|state pair_def ring_monomorphism
  #|state pair_def ring_epimorphism
  #|state pair_def ring_endomorphism
  #|state pair_def ring_isomorphisms
  #|state pair_def ring_isomorphism
  #|state pair_def ring_automorphism
  #|state pair_def isomorphic_ring
  #|state pair_def ring_kernel
  #|state pair_def ring_image
  #|state pair_def prod_ring
  #|state pair_def product_ring
  #|state pair_def ring_coset
  #|state pair_def quotient_ring
  #|state pair_def ring_prime
  #|state pair_def ring_irreducible
  #|state pair_def ring_squarefree
  #|state pair_def ring_multsys
  #|state pair_def ring_localequiv
  #|state pair_def ring_localization
  #|state pair_def ring_fractionate
  #|state pair_def fraction_ring
  #|state pair_def proper_ideal
  #|state pair_def principal_ideal
  #|state pair_def finitely_generated_ideal
  #|state pair_def prime_ideal
  #|state pair_def maximal_ideal
  #|state pair_def PID
  #|state pair_def noetherian_ring
  #|state pair_def radical
  #|state pair_def UFD
  #|state pair_def euclidean_ring
  #|state pair_def ring_gcd
  #|state pair_def bezout_ring
  #|state pair_def boolean_ring
  #|state pair_def local_ring
  #|state pair_def vnregular_ring
  #|state pair_def bool_ring
  #|state pair_def integer_ring
  #|state pair_def integer_mod_ring
  #|state pair_def real_ring
  #|state pair_def monomial_1
  #|state pair_def monomial_mul
  #|state pair_def monomial_div
  #|state pair_def monomial_restrict
  #|state pair_def monomial_divides
  #|state pair_def monomial_var
  #|state pair_def monomial_vars
  #|state pair_def monomial_deg
  #|state pair_def monomial
  #|state pair_def ring_powerseries
  #|state pair_def ring_polynomial
  #|state pair_def poly_vars
  #|state pair_def poly_const
  #|state pair_def poly_0
  #|state pair_def poly_1
  #|state pair_def poly_neg
  #|state pair_def poly_add
  #|state pair_def poly_sub
  #|state pair_def poly_mul
  #|state pair_def poly_var
  #|state pair_def powser_ring
  #|state pair_def poly_ring
  #|state pair_def poly_pow
  #|state pair_def poly_extend
  #|state pair_def poly_reindex
  #|state pair_def monomial_le
  #|state pair_def monomial_lt
  #|state pair_def coeff
  #|state pair_def poly_deg
  #|state pair_def poly_evaluate
  #|state pair_def poly_eval
  #|state pair_def poly_div
  #|state pair_def poly_rem
  #|state pair_def monic
  #|state pair_def poly_recip
  #|state pair_def poly_deriv
  #|state pair_def (|- ring_order['A] = `@` (λ d : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ring('A) -> 'A -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), ∀ r : ring('A), ∀ x : 'A, ∀ n : num, num_divides (d _v1 r x) n <=> IN x (ring_carrier r) ==> ring_pow r x n = ring_1 r) (114, 105, 110, 103, 95, 111, 114, 100, 101, 114))
  #|state spec ["ring_of_num"] (|- ∃ ring_of_num : ring('A) -> num -> 'A, (∀ r : ring('A), ring_of_num r 0 = ring_0 r) ∧ (∀ n : num, ∀ r : ring('A), ring_of_num r (SUC n) = ring_add r (ring_of_num r n) (ring_1 r))) => (|- (∀ r : ring('A), ring_of_num r 0 = ring_0 r) ∧ (∀ n : num, ∀ r : ring('A), ring_of_num r (SUC n) = ring_add r (ring_of_num r n) (ring_1 r)))
  #|state spec ["ring_char"] (|- ∃ p : ring('A) -> num, ∀ r : ring('A), ∀ n : num, ring_of_num r n = ring_0 r <=> num_divides (p r) n) => RING_OF_NUM_EQ_0
  #|state spec ["ring_pow"] (|- ∃ ring_pow : ring('?1) -> '?1 -> num -> '?1, (∀ x : '?1, ∀ r : ring('?1), ring_pow r x 0 = ring_1 r) ∧ (∀ r : ring('?1), ∀ x : '?1, ∀ n : num, ring_pow r x (SUC n) = ring_mul r x (ring_pow r x n))) => (|- (∀ x : '?1, ∀ r : ring('?1), ring_pow r x 0 = ring_1 r) ∧ (∀ r : ring('?1), ∀ x : '?1, ∀ n : num, ring_pow r x (SUC n) = ring_mul r x (ring_pow r x n)))
  #|state spec ["ring_order"] (|- ∃ d : ring('A) -> 'A -> num, ∀ r : ring('A), ∀ x : 'A, ∀ n : num, num_divides (d r x) n <=> IN x (ring_carrier r) ==> ring_pow r x n = ring_1 r) => RING_ORDER_DIVIDES
  #|state tydef ("ring", "ring", "ring_operations") (|- ∃ z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))), IN (FST (SND z)) (FST z) ∧ IN (FST (SND (SND z))) (FST z) ∧ (∀ x : 'A, IN x (FST z) ==> IN (FST (SND (SND (SND z))) x) (FST z)) ∧ (∀ x y : 'A, IN x (FST z) ∧ IN y (FST z) ==> IN (FST (SND (SND (SND (SND z)))) x y) (FST z)) ∧ (∀ x y : 'A, IN x (FST z) ∧ IN y (FST z) ==> IN (SND (SND (SND (SND (SND z)))) x y) (FST z)) ∧ (∀ x y : 'A, IN x (FST z) ∧ IN y (FST z) ==> FST (SND (SND (SND (SND z)))) x y = FST (SND (SND (SND (SND z)))) y x) ∧ (∀ x y z : 'A, IN x (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN y (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN z (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ==> FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x (FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) y z) = FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) (FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x y) z) ∧ (∀ x : 'A, IN x (FST z) ==> FST (SND (SND (SND (SND z)))) (FST (SND z)) x = x) ∧ (∀ x : 'A, IN x (FST z) ==> FST (SND (SND (SND (SND z)))) (FST (SND (SND (SND z))) x) x = FST (SND z)) ∧ (∀ x y : 'A, IN x (FST z) ∧ IN y (FST z) ==> SND (SND (SND (SND (SND z)))) x y = SND (SND (SND (SND (SND z)))) y x) ∧ (∀ x y z : 'A, IN x (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN y (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN z (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ==> SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x (SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) y z) = SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) (SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x y) z) ∧ (∀ x : 'A, IN x (FST z) ==> SND (SND (SND (SND (SND z)))) (FST (SND (SND z))) x = x) ∧ (∀ x y z : 'A, IN x (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN y (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ∧ IN z (FST var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A))))))) ==> SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x (FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) y z) = FST (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) (SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x y) (SND (SND (SND (SND (SND var(z : prod('A -> bool, prod('A, prod('A, prod('A -> 'A, prod('A -> 'A -> 'A, 'A -> 'A -> 'A)))))))))) x z))) ring_tybij

///|
fn init {
  @theory.register_interface("Library/ringtheory", theory_interface)
}
