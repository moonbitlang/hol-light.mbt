// Checked-in human-readable theory interface for Library/card.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/card`.

///|
pub let theory_interface : String =
  #|theory "Library/card"
  #|
  #|const `+_c` : ('?1 -> bool) -> ('?2 -> bool) -> sum('?1, '?2) -> bool
  #|const `*_c` : ('?1 -> bool) -> ('?2 -> bool) -> prod('?1, '?2) -> bool
  #|const `^_c` : ('A -> bool) -> ('B -> bool) -> ('B -> 'A) -> bool
  #|
  #|def `+_c`['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, UNION (GSPEC (λ `GEN%PVAR%1` : sum('?1, '?2), ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x _v1) (INL['?1, '?2] x))) (GSPEC (λ `GEN%PVAR%2` : sum('?1, '?2), ∃ y : '?2, SETSPEC `GEN%PVAR%2` (IN y _v2) (INR['?2, '?1] y))))
  #|def `*_c`['?1, '?2] = (λ _v1 : '?1 -> bool, λ _v2 : '?2 -> bool, GSPEC (λ `GEN%PVAR%1` : prod('?1, '?2), ∃ x : '?1, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (IN x _v1 ∧ IN y _v2) (x, y)))
  #|def `^_c`['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'B -> 'A, ∃ f : 'B -> 'A, SETSPEC `GEN%PVAR%1` ((∀ x : 'B, IN x _v2 ==> IN (f x) _v1) ∧ (∀ x : 'B, ¬IN x _v2 ==> f x = `@` (λ y : 'A, F))) f))
  #|
  #|thm sum_DISTINCT = |- ∀ a : 'A, ∀ a' : 'B, ¬(INL['A, 'B] a = INR['B, 'A] a')
  #|thm sum_INJECTIVE = |- (∀ a a' : 'A, INL['A, 'B] a = INL['A, 'B] a' <=> a = a') ∧ (∀ a a' : 'B, INR['B, 'A] a = INR['B, 'A] a' <=> a = a')
  #|thm sum_CASES = |- ∀ x : sum('A, 'B), (∃ a : 'A, x = INL['A, 'B] a) ∨ (∃ a : 'B, x = INR['B, 'A] a)
  #|thm FORALL_SUM_THM = [P : sum('?1, '?2) -> bool] |- (∀ z : sum('?1, '?2), P z) <=> (∀ x : '?1, P (INL['?1, '?2] x)) ∧ (∀ x : '?2, P (INR['?2, '?1] x))
  #|thm EXISTS_SUM_THM = [P : sum('?1, '?2) -> bool] |- (∃ z : sum('?1, '?2), P z) <=> (∃ x : '?1, P (INL['?1, '?2] x)) ∨ (∃ x : '?2, P (INR['?2, '?1] x))
  #|thm FLATTEN_LEMMA = [s : '?1 -> bool, f : '?1 -> '?2, g : '?2 -> '?1] |- (∀ x : '?1, IN x s ==> g (f x) = x) <=> (∀ y : '?2, ∀ x : '?1, IN x s ∧ y = f x ==> g y = x)
  #|thm TARSKI_SET = |- ∀ f : ('A -> bool) -> 'A -> bool, (∀ s t : 'A -> bool, SUBSET s t ==> SUBSET (f s) (f t)) ==> (∃ s : 'A -> bool, f s = s)
  #|thm INJECTIVE_LEFT_INVERSE_NONEMPTY = [t : '?2 -> bool, s : '?1 -> bool, f : '?1 -> '?2] |- (∃ x : '?1, IN x s) ==> ((∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) <=> (∃ g : '?2 -> '?1, (∀ y : '?2, IN y t ==> IN (g y) s) ∧ (∀ x : '?1, IN x s ==> g (f x) = x)))
  #|thm BIJECTIVE_INJECTIVE_SURJECTIVE = [t : '?2 -> bool, s : '?1 -> bool, f : '?1 -> '?2] |- (∀ x : '?1, IN x s ==> IN (f x) t) ∧ (∀ y : '?2, IN y t ==> (∃! x : '?1, IN x s ∧ f x = y)) <=> (∀ x : '?1, IN x s ==> IN (f x) t) ∧ (∀ x y : '?1, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ (∀ y : '?2, IN y t ==> (∃ x : '?1, IN x s ∧ f x = y))
  #|thm BIJECTIVE_INVERSES = [t : '?2 -> bool, s : '?1 -> bool, f : '?1 -> '?2] |- (∀ x : '?1, IN x s ==> IN (f x) t) ∧ (∀ y : '?2, IN y t ==> (∃! x : '?1, IN x s ∧ f x = y)) <=> (∀ x : '?1, IN x s ==> IN (f x) t) ∧ (∃ g : '?2 -> '?1, (∀ y : '?2, IN y t ==> IN (g y) s) ∧ (∀ y : '?2, IN y t ==> f (g y) = y) ∧ (∀ x : '?1, IN x s ==> g (f x) = x))
  #|thm EQ_C_BIJECTIONS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` s t <=> (∃ f : 'A -> 'B, ∃ g : 'B -> 'A, (∀ x : 'A, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t ==> IN (g y) s ∧ f (g y) = y))
  #|thm EQ_C = [t : 'B -> bool, s : 'A -> bool] |- `=_c` s t <=> (∃ R : prod('A, 'B) -> bool, (∀ x : 'A, ∀ y : 'B, R (x, y) ==> IN x s ∧ IN y t) ∧ (∀ x : 'A, IN x s ==> (∃! y : 'B, IN y t ∧ R (x, y))) ∧ (∀ y : 'B, IN y t ==> (∃! x : 'A, IN x s ∧ R (x, y))))
  #|thm EQ_C_ALT = [t : 'B -> bool, s : 'A -> bool] |- `=_c` s t <=> (∃ R : prod('A, 'B) -> bool, (∀ x : 'A, IN x s ==> (∃! y : 'B, IN y t ∧ R (x, y))) ∧ (∀ y : 'B, IN y t ==> (∃! x : 'A, IN x s ∧ R (x, y))))
  #|thm CARD_LE_REFL = |- ∀ s : 'A -> bool, `<=_c` s s
  #|thm CARD_EMPTY_LE = |- ∀ s : 'B -> bool, `<=_c` EMPTY['A] s
  #|thm CARD_LE_TRANS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `<=_c` s t ∧ `<=_c` t u ==> `<=_c` s u
  #|thm CARD_LT_REFL = |- ∀ s : 'A -> bool, ¬`<_c` s s
  #|thm CARD_LET_TRANS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `<=_c` s t ∧ `<_c` t u ==> `<_c` s u
  #|thm CARD_LTE_TRANS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `<_c` s t ∧ `<=_c` t u ==> `<_c` s u
  #|thm CARD_LT_TRANS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `<_c` s t ∧ `<_c` t u ==> `<_c` s u
  #|thm CARD_EQ_REFL = |- ∀ s : 'A -> bool, `=_c` s s
  #|thm CARD_EQ_REFL_IMP = |- ∀ s t : 'A -> bool, s = t ==> `=_c` s t
  #|thm CARD_EQ_SYM = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `=_c` s t <=> `=_c` t s
  #|thm CARD_EQ_IMP_LE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `=_c` s t ==> `<=_c` s t
  #|thm CARD_LT_IMP_LE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `<_c` s t ==> `<=_c` s t
  #|thm CARD_LE_RELATIONAL = [s : 'A -> bool] |- ∀ R : 'A -> 'B -> bool, (∀ x : 'A, ∀ y y' : 'B, IN x s ∧ R x y ∧ R x y' ==> y = y') ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'B, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (∃ x : 'A, IN x s ∧ R x y) y)) s
  #|thm CARD_LE_RELATIONAL_FULL = |- ∀ R : 'A -> 'B -> bool, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ y : 'B, IN y t ==> (∃ x : 'A, IN x s ∧ R x y)) ∧ (∀ x : 'A, ∀ y y' : 'B, IN x s ∧ IN y t ∧ IN y' t ∧ R x y ∧ R x y' ==> y = y') ==> `<=_c` t s
  #|thm CARD_LE_EMPTY = |- ∀ s : '?1 -> bool, `<=_c` s EMPTY['?2] <=> s = EMPTY['?1]
  #|thm CARD_EQ_EMPTY = |- ∀ s : '?1 -> bool, `=_c` s EMPTY['?2] <=> s = EMPTY['?1]
  #|thm CARD_LE_ANTISYM = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ∧ `<=_c` t s <=> `=_c` s t
  #|thm CARD_LE_TOTAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ∨ `<=_c` t s
  #|thm CARD_LET_TOTAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ∨ `<_c` t s
  #|thm CARD_LTE_TOTAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<_c` s t ∨ `<=_c` t s
  #|thm CARD_LT_TOTAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` s t ∨ `<_c` s t ∨ `<_c` t s
  #|thm CARD_NOT_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ¬`<=_c` s t <=> `<_c` t s
  #|thm CARD_NOT_LT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ¬`<_c` s t <=> `<=_c` t s
  #|thm CARD_LT_LE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `<_c` s t <=> `<=_c` s t ∧ ¬`=_c` s t
  #|thm CARD_LE_LT = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `<=_c` s t <=> `<_c` s t ∨ `=_c` s t
  #|thm CARD_LE_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> (`<=_c` s t <=> `<=_c` s' t')
  #|thm CARD_LT_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> (`<_c` s t <=> `<_c` s' t')
  #|thm CARD_EQ_TRANS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` s t ∧ `=_c` t u ==> `=_c` s u
  #|thm CARD_EQ_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> (`=_c` s t <=> `=_c` s' t')
  #|thm INFINITE_CARD_LE = |- ∀ s : 'A -> bool, INFINITE s <=> `<=_c` UNIV[num] s
  #|thm FINITE_CARD_LT = |- ∀ s : 'A -> bool, FINITE s <=> `<_c` s UNIV[num]
  #|thm CARD_LE_SUBSET = |- ∀ s t : 'A -> bool, SUBSET s t ==> `<=_c` s t
  #|thm CARD_LE_UNIV = |- ∀ s : 'A -> bool, `<=_c` s UNIV['A]
  #|thm CARD_LE_EQ_SUBSET = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t <=> (∃ u : 'B -> bool, SUBSET u t ∧ `=_c` s u)
  #|thm CARD_LE_EQ_SUBSET_UNIV = |- ∀ s : 'A -> bool, (∃ t : 'B -> bool, `=_c` t s) <=> `<=_c` s UNIV['B]
  #|thm CARD_INFINITE_CONG = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` s t ==> (INFINITE s <=> INFINITE t)
  #|thm CARD_FINITE_CONG = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` s t ==> (FINITE s <=> FINITE t)
  #|thm CARD_LE_FINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE t ∧ `<=_c` s t ==> FINITE s
  #|thm CARD_EQ_FINITE = |- ∀ s : '?1 -> bool, ∀ t : 'A -> bool, FINITE t ∧ `=_c` s t ==> FINITE s
  #|thm CARD_EQ_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ `=_c` s t ==> INFINITE s
  #|thm CARD_LE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE s ∧ `<=_c` s t ==> INFINITE t
  #|thm CARD_LT_FINITE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ INFINITE t ==> `<_c` s t
  #|thm CARD_LE_FINITE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ INFINITE t ==> `<=_c` s t
  #|thm CARD_LE_CARD_IMP = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE t ∧ `<=_c` s t ==> CARD s <= CARD t
  #|thm CARD_EQ_CARD_IMP = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE t ∧ `=_c` s t ==> CARD s = CARD t
  #|thm CARD_LE_CARD = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> (`<=_c` s t <=> CARD s <= CARD t)
  #|thm CARD_EQ_CARD = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> (`=_c` s t <=> CARD s = CARD t)
  #|thm CARD_LT_CARD = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> (`<_c` s t <=> CARD s < CARD t)
  #|thm CARD_HAS_SIZE_CONG = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ n : num, `=_c` s t ==> (HAS_SIZE s n <=> HAS_SIZE t n)
  #|thm NUMSEG_CARD_LE = [n : num] |- ∀ s : 'A -> bool, `<=_c` (`..` 1 n) s <=> FINITE s ==> n <= CARD s
  #|thm CARD_LE_IMAGE = |- ∀ f : '?1 -> '?2, ∀ s : '?1 -> bool, `<=_c` (IMAGE f s) s
  #|thm CARD_LE_IMAGE_GEN = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, SUBSET t (IMAGE f s) ==> `<=_c` t s
  #|thm CARD_EQ_IMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> `=_c` (IMAGE f s) s
  #|thm CARD_GE_PREIMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, SUBSET t (IMAGE f s) ==> `<=_c` t (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) t) x))
  #|thm CARD_LE_PREIMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ IN (f x) t ∧ IN (f y) t ∧ f x = f y ==> x = y) ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) t) x)) t
  #|thm CARD_EQ_PREIMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ IN (f x) t ∧ IN (f y) t ∧ f x = f y ==> x = y) ∧ SUBSET t (IMAGE f s) ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) t) x)) t
  #|thm CARD_LE_IMAGES = |- ∀ f : 'A -> 'B, ∀ g : 'A -> 'C, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ g x = g y ==> f x = f y) ==> `<=_c` (IMAGE f s) (IMAGE g s)
  #|thm CARD_EQ_IMAGES = |- ∀ f : 'A -> 'B, ∀ g : 'A -> 'C, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ==> (f x = f y <=> g x = g y)) ==> `=_c` (IMAGE f s) (IMAGE g s)
  #|thm LE_C_IMAGE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t <=> s = EMPTY['A] ∨ (∃ f : 'B -> 'A, IMAGE f t = s)
  #|thm LE_C_IMAGE_SUBSET = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t <=> (∃ f : 'B -> 'A, SUBSET s (IMAGE f t))
  #|thm CARD_LE_SING = |- ∀ c : 'B, ∀ s : 'A -> bool, `<=_c` s (INSERT c EMPTY['B]) <=> (∃ a : 'A, SUBSET s (INSERT a EMPTY['A]))
  #|thm CARD_SING_LE = |- ∀ a : 'A, ∀ s : 'B -> bool, `<=_c` (INSERT a EMPTY['A]) s <=> ¬(s = EMPTY['B])
  #|thm CARD_EQ_ORDINAL_EXISTS = |- ∀ s : 'A -> bool, ∃ l : 'A -> 'A -> bool, ordinal l ∧ `=_c` (fld l) s
  #|thm WF_CARD_LT = |- WF `<_c`['A, 'A]
  #|thm add_c = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `+_c` s t = UNION (GSPEC (λ `GEN%PVAR%1` : sum('?1, '?2), ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s) (INL['?1, '?2] x))) (GSPEC (λ `GEN%PVAR%2` : sum('?1, '?2), ∃ y : '?2, SETSPEC `GEN%PVAR%2` (IN y t) (INR['?2, '?1] y)))
  #|thm mul_c = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `*_c` s t = GSPEC (λ `GEN%PVAR%1` : prod('?1, '?2), ∃ x : '?1, ∃ y : '?2, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y t) (x, y))
  #|thm CARD_LE_ADD = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `<=_c` s s' ∧ `<=_c` t t' ==> `<=_c` (`+_c` s t) (`+_c` s' t')
  #|thm CARD_LE_MUL = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `<=_c` s s' ∧ `<=_c` t t' ==> `<=_c` (`*_c` s t) (`*_c` s' t')
  #|thm CARD_FUNSPACE_LE = |- `<=_c` UNIV['A] UNIV['`A'`] ∧ `<=_c` UNIV['B] UNIV['`B'`] ==> `<=_c` UNIV['A -> 'B] UNIV['`A'` -> '`B'`]
  #|thm CARD_ADD_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> `=_c` (`+_c` s t) (`+_c` s' t')
  #|thm CARD_MUL_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> `=_c` (`*_c` s t) (`*_c` s' t')
  #|thm CARD_FUNSPACE_CONG = |- `=_c` UNIV['A] UNIV['`A'`] ∧ `=_c` UNIV['B] UNIV['`B'`] ==> `=_c` UNIV['A -> 'B] UNIV['`A'` -> '`B'`]
  #|thm MUL_C_UNIV = |- `*_c` UNIV['A] UNIV['B] = UNIV[prod('A, 'B)]
  #|thm CARD_FUNSPACE_CURRY = |- `=_c` UNIV['A -> 'B -> 'C] UNIV[prod('A, 'B) -> 'C]
  #|thm IN_CARD_ADD = [s : '?1 -> bool, t : '?2 -> bool] |- (∀ x : '?1, IN (INL['?1, '?2] x) (`+_c` s t) <=> IN x s) ∧ (∀ y : '?2, IN (INR['?2, '?1] y) (`+_c` s t) <=> IN y t)
  #|thm IN_CARD_MUL = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, ∀ x : '?1, ∀ y : '?2, IN (x, y) (`*_c` s t) <=> IN x s ∧ IN y t
  #|thm CARD_LE_SQUARE = |- ∀ s : 'A -> bool, `<=_c` s (`*_c` s s)
  #|thm CARD_SQUARE_NUM = |- `=_c` (`*_c` UNIV[num] UNIV[num]) UNIV[num]
  #|thm UNION_LE_ADD_C = |- ∀ s t : 'A -> bool, `<=_c` (UNION s t) (`+_c` s t)
  #|thm CARD_ADD_C = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> CARD (`+_c` s t) = CARD s + CARD t
  #|thm CARD_MUL_C = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> CARD (`*_c` s t) = CARD s * CARD t
  #|thm CARD_ADD_SYM = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` (`+_c` s t) (`+_c` t s)
  #|thm CARD_ADD_ASSOC = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`+_c` s (`+_c` t u)) (`+_c` (`+_c` s t) u)
  #|thm CARD_MUL_SYM = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` (`*_c` s t) (`*_c` t s)
  #|thm CARD_MUL_ASSOC = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`*_c` s (`*_c` t u)) (`*_c` (`*_c` s t) u)
  #|thm CARD_LDISTRIB = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`*_c` s (`+_c` t u)) (`+_c` (`*_c` s t) (`*_c` s u))
  #|thm CARD_RDISTRIB = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`*_c` (`+_c` s t) u) (`+_c` (`*_c` s u) (`*_c` t u))
  #|thm CARD_LE_ADDR = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s (`+_c` s t)
  #|thm CARD_LE_ADDL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` t (`+_c` s t)
  #|thm CARD_MUL_LID = |- ∀ a : 'A, ∀ t : 'B -> bool, `=_c` (`*_c` (INSERT a EMPTY['A]) t) t
  #|thm CARD_MUL_RID = |- ∀ s : 'A -> bool, ∀ b : 'B, `=_c` (`*_c` s (INSERT b EMPTY['B])) s
  #|thm CARD_ADD_LE_MUL_INFINITE = |- ∀ s : 'A -> bool, INFINITE s ==> `<=_c` (`+_c` s s) (`*_c` s s)
  #|thm CARD_DISJOINT_UNION = |- ∀ s t : 'A -> bool, INTER s t = EMPTY['A] ==> `=_c` (UNION s t) (`+_c` s t)
  #|thm CARD_LE_EXISTS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t <=> (∃ u : 'B -> bool, `=_c` t (`+_c` s u))
  #|thm CARD_LT_IMP_SUC_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ a : 'C, `<_c` s t ==> `<=_c` (`+_c` s (INSERT a EMPTY['C])) t
  #|thm CARD_SQUARE_INFINITE = |- ∀ k : 'A -> bool, INFINITE k ==> `=_c` (`*_c` k k) k
  #|thm CARD_ADD_FINITE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> FINITE (`+_c` s t)
  #|thm CARD_ADD_FINITE_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE (`+_c` s t) <=> FINITE s ∧ FINITE t
  #|thm CARD_MUL_FINITE = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, FINITE s ∧ FINITE t ==> FINITE (`*_c` s t)
  #|thm CARD_MUL_FINITE_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE (`*_c` s t) <=> s = EMPTY['A] ∨ t = EMPTY['B] ∨ FINITE s ∧ FINITE t
  #|thm CARD_MUL_ABSORB_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ `<=_c` s t ==> `<=_c` (`*_c` s t) t
  #|thm CARD_MUL2_ABSORB_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, INFINITE u ∧ `<=_c` s u ∧ `<=_c` t u ==> `<=_c` (`*_c` s t) u
  #|thm CARD_MUL2_ABSORB_LE_ALT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, (INFINITE s ∨ INFINITE t) ∧ `<=_c` s u ∧ `<=_c` t u ==> `<=_c` (`*_c` s t) u
  #|thm CARD_ADD_ABSORB_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ `<=_c` s t ==> `<=_c` (`+_c` s t) t
  #|thm CARD_ADD2_ABSORB_LE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, INFINITE u ∧ `<=_c` s u ∧ `<=_c` t u ==> `<=_c` (`+_c` s t) u
  #|thm CARD_MUL_ABSORB = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ ¬(s = EMPTY['A]) ∧ `<=_c` s t ==> `=_c` (`*_c` s t) t
  #|thm CARD_ADD_ABSORB_LEFT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ `<=_c` s t ==> `=_c` (`+_c` s t) t
  #|thm CARD_ADD_ABSORB_RIGHT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE s ∧ `<=_c` t s ==> `=_c` (`+_c` s t) s
  #|thm CARD_UNION_ABSORB_LEFT = |- ∀ s t : 'A -> bool, INFINITE t ∧ `<=_c` s t ==> `=_c` (UNION s t) t
  #|thm CARD_UNION_ABSORB_RIGHT = |- ∀ s t : 'A -> bool, INFINITE s ∧ `<=_c` t s ==> `=_c` (UNION s t) s
  #|thm CARD_ADD2_ABSORB_LT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, INFINITE u ∧ `<_c` s u ∧ `<_c` t u ==> `<_c` (`+_c` s t) u
  #|thm CARD_DIFF_ABSORB = |- ∀ s t : 'A -> bool, INFINITE s ∧ `<_c` t s ==> `=_c` (DIFF s t) s
  #|thm CARD_LT_ADD = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `<_c` s s' ∧ `<_c` t t' ==> `<_c` (`+_c` s t) (`+_c` s' t')
  #|thm CARD_LE_ADD_LCANCEL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, (FINITE s ∨ `<=_c` s u) ∧ `<=_c` (`+_c` s t) (`+_c` s u) ==> `<=_c` t u
  #|thm CARD_LE_ADD_LCANCEL_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, FINITE s ∨ `<=_c` s u ==> (`<=_c` (`+_c` s t) (`+_c` s u) <=> `<=_c` t u)
  #|thm CARD_LE_ADD_RCANCEL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, (FINITE u ∨ `<=_c` u t) ∧ `<=_c` (`+_c` s u) (`+_c` t u) ==> `<=_c` s t
  #|thm CARD_LE_ADD_RCANCEL_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, FINITE u ∨ `<=_c` u t ==> (`<=_c` (`+_c` s u) (`+_c` t u) <=> `<=_c` s t)
  #|thm CARD_EQ_ADD_LCANCEL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, (FINITE s ∨ `<=_c` s t ∧ `<=_c` s u) ∧ `=_c` (`+_c` s t) (`+_c` s u) ==> `=_c` t u
  #|thm CARD_EQ_ADD_LCANCEL_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, FINITE s ∨ `<=_c` s t ∧ `<=_c` s u ==> (`=_c` (`+_c` s t) (`+_c` s u) <=> `=_c` t u)
  #|thm CARD_EQ_ADD_RCANCEL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, (FINITE u ∨ `<=_c` u s ∧ `<=_c` u t) ∧ `=_c` (`+_c` s u) (`+_c` t u) ==> `=_c` s t
  #|thm CARD_EQ_ADD_RCANCEL_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, FINITE u ∨ `<=_c` u s ∧ `<=_c` u t ==> (`=_c` (`+_c` s u) (`+_c` t u) <=> `=_c` s t)
  #|thm CARD_LE_UNIONS2 = |- ∀ u : ('A -> bool) -> bool, ∀ k : 'B -> bool, ∀ l : 'C -> bool, `<=_c` u k ∧ (∀ s : 'A -> bool, IN s u ==> `<=_c` s l) ==> `<=_c` (UNIONS u) (`*_c` k l)
  #|thm CARD_LE_UNIONS = |- ∀ k : 'B -> bool, ∀ u : ('A -> bool) -> bool, INFINITE k ∧ `<=_c` u k ∧ (∀ s : 'A -> bool, IN s u ==> `<=_c` s k) ==> `<=_c` (UNIONS u) k
  #|thm CARD_LE_DISJOINT_UNIONS = |- ∀ s : ('A -> bool) -> bool, ∀ t : 'B -> bool, pairwise DISJOINT['A] s ∧ (∀ u : 'A -> bool, IN u s ==> `<=_c` t u) ==> `<=_c` (`*_c` s t) (UNIONS s)
  #|thm CARD_EQ_DISJOINT_UNIONS = |- ∀ s : ('A -> bool) -> bool, ∀ t : 'B -> bool, pairwise DISJOINT['A] s ∧ (∀ u : 'A -> bool, IN u s ==> `=_c` u t) ==> `=_c` (UNIONS s) (`*_c` s t)
  #|thm CARD_EQ_IMAGE_MUL_FIBRES = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'C -> bool, (∀ x : 'A, IN x s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ z : 'A, SETSPEC `GEN%PVAR%1` (IN z s ∧ f z = f x) z)) t) ==> `=_c` (`*_c` (IMAGE f s) t) s
  #|thm CARD_DIFF_CONG = |- ∀ s s' : 'A -> bool, ∀ t t' : 'B -> bool, SUBSET s' s ∧ SUBSET t' t ∧ `=_c` s t ∧ `=_c` s' t' ∧ (INFINITE s ==> `<_c` s' s) ==> `=_c` (DIFF s s') (DIFF t t')
  #|thm EQ_C_BIJECTIONS_DISJOINT = |- ∀ s s' : 'A -> bool, ∀ t t' : 'B -> bool, DISJOINT s s' ∧ DISJOINT t t' ==> (`=_c` s t ∧ `=_c` s' t' <=> (∃ f : 'A -> 'B, ∃ g : 'B -> 'A, (∀ x : 'A, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t ==> IN (g y) s ∧ f (g y) = y) ∧ (∀ x : 'A, IN x s' ==> IN (f x) t' ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t' ==> IN (g y) s' ∧ f (g y) = y)))
  #|thm EQ_C_BIJECTIONS_SUBSETS = |- ∀ s s' : 'A -> bool, ∀ t t' : 'B -> bool, SUBSET s' s ∧ SUBSET t' t ==> (`=_c` s' t' ∧ `=_c` (DIFF s s') (DIFF t t') <=> (∃ f : 'A -> 'B, ∃ g : 'B -> 'A, (∀ x : 'A, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t ==> IN (g y) s ∧ f (g y) = y) ∧ IMAGE f s' = t' ∧ IMAGE g t' = s'))
  #|thm EQ_C_BIJECTIONS_SUBSETS_LT = |- ∀ s s' : 'A -> bool, ∀ t t' : 'B -> bool, SUBSET s' s ∧ SUBSET t' t ∧ (INFINITE s ==> `<_c` s' s) ==> (`=_c` s t ∧ `=_c` s' t' <=> (∃ f : 'A -> 'B, ∃ g : 'B -> 'A, (∀ x : 'A, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t ==> IN (g y) s ∧ f (g y) = y) ∧ IMAGE f s' = t' ∧ IMAGE g t' = s'))
  #|thm EQ_C_BIJECTIONS_EXTEND = |- ∀ f : 'A -> 'B, ∀ g : 'B -> 'A, ∀ s s' : 'A -> bool, ∀ t t' : 'B -> bool, SUBSET s s' ∧ SUBSET t t' ∧ `=_c` (DIFF s' s) (DIFF t' t) ∧ (∀ x : 'A, IN x s ==> IN (f x) t ∧ g (f x) = x) ∧ (∀ y : 'B, IN y t ==> IN (g y) s ∧ f (g y) = y) ==> (∃ f' : 'A -> 'B, ∃ g' : 'B -> 'A, (∀ x : 'A, IN x s' ==> IN (f' x) t' ∧ g' (f' x) = x) ∧ (∀ y : 'B, IN y t' ==> IN (g' y) s' ∧ f' (g' y) = y) ∧ (∀ x : 'A, IN x s ==> f' x = f x) ∧ (∀ y : 'B, IN y t ==> g' y = g y))
  #|thm EQ_C_INVOLUTION = |- ∀ f : 'A -> 'A, ∀ s t : 'A -> bool, (∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ x : 'A, IN x t ==> IN (f x) s) ∧ (∀ x : 'A, IN x s ∨ IN x t ==> f (f x) = x) ==> `=_c` s t
  #|thm CARD_MUL_LT_LEMMA = |- ∀ s : '?1 -> bool, ∀ t : 'B -> bool, ∀ u : '?2 -> bool, `<=_c` s t ∧ `<_c` t u ∧ INFINITE u ==> `<_c` (`*_c` s t) u
  #|thm CARD_MUL_LT_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : '?1 -> bool, `<_c` s u ∧ `<_c` t u ∧ INFINITE u ==> `<_c` (`*_c` s t) u
  #|thm CANTOR_THM = |- ∀ s : 'A -> bool, `<_c` s (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s) t))
  #|thm CANTOR_THM_UNIV = |- `<_c` UNIV['A] UNIV['A -> bool]
  #|thm NUM_COUNTABLE = |- COUNTABLE UNIV[num]
  #|thm COUNTABLE_ALT = |- ∀ s : '?1 -> bool, COUNTABLE s <=> `<=_c` s UNIV[num]
  #|thm COUNTABLE_CASES = |- ∀ s : '?1 -> bool, COUNTABLE s <=> FINITE s ∨ `=_c` s UNIV[num]
  #|thm CARD_LE_COUNTABLE = |- ∀ s : '?1 -> bool, ∀ t : 'A -> bool, COUNTABLE t ∧ `<=_c` s t ==> COUNTABLE s
  #|thm CARD_EQ_COUNTABLE = |- ∀ s : '?1 -> bool, ∀ t : 'A -> bool, COUNTABLE t ∧ `=_c` s t ==> COUNTABLE s
  #|thm CARD_COUNTABLE_CONG = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, `=_c` s t ==> (COUNTABLE s <=> COUNTABLE t)
  #|thm COUNTABLE_SUBSET = |- ∀ s t : 'A -> bool, COUNTABLE t ∧ SUBSET s t ==> COUNTABLE s
  #|thm COUNTABLE_RESTRICT = |- ∀ s P : '?1 -> bool, COUNTABLE s ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : '?1, ∃ x : '?1, SETSPEC `GEN%PVAR%1` (IN x s ∧ P x) x))
  #|thm COUNTABLE_SUBSET_NUM = |- ∀ s : num -> bool, COUNTABLE s
  #|thm FINITE_IMP_COUNTABLE = |- ∀ s : '?1 -> bool, FINITE s ==> COUNTABLE s
  #|thm CARD_LE_COUNTABLE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE s ∧ INFINITE t ==> `<=_c` s t
  #|thm CARD_LT_COUNTABLE_UNCOUNTABLE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE s ∧ ¬COUNTABLE t ==> `<_c` s t
  #|thm COUNTABLE_IMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, COUNTABLE s ==> COUNTABLE (IMAGE f s)
  #|thm COUNTABLE_IMAGE_INJ_GENERAL = |- ∀ f : 'A -> 'B, ∀ A : 'B -> bool, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ∧ COUNTABLE A ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN (f x) A) x))
  #|thm COUNTABLE_IMAGE_INJ_EQ = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y) ==> (COUNTABLE (IMAGE f s) <=> COUNTABLE s)
  #|thm COUNTABLE_IMAGE_INJ = |- ∀ f : 'A -> 'B, ∀ A : 'B -> bool, (∀ x y : 'A, f x = f y ==> x = y) ∧ COUNTABLE A ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN (f x) A) x))
  #|thm COUNTABLE_EMPTY = |- COUNTABLE EMPTY['?1]
  #|thm COUNTABLE_INTER = |- ∀ s t : '?1 -> bool, COUNTABLE s ∨ COUNTABLE t ==> COUNTABLE (INTER s t)
  #|thm COUNTABLE_UNION_IMP = |- ∀ s t : 'A -> bool, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (UNION s t)
  #|thm COUNTABLE_UNION = |- ∀ s t : 'A -> bool, COUNTABLE (UNION s t) <=> COUNTABLE s ∧ COUNTABLE t
  #|thm COUNTABLE_SING = |- ∀ x : '?1, COUNTABLE (INSERT x EMPTY['?1])
  #|thm COUNTABLE_INSERT = |- ∀ x : '?1, ∀ s : '?1 -> bool, COUNTABLE (INSERT x s) <=> COUNTABLE s
  #|thm COUNTABLE_DELETE = |- ∀ x : 'A, ∀ s : 'A -> bool, COUNTABLE (DELETE s x) <=> COUNTABLE s
  #|thm COUNTABLE_DIFF_FINITE = |- ∀ s t : '?1 -> bool, FINITE s ==> (COUNTABLE (DIFF t s) <=> COUNTABLE t)
  #|thm COUNTABLE_DIFF = |- ∀ s t : 'A -> bool, COUNTABLE s ==> COUNTABLE (DIFF s t)
  #|thm COUNTABLE_CROSS = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (CROSS s t)
  #|thm COUNTABLE_AS_IMAGE_SUBSET = |- ∀ s : '?1 -> bool, COUNTABLE s ==> (∃ f : num -> '?1, SUBSET s (IMAGE f UNIV[num]))
  #|thm COUNTABLE_AS_IMAGE_SUBSET_EQ = |- ∀ s : 'A -> bool, COUNTABLE s <=> (∃ f : num -> 'A, SUBSET s (IMAGE f UNIV[num]))
  #|thm COUNTABLE_AS_IMAGE = |- ∀ s : 'A -> bool, COUNTABLE s ∧ ¬(s = EMPTY['A]) ==> (∃ f : num -> 'A, s = IMAGE f UNIV[num])
  #|thm FORALL_COUNTABLE_AS_IMAGE = [P : ('?1 -> bool) -> bool] |- (∀ d : '?1 -> bool, COUNTABLE d ==> P d) <=> P EMPTY['?1] ∧ (∀ f : num -> '?1, P (IMAGE f UNIV[num]))
  #|thm COUNTABLE_AS_INJECTIVE_IMAGE = |- ∀ s : '?1 -> bool, COUNTABLE s ∧ INFINITE s ==> (∃ f : num -> '?1, s = IMAGE f UNIV[num] ∧ (∀ m n : num, f m = f n ==> m = n))
  #|thm COUNTABLE_AS_IMAGE_NUM_SUBSET = |- ∀ s : 'A -> bool, COUNTABLE s <=> (∃ f : num -> 'A, ∃ k : num -> bool, s = IMAGE f k)
  #|thm COUNTABLE_AS_INJECTIVE_IMAGE_SUBSET = |- ∀ s : 'A -> bool, COUNTABLE s <=> (∃ f : num -> 'A, ∃ k : num -> bool, s = IMAGE f k ∧ (∀ m n : num, IN m k ∧ IN n k ∧ f m = f n ==> m = n))
  #|thm COUNTABLE_UNIONS = |- ∀ A : ('A -> bool) -> bool, COUNTABLE A ∧ (∀ s : 'A -> bool, IN s A ==> COUNTABLE s) ==> COUNTABLE (UNIONS A)
  #|thm COUNTABLE_PRODUCT_DEPENDENT = |- ∀ f : 'A -> 'B -> 'C, ∀ s : 'A -> bool, ∀ t : 'A -> 'B -> bool, COUNTABLE s ∧ (∀ x : 'A, IN x s ==> COUNTABLE (t x)) ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'C, ∃ x : 'A, ∃ y : 'B, SETSPEC `GEN%PVAR%1` (IN x s ∧ IN y (t x)) (f x y)))
  #|thm COUNTABLE_CARD_ADD = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (`+_c` s t)
  #|thm COUNTABLE_CARD_ADD_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE (`+_c` s t) <=> COUNTABLE s ∧ COUNTABLE t
  #|thm COUNTABLE_CARD_MUL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (`*_c` s t)
  #|thm COUNTABLE_CARD_MUL_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE (`*_c` s t) <=> s = EMPTY['A] ∨ t = EMPTY['B] ∨ COUNTABLE s ∧ COUNTABLE t
  #|thm CARD_EQ_PCROSS = |- ∀ s : cart('A, 'M) -> bool, ∀ t : cart('A, 'N) -> bool, `=_c` (PCROSS s t) (`*_c` s t)
  #|thm COUNTABLE_PCROSS_EQ = |- ∀ s : cart('A, 'M) -> bool, ∀ t : cart('A, 'N) -> bool, COUNTABLE (PCROSS s t) <=> s = EMPTY[cart('A, 'M)] ∨ t = EMPTY[cart('A, 'N)] ∨ COUNTABLE s ∧ COUNTABLE t
  #|thm COUNTABLE_PCROSS = |- ∀ s : cart('A, 'M) -> bool, ∀ t : cart('A, 'N) -> bool, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (PCROSS s t)
  #|thm INT_COUNTABLE = |- COUNTABLE UNIV[int]
  #|thm CARD_EQ_INT_NUM = |- `=_c` UNIV[int] UNIV[num]
  #|thm int_INFINITE = |- INFINITE UNIV[int]
  #|thm COUNTABLE_CART = |- ∀ P : num -> 'A -> bool, (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (P i x) x))) ==> COUNTABLE (GSPEC (λ `GEN%PVAR%2` : cart('A, 'N), ∃ v : cart('A, 'N), SETSPEC `GEN%PVAR%2` (∀ i : num, 1 <= i ∧ i <= dimindex UNIV['N] ==> P i (`$` v i)) v))
  #|thm EXISTS_COUNTABLE_SUBSET_IMAGE_INJ = |- ∀ P : ('?1 -> bool) -> bool, ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, (∃ t : '?1 -> bool, COUNTABLE t ∧ SUBSET t (IMAGE f s) ∧ P t) <=> (∃ t : '?2 -> bool, COUNTABLE t ∧ SUBSET t s ∧ (∀ x y : '?2, IN x t ∧ IN y t ==> (f x = f y <=> x = y)) ∧ P (IMAGE f t))
  #|thm FORALL_COUNTABLE_SUBSET_IMAGE_INJ = |- ∀ P : ('?1 -> bool) -> bool, ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, (∀ t : '?1 -> bool, COUNTABLE t ∧ SUBSET t (IMAGE f s) ==> P t) <=> (∀ t : '?2 -> bool, COUNTABLE t ∧ SUBSET t s ∧ (∀ x y : '?2, IN x t ∧ IN y t ==> (f x = f y <=> x = y)) ==> P (IMAGE f t))
  #|thm EXISTS_COUNTABLE_SUBSET_IMAGE = |- ∀ P : ('?1 -> bool) -> bool, ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, (∃ t : '?1 -> bool, COUNTABLE t ∧ SUBSET t (IMAGE f s) ∧ P t) <=> (∃ t : '?2 -> bool, COUNTABLE t ∧ SUBSET t s ∧ P (IMAGE f t))
  #|thm FORALL_COUNTABLE_SUBSET_IMAGE = |- ∀ P : ('?1 -> bool) -> bool, ∀ f : '?2 -> '?1, ∀ s : '?2 -> bool, (∀ t : '?1 -> bool, COUNTABLE t ∧ SUBSET t (IMAGE f s) ==> P t) <=> (∀ t : '?2 -> bool, COUNTABLE t ∧ SUBSET t s ==> P (IMAGE f t))
  #|thm COUNTABLE_SUBSET_IMAGE = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, ∀ t : 'B -> bool, COUNTABLE t ∧ SUBSET t (IMAGE f s) <=> (∃ s' : 'A -> bool, COUNTABLE s' ∧ SUBSET s' s ∧ t = IMAGE f s')
  #|thm COUNTABLE_IMAGE_EQ = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, COUNTABLE (IMAGE f s) <=> (∃ t : 'A -> bool, COUNTABLE t ∧ SUBSET t s ∧ IMAGE f s = IMAGE f t)
  #|thm COUNTABLE_IMAGE_EQ_INJ = |- ∀ f : 'A -> 'B, ∀ s : 'A -> bool, COUNTABLE (IMAGE f s) <=> (∃ t : 'A -> bool, COUNTABLE t ∧ SUBSET t s ∧ IMAGE f s = IMAGE f t ∧ (∀ x y : 'A, IN x t ∧ IN y t ==> (f x = f y <=> x = y)))
  #|thm COUNTABLE_FLD = |- ∀ l : 'A -> 'A -> bool, COUNTABLE (fld l) <=> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A), ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (l x y) (x, y)))
  #|thm COUNTABLE_UNION_OF_EMPTY = |- ∀ P : ('A -> bool) -> bool, UNION_OF COUNTABLE['A -> bool] P EMPTY['A]
  #|thm COUNTABLE_INTERSECTION_OF_EMPTY = |- ∀ P : ('A -> bool) -> bool, INTERSECTION_OF COUNTABLE['A -> bool] P UNIV['A]
  #|thm COUNTABLE_UNION_OF_INC = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, P s ==> UNION_OF COUNTABLE['A -> bool] P s
  #|thm COUNTABLE_INTERSECTION_OF_INC = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, P s ==> INTERSECTION_OF COUNTABLE['A -> bool] P s
  #|thm COUNTABLE_UNION_OF_COMPLEMENT = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, UNION_OF COUNTABLE['A -> bool] P s <=> INTERSECTION_OF COUNTABLE['A -> bool] (λ s : 'A -> bool, P (DIFF UNIV['A] s)) (DIFF UNIV['A] s)
  #|thm COUNTABLE_INTERSECTION_OF_COMPLEMENT = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, INTERSECTION_OF COUNTABLE['A -> bool] P s <=> UNION_OF COUNTABLE['A -> bool] (λ s : 'A -> bool, P (DIFF UNIV['A] s)) (DIFF UNIV['A] s)
  #|thm COUNTABLE_UNION_OF_EXPLICIT = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, P EMPTY['A] ==> (UNION_OF COUNTABLE['A -> bool] P s <=> (∃ t : num -> 'A -> bool, (∀ n : num, P (t n)) ∧ UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (t n))) = s))
  #|thm COUNTABLE_UNION_OF_ASCENDING = |- ∀ P : ('A -> bool) -> bool, ∀ s : 'A -> bool, P EMPTY['A] ∧ (∀ t u : 'A -> bool, P t ∧ P u ==> P (UNION t u)) ==> (UNION_OF COUNTABLE['A -> bool] P s <=> (∃ t : num -> 'A -> bool, (∀ n : num, P (t n)) ∧ (∀ n : num, SUBSET (t n) (t (SUC n))) ∧ UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (t n))) = s))
  #|thm COUNTABLE_UNION_OF_IDEMPOT = |- ∀ P : ('A -> bool) -> bool, UNION_OF COUNTABLE['A -> bool] (UNION_OF COUNTABLE['A -> bool] P) = UNION_OF COUNTABLE['A -> bool] P
  #|thm COUNTABLE_INTERSECTION_OF_IDEMPOT = |- ∀ P : ('A -> bool) -> bool, INTERSECTION_OF COUNTABLE['A -> bool] (INTERSECTION_OF COUNTABLE['A -> bool] P) = INTERSECTION_OF COUNTABLE['A -> bool] P
  #|thm COUNTABLE_UNION_OF_UNIONS = |- ∀ P u : ('A -> bool) -> bool, COUNTABLE u ∧ (∀ s : 'A -> bool, IN s u ==> UNION_OF COUNTABLE['A -> bool] P s) ==> UNION_OF COUNTABLE['A -> bool] P (UNIONS u)
  #|thm COUNTABLE_UNION_OF_UNION = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, UNION_OF COUNTABLE['?1 -> bool] P s ∧ UNION_OF COUNTABLE['?1 -> bool] P t ==> UNION_OF COUNTABLE['?1 -> bool] P (UNION s t)
  #|thm COUNTABLE_INTERSECTION_OF_INTERS = |- ∀ P u : ('A -> bool) -> bool, COUNTABLE u ∧ (∀ s : 'A -> bool, IN s u ==> INTERSECTION_OF COUNTABLE['A -> bool] P s) ==> INTERSECTION_OF COUNTABLE['A -> bool] P (INTERS u)
  #|thm COUNTABLE_INTERSECTION_OF_INTER = |- ∀ P : ('?1 -> bool) -> bool, ∀ s t : '?1 -> bool, INTERSECTION_OF COUNTABLE['?1 -> bool] P s ∧ INTERSECTION_OF COUNTABLE['?1 -> bool] P t ==> INTERSECTION_OF COUNTABLE['?1 -> bool] P (INTER s t)
  #|thm COUNTABLE_UNION_OF_INTER_EQ = |- ∀ P : ('A -> bool) -> bool, (∀ s t : 'A -> bool, UNION_OF COUNTABLE['A -> bool] P s ∧ UNION_OF COUNTABLE['A -> bool] P t ==> UNION_OF COUNTABLE['A -> bool] P (INTER s t)) <=> (∀ s t : 'A -> bool, P s ∧ P t ==> UNION_OF COUNTABLE['A -> bool] P (INTER s t))
  #|thm COUNTABLE_UNION_OF_INTER = |- ∀ P : ('A -> bool) -> bool, (∀ s t : 'A -> bool, P s ∧ P t ==> P (INTER s t)) ==> (∀ s t : 'A -> bool, UNION_OF COUNTABLE['A -> bool] P s ∧ UNION_OF COUNTABLE['A -> bool] P t ==> UNION_OF COUNTABLE['A -> bool] P (INTER s t))
  #|thm COUNTABLE_INTERSECTION_OF_UNION_EQ = |- ∀ P : ('A -> bool) -> bool, (∀ s t : 'A -> bool, INTERSECTION_OF COUNTABLE['A -> bool] P s ∧ INTERSECTION_OF COUNTABLE['A -> bool] P t ==> INTERSECTION_OF COUNTABLE['A -> bool] P (UNION s t)) <=> (∀ s t : 'A -> bool, P s ∧ P t ==> INTERSECTION_OF COUNTABLE['A -> bool] P (UNION s t))
  #|thm COUNTABLE_INTERSECTION_OF_UNION = |- ∀ P : ('A -> bool) -> bool, (∀ s t : 'A -> bool, P s ∧ P t ==> P (UNION s t)) ==> (∀ s t : 'A -> bool, INTERSECTION_OF COUNTABLE['A -> bool] P s ∧ INTERSECTION_OF COUNTABLE['A -> bool] P t ==> INTERSECTION_OF COUNTABLE['A -> bool] P (UNION s t))
  #|thm COUNTABLE_INTERSECTION_OF_UNIONS_NONEMPTY = |- ∀ P u : ('A -> bool) -> bool, (∀ s t : 'A -> bool, P s ∧ P t ==> P (UNION s t)) ∧ FINITE u ∧ ¬(u = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s u ==> INTERSECTION_OF COUNTABLE['A -> bool] P s) ==> INTERSECTION_OF COUNTABLE['A -> bool] P (UNIONS u)
  #|thm COUNTABLE_INTERSECTION_OF_UNIONS = |- ∀ P u : ('A -> bool) -> bool, INTERSECTION_OF COUNTABLE['A -> bool] P EMPTY['A] ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (UNION s t)) ∧ FINITE u ∧ (∀ s : 'A -> bool, IN s u ==> INTERSECTION_OF COUNTABLE['A -> bool] P s) ==> INTERSECTION_OF COUNTABLE['A -> bool] P (UNIONS u)
  #|thm COUNTABLE_UNION_OF_INTERS_NONEMPTY = |- ∀ P u : ('A -> bool) -> bool, (∀ s t : 'A -> bool, P s ∧ P t ==> P (INTER s t)) ∧ FINITE u ∧ ¬(u = EMPTY['A -> bool]) ∧ (∀ s : 'A -> bool, IN s u ==> UNION_OF COUNTABLE['A -> bool] P s) ==> UNION_OF COUNTABLE['A -> bool] P (INTERS u)
  #|thm COUNTABLE_UNION_OF_INTERS = |- ∀ P u : ('A -> bool) -> bool, UNION_OF COUNTABLE['A -> bool] P UNIV['A] ∧ (∀ s t : 'A -> bool, P s ∧ P t ==> P (INTER s t)) ∧ FINITE u ∧ (∀ s : 'A -> bool, IN s u ==> UNION_OF COUNTABLE['A -> bool] P s) ==> UNION_OF COUNTABLE['A -> bool] P (INTERS u)
  #|thm COUNTABLE_DISJOINT_UNION_OF_IDEMPOT = |- ∀ P : ('A -> bool) -> bool, UNION_OF (INTER COUNTABLE['A -> bool] (pairwise DISJOINT['A])) (UNION_OF (INTER COUNTABLE['A -> bool] (pairwise DISJOINT['A])) P) = UNION_OF (INTER COUNTABLE['A -> bool] (pairwise DISJOINT['A])) P
  #|thm COUNTABLE_ASCENDING_CHAIN = |- ∀ f : ('A -> bool) -> bool, COUNTABLE f ∧ ¬(f = EMPTY['A -> bool]) ∧ (∀ s t : 'A -> bool, IN s f ∧ IN t f ==> SUBSET s t ∨ SUBSET t s) ==> (∃ u : num -> 'A -> bool, (∀ n : num, IN (u n) f) ∧ (∀ n : num, SUBSET (u n) (u (SUC n))) ∧ UNIONS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (u n))) = UNIONS f)
  #|thm COUNTABLE_DESCENDING_CHAIN = |- ∀ f : ('A -> bool) -> bool, COUNTABLE f ∧ ¬(f = EMPTY['A -> bool]) ∧ (∀ s t : 'A -> bool, IN s f ∧ IN t f ==> SUBSET s t ∨ SUBSET t s) ==> (∃ u : num -> 'A -> bool, (∀ n : num, IN (u n) f) ∧ (∀ n : num, SUBSET (u (SUC n)) (u n)) ∧ INTERS (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ n : num, SETSPEC `GEN%PVAR%1` (IN n UNIV[num]) (u n))) = INTERS f)
  #|thm CARD_EQ_LIST_GEN = |- ∀ s : 'A -> bool, INFINITE s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (∀ x : 'A, MEM x l ==> IN x s) l)) s
  #|thm CARD_EQ_LIST = |- INFINITE UNIV['A] ==> `=_c` UNIV[list('A)] UNIV['A]
  #|thm CARD_EQ_CART = |- INFINITE UNIV['A] ==> `=_c` UNIV[cart('A, 'N)] UNIV['A]
  #|thm CARD_EQ_REAL = |- `=_c` UNIV[real] UNIV[num -> bool]
  #|thm UNCOUNTABLE_REAL = |- ¬COUNTABLE UNIV[real]
  #|thm CARD_EQ_REAL_IMP_UNCOUNTABLE = |- ∀ s : '?1 -> bool, `=_c` s UNIV[real] ==> ¬COUNTABLE s
  #|thm COUNTABLE_IMP_CARD_LT_REAL = |- ∀ s : 'A -> bool, COUNTABLE s ==> `<_c` s UNIV[real]
  #|thm CARD_LT_NUM_REAL = |- `<_c` UNIV[num] UNIV[real]
  #|thm CARD_EQ_REAL_SUBSET = |- ∀ s : real -> bool, ∀ a b : real, real_lt a b ∧ (∀ x : real, real_lt a x ∧ real_lt x b ==> IN x s) ==> `=_c` s UNIV[real]
  #|thm exp_c = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `^_c` s t = GSPEC (λ `GEN%PVAR%1` : 'B -> 'A, ∃ f : 'B -> 'A, SETSPEC `GEN%PVAR%1` ((∀ x : 'B, IN x t ==> IN (f x) s) ∧ (∀ x : 'B, ¬IN x t ==> f x = `@` (λ y : 'A, F))) f)
  #|thm EXP_C = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `^_c` s t = GSPEC (λ `GEN%PVAR%1` : 'B -> 'A, ∃ f : 'B -> 'A, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f t) s ∧ EXTENSIONAL t f) f)
  #|thm CARD_EXP_UNIV = |- `^_c` UNIV['A] UNIV['B] = UNIV['B -> 'A]
  #|thm CARD_EXP_GRAPH = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` (`^_c` s t) (GSPEC (λ `GEN%PVAR%1` : 'B -> 'A -> bool, ∃ R : 'B -> 'A -> bool, SETSPEC `GEN%PVAR%1` ((∀ x : 'B, ∀ y : 'A, R x y ==> IN x t ∧ IN y s) ∧ (∀ x : 'B, IN x t ==> (∃! y : 'A, R x y))) R))
  #|thm CARD_EXP_GRAPH_PAIRED = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` (`^_c` s t) (GSPEC (λ `GEN%PVAR%1` : prod('B, 'A) -> bool, ∃ R : prod('B, 'A) -> bool, SETSPEC `GEN%PVAR%1` ((∀ x : 'B, ∀ y : 'A, R (x, y) ==> IN x t ∧ IN y s) ∧ (∀ x : 'B, IN x t ==> (∃! y : 'A, R (x, y)))) R))
  #|thm CARD_EXP_0 = |- ∀ s : 'A -> bool, ∀ c : 'C, `=_c` (`^_c` s EMPTY['B]) (INSERT c EMPTY['C])
  #|thm CARD_EXP_ZERO = |- ∀ s : 'B -> bool, ∀ c : 'C, `=_c` (`^_c` EMPTY['A] s) (COND (s = EMPTY['B]) (INSERT c EMPTY['C]) EMPTY['C])
  #|thm CARD_EXP_ADD = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`^_c` s (`+_c` t u)) (`*_c` (`^_c` s t) (`^_c` s u))
  #|thm CARD_EXP_MUL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`^_c` s (`*_c` t u)) (`^_c` (`^_c` s t) u)
  #|thm CARD_MUL_EXP = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ u : 'C -> bool, `=_c` (`^_c` (`*_c` s t) u) (`*_c` (`^_c` s u) (`^_c` t u))
  #|thm CARD_EXP_SING = |- ∀ s : 'A -> bool, ∀ b : 'B, `=_c` (`^_c` s (INSERT b EMPTY['B])) s
  #|thm CARD_LE_EXP_LEFT = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, `<=_c` s s' ==> `<=_c` (`^_c` s t) (`^_c` s' t)
  #|thm CARD_LE_EXP_RIGHT = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ t' : 'C -> bool, ¬(s = EMPTY['A]) ∧ `<=_c` t t' ==> `<=_c` (`^_c` s t) (`^_c` s t')
  #|thm CARD_LE_EXP = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, ¬(s = EMPTY['A]) ∧ `<=_c` s s' ∧ `<=_c` t t' ==> `<=_c` (`^_c` s t) (`^_c` s' t')
  #|thm CARD_EXP_CONG = |- ∀ s : 'A -> bool, ∀ s' : 'B -> bool, ∀ t : 'C -> bool, ∀ t' : 'D -> bool, `=_c` s s' ∧ `=_c` t t' ==> `=_c` (`^_c` s t) (`^_c` s' t')
  #|thm CARD_EXP_FINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> FINITE (`^_c` s t)
  #|thm CARD_EXP_C = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE s ∧ FINITE t ==> CARD (`^_c` s t) = EXP (CARD s) (CARD t)
  #|thm CARD_EXP_POWERSET = |- ∀ s : 'A -> bool, `=_c` (`^_c` UNIV[bool] s) (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s) t))
  #|thm CARD_EXP_CANTOR = |- ∀ s : 'A -> bool, `<_c` s (`^_c` UNIV[bool] s)
  #|thm CARD_EXP_ABSORB = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE t ∧ `<=_c` UNIV[bool] s ∧ `<=_c` s (`^_c` UNIV[bool] t) ==> `=_c` (`^_c` s t) (`^_c` UNIV[bool] t)
  #|thm CARD_EXP_LE_REAL = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s UNIV[real] ∧ COUNTABLE t ==> `<=_c` (`^_c` s t) UNIV[real]
  #|thm CARD_EXP_EQ_REAL = |- ∀ s : 'A -> bool, COUNTABLE s ∧ ¬(s = EMPTY['A]) ==> `=_c` (`^_c` UNIV[real] s) UNIV[real]
  #|thm CARD_EQ_RESTRICTED_POWERSET = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET k s ∧ `=_c` k t) k)) (COND (`<=_c` t s) (`^_c` s t) EMPTY['B -> 'A])
  #|thm CARD_EQ_LIMITED_POWERSET = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE s ==> COND (`<=_c` t s) (`=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET k s ∧ `<=_c` k t) k)) (`^_c` s t)) (`=_c` (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ k : 'A -> bool, SETSPEC `GEN%PVAR%2` (SUBSET k s ∧ `<=_c` k t) k)) (`^_c` UNIV[bool] s))
  #|thm CARD_EQ_FULLSIZE_POWERSET = |- ∀ s : 'A -> bool, INFINITE s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ `=_c` t s) t)) (GSPEC (λ `GEN%PVAR%2` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%2` (SUBSET t s) t))
  #|thm CARD_EQ_EXP_INFINITE_FINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, INFINITE s ∧ FINITE t ∧ ¬(t = EMPTY['B]) ==> `=_c` (`^_c` s t) s
  #|thm CARD_EQ_FINITE_SUBSETS = |- ∀ s : 'A -> bool, INFINITE s ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ FINITE t) t)) s
  #|thm CARD_LE_LIST = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (∀ x : 'A, MEM x l ==> IN x s) l)) (GSPEC (λ `GEN%PVAR%2` : list('B), ∃ l : list('B), SETSPEC `GEN%PVAR%2` (∀ x : 'B, MEM x l ==> IN x t) l))
  #|thm CARD_LE_SUBPOWERSET = [P : ('A -> bool) -> bool, Q : ('B -> bool) -> bool] |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ∧ (∀ f : 'A -> 'B, ∀ s : 'A -> bool, P s ==> Q (IMAGE f s)) ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ u : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET u s ∧ P u) u)) (GSPEC (λ `GEN%PVAR%2` : 'B -> bool, ∃ v : 'B -> bool, SETSPEC `GEN%PVAR%2` (SUBSET v t ∧ Q v) v))
  #|thm CARD_LE_FINITE_SUBSETS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ u : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET u s ∧ FINITE u) u)) (GSPEC (λ `GEN%PVAR%2` : 'B -> bool, ∃ v : 'B -> bool, SETSPEC `GEN%PVAR%2` (SUBSET v t ∧ FINITE v) v))
  #|thm CARD_LE_COUNTABLE_SUBSETS = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ u : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET u s ∧ COUNTABLE u) u)) (GSPEC (λ `GEN%PVAR%2` : 'B -> bool, ∃ v : 'B -> bool, SETSPEC `GEN%PVAR%2` (SUBSET v t ∧ COUNTABLE v) v))
  #|thm CARD_LE_POWERSET = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `<=_c` s t ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ u : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET u s) u)) (GSPEC (λ `GEN%PVAR%2` : 'B -> bool, ∃ v : 'B -> bool, SETSPEC `GEN%PVAR%2` (SUBSET v t) v))
  #|thm CARD_POWERSET_CONG = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, `=_c` s t ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ u : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET u s) u)) (GSPEC (λ `GEN%PVAR%2` : 'B -> bool, ∃ v : 'B -> bool, SETSPEC `GEN%PVAR%2` (SUBSET v t) v))
  #|thm COUNTABLE_LIST_GEN = |- ∀ s : 'A -> bool, COUNTABLE s ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (∀ x : 'A, MEM x l ==> IN x s) l))
  #|thm COUNTABLE_LIST = |- COUNTABLE UNIV['A] ==> COUNTABLE UNIV[list('A)]
  #|thm COUNTABLE_FINITE_SUBSETS = |- ∀ s : 'A -> bool, COUNTABLE s ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ FINITE t) t))
  #|thm CARD_EQ_REAL_SEQUENCES = |- `=_c` UNIV[num -> real] UNIV[real]
  #|thm CARD_EQ_COUNTABLE_SUBSETS_SUBREAL = |- ∀ s : 'A -> bool, INFINITE s ∧ `<=_c` s UNIV[real] ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> bool, ∃ t : 'A -> bool, SETSPEC `GEN%PVAR%1` (SUBSET t s ∧ COUNTABLE t) t)) UNIV[real]
  #|thm CARD_EQ_COUNTABLE_SUBSETS_REAL = |- `=_c` (GSPEC (λ `GEN%PVAR%1` : real -> bool, ∃ s : real -> bool, SETSPEC `GEN%PVAR%1` (COUNTABLE s) s)) UNIV[real]
  #|thm CARD_LE_RESTRICTED_FUNSPACE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'A -> 'B, `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f s) t ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (¬(f x = k x)) x)) s ∧ FINITE (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (¬(f x = k x)) x))) f)) (GSPEC (λ `GEN%PVAR%4` : prod('A, 'B) -> bool, ∃ u : prod('A, 'B) -> bool, SETSPEC `GEN%PVAR%4` (SUBSET u (CROSS s t) ∧ FINITE u) u))
  #|thm COUNTABLE_RESTRICTED_FUNSPACE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'A -> 'B, COUNTABLE s ∧ COUNTABLE t ==> COUNTABLE (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f s) t ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (¬(f x = k x)) x)) s ∧ FINITE (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (¬(f x = k x)) x))) f))
  #|thm CARD_LE_RESTRICTED_FUNSPACE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'A -> 'B, INFINITE s ∧ ¬(t = EMPTY['B]) ==> `<=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f s) t ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (¬(f x = k x)) x)) s ∧ FINITE (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (¬(f x = k x)) x))) f)) (`*_c` s t)
  #|thm CARD_EQ_RESTRICTED_FUNSPACE_INFINITE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'A -> 'B, INFINITE s ∧ ¬(∃ a : 'B, SUBSET t (INSERT a EMPTY['B])) ∧ SUBSET (IMAGE k s) t ==> `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f s) t ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (¬(f x = k x)) x)) s ∧ FINITE (GSPEC (λ `GEN%PVAR%3` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%3` (¬(f x = k x)) x))) f)) (`*_c` s t)
  #|thm CARD_EQ_FUNSPACE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ k : 'A -> 'B, `=_c` (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (SUBSET (IMAGE f s) t ∧ SUBSET (GSPEC (λ `GEN%PVAR%2` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%2` (¬(f x = k x)) x)) s) f)) (`^_c` t s)
  #|thm CARTESIAN_PRODUCT_CONST = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, cartesian_product t (λ i : 'B, s) = `^_c` s t
  #|thm CARD_LE_CARTESIAN_PRODUCT = |- ∀ s : 'K -> 'A -> bool, ∀ t : 'K -> 'B -> bool, ∀ k : 'K -> bool, (∀ i : 'K, IN i k ==> `<=_c` (s i) (t i)) ==> `<=_c` (cartesian_product k s) (cartesian_product k t)
  #|thm CARD_EQ_CARTESIAN_PRODUCT = |- ∀ s : 'K -> 'A -> bool, ∀ t : 'K -> 'B -> bool, ∀ k : 'K -> bool, (∀ i : 'K, IN i k ==> `=_c` (s i) (t i)) ==> `=_c` (cartesian_product k s) (cartesian_product k t)
  #|thm CARD_LE_CARTESIAN_PRODUCT_SUBINDEX = |- ∀ s : 'K -> 'A -> bool, ∀ k l : 'K -> bool, SUBSET k l ∧ ¬(cartesian_product l s = EMPTY['K -> 'A]) ==> `<=_c` (cartesian_product k s) (cartesian_product l s)
  #|thm FINITE_CARTESIAN_PRODUCT = |- ∀ s : 'K -> 'A -> bool, ∀ k : 'K -> bool, FINITE (cartesian_product k s) <=> cartesian_product k s = EMPTY['K -> 'A] ∨ FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬(∃ a : 'A, SUBSET (s i) (INSERT a EMPTY['A]))) i)) ∧ (∀ i : 'K, IN i k ==> FINITE (s i))
  #|thm COUNTABLE_CARTESIAN_PRODUCT = |- ∀ s : 'K -> 'A -> bool, ∀ k : 'K -> bool, COUNTABLE (cartesian_product k s) <=> cartesian_product k s = EMPTY['K -> 'A] ∨ FINITE (GSPEC (λ `GEN%PVAR%1` : 'K, ∃ i : 'K, SETSPEC `GEN%PVAR%1` (IN i k ∧ ¬(∃ a : 'A, SUBSET (s i) (INSERT a EMPTY['A]))) i)) ∧ (∀ i : 'K, IN i k ==> COUNTABLE (s i))
  #|thm CARD_EXP_FINITE_EQ = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, FINITE (`^_c` s t) <=> (∃ a : 'A, SUBSET s (INSERT a EMPTY['A])) ∨ t = EMPTY['B] ∨ FINITE s ∧ FINITE t
  #|thm CARD_EQ_CARTESIAN_PRODUCT_DISJOINT_UNION = |- ∀ f : 'K -> 'A -> bool, ∀ k l : 'K -> bool, DISJOINT k l ==> `=_c` (cartesian_product (UNION k l) f) (CROSS (cartesian_product k f) (cartesian_product l f))
  #|
  #|state pair_def add_c
  #|state pair_def mul_c
  #|state pair_def exp_c

///|
fn init {
  @theory.register_interface("Library/card", theory_interface)
}
