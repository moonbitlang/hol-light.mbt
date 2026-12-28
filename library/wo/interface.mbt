// Checked-in human-readable theory interface for Library/wo.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- library/wo`.

///|
pub let theory_interface : String =
  #|theory "Library/wo"
  #|
  #|const fld : ('A -> 'A -> bool) -> 'A -> bool
  #|const qoset : ('A -> 'A -> bool) -> bool
  #|const poset : ('A -> 'A -> bool) -> bool
  #|const toset : ('A -> 'A -> bool) -> bool
  #|const woset : ('A -> 'A -> bool) -> bool
  #|const wqoset : ('A -> 'A -> bool) -> bool
  #|const chain : ('A -> 'A -> bool) -> ('A -> bool) -> bool
  #|const antichain : ('A -> 'A -> bool) -> ('A -> bool) -> bool
  #|const strictly : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const properly : ('A -> 'A -> bool) -> 'A -> 'A -> bool
  #|const inseg : ('A -> 'A -> bool) -> ('A -> 'A -> bool) -> bool
  #|const linseg : ('A -> 'A -> bool) -> 'A -> 'A -> 'A -> bool
  #|const ordinal : ('A -> 'A -> bool) -> bool
  #|
  #|def fld['A] = (λ _v1 : 'A -> 'A -> bool, GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (∃ y : 'A, _v1 x y ∨ _v1 y x) x))
  #|def qoset['A] = (λ _v1 : 'A -> 'A -> bool, (∀ x : 'A, IN x (fld _v1) ==> _v1 x x) ∧ (∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z))
  #|def poset['A] = (λ _v1 : 'A -> 'A -> bool, (∀ x : 'A, IN x (fld _v1) ==> _v1 x x) ∧ (∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z) ∧ (∀ x y : 'A, _v1 x y ∧ _v1 y x ==> x = y))
  #|def toset['A] = (λ _v1 : 'A -> 'A -> bool, (∀ x : 'A, IN x (fld _v1) ==> _v1 x x) ∧ (∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z) ∧ (∀ x y : 'A, _v1 x y ∧ _v1 y x ==> x = y) ∧ (∀ x y : 'A, IN x (fld _v1) ∧ IN y (fld _v1) ==> _v1 x y ∨ _v1 y x))
  #|def woset['A] = (λ _v1 : 'A -> 'A -> bool, (∀ x : 'A, IN x (fld _v1) ==> _v1 x x) ∧ (∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z) ∧ (∀ x y : 'A, _v1 x y ∧ _v1 y x ==> x = y) ∧ (∀ x y : 'A, IN x (fld _v1) ∧ IN y (fld _v1) ==> _v1 x y ∨ _v1 y x) ∧ (∀ s : 'A -> bool, SUBSET s (fld _v1) ∧ ¬(s = EMPTY['A]) ==> (∃ x : 'A, IN x s ∧ (∀ y : 'A, IN y s ==> _v1 x y))))
  #|def wqoset['A] = (λ _v1 : 'A -> 'A -> bool, (∀ x : 'A, IN x (fld _v1) ==> _v1 x x) ∧ (∀ x y z : 'A, _v1 x y ∧ _v1 y z ==> _v1 x z) ∧ (∀ s : 'A -> bool, SUBSET s (fld _v1) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ y : 'A, IN y s ==> (∃ x : 'A, IN x t ∧ _v1 x y)))))
  #|def chain['A] = (λ _v1 : 'A -> 'A -> bool, λ _v2 : 'A -> bool, ∀ x y : 'A, IN x _v2 ∧ IN y _v2 ==> _v1 x y ∨ _v1 y x)
  #|def antichain['A] = (λ _v1 : 'A -> 'A -> bool, λ _v2 : 'A -> bool, SUBSET _v2 (fld _v1) ∧ pairwise (λ x y : 'A, ¬_v1 x y) _v2)
  #|def strictly['A] = (λ _v1 : 'A -> 'A -> bool, λ x y : 'A, _v1 x y ∧ ¬_v1 y x)
  #|def properly['A] = (λ _v1 : 'A -> 'A -> bool, λ x y : 'A, _v1 x y ∧ ¬(x = y))
  #|def inseg['A] = (λ _v1 _v2 : 'A -> 'A -> bool, ∀ x y : 'A, _v1 x y <=> _v2 x y ∧ fld _v1 y)
  #|def linseg['A] = (λ _v1 : 'A -> 'A -> bool, λ _v2 x y : 'A, _v1 x y ∧ properly _v1 y _v2)
  #|def ordinal['A] = (λ _v1 : 'A -> 'A -> bool, woset _v1 ∧ (∀ x : 'A, fld _v1 x ==> x = `@` (λ y : 'A, ¬properly _v1 y x)))
  #|
  #|thm SUBSET_PRED = |- ∀ P Q : '?1 -> bool, SUBSET P Q <=> (∀ x : '?1, P x ==> Q x)
  #|thm UNIONS_PRED = [P : ('?1 -> bool) -> bool] |- UNIONS P = (λ x : '?1, ∃ p : '?1 -> bool, P p ∧ p x)
  #|thm fld = |- ∀ R : 'A -> 'A -> bool, fld R = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (∃ y : 'A, R x y ∨ R y x) x)
  #|thm IN_FLD = |- ∀ l : 'A -> 'A -> bool, ∀ x : 'A, IN x (fld l) <=> (∃ y : 'A, l x y ∨ l y x)
  #|thm FLD_EQ_EMPTY = |- ∀ R : 'A -> 'A -> bool, fld R = EMPTY['A] <=> R = (λ x y : 'A, F)
  #|thm FLD_SUBSET = |- ∀ l r : '?1 -> '?1 -> bool, (∀ x y : '?1, l x y ==> r x y) ==> SUBSET (fld l) (fld r)
  #|thm FINITE_FLD = |- ∀ l : 'A -> 'A -> bool, FINITE (fld l) <=> FINITE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A), ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (l x y) (x, y)))
  #|thm qoset = |- ∀ l : 'A -> 'A -> bool, qoset l <=> (∀ x : 'A, IN x (fld l) ==> l x x) ∧ (∀ x y z : 'A, l x y ∧ l y z ==> l x z)
  #|thm poset = |- ∀ l : 'A -> 'A -> bool, poset l <=> (∀ x : 'A, IN x (fld l) ==> l x x) ∧ (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ x y : 'A, l x y ∧ l y x ==> x = y)
  #|thm toset = |- ∀ l : 'A -> 'A -> bool, toset l <=> (∀ x : 'A, IN x (fld l) ==> l x x) ∧ (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ x y : 'A, l x y ∧ l y x ==> x = y) ∧ (∀ x y : 'A, IN x (fld l) ∧ IN y (fld l) ==> l x y ∨ l y x)
  #|thm woset = |- ∀ l : 'A -> 'A -> bool, woset l <=> (∀ x : 'A, IN x (fld l) ==> l x x) ∧ (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ x y : 'A, l x y ∧ l y x ==> x = y) ∧ (∀ x y : 'A, IN x (fld l) ∧ IN y (fld l) ==> l x y ∨ l y x) ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ∧ ¬(s = EMPTY['A]) ==> (∃ x : 'A, IN x s ∧ (∀ y : 'A, IN y s ==> l x y)))
  #|thm wqoset = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> (∀ x : 'A, IN x (fld l) ==> l x x) ∧ (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ y : 'A, IN y s ==> (∃ x : 'A, IN x t ∧ l x y))))
  #|thm chain = |- ∀ s : 'A -> bool, ∀ l : 'A -> 'A -> bool, chain l s <=> (∀ x y : 'A, IN x s ∧ IN y s ==> l x y ∨ l y x)
  #|thm antichain = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, antichain l s <=> SUBSET s (fld l) ∧ pairwise (λ x y : 'A, ¬l x y) s
  #|thm CHAIN = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, chain l s <=> SUBSET s (fld l) ∧ (∀ x y : 'A, IN x s ∧ IN y s ==> l x y ∨ l y x)
  #|thm ANTICHAIN = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, antichain l s <=> SUBSET s (fld l) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ==> ¬l x y)
  #|thm CHAIN_SUBSET = |- ∀ l : 'A -> 'A -> bool, ∀ s t : 'A -> bool, chain l s ∧ SUBSET t s ==> chain l t
  #|thm ANTICHAIN_SUBSET = |- ∀ l : 'A -> 'A -> bool, ∀ s t : 'A -> bool, antichain l s ∧ SUBSET t s ==> antichain l t
  #|thm QOSET_REFL = |- ∀ l : 'A -> 'A -> bool, qoset l ==> (∀ x : 'A, fld l x ==> l x x)
  #|thm QOSET_TRANS = |- ∀ l : 'A -> 'A -> bool, qoset l ==> (∀ x y z : 'A, l x y ∧ l y z ==> l x z)
  #|thm QOSET_REFL_EQ = |- ∀ l : 'A -> 'A -> bool, ∀ x : 'A, qoset l ==> (l x x <=> IN x (fld l))
  #|thm QOSET_FLDEQ = |- ∀ l : 'A -> 'A -> bool, qoset l ==> (∀ x : 'A, fld l x <=> l x x)
  #|thm QOSET_FLD = |- ∀ l : 'A -> 'A -> bool, qoset l ==> fld l = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (l x x) x)
  #|thm WOSET_IMP_TOSET = |- ∀ l : 'A -> 'A -> bool, woset l ==> toset l
  #|thm WOSET_IMP_POSET = |- ∀ l : 'A -> 'A -> bool, woset l ==> poset l
  #|thm WOSET_IMP_QOSET = |- ∀ l : 'A -> 'A -> bool, woset l ==> qoset l
  #|thm TOSET_IMP_POSET = |- ∀ l : 'A -> 'A -> bool, toset l ==> poset l
  #|thm TOSET_IMP_QOSET = |- ∀ l : 'A -> 'A -> bool, toset l ==> qoset l
  #|thm POSET_IMP_QOSET = |- ∀ l : 'A -> 'A -> bool, poset l ==> qoset l
  #|thm WQOSET_IMP_QOSET = |- ∀ l : 'A -> 'A -> bool, wqoset l ==> qoset l
  #|thm strictly = |- ∀ R : 'A -> 'A -> bool, strictly R = (λ x y : 'A, R x y ∧ ¬R y x)
  #|thm properly = |- ∀ R : 'A -> 'A -> bool, properly R = (λ x y : 'A, R x y ∧ ¬(x = y))
  #|thm PROPERLY_EQ_STRICTLY = |- ∀ l : 'A -> 'A -> bool, poset l ==> properly l = strictly l
  #|thm STRICTLY_EQ_PROPERLY = |- ∀ l : 'A -> 'A -> bool, poset l ==> strictly l = properly l
  #|thm STRICTLY_IMP_PROPERLY = |- ∀ l : 'A -> 'A -> bool, ∀ x y : 'A, qoset l ∧ strictly l x y ==> properly l x y
  #|thm STRICTLY_STRICTLY = |- ∀ R : 'A -> 'A -> bool, strictly (strictly R) = strictly R
  #|thm PROPERLY_PROPERLY = |- ∀ R : 'A -> 'A -> bool, properly (properly R) = properly R
  #|thm STRICTLY_PROPERLY = |- ∀ R : 'A -> 'A -> bool, strictly (properly R) = strictly R
  #|thm PROPERLY_STRICTLY = |- ∀ R : 'A -> 'A -> bool, properly (strictly R) = strictly R
  #|thm PROPERLY_MONO = |- ∀ R S : '?1 -> '?1 -> bool, (∀ x y : '?1, R x y ==> S x y) ==> (∀ x y : '?1, properly R x y ==> properly S x y)
  #|thm POSET_QOSET = |- ∀ l : 'A -> 'A -> bool, poset l <=> qoset l ∧ (∀ x y : 'A, l x y ∧ l y x ==> x = y)
  #|thm TOSET = |- ∀ l : 'A -> 'A -> bool, toset l <=> (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ x y : 'A, l x y ∧ l y x ==> x = y) ∧ (∀ x y : 'A, IN x (fld l) ∧ IN y (fld l) ==> l x y ∨ l y x)
  #|thm TOSET_POSET = |- ∀ l : 'A -> 'A -> bool, toset l <=> poset l ∧ (∀ x y : 'A, IN x (fld l) ∧ IN y (fld l) ==> l x y ∨ l y x)
  #|thm WOSET_TOSET = |- ∀ l : 'A -> 'A -> bool, woset l <=> toset l ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ∧ ¬(s = EMPTY['A]) ==> (∃ x : 'A, IN x s ∧ (∀ y : 'A, IN y s ==> l x y)))
  #|thm WQOSET = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> (∀ x y z : 'A, l x y ∧ l y z ==> l x z) ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ y : 'A, IN y s ==> (∃ x : 'A, IN x t ∧ l x y))))
  #|thm WQOSET_QOSET = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> qoset l ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ==> (∃ t : 'A -> bool, FINITE t ∧ SUBSET t s ∧ (∀ y : 'A, IN y s ==> (∃ x : 'A, IN x t ∧ l x y))))
  #|thm WOSET_POSET = |- ∀ l : 'A -> 'A -> bool, woset l <=> poset l ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ∧ ¬(s = EMPTY['A]) ==> (∃ x : 'A, IN x s ∧ (∀ y : 'A, IN y s ==> l x y)))
  #|thm WOSET = |- ∀ l : 'A -> 'A -> bool, woset l <=> (∀ x y : 'A, l x y ∧ l y x ==> x = y) ∧ (∀ s : 'A -> bool, SUBSET s (fld l) ∧ ¬(s = EMPTY['A]) ==> (∃ x : 'A, IN x s ∧ (∀ y : 'A, IN y s ==> l x y)))
  #|thm WOSET_WF = |- ∀ l : 'A -> 'A -> bool, woset l <=> (∀ x y : 'A, IN x (fld l) ∧ IN y (fld l) ==> l x y ∨ l y x) ∧ WF (properly l)
  #|thm WOSET_IMP_WQOSET = |- ∀ l : 'A -> 'A -> bool, woset l ==> wqoset l
  #|thm WQOSET_SUPERSET = |- ∀ l m : 'A -> 'A -> bool, wqoset l ∧ qoset m ∧ SUBSET (fld m) (fld l) ∧ (∀ x y : 'A, l x y ==> m x y) ==> wqoset m
  #|thm WQOSET_NOBAD = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> qoset l ∧ (∀ x : num -> 'A, (∀ n : num, IN (x n) (fld l)) ==> (∃ i j : num, i < j ∧ l (x i) (x j)))
  #|thm WQOSET_NOBAD_SUBSEQ = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> qoset l ∧ (∀ x : num -> 'A, (∀ n : num, IN (x n) (fld l)) ==> (∃ r : num -> num, (∀ m n : num, m < n ==> r m < r n) ∧ (∀ i j : num, i <= j ==> l (x (r i)) (x (r j)))))
  #|thm WQOSET_ANTICHAIN = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> qoset l ∧ WF (strictly l) ∧ (∀ s : 'A -> bool, antichain l s ==> FINITE s)
  #|thm WQOSET_IMP_WF = |- ∀ l : 'A -> 'A -> bool, wqoset l ==> WF (strictly l)
  #|thm WQOSET_WF_SUPERSET = |- ∀ l m : 'A -> 'A -> bool, wqoset l ∧ qoset m ∧ SUBSET (fld m) (fld l) ∧ (∀ x y : 'A, l x y ==> m x y) ==> WF (strictly m)
  #|thm WQOSET_WF_SUPERSET_EQ = |- ∀ l : 'A -> 'A -> bool, wqoset l <=> qoset l ∧ (∀ m : 'A -> 'A -> bool, qoset m ∧ fld m = fld l ∧ (∀ x y : 'A, l x y ==> m x y) ==> WF (strictly m))
  #|thm WOSET_WQOSET = |- ∀ l : 'A -> 'A -> bool, woset l <=> toset l ∧ wqoset l
  #|thm FLD_RESTRICT_QOSET = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, qoset l ==> fld (λ x y : 'A, P x ∧ P y ∧ l x y) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (fld l) ∧ P x) x)
  #|thm FLD_RESTRICT_POSET = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, poset l ==> fld (λ x y : 'A, P x ∧ P y ∧ l x y) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (fld l) ∧ P x) x)
  #|thm FLD_RESTRICT_TOSET = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, toset l ==> fld (λ x y : 'A, P x ∧ P y ∧ l x y) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (fld l) ∧ P x) x)
  #|thm FLD_RESTRICT_WOSET = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, woset l ==> fld (λ x y : 'A, P x ∧ P y ∧ l x y) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (fld l) ∧ P x) x)
  #|thm FLD_RESTRICT_WQOSET = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, wqoset l ==> fld (λ x y : 'A, P x ∧ P y ∧ l x y) = GSPEC (λ `GEN%PVAR%1` : 'A, ∃ x : 'A, SETSPEC `GEN%PVAR%1` (IN x (fld l) ∧ P x) x)
  #|thm QOSET_RESTRICT = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, qoset l ==> qoset (λ x y : 'A, P x ∧ P y ∧ l x y)
  #|thm POSET_RESTRICT = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, poset l ==> poset (λ x y : 'A, P x ∧ P y ∧ l x y)
  #|thm TOSET_RESTRICT = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, toset l ==> toset (λ x y : 'A, P x ∧ P y ∧ l x y)
  #|thm WOSET_RESTRICT = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, woset l ==> woset (λ x y : 'A, P x ∧ P y ∧ l x y)
  #|thm WQOSET_RESTRICT = |- ∀ l : 'A -> 'A -> bool, ∀ P : 'A -> bool, wqoset l ==> wqoset (λ x y : 'A, P x ∧ P y ∧ l x y)
  #|thm QOSET_MIN = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, qoset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> ¬strictly l x a))
  #|thm QOSET_MAX = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, qoset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> ¬strictly l a x))
  #|thm POSET_MIN = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, poset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> ¬properly l x a))
  #|thm POSET_MAX = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, poset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> ¬properly l a x))
  #|thm TOSET_MIN = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, toset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> l a x))
  #|thm TOSET_MAX = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, toset l ∧ FINITE s ∧ ¬(s = EMPTY['A]) ∧ SUBSET s (fld l) ==> (∃ a : 'A, IN a s ∧ (∀ x : 'A, IN x s ==> l x a))
  #|thm FLD_TRIVIAL = |- fld (λ x y : 'A, F) = EMPTY['A]
  #|thm WOSET_TRIVIAL = |- woset (λ x y : 'A, F)
  #|thm WQOSET_TRIVIAL = |- wqoset (λ x y : 'A, F)
  #|thm TOSET_TRIVIAL = |- toset (λ x y : 'A, F)
  #|thm POSET_TRIVIAL = |- poset (λ x y : 'A, F)
  #|thm QOSET_TRIVIAL = |- qoset (λ x y : 'A, F)
  #|thm FLD_num = |- fld `<=` = UNIV[num]
  #|thm WOSET_num = |- woset `<=`
  #|thm WQOSET_num = |- wqoset `<=`
  #|thm TOSET_num = |- toset `<=`
  #|thm POSET_num = |- poset `<=`
  #|thm QOSET_num = |- qoset `<=`
  #|thm QOSET_POINTWISE = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'K -> bool, qoset (λ x y : 'K -> 'A, ∀ i : 'K, IN i s ==> l (x i) (y i)) <=> s = EMPTY['K] ∨ qoset l
  #|thm FLD_POINTWISE = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'K -> bool, qoset l ==> fld (λ x y : 'K -> 'A, ∀ i : 'K, IN i s ==> l (x i) (y i)) = GSPEC (λ `GEN%PVAR%1` : 'K -> 'A, ∃ x : 'K -> 'A, SETSPEC `GEN%PVAR%1` (∀ i : 'K, IN i s ==> IN (x i) (fld l)) x)
  #|thm WQOSET_POINTWISE = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'K -> bool, wqoset l ∧ FINITE s ==> wqoset (λ x y : 'K -> 'A, ∀ i : 'K, IN i s ==> l (x i) (y i))
  #|thm DICKSON = |- ∀ n : num, ∀ x : num -> num -> num, ∃ i j : num, i < j ∧ (∀ k : num, k < n ==> x i k <= x j k)
  #|thm inseg = |- ∀ m l : 'A -> 'A -> bool, inseg l m <=> (∀ x y : 'A, l x y <=> m x y ∧ fld l y)
  #|thm INSEG_ANTISYM = |- ∀ l m : 'A -> 'A -> bool, inseg l m ∧ inseg m l ==> l = m
  #|thm INSEG_REFL = |- ∀ l : 'A -> 'A -> bool, inseg l l
  #|thm INSEG_TRANS = |- ∀ l m n : 'A -> 'A -> bool, inseg l m ∧ inseg m n ==> inseg l n
  #|thm linseg = |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, linseg l a = (λ x y : 'A, l x y ∧ properly l y a)
  #|thm ordinal = |- ∀ l : 'A -> 'A -> bool, ordinal l <=> woset l ∧ (∀ x : 'A, fld l x ==> x = `@` (λ y : 'A, ¬properly l y x))
  #|thm POSET_REFL = |- ∀ l : 'A -> 'A -> bool, poset l ==> (∀ x : 'A, fld l x ==> l x x)
  #|thm POSET_TRANS = |- ∀ l : 'A -> 'A -> bool, poset l ==> (∀ x y z : 'A, l x y ∧ l y z ==> l x z)
  #|thm POSET_ANTISYM = |- ∀ l : 'A -> 'A -> bool, poset l ==> (∀ x y : 'A, l x y ∧ l y x ==> x = y)
  #|thm POSET_FLDEQ = |- ∀ l : 'A -> 'A -> bool, poset l ==> (∀ x : 'A, fld l x <=> l x x)
  #|thm WOSET_REFL = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x : 'A, fld l x ==> l x x)
  #|thm WOSET_TRANS = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y z : 'A, l x y ∧ l y z ==> l x z)
  #|thm WOSET_ANTISYM = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y : 'A, l x y ∧ l y x ==> x = y)
  #|thm WOSET_TOTAL = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y : 'A, fld l x ∧ fld l y ==> l x y ∨ l y x)
  #|thm WOSET_WELL = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ s : 'A -> bool, (∀ x : 'A, s x ==> fld l x) ∧ (∃ x : 'A, s x) ==> (∃ x : 'A, s x ∧ (∀ y : 'A, s y ==> l x y)))
  #|thm WOSET_FLDEQ = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x : 'A, fld l x <=> l x x)
  #|thm WOSET_TRANS_LESS = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y z : 'A, properly l x y ∧ l y z ==> properly l x z)
  #|thm PAIRED_EXT = |- ∀ l m : 'A -> 'B -> 'C, (∀ x : 'A, ∀ y : 'B, l x y = m x y) <=> l = m
  #|thm WOSET_TRANS_LE = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y z : 'A, l x y ∧ properly l y z ==> properly l x z)
  #|thm WOSET_WELL_CONTRAPOS = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ P : 'A -> bool, (∀ x : 'A, P x ==> fld l x) ∧ (∃ x : 'A, P x) ==> (∃ y : 'A, P y ∧ (∀ z : 'A, properly l z y ==> ¬P z)))
  #|thm WOSET_TOTAL_LE = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y : 'A, fld l x ∧ fld l y ==> l x y ∨ properly l y x)
  #|thm WOSET_TOTAL_LT = |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ x y : 'A, fld l x ∧ fld l y ==> x = y ∨ properly l x y ∨ properly l y x)
  #|thm ORDINAL_IMP_WOSET = |- ∀ l : 'A -> 'A -> bool, ordinal l ==> woset l
  #|thm WOSET_FINITE_TOSET = |- ∀ l : 'A -> 'A -> bool, toset l ∧ FINITE (GSPEC (λ `GEN%PVAR%1` : prod('A, 'A), ∃ x y : 'A, SETSPEC `GEN%PVAR%1` (l x y) (x, y))) ==> woset l
  #|thm UNION_FLD = [x : 'A] |- ∀ P : ('A -> 'A -> bool) -> bool, fld (λ x y : 'A, ∃ l : 'A -> 'A -> bool, P l ∧ l x y) x <=> (∃ l : 'A -> 'A -> bool, P l ∧ fld l x)
  #|thm UNION_INSEG = |- ∀ P : ('A -> 'A -> bool) -> bool, ∀ l : 'A -> 'A -> bool, (∀ m : 'A -> 'A -> bool, P m ==> inseg m l) ==> inseg (λ x y : 'A, ∃ l : 'A -> 'A -> bool, P l ∧ l x y) l
  #|thm INSEG_SUBSET = |- ∀ l m : 'A -> 'A -> bool, inseg m l ==> (∀ x y : 'A, m x y ==> l x y)
  #|thm INSEG_SUBSET_FLD = |- ∀ l m : 'A -> 'A -> bool, inseg m l ==> (∀ x : 'A, fld m x ==> fld l x)
  #|thm INSEG_FLD_SUBSET = |- ∀ l m : 'A -> 'A -> bool, inseg l m ==> SUBSET (fld l) (fld m)
  #|thm INSEG_WOSET = |- ∀ l m : 'A -> 'A -> bool, inseg m l ∧ woset l ==> woset m
  #|thm INSEG_ORDINAL = |- ∀ l m : 'A -> 'A -> bool, inseg m l ∧ ordinal l ==> ordinal m
  #|thm LINSEG_INSEG = |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, woset l ==> inseg (linseg l a) l
  #|thm LINSEG_WOSET = |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, woset l ==> woset (linseg l a)
  #|thm LINSEG_FLD = |- ∀ l : 'A -> 'A -> bool, ∀ a x : 'A, woset l ==> (fld (linseg l a) x <=> properly l x a)
  #|thm INSEG_PROPER_SUBSET = |- ∀ l m : 'A -> 'A -> bool, inseg m l ∧ ¬(l = m) ==> (∃ x y : 'A, l x y ∧ ¬m x y)
  #|thm INSEG_PROPER_SUBSET_FLD = |- ∀ l m : 'A -> 'A -> bool, inseg m l ∧ ¬(l = m) ==> (∃ a : 'A, fld l a ∧ ¬fld m a)
  #|thm INSEG_LINSEG = |- ∀ l m : 'A -> 'A -> bool, woset l ==> (inseg m l <=> m = l ∨ (∃ a : 'A, fld l a ∧ m = linseg l a))
  #|thm EXTEND_FLD = [a : 'A] |- ∀ l : 'A -> 'A -> bool, ∀ x : 'A, woset l ==> (fld (λ x y : 'A, l x y ∧ l y a) x <=> l x a)
  #|thm EXTEND_INSEG = |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, woset l ∧ fld l a ==> inseg (λ x y : 'A, l x y ∧ l y a) l
  #|thm EXTEND_LINSEG = |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, woset l ∧ fld l a ==> inseg (λ x y : 'A, linseg l a x y ∨ y = a ∧ (fld (linseg l a) x ∨ x = a)) l
  #|thm ORDINAL_CHAINED_LEMMA = |- ∀ k l m : 'A -> 'A -> bool, ordinal l ∧ ordinal m ==> inseg k l ∧ inseg k m ==> k = l ∨ k = m ∨ (∃ a : 'A, fld l a ∧ fld m a ∧ k = linseg l a ∧ k = linseg m a)
  #|thm ORDINAL_CHAINED = |- ∀ l m : 'A -> 'A -> bool, ordinal l ∧ ordinal m ==> inseg m l ∨ inseg l m
  #|thm ORDINAL_FLD_UNIQUE = |- ∀ l m : 'A -> 'A -> bool, ordinal l ∧ ordinal m ∧ fld l = fld m ==> l = m
  #|thm ORDINAL_FLD_SUBSET = |- ∀ l m : 'A -> 'A -> bool, ordinal l ∧ ordinal m ∧ SUBSET (fld l) (fld m) ==> inseg l m
  #|thm ORDINAL_FLD_SUBSET_EQ = |- ∀ l m : 'A -> 'A -> bool, ordinal l ∧ ordinal m ==> (SUBSET (fld l) (fld m) <=> inseg l m)
  #|thm FLD_SUC = [x : 'A] |- ∀ l : 'A -> 'A -> bool, ∀ a : 'A, fld (λ x y : 'A, l x y ∨ y = a ∧ (fld l x ∨ x = a)) x <=> fld l x ∨ x = a
  #|thm ORDINAL_SUC = |- ∀ l : 'A -> 'A -> bool, ordinal l ∧ (∃ x : 'A, ¬fld l x) ==> ordinal (λ x y : 'A, l x y ∨ y = `@` (λ y : 'A, ¬fld l y) ∧ (fld l x ∨ x = `@` (λ y : 'A, ¬fld l y)))
  #|thm ORDINAL_UNION = |- ∀ P : ('A -> 'A -> bool) -> bool, (∀ l : 'A -> 'A -> bool, P l ==> ordinal l) ==> ordinal (λ x y : 'A, ∃ l : 'A -> 'A -> bool, P l ∧ l x y)
  #|thm ORDINAL_UNION_LEMMA = |- ∀ l : 'A -> 'A -> bool, ∀ x : 'A, ordinal l ==> fld l x ==> fld (λ a b : 'A, ∃ l : 'A -> 'A -> bool, ordinal l ∧ l a b) x
  #|thm ORDINAL_UP = |- ∀ l : 'A -> 'A -> bool, ordinal l ==> (∀ x : 'A, fld l x) ∨ (∃ m : 'A -> 'A -> bool, ∃ x : 'A, ordinal m ∧ fld m x ∧ ¬fld l x)
  #|thm WO_ORDINAL = |- ∃ l : 'A -> 'A -> bool, ordinal l ∧ (∀ x : 'A, fld l x)
  #|thm FLD_RESTRICT = [x : 'A] |- ∀ l : 'A -> 'A -> bool, woset l ==> (∀ P : 'A -> bool, fld (λ x y : 'A, P x ∧ P y ∧ l x y) x <=> P x ∧ fld l x)
  #|thm WO = |- ∀ P : 'A -> bool, ∃ l : 'A -> 'A -> bool, woset l ∧ fld l = P
  #|thm WF_INSEG_WOSET = |- WF (λ x y : 'A -> 'A -> bool, woset x ∧ woset y ∧ inseg x y ∧ ¬(x = y))
  #|thm WOSET_INSEG_ORDINAL = |- woset (λ x y : 'A -> 'A -> bool, ordinal x ∧ ordinal y ∧ inseg x y)
  #|thm SUBWOSET_ISO_INSEG = |- ∀ l : 'A -> 'A -> bool, ∀ s : 'A -> bool, woset l ∧ fld l = UNIV['A] ==> (∃ f : 'A -> 'A, (∀ x y : 'A, IN x s ∧ IN y s ==> (l (f x) (f y) <=> l x y)) ∧ (∀ x y : 'A, IN y (IMAGE f s) ∧ l x y ==> IN x (IMAGE f s)))
  #|thm HP = |- ∀ l : 'A -> 'A -> bool, qoset l ==> (∃ P : 'A -> bool, chain l P ∧ (∀ Q : 'A -> bool, chain l Q ∧ SUBSET P Q ==> Q = P))
  #|thm ZL_STRONG = |- ∀ l : 'A -> 'A -> bool, qoset l ∧ (∀ c : 'A -> bool, chain l c ==> (∃ y : 'A, IN y (fld l) ∧ (∀ x : 'A, IN x c ==> l x y))) ==> (∃ y : 'A, IN y (fld l) ∧ (∀ x : 'A, l y x ==> l x y))
  #|thm ZL = |- ∀ l : 'A -> 'A -> bool, poset l ∧ (∀ P : 'A -> bool, chain l P ==> (∃ y : 'A, fld l y ∧ (∀ x : 'A, P x ==> l x y))) ==> (∃ y : 'A, fld l y ∧ (∀ x : 'A, l y x ==> y = x))
  #|thm KL_POSET_LEMMA = [C : 'A -> bool, l : 'A -> 'A -> bool] |- poset (λ c1 c2 : 'A -> bool, SUBSET C c1 ∧ SUBSET c1 c2 ∧ chain l c2)
  #|thm KL = |- ∀ l : 'A -> 'A -> bool, poset l ==> (∀ C : 'A -> bool, chain l C ==> (∃ P : 'A -> bool, (chain l P ∧ SUBSET C P) ∧ (∀ R : 'A -> bool, chain l R ∧ SUBSET P R ==> R = P)))
  #|thm POSET_RESTRICTED_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, poset (λ x y : '?1 -> bool, P x ∧ P y ∧ SUBSET x y)
  #|thm FLD_RESTRICTED_SUBSET = |- ∀ P : ('?1 -> bool) -> bool, fld (λ x y : '?1 -> bool, P x ∧ P y ∧ SUBSET x y) = P
  #|thm ZL_SUBSETS = |- ∀ P : ('A -> bool) -> bool, (∀ c : ('A -> bool) -> bool, (∀ x : 'A -> bool, IN x c ==> P x) ∧ (∀ x y : 'A -> bool, IN x c ∧ IN y c ==> SUBSET x y ∨ SUBSET y x) ==> (∃ z : 'A -> bool, P z ∧ (∀ x : 'A -> bool, IN x c ==> SUBSET x z))) ==> (∃ a : 'A -> bool, P a ∧ (∀ x : 'A -> bool, P x ∧ SUBSET a x ==> a = x))
  #|thm ZL_SUBSETS_UNIONS = |- ∀ P : ('A -> bool) -> bool, (∀ c : ('A -> bool) -> bool, (∀ x : 'A -> bool, IN x c ==> P x) ∧ (∀ x y : 'A -> bool, IN x c ∧ IN y c ==> SUBSET x y ∨ SUBSET y x) ==> P (UNIONS c)) ==> (∃ a : 'A -> bool, P a ∧ (∀ x : 'A -> bool, P x ∧ SUBSET a x ==> a = x))
  #|thm ZL_SUBSETS_UNIONS_NONEMPTY = |- ∀ P : ('A -> bool) -> bool, (∃ x : 'A -> bool, P x) ∧ (∀ c : ('A -> bool) -> bool, (∃ x : 'A -> bool, IN x c) ∧ (∀ x : 'A -> bool, IN x c ==> P x) ∧ (∀ x y : 'A -> bool, IN x c ∧ IN y c ==> SUBSET x y ∨ SUBSET y x) ==> P (UNIONS c)) ==> (∃ a : 'A -> bool, P a ∧ (∀ x : 'A -> bool, P x ∧ SUBSET a x ==> a = x))
  #|thm TUKEY = |- ∀ s : ('A -> bool) -> bool, ¬(s = EMPTY['A -> bool]) ∧ (∀ t : 'A -> bool, (∀ c : 'A -> bool, FINITE c ∧ SUBSET c t ==> IN c s) <=> IN t s) ==> (∃ u : 'A -> bool, IN u s ∧ (∀ v : 'A -> bool, IN v s ∧ SUBSET u v ==> u = v))
  #|thm OEP = |- ∀ p : 'A -> 'A -> bool, poset p ==> (∃ t : 'A -> 'A -> bool, toset t ∧ fld t = fld p ∧ (∀ x y : 'A, p x y ==> t x y))
  #|thm TOSET_COFINAL_WOSET = |- ∀ l : 'A -> 'A -> bool, toset l ==> (∃ w : 'A -> 'A -> bool, (∀ x y : 'A, w x y ==> l x y) ∧ woset w ∧ (∀ x : 'A, IN x (fld l) ==> (∃ y : 'A, IN y (fld w) ∧ l x y)))
  #|
  #|state pair_def fld
  #|state pair_def qoset
  #|state pair_def poset
  #|state pair_def toset
  #|state pair_def woset
  #|state pair_def wqoset
  #|state pair_def chain
  #|state pair_def antichain
  #|state pair_def strictly
  #|state pair_def properly
  #|state pair_def inseg
  #|state pair_def linseg
  #|state pair_def ordinal

///|
fn init {
  @theory.register_interface("Library/wo", theory_interface)
}
