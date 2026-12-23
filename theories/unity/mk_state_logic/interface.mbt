// Checked-in human-readable theory interface for Unity/mk_state_logic.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/unity/mk_state_logic`.

///|
pub let theory_interface : String =
  #|theory "Unity/mk_state_logic"
  #|
  #|const False : 'A -> bool
  #|const True : 'A -> bool
  #|const Not : ('A -> bool) -> 'A -> bool
  #|const `~*` : ('A -> bool) -> 'A -> bool
  #|const `/\\*` : ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const `\\/*` : ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const `!*` : ('B -> 'A -> bool) -> 'A -> bool
  #|const `?*` : ('B -> 'A -> bool) -> 'A -> bool
  #|const `@*` : ('B -> 'A -> bool) -> 'A -> 'B
  #|const `==>*` : ('A -> bool) -> ('A -> bool) -> 'A -> bool
  #|const `<*` : ('A -> num) -> ('A -> num) -> 'A -> bool
  #|const `>*` : ('A -> num) -> ('A -> num) -> 'A -> bool
  #|const `<=*` : ('A -> num) -> ('A -> num) -> 'A -> bool
  #|const `>=*` : ('A -> num) -> ('A -> num) -> 'A -> bool
  #|const `=*` : ('A -> 'B) -> ('A -> 'B) -> 'A -> bool
  #|const `<>*` : ('A -> 'B) -> ('A -> 'B) -> 'A -> bool
  #|const `=>*` : ('A -> bool) -> ('A -> 'B) -> ('A -> 'B) -> 'A -> 'B
  #|const `+*` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const `-*` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const `**` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const Suc : ('A -> num) -> 'A -> num
  #|const Pre : ('A -> num) -> 'A -> num
  #|const `%*` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const `/*` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const `***` : ('A -> num) -> ('A -> num) -> 'A -> num
  #|const Ind : ('A -> 'B -> 'C) -> ('A -> 'B) -> 'A -> 'C
  #|const `!<=*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `?<=*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `?<*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `/<=\\*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `\\<=/*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `/<\\*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|const `\\</*` : (num -> 'A -> bool) -> num -> 'A -> bool
  #|
  #|def False['A] = (λ s : 'A, F)
  #|def True['A] = (λ s : 'A, T)
  #|def Not['A] = (λ _v1 : 'A -> bool, λ s : 'A, ¬_v1 s)
  #|def `~*`['A] = (λ _v1 : 'A -> bool, λ s : 'A, ¬_v1 s)
  #|def `/\\*`['A] = (λ _v1 _v2 : 'A -> bool, λ s : 'A, _v1 s ∧ _v2 s)
  #|def `\\/*`['A] = (λ _v1 _v2 : 'A -> bool, λ s : 'A, _v1 s ∨ _v2 s)
  #|def `!*`['B, 'A] = (λ _v1 : 'B -> 'A -> bool, λ s : 'A, ∀ x : 'B, _v1 x s)
  #|def `?*`['B, 'A] = (λ _v1 : 'B -> 'A -> bool, λ s : 'A, ∃ x : 'B, _v1 x s)
  #|def `@*`['B, 'A] = (λ _v1 : 'B -> 'A -> bool, λ s : 'A, `@` (λ x : 'B, _v1 x s))
  #|def `==>*`['A] = (λ _v1 _v2 : 'A -> bool, λ s : 'A, _v1 s ==> _v2 s)
  #|def `<*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s < _v2 s)
  #|def `>*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s > _v2 s)
  #|def `<=*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s <= _v2 s)
  #|def `>=*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s >= _v2 s)
  #|def `=*`['A, 'B] = (λ _v1 _v2 : 'A -> 'B, λ s : 'A, _v1 s = _v2 s)
  #|def `<>*`['A, 'B] = (λ _v1 _v2 : 'A -> 'B, λ s : 'A, ¬(_v1 s = _v2 s))
  #|def `=>*`['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 _v3 : 'A -> 'B, λ s : 'A, COND (_v1 s) (_v2 s) (_v3 s))
  #|def `+*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s + _v2 s)
  #|def `-*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s - _v2 s)
  #|def `**`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, _v1 s * _v2 s)
  #|def Suc['A] = (λ _v1 : 'A -> num, λ s : 'A, SUC (_v1 s))
  #|def Pre['A] = (λ _v1 : 'A -> num, λ s : 'A, PRE (_v1 s))
  #|def `%*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, MOD (_v1 s) (_v2 s))
  #|def `/*`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, DIV (_v1 s) (_v2 s))
  #|def `***`['A] = (λ _v1 _v2 : 'A -> num, λ s : 'A, EXP (_v1 s) (_v2 s))
  #|def Ind['A, 'B, 'C] = (λ _v1 : 'A -> 'B -> 'C, λ _v2 : 'A -> 'B, λ s : 'A, _v1 s (_v2 s))
  #|def `!<=*`['A] = (λ _v1 : num -> 'A -> bool, λ _v2 : num, λ s : 'A, ∀ i : num, i <= _v2 ==> _v1 i s)
  #|def `?<=*`['A] = (λ _v1 : num -> 'A -> bool, λ _v2 : num, λ s : 'A, ∃ i : num, i <= _v2 ∧ _v1 i s)
  #|def `?<*`['A] = (λ _v1 : num -> 'A -> bool, λ _v2 : num, λ s : 'A, ∃ i : num, i < _v2 ∧ _v1 i s)
  #|def `/<=\\*`['A] = `@` (λ `/<=\\*` : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ P : num -> 'A -> bool, `/<=\\*` _v1 P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<=\\*` _v1 P (SUC i) = `/\\*` (`/<=\\*` _v1 P i) (P (SUC i)))) (47, 60, 61, 92, 42)
  #|def `\\<=/*`['A] = `@` (λ `\\<=/*` : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ P : num -> 'A -> bool, `\\<=/*` _v1 P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\<=/*` _v1 P (SUC i) = `\\/*` (`\\<=/*` _v1 P i) (P (SUC i)))) (92, 60, 61, 47, 42)
  #|def `/<\\*`['A] = `@` (λ `/<\\*` : prod(num, prod(num, prod(num, num))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ P : num -> 'A -> bool, `/<\\*` _v1 P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<\\*` _v1 P (SUC i) = `/\\*` (`/<\\*` _v1 P i) (P i))) (47, 60, 92, 42)
  #|def `\\</*`['A] = `@` (λ `\\</*` : prod(num, prod(num, prod(num, num))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ P : num -> 'A -> bool, `\\</*` _v1 P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\</*` _v1 P (SUC i) = `\\/*` (`\\</*` _v1 P i) (P i))) (92, 60, 47, 42)
  #|
  #|thm FALSE_def = |- False['A] = (λ s : 'A, F)
  #|thm TRUE_def = |- True['A] = (λ s : 'A, T)
  #|thm NOT_def1 = |- ∀ p : 'A -> bool, Not p = (λ s : 'A, ¬p s)
  #|thm NOT_def2 = |- ∀ p : 'A -> bool, `~*` p = (λ s : 'A, ¬p s)
  #|thm AND_def = |- ∀ p q : 'A -> bool, `/\\*` p q = (λ s : 'A, p s ∧ q s)
  #|thm OR_def = |- ∀ p q : 'A -> bool, `\\/*` p q = (λ s : 'A, p s ∨ q s)
  #|thm FORALL_def = |- ∀ P : 'B -> 'A -> bool, `!*` P = (λ s : 'A, ∀ x : 'B, P x s)
  #|thm EXISTS_def = |- ∀ P : 'B -> 'A -> bool, `?*` P = (λ s : 'A, ∃ x : 'B, P x s)
  #|thm CHOICE_def = |- ∀ P : 'B -> 'A -> bool, `@*` P = (λ s : 'A, `@` (λ x : 'B, P x s))
  #|thm IMPLIES_def = |- ∀ p q : 'A -> bool, `==>*` p q = (λ s : 'A, p s ==> q s)
  #|thm LESS_def = |- ∀ p q : 'A -> num, `<*` p q = (λ s : 'A, p s < q s)
  #|thm GREATER_def = |- ∀ p q : 'A -> num, `>*` p q = (λ s : 'A, p s > q s)
  #|thm LESS_EQ_def = |- ∀ p q : 'A -> num, `<=*` p q = (λ s : 'A, p s <= q s)
  #|thm GREATER_EQ_def = |- ∀ p q : 'A -> num, `>=*` p q = (λ s : 'A, p s >= q s)
  #|thm EQ_def = |- ∀ p q : 'A -> 'B, `=*` p q = (λ s : 'A, p s = q s)
  #|thm NEQ_def = |- ∀ p q : 'A -> 'B, `<>*` p q = (λ s : 'A, ¬(p s = q s))
  #|thm GE_def = |- ∀ p : 'A -> bool, ∀ r1 r2 : 'A -> 'B, `=>*` p r1 r2 = (λ s : 'A, COND (p s) (r1 s) (r2 s))
  #|thm PLUS_def = |- ∀ p q : 'A -> num, `+*` p q = (λ s : 'A, p s + q s)
  #|thm SUB_def = |- ∀ p q : 'A -> num, `-*` p q = (λ s : 'A, p s - q s)
  #|thm MUL_def = |- ∀ p q : 'A -> num, `**` p q = (λ s : 'A, p s * q s)
  #|thm SUC_def = |- ∀ p : 'A -> num, Suc p = (λ s : 'A, SUC (p s))
  #|thm PRE_def = |- ∀ p : 'A -> num, Pre p = (λ s : 'A, PRE (p s))
  #|thm MOD_def = |- ∀ p q : 'A -> num, `%*` p q = (λ s : 'A, MOD (p s) (q s))
  #|thm DIV_def = |- ∀ p q : 'A -> num, `/*` p q = (λ s : 'A, DIV (p s) (q s))
  #|thm EXP_def = |- ∀ p q : 'A -> num, `***` p q = (λ s : 'A, EXP (p s) (q s))
  #|thm IND_def = |- ∀ a : 'A -> 'B -> 'C, ∀ i : 'A -> 'B, Ind a i = (λ s : 'A, a s (i s))
  #|thm FORALL_LE_def = |- ∀ m : num, ∀ P : num -> 'A -> bool, `!<=*` P m = (λ s : 'A, ∀ i : num, i <= m ==> P i s)
  #|thm EXISTS_LE_def = |- ∀ m : num, ∀ P : num -> 'A -> bool, `?<=*` P m = (λ s : 'A, ∃ i : num, i <= m ∧ P i s)
  #|thm EXISTS_LT_def = |- ∀ m : num, ∀ P : num -> 'A -> bool, `?<*` P m = (λ s : 'A, ∃ i : num, i < m ∧ P i s)
  #|thm AND_LE_N_def = [i : num] |- (∀ P : num -> 'A -> bool, `/<=\\*` P 0 = P 0) ∧ (∀ P : num -> 'A -> bool, `/<=\\*` P (SUC i) = `/\\*` (`/<=\\*` P i) (P (SUC i)))
  #|thm OR_LE_N_def = [i : num] |- (∀ P : num -> 'A -> bool, `\\<=/*` P 0 = P 0) ∧ (∀ P : num -> 'A -> bool, `\\<=/*` P (SUC i) = `\\/*` (`\\<=/*` P i) (P (SUC i)))
  #|thm AND_LT_N_def = [i : num] |- (∀ P : num -> 'A -> bool, `/<\\*` P 0 = False['A]) ∧ (∀ P : num -> 'A -> bool, `/<\\*` P (SUC i) = `/\\*` (`/<\\*` P i) (P i))
  #|thm OR_LT_N_def = [i : num] |- (∀ P : num -> 'A -> bool, `\\</*` P 0 = False['A]) ∧ (∀ P : num -> 'A -> bool, `\\</*` P (SUC i) = `\\/*` (`\\</*` P i) (P i))
  #|thm IMPLY_WEAK_lemma1 = |- ∀ p q p' q' : 'A -> bool, ∀ s : 'A, `\\/*` (`\\/*` (`/\\*` p q') (`/\\*` p' q)) (`/\\*` q q') s ==> `\\/*` q q' s
  #|thm IMPLY_WEAK_lemma2 = |- ∀ p q p' q' : 'A -> bool, ∀ s : 'A, `\\/*` (`\\/*` (`/\\*` (Not p) q') (`/\\*` (Not p') q)) (`/\\*` q q') s ==> `\\/*` q q' s
  #|thm IMPLY_WEAK_lemma3 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, `\\/*` (`\\/*` (`/\\*` (Not p) r) (`/\\*` (Not q) q)) (`/\\*` q r) s ==> r s
  #|thm IMPLY_WEAK_lemma4 = |- ∀ p q p' q' r r' : 'A -> bool, ∀ s : 'A, `\\/*` (`\\/*` (`/\\*` (Not (`\\/*` p p')) (`\\/*` p r')) (`/\\*` (Not (`\\/*` q q')) (`\\/*` q r))) (`/\\*` (`\\/*` q r) (`\\/*` p r')) s ==> `\\/*` (`/\\*` p q) (`\\/*` r r') s
  #|thm IMPLY_WEAK_lemma5 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, `\\/*` (`/\\*` p r) (`\\/*` (`/\\*` (`\\/*` p q) (`\\/*` q r)) r) s ==> `\\/*` q r s
  #|thm IMPLY_WEAK_lemma6 = |- ∀ p q b r : 'A -> bool, ∀ s : 'A, `\\/*` (`/\\*` r q) (`\\/*` (`/\\*` p b) (`/\\*` b q)) s ==> `\\/*` (`/\\*` q r) b s
  #|thm IMPLY_WEAK_lemma7 = |- ∀ p q b r : 'A -> bool, ∀ s : 'A, `\\/*` (`\\/*` (`/\\*` r q) (`/\\*` (`/\\*` r p) b)) (`/\\*` b q) s ==> `\\/*` (`/\\*` q r) b s
  #|thm CONJ_COMM_DISJ_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, r s ∧ q s ∨ p s ==> q s ∧ r s ∨ p s
  #|thm CONJ_COMM_DISJ_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, q s ∧ r s ∨ p s ==> r s ∧ q s ∨ p s
  #|thm CONJ_COMM_DISJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, r s ∧ q s ∨ p s <=> q s ∧ r s ∨ p s
  #|thm AND_COMM_OR_lemma = |- ∀ p q r : 'A -> bool, `\\/*` (`/\\*` r q) p = `\\/*` (`/\\*` q r) p
  #|thm CONJ_DISJ_COMM_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ (r s ∨ q s) ==> p s ∧ (q s ∨ r s)
  #|thm CONJ_DISJ_COMM_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ (q s ∨ r s) ==> p s ∧ (r s ∨ q s)
  #|thm CONJ_DISJ_COMM_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ (r s ∨ q s) <=> p s ∧ (q s ∨ r s)
  #|thm AND_OR_COMM_lemma = |- ∀ p q r : 'A -> bool, `/\\*` p (`\\/*` r q) = `/\\*` p (`\\/*` q r)
  #|thm DISJ_COMM_CONJ_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∨ q s) ∧ p s ==> (q s ∨ r s) ∧ p s
  #|thm DISJ_COMM_CONJ_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (q s ∨ r s) ∧ p s ==> (r s ∨ q s) ∧ p s
  #|thm DISJ_COMM_CONJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∨ q s) ∧ p s <=> (q s ∨ r s) ∧ p s
  #|thm OR_COMM_AND_lemma = |- ∀ p q r : 'A -> bool, `/\\*` (`\\/*` r q) p = `/\\*` (`\\/*` q r) p
  #|thm DISJ_COMM_DISJ_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∨ q s) ∨ p s ==> (q s ∨ r s) ∨ p s
  #|thm DISJ_COMM_DISJ_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (q s ∨ r s) ∨ p s ==> (r s ∨ q s) ∨ p s
  #|thm DISJ_COMM_DISJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∨ q s) ∨ p s <=> (q s ∨ r s) ∨ p s
  #|thm OR_COMM_OR_lemma = |- ∀ p q r : 'A -> bool, `\\/*` (`\\/*` r q) p = `\\/*` (`\\/*` q r) p
  #|thm DISJ_DISJ_COMM_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ r s ∨ q s ==> p s ∨ q s ∨ r s
  #|thm DISJ_DISJ_COMM_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ q s ∨ r s ==> p s ∨ r s ∨ q s
  #|thm DISJ_DISJ_COMM_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ r s ∨ q s <=> p s ∨ q s ∨ r s
  #|thm OR_OR_COMM_lemma = |- ∀ p q r : 'A -> bool, `\\/*` p (`\\/*` r q) = `\\/*` p (`\\/*` q r)
  #|thm CONJ_COMM_CONJ_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∧ q s) ∧ p s ==> (q s ∧ r s) ∧ p s
  #|thm CONJ_COMM_CONJ_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (q s ∧ r s) ∧ p s ==> (r s ∧ q s) ∧ p s
  #|thm CONJ_COMM_CONJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (r s ∧ q s) ∧ p s <=> (q s ∧ r s) ∧ p s
  #|thm AND_COMM_AND_lemma = |- ∀ p q r : 'A -> bool, `/\\*` (`/\\*` r q) p = `/\\*` (`/\\*` q r) p
  #|thm CONJ_CONJ_COMM_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ r s ∧ q s ==> p s ∧ q s ∧ r s
  #|thm CONJ_CONJ_COMM_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ q s ∧ r s ==> p s ∧ r s ∧ q s
  #|thm CONJ_CONJ_COMM_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ r s ∧ q s <=> p s ∧ q s ∧ r s
  #|thm AND_AND_COMM_lemma = |- ∀ p q r : 'A -> bool, `/\\*` p (`/\\*` r q) = `/\\*` p (`/\\*` q r)
  #|thm DISJ_CONJ_COMM_lemma_a = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ r s ∧ q s ==> p s ∨ q s ∧ r s
  #|thm DISJ_CONJ_COMM_lemma_b = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ q s ∧ r s ==> p s ∨ r s ∧ q s
  #|thm DISJ_CONJ_COMM_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ r s ∧ q s <=> p s ∨ q s ∧ r s
  #|thm OR_AND_COMM_lemma = |- ∀ p q r : 'A -> bool, `\\/*` p (`/\\*` r q) = `\\/*` p (`/\\*` q r)
  #|thm NOT_NOT_lemma = |- ∀ p : 'A -> bool, Not (Not p) = p
  #|thm DISJ_COMM_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∨ q s <=> q s ∨ p s
  #|thm OR_COMM_lemma = |- ∀ p q : 'A -> bool, `\\/*` p q = `\\/*` q p
  #|thm OR_OR_lemma = |- ∀ p : 'A -> bool, `\\/*` p p = p
  #|thm DISJ_ASSOC_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (p s ∨ q s) ∨ r s <=> p s ∨ q s ∨ r s
  #|thm OR_ASSOC_lemma = |- ∀ p q r : 'A -> bool, `\\/*` (`\\/*` p q) r = `\\/*` p (`\\/*` q r)
  #|thm CONJ_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ q s ==> q s
  #|thm AND_IMPLY_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, `/\\*` p q s ==> q s
  #|thm SYM_CONJ_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ q s ==> p s
  #|thm SYM_AND_IMPLY_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, `/\\*` p q s ==> p s
  #|thm OR_IMPLY_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ==> `\\/*` p q s
  #|thm SYM_OR_IMPLY_WEAK_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ==> `\\/*` q p s
  #|thm IMPLY_WEAK_AND_lemma = |- ∀ p q r : 'A -> bool, (∀ s : 'A, p s ==> q s) ==> (∀ s : 'A, `/\\*` p r s ==> `/\\*` q r s)
  #|thm IMPLY_WEAK_OR_lemma = |- ∀ p q r : 'A -> bool, (∀ s : 'A, p s ==> q s) ==> (∀ s : 'A, `\\/*` p r s ==> `\\/*` q r s)
  #|thm AND_AND_lemma = |- ∀ p : 'A -> bool, `/\\*` p p = p
  #|thm CONJ_COMM_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ q s <=> q s ∧ p s
  #|thm AND_COMM_lemma = |- ∀ p q : 'A -> bool, `/\\*` p q = `/\\*` q p
  #|thm CONJ_ASSOC_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (p s ∧ q s) ∧ r s <=> p s ∧ q s ∧ r s
  #|thm AND_ASSOC_lemma = |- ∀ p q r : 'A -> bool, `/\\*` (`/\\*` p q) r = `/\\*` p (`/\\*` q r)
  #|thm NOT_True_lemma = |- Not True['A] = False['A]
  #|thm NOT_False_lemma = |- Not False['A] = True['A]
  #|thm AND_True_lemma = |- ∀ p : 'A -> bool, `/\\*` p True['A] = p
  #|thm OR_True_lemma = |- ∀ p : 'A -> bool, `\\/*` p True['A] = True['A]
  #|thm AND_False_lemma = |- ∀ p : 'A -> bool, `/\\*` p False['A] = False['A]
  #|thm OR_False_lemma = |- ∀ p : 'A -> bool, `\\/*` p False['A] = p
  #|thm P_OR_NOT_P_lemma = |- ∀ p : 'A -> bool, `\\/*` p (Not p) = True['A]
  #|thm P_AND_NOT_P_lemma = |- ∀ p : 'A -> bool, `/\\*` p (Not p) = False['A]
  #|thm CONJ_COMPL_DISJ_lemma1 = |- ∀ p q : bool, p ∧ ¬q ∨ p ∧ q ==> p
  #|thm CONJ_COMPL_DISJ_lemma2 = |- ∀ p q : bool, p ==> p ∧ ¬q ∨ p ∧ q
  #|thm CONJ_COMPL_DISJ_lemma = |- ∀ p q : bool, p ∧ ¬q ∨ p ∧ q <=> p
  #|thm AND_COMPL_OR_lemma = |- ∀ p q : 'A -> bool, `\\/*` (`/\\*` p (Not q)) (`/\\*` p q) = p
  #|thm DISJ_NOT_CONJ_lemma1 = |- ∀ p q : bool, (p ∨ q) ∧ ¬q ==> p ∧ ¬q
  #|thm DISJ_NOT_CONJ_lemma2 = |- ∀ p q : bool, p ∧ ¬q ==> (p ∨ q) ∧ ¬q
  #|thm DISJ_NOT_CONJ_lemma = |- ∀ p q : bool, (p ∨ q) ∧ ¬q <=> p ∧ ¬q
  #|thm OR_NOT_AND_lemma = |- ∀ p q : 'A -> bool, `/\\*` (`\\/*` p q) (Not q) = `/\\*` p (Not q)
  #|thm P_CONJ_Q_DISJ_Q_lemma1 = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ q s ∨ q s ==> q s
  #|thm P_CONJ_Q_DISJ_Q_lemma2 = |- ∀ p q : 'A -> bool, ∀ s : 'A, q s ==> p s ∧ q s ∨ q s
  #|thm P_CONJ_Q_DISJ_Q_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ q s ∨ q s <=> q s
  #|thm P_AND_Q_OR_Q_lemma = |- ∀ p q : 'A -> bool, `\\/*` (`/\\*` p q) q = q
  #|thm P_DISJ_Q_CONJ_Q_lemma1 = |- ∀ p q : 'A -> bool, ∀ s : 'A, (p s ∨ q s) ∧ q s ==> q s
  #|thm P_DISJ_Q_CONJ_Q_lemma2 = |- ∀ p q : 'A -> bool, ∀ s : 'A, q s ==> (p s ∨ q s) ∧ q s
  #|thm P_DISJ_Q_CONJ_Q_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, (p s ∨ q s) ∧ q s <=> q s
  #|thm P_OR_Q_AND_Q_lemma = |- ∀ p q : 'A -> bool, `/\\*` (`\\/*` p q) q = q
  #|thm NOT_OR_AND_NOT_lemma = |- ∀ p q : 'A -> bool, Not (`\\/*` p q) = `/\\*` (Not p) (Not q)
  #|thm NOT_AND_OR_NOT_lemma = |- ∀ p q : 'A -> bool, Not (`/\\*` p q) = `\\/*` (Not p) (Not q)
  #|thm NOT_IMPLY_OR_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, Not p s ==> q s) <=> (∀ s : 'A, `\\/*` p q s)
  #|thm IMPLY_OR_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, p s ==> q s) <=> (∀ s : 'A, `\\/*` (Not p) q s)
  #|thm OR_IMPLY_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, `\\/*` p q s) <=> (∀ s : 'A, Not p s ==> q s)
  #|thm NOT_OR_IMPLY_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, `\\/*` (Not p) q s) <=> (∀ s : 'A, p s ==> q s)
  #|thm DISJ_CONJ_lemma1 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ q s ∧ r s ==> (p s ∨ q s) ∧ (p s ∨ r s)
  #|thm DISJ_CONJ_lemma2 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, (p s ∨ q s) ∧ (p s ∨ r s) ==> p s ∨ q s ∧ r s
  #|thm DISJ_CONJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∨ q s ∧ r s <=> (p s ∨ q s) ∧ (p s ∨ r s)
  #|thm OR_AND_DISTR_lemma = |- ∀ p q r : 'A -> bool, `\\/*` p (`/\\*` q r) = `/\\*` (`\\/*` p q) (`\\/*` p r)
  #|thm CONJ_DISJ_lemma1 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ (q s ∨ r s) ==> p s ∧ q s ∨ p s ∧ r s
  #|thm CONJ_DISJ_lemma2 = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ q s ∨ p s ∧ r s ==> p s ∧ (q s ∨ r s)
  #|thm CONJ_DISJ_lemma = |- ∀ p q r : 'A -> bool, ∀ s : 'A, p s ∧ (q s ∨ r s) <=> p s ∧ q s ∨ p s ∧ r s
  #|thm AND_OR_DISTR_lemma = |- ∀ p q r : 'A -> bool, `/\\*` p (`\\/*` q r) = `\\/*` (`/\\*` p q) (`/\\*` p r)
  #|thm NOT_IMPLIES_False_lemma = |- ∀ p : 'A -> bool, (∀ s : 'A, Not p s) ==> (∀ s : 'A, p s <=> False s)
  #|thm NOT_P_IMPLIES_P_EQ_False_lemma = |- ∀ p : 'A -> bool, (∀ s : 'A, Not p s) ==> p = False['A]
  #|thm NOT_AND_IMPLIES_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, Not (`/\\*` p q) s) <=> (∀ s : 'A, p s ==> Not q s)
  #|thm NOT_AND_IMPLIES_lemma1 = |- ∀ p q : 'A -> bool, (∀ s : 'A, Not (`/\\*` p q) s) ==> (∀ s : 'A, p s ==> Not q s)
  #|thm NOT_AND_IMPLIES_lemma2 = |- ∀ p q : 'A -> bool, (∀ s : 'A, Not (`/\\*` p q) s) ==> (∀ s : 'A, q s ==> Not p s)
  #|thm CONJ_DISJ_IMPLY_lemma1 = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ (p s ∨ q s) ==> p s
  #|thm CONJ_DISJ_IMPLY_lemma2 = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ==> p s ∧ (p s ∨ q s)
  #|thm CONJ_DISJ_IMPLY_lemma = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ∧ (p s ∨ q s) <=> p s
  #|thm CONJ_DISJ_ABS_IMPLY_lemma = |- ∀ p q : 'A -> bool, (λ s : 'A, p s ∧ (p s ∨ q s)) = p
  #|thm AND_OR_EQ_lemma = |- ∀ p q : 'A -> bool, `/\\*` p (`\\/*` p q) = p
  #|thm AND_OR_EQ_AND_COMM_OR_lemma = |- ∀ p q : 'A -> bool, `/\\*` p (`\\/*` q p) = `/\\*` p (`\\/*` p q)
  #|thm IMPLY_WEAK_lemma = |- ∀ p q : 'A -> bool, (∀ s : 'A, p s) ==> (∀ s : 'A, `\\/*` p q s)
  #|thm IMPLY_WEAK_lemma_b = |- ∀ p q : 'A -> bool, ∀ s : 'A, p s ==> `\\/*` p q s
  #|thm ALL_AND_lemma1 = |- ∀ P : num -> 'A -> bool, ∀ i : num, ∀ s : 'A, (∀ i : num, P i s) <=> P i s ∧ (∀ i : num, P i s)
  #|thm ALL_OR_lemma1 = |- ∀ P : num -> 'A -> bool, ∀ i : num, ∀ s : 'A, (∃ i : num, P i s) <=> P i s ∨ (∃ i : num, P i s)
  #|thm ALL_OR_lemma = |- ∀ P : num -> 'A -> bool, ∀ i : num, `?*` P = `\\/*` (P i) (`?*` P)
  #|thm ALL_i_OR_lemma1 = |- ∀ P : num -> 'A -> bool, ∀ s : 'A, (∃ i : num, `\\<=/*` P i s) <=> (∃ i : num, P i s)
  #|thm ALL_i_OR_lemma = |- ∀ P : num -> 'A -> bool, (λ s : 'A, ∃ i : num, `\\<=/*` P i s) = `?*` P
  #|
  #|state pair_def FALSE_def
  #|state pair_def TRUE_def
  #|state pair_def NOT_def1
  #|state pair_def NOT_def2
  #|state pair_def AND_def
  #|state pair_def OR_def
  #|state pair_def FORALL_def
  #|state pair_def EXISTS_def
  #|state pair_def CHOICE_def
  #|state pair_def IMPLIES_def
  #|state pair_def LESS_def
  #|state pair_def GREATER_def
  #|state pair_def LESS_EQ_def
  #|state pair_def GREATER_EQ_def
  #|state pair_def EQ_def
  #|state pair_def NEQ_def
  #|state pair_def GE_def
  #|state pair_def PLUS_def
  #|state pair_def SUB_def
  #|state pair_def MUL_def
  #|state pair_def SUC_def
  #|state pair_def PRE_def
  #|state pair_def MOD_def
  #|state pair_def DIV_def
  #|state pair_def EXP_def
  #|state pair_def IND_def
  #|state pair_def FORALL_LE_def
  #|state pair_def EXISTS_LE_def
  #|state pair_def EXISTS_LT_def
  #|state pair_def (|- `/<=\\*`['A] = `@` (λ `/<=\\*` : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ P : num -> 'A -> bool, `/<=\\*` _v1 P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<=\\*` _v1 P (SUC i) = `/\\*` (`/<=\\*` _v1 P i) (P (SUC i)))) (47, 60, 61, 92, 42))
  #|state pair_def (|- `\\<=/*`['A] = `@` (λ `\\<=/*` : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ P : num -> 'A -> bool, `\\<=/*` _v1 P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\<=/*` _v1 P (SUC i) = `\\/*` (`\\<=/*` _v1 P i) (P (SUC i)))) (92, 60, 61, 47, 42))
  #|state pair_def (|- `/<\\*`['A] = `@` (λ `/<\\*` : prod(num, prod(num, prod(num, num))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ P : num -> 'A -> bool, `/<\\*` _v1 P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<\\*` _v1 P (SUC i) = `/\\*` (`/<\\*` _v1 P i) (P i))) (47, 60, 92, 42))
  #|state pair_def (|- `\\</*`['A] = `@` (λ `\\</*` : prod(num, prod(num, prod(num, num))) -> (num -> 'A -> bool) -> num -> 'A -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ P : num -> 'A -> bool, `\\</*` _v1 P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\</*` _v1 P (SUC i) = `\\/*` (`\\</*` _v1 P i) (P i))) (92, 60, 47, 42))
  #|state spec ["/<=\\*"] (|- ∃ `/<=\\*` : (num -> 'A -> bool) -> num -> 'A -> bool, (∀ P : num -> 'A -> bool, `/<=\\*` P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<=\\*` P (SUC i) = `/\\*` (`/<=\\*` P i) (P (SUC i)))) => (|- (∀ P : num -> 'A -> bool, `/<=\\*` P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<=\\*` P (SUC i) = `/\\*` (`/<=\\*` P i) (P (SUC i))))
  #|state spec ["\\<=/*"] (|- ∃ `\\<=/*` : (num -> 'A -> bool) -> num -> 'A -> bool, (∀ P : num -> 'A -> bool, `\\<=/*` P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\<=/*` P (SUC i) = `\\/*` (`\\<=/*` P i) (P (SUC i)))) => (|- (∀ P : num -> 'A -> bool, `\\<=/*` P 0 = P 0) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\<=/*` P (SUC i) = `\\/*` (`\\<=/*` P i) (P (SUC i))))
  #|state spec ["/<\\*"] (|- ∃ `/<\\*` : (num -> 'A -> bool) -> num -> 'A -> bool, (∀ P : num -> 'A -> bool, `/<\\*` P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<\\*` P (SUC i) = `/\\*` (`/<\\*` P i) (P i))) => (|- (∀ P : num -> 'A -> bool, `/<\\*` P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `/<\\*` P (SUC i) = `/\\*` (`/<\\*` P i) (P i)))
  #|state spec ["\\</*"] (|- ∃ `\\</*` : (num -> 'A -> bool) -> num -> 'A -> bool, (∀ P : num -> 'A -> bool, `\\</*` P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\</*` P (SUC i) = `\\/*` (`\\</*` P i) (P i))) => (|- (∀ P : num -> 'A -> bool, `\\</*` P 0 = False['A]) ∧ (∀ i : num, ∀ P : num -> 'A -> bool, `\\</*` P (SUC i) = `\\/*` (`\\</*` P i) (P i)))

///|
fn init {
  @theory.register_interface("Unity/mk_state_logic", theory_interface)
}
