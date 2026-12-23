// Checked-in human-readable theory interface for Tutorial/HOL_as_a_functional_programming_language.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/HOL_as_a_functional_programming_language`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/HOL_as_a_functional_programming_language"
  #|
  #|type ite/0
  #|
  #|const _mk_ite : recspace(num) -> ite
  #|const _dest_ite : ite -> recspace(num)
  #|const _g_Tutorial_HOL_as_a_functional_programming_language_1 : ite
  #|const _g_Tutorial_HOL_as_a_functional_programming_language_2 : ite
  #|const _g_Tutorial_HOL_as_a_functional_programming_language_3 : num -> ite
  #|const _g_Tutorial_HOL_as_a_functional_programming_language_4 : ite -> ite -> ite -> ite
  #|const False : ite
  #|const True : ite
  #|const Atomic : num -> ite
  #|const Ite : ite -> ite -> ite -> ite
  #|const sizeof : ite -> num
  #|const norm : ite -> ite
  #|const normalized : ite -> bool
  #|const holds : (num -> bool) -> ite -> bool
  #|const taut : prod(list(num), list(num)) -> ite -> bool
  #|const tautology : ite -> bool
  #|
  #|def _g_Tutorial_HOL_as_a_functional_programming_language_1 = _mk_ite (CONSTR 0 (`@` (λ v : num, T)) (λ n : num, BOTTOM[num]))
  #|def _g_Tutorial_HOL_as_a_functional_programming_language_2 = _mk_ite (CONSTR (SUC 0) (`@` (λ v : num, T)) (λ n : num, BOTTOM[num]))
  #|def _g_Tutorial_HOL_as_a_functional_programming_language_3 = (λ a : num, _mk_ite ((λ a : num, CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[num])) a))
  #|def _g_Tutorial_HOL_as_a_functional_programming_language_4 = (λ a0 a1 a2 : ite, _mk_ite ((λ a0 a1 a2 : recspace(num), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T)) (FCONS a0 (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[num]))))) (_dest_ite a0) (_dest_ite a1) (_dest_ite a2)))
  #|def False = _g_Tutorial_HOL_as_a_functional_programming_language_1
  #|def True = _g_Tutorial_HOL_as_a_functional_programming_language_2
  #|def Atomic = _g_Tutorial_HOL_as_a_functional_programming_language_3
  #|def Ite = _g_Tutorial_HOL_as_a_functional_programming_language_4
  #|def sizeof = `@` (λ sizeof : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> ite -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), sizeof _v1 False = 1 ∧ sizeof _v1 True = 1 ∧ (∀ i : num, sizeof _v1 (Atomic i) = 1) ∧ (∀ x y z : ite, sizeof _v1 (Ite x y z) = sizeof _v1 x * (1 + (sizeof _v1 y + sizeof _v1 z)))) (115, 105, 122, 101, 111, 102)
  #|def norm = `@` (λ norm : prod(num, prod(num, prod(num, num))) -> ite -> ite, ∀ _v1 : prod(num, prod(num, prod(num, num))), norm _v1 False = False ∧ norm _v1 True = True ∧ (∀ i : num, norm _v1 (Atomic i) = Atomic i) ∧ (∀ y z : ite, norm _v1 (Ite False y z) = norm _v1 z) ∧ (∀ y z : ite, norm _v1 (Ite True y z) = norm _v1 y) ∧ (∀ i : num, ∀ y z : ite, norm _v1 (Ite (Atomic i) y z) = Ite (Atomic i) (norm _v1 y) (norm _v1 z)) ∧ (∀ u v w y z : ite, norm _v1 (Ite (Ite u v w) y z) = norm _v1 (Ite u (Ite v y z) (Ite w y z)))) (110, 111, 114, 109)
  #|def normalized = `@` (λ normalized : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (normalized _v1 False <=> T) ∧ (normalized _v1 True <=> T) ∧ (∀ a : num, normalized _v1 (Atomic a) <=> T) ∧ (∀ x y : ite, normalized _v1 (Ite False x y) <=> F) ∧ (∀ x y : ite, normalized _v1 (Ite True x y) <=> F) ∧ (∀ a : num, ∀ x y : ite, normalized _v1 (Ite (Atomic a) x y) <=> normalized _v1 x ∧ normalized _v1 y) ∧ (∀ u v w x y : ite, normalized _v1 (Ite (Ite u v w) x y) <=> F)) (110, 111, 114, 109, 97, 108, 105, 122, 101, 100)
  #|def holds = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> bool) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ v : num -> bool, holds _v1 v False <=> F) ∧ (∀ v : num -> bool, holds _v1 v True <=> T) ∧ (∀ v : num -> bool, ∀ i : num, holds _v1 v (Atomic i) <=> v i) ∧ (∀ v : num -> bool, ∀ b x y : ite, holds _v1 v (Ite b x y) <=> COND (holds _v1 v b) (holds _v1 v x) (holds _v1 v y))) (104, 111, 108, 100, 115)
  #|def taut = `@` (λ taut : prod(num, prod(num, prod(num, num))) -> prod(list(num), list(num)) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ t f : list(num), taut _v1 (t, f) False <=> F) ∧ (∀ t f : list(num), taut _v1 (t, f) True <=> T) ∧ (∀ t f : list(num), ∀ i : num, taut _v1 (t, f) (Atomic i) <=> MEM i t) ∧ (∀ t f : list(num), ∀ i : num, ∀ x y : ite, taut _v1 (t, f) (Ite (Atomic i) x y) <=> COND (MEM i t) (taut _v1 (t, f) x) (COND (MEM i f) (taut _v1 (t, f) y) (taut _v1 (CONS i t, f) x ∧ taut _v1 (t, CONS i f) y)))) (116, 97, 117, 116)
  #|def tautology = `@` (λ tautology : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ e : ite, tautology _v1 e <=> taut (NIL[num], NIL[num]) (norm e)) (116, 97, 117, 116, 111, 108, 111, 103, 121)
  #|
  #|thm ite_INDUCT = |- ∀ P : ite -> bool, P False ∧ P True ∧ (∀ a : num, P (Atomic a)) ∧ (∀ a0 a1 a2 : ite, P a0 ∧ P a1 ∧ P a2 ==> P (Ite a0 a1 a2)) ==> (∀ x : ite, P x)
  #|thm ite_RECURSION = |- ∀ f0 f1 : 'Z, ∀ f2 : num -> 'Z, ∀ f3 : ite -> ite -> ite -> 'Z -> 'Z -> 'Z -> 'Z, ∃ fn_ : ite -> 'Z, fn_ False = f0 ∧ fn_ True = f1 ∧ (∀ a : num, fn_ (Atomic a) = f2 a) ∧ (∀ a0 a1 a2 : ite, fn_ (Ite a0 a1 a2) = f3 a0 a1 a2 (fn_ a0) (fn_ a1) (fn_ a2))
  #|thm eth = ∃ `<<` : ite -> ite -> bool, WF `<<` ∧ (∀ u v w y z : ite, T ==> (∀ y' : ite, `<<` y' (Ite u (Ite v y z) (Ite w y z)) ==> `<<` y' (Ite (Ite u v w) y z))) ∧ (∀ y z : ite, T ==> (∀ y' : ite, `<<` y' z ==> `<<` y' (Ite False y z))) ∧ (∀ y z : ite, T ==> (∀ y' : ite, `<<` y' y ==> `<<` y' (Ite True y z))) ∧ (∀ i : num, ∀ y z : ite, T ==> `<<` z (Ite (Atomic i) y z)) ∧ (∀ i : num, ∀ y z : ite, T ==> `<<` y (Ite (Atomic i) y z)) |- ∃ norm : ite -> ite, norm False = False ∧ norm True = True ∧ (∀ i : num, norm (Atomic i) = Atomic i) ∧ (∀ y z : ite, norm (Ite False y z) = norm z) ∧ (∀ y z : ite, norm (Ite True y z) = norm y) ∧ (∀ i : num, ∀ y z : ite, norm (Ite (Atomic i) y z) = Ite (Atomic i) (norm y) (norm z)) ∧ (∀ u v w y z : ite, norm (Ite (Ite u v w) y z) = norm (Ite u (Ite v y z) (Ite w y z)))
  #|thm sizeof = [i : num, x : ite, y : ite, z : ite] |- sizeof False = 1 ∧ sizeof True = 1 ∧ sizeof (Atomic i) = 1 ∧ sizeof (Ite x y z) = sizeof x * (1 + (sizeof y + sizeof z))
  #|thm eth' = |- ∃ norm : ite -> ite, norm False = False ∧ norm True = True ∧ (∀ i : num, norm (Atomic i) = Atomic i) ∧ (∀ y z : ite, norm (Ite False y z) = norm z) ∧ (∀ y z : ite, norm (Ite True y z) = norm y) ∧ (∀ i : num, ∀ y z : ite, norm (Ite (Atomic i) y z) = Ite (Atomic i) (norm y) (norm z)) ∧ (∀ u v w y z : ite, norm (Ite (Ite u v w) y z) = norm (Ite u (Ite v y z) (Ite w y z)))
  #|thm norm = |- norm False = False ∧ norm True = True ∧ (∀ i : num, norm (Atomic i) = Atomic i) ∧ (∀ y z : ite, norm (Ite False y z) = norm z) ∧ (∀ y z : ite, norm (Ite True y z) = norm y) ∧ (∀ i : num, ∀ y z : ite, norm (Ite (Atomic i) y z) = Ite (Atomic i) (norm y) (norm z)) ∧ (∀ u v w y z : ite, norm (Ite (Ite u v w) y z) = norm (Ite u (Ite v y z) (Ite w y z)))
  #|thm SIZEOF_INDUCT = |- ∀ P : ite -> bool, (∀ x : ite, (∀ y : ite, sizeof y < sizeof x ==> P y) ==> P x) ==> (∀ x : ite, P x)
  #|thm SIZEOF_NZ = |- ∀ e : ite, ¬(sizeof e = 0)
  #|thm ITE_INDUCT = |- ∀ P : ite -> bool, P False ∧ P True ∧ (∀ i : num, P (Atomic i)) ∧ (∀ y z : ite, P z ==> P (Ite False y z)) ∧ (∀ y z : ite, P y ==> P (Ite True y z)) ∧ (∀ i : num, ∀ y z : ite, P y ∧ P z ==> P (Ite (Atomic i) y z)) ∧ (∀ u v w : ite, ∀ x : '?1, ∀ y z : ite, P (Ite u (Ite v y z) (Ite w y z)) ==> P (Ite (Ite u v w) y z)) ==> (∀ e : ite, P e)
  #|thm normalized = [a : num, u : ite, v : ite, w : ite, x : ite, y : ite] |- (normalized False <=> T) ∧ (normalized True <=> T) ∧ (normalized (Atomic a) <=> T) ∧ (normalized (Ite False x y) <=> F) ∧ (normalized (Ite True x y) <=> F) ∧ (normalized (Ite (Atomic a) x y) <=> normalized x ∧ normalized y) ∧ (normalized (Ite (Ite u v w) x y) <=> F)
  #|thm NORMALIZED_NORM = |- ∀ e : ite, normalized (norm e)
  #|thm NORMALIZED_INDUCT = [P : ite -> bool] |- P False ∧ P True ∧ (∀ i : num, P (Atomic i)) ∧ (∀ i : num, ∀ x y : ite, P x ∧ P y ==> P (Ite (Atomic i) x y)) ==> (∀ e : ite, normalized e ==> P e)
  #|thm holds = [i : num, b : ite, x : ite, v : num -> bool, y : ite] |- (holds v False <=> F) ∧ (holds v True <=> T) ∧ (holds v (Atomic i) <=> v i) ∧ (holds v (Ite b x y) <=> COND (holds v b) (holds v x) (holds v y))
  #|thm HOLDS_NORM = |- ∀ e : ite, ∀ v : num -> bool, holds v (norm e) <=> holds v e
  #|thm taut = [x : ite, t : list(num), i : num, f : list(num), y : ite] |- (taut (t, f) False <=> F) ∧ (taut (t, f) True <=> T) ∧ (taut (t, f) (Atomic i) <=> MEM i t) ∧ (taut (t, f) (Ite (Atomic i) x y) <=> COND (MEM i t) (taut (t, f) x) (COND (MEM i f) (taut (t, f) y) (taut (CONS i t, f) x ∧ taut (t, CONS i f) y)))
  #|thm tautology = [e : ite] |- tautology e <=> taut (NIL[num], NIL[num]) (norm e)
  #|thm NORMALIZED_TAUT = |- ∀ e : ite, normalized e ==> (∀ f t : list(num), (∀ a : num, ¬(MEM a t ∧ MEM a f)) ==> (taut (t, f) e <=> (∀ v : num -> bool, (∀ a : num, MEM a t ==> v a) ∧ (∀ a : num, MEM a f ==> ¬v a) ==> holds v e)))
  #|thm TAUTOLOGY = |- ∀ e : ite, tautology e <=> (∀ v : num -> bool, holds v e)
  #|thm HOLDS_BACK = |- ∀ v : num -> bool, (F <=> holds v False) ∧ (T <=> holds v True) ∧ (∀ i : num, v i <=> holds v (Atomic i)) ∧ (∀ p : ite, ¬holds v p <=> holds v (Ite p False True)) ∧ (∀ p q : ite, holds v p ∧ holds v q <=> holds v (Ite p q False)) ∧ (∀ p q : ite, holds v p ∨ holds v q <=> holds v (Ite p True q)) ∧ (∀ p q : ite, (holds v p <=> holds v q) <=> holds v (Ite p q (Ite q False True))) ∧ (∀ p q : ite, holds v p ==> holds v q <=> holds v (Ite p q True))
  #|
  #|state pair_def (|- _g_Tutorial_HOL_as_a_functional_programming_language_1 = _mk_ite (CONSTR 0 (`@` (λ v : num, T)) (λ n : num, BOTTOM[num])))
  #|state pair_def (|- _g_Tutorial_HOL_as_a_functional_programming_language_2 = _mk_ite (CONSTR (SUC 0) (`@` (λ v : num, T)) (λ n : num, BOTTOM[num])))
  #|state pair_def (|- _g_Tutorial_HOL_as_a_functional_programming_language_3 = (λ a : num, _mk_ite ((λ a : num, CONSTR (SUC (SUC 0)) a (λ n : num, BOTTOM[num])) a)))
  #|state pair_def (|- _g_Tutorial_HOL_as_a_functional_programming_language_4 = (λ a0 a1 a2 : ite, _mk_ite ((λ a0 a1 a2 : recspace(num), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T)) (FCONS a0 (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[num]))))) (_dest_ite a0) (_dest_ite a1) (_dest_ite a2))))
  #|state pair_def (|- False = _g_Tutorial_HOL_as_a_functional_programming_language_1)
  #|state pair_def (|- True = _g_Tutorial_HOL_as_a_functional_programming_language_2)
  #|state pair_def (|- Atomic = _g_Tutorial_HOL_as_a_functional_programming_language_3)
  #|state pair_def (|- Ite = _g_Tutorial_HOL_as_a_functional_programming_language_4)
  #|state pair_def (|- sizeof = `@` (λ sizeof : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> ite -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), sizeof _v1 False = 1 ∧ sizeof _v1 True = 1 ∧ (∀ i : num, sizeof _v1 (Atomic i) = 1) ∧ (∀ x y z : ite, sizeof _v1 (Ite x y z) = sizeof _v1 x * (1 + (sizeof _v1 y + sizeof _v1 z)))) (115, 105, 122, 101, 111, 102))
  #|state pair_def sizeof
  #|state pair_def (|- norm = `@` (λ norm : prod(num, prod(num, prod(num, num))) -> ite -> ite, ∀ _v1 : prod(num, prod(num, prod(num, num))), norm _v1 False = False ∧ norm _v1 True = True ∧ (∀ i : num, norm _v1 (Atomic i) = Atomic i) ∧ (∀ y z : ite, norm _v1 (Ite False y z) = norm _v1 z) ∧ (∀ y z : ite, norm _v1 (Ite True y z) = norm _v1 y) ∧ (∀ i : num, ∀ y z : ite, norm _v1 (Ite (Atomic i) y z) = Ite (Atomic i) (norm _v1 y) (norm _v1 z)) ∧ (∀ u v w y z : ite, norm _v1 (Ite (Ite u v w) y z) = norm _v1 (Ite u (Ite v y z) (Ite w y z)))) (110, 111, 114, 109))
  #|state pair_def (|- normalized = `@` (λ normalized : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (normalized _v1 False <=> T) ∧ (normalized _v1 True <=> T) ∧ (∀ a : num, normalized _v1 (Atomic a) <=> T) ∧ (∀ x y : ite, normalized _v1 (Ite False x y) <=> F) ∧ (∀ x y : ite, normalized _v1 (Ite True x y) <=> F) ∧ (∀ a : num, ∀ x y : ite, normalized _v1 (Ite (Atomic a) x y) <=> normalized _v1 x ∧ normalized _v1 y) ∧ (∀ u v w x y : ite, normalized _v1 (Ite (Ite u v w) x y) <=> F)) (110, 111, 114, 109, 97, 108, 105, 122, 101, 100))
  #|state pair_def normalized
  #|state pair_def (|- holds = `@` (λ holds : prod(num, prod(num, prod(num, prod(num, num)))) -> (num -> bool) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ v : num -> bool, holds _v1 v False <=> F) ∧ (∀ v : num -> bool, holds _v1 v True <=> T) ∧ (∀ v : num -> bool, ∀ i : num, holds _v1 v (Atomic i) <=> v i) ∧ (∀ v : num -> bool, ∀ b x y : ite, holds _v1 v (Ite b x y) <=> COND (holds _v1 v b) (holds _v1 v x) (holds _v1 v y))) (104, 111, 108, 100, 115))
  #|state pair_def holds
  #|state pair_def (|- taut = `@` (λ taut : prod(num, prod(num, prod(num, num))) -> prod(list(num), list(num)) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ t f : list(num), taut _v1 (t, f) False <=> F) ∧ (∀ t f : list(num), taut _v1 (t, f) True <=> T) ∧ (∀ t f : list(num), ∀ i : num, taut _v1 (t, f) (Atomic i) <=> MEM i t) ∧ (∀ t f : list(num), ∀ i : num, ∀ x y : ite, taut _v1 (t, f) (Ite (Atomic i) x y) <=> COND (MEM i t) (taut _v1 (t, f) x) (COND (MEM i f) (taut _v1 (t, f) y) (taut _v1 (CONS i t, f) x ∧ taut _v1 (t, CONS i f) y)))) (116, 97, 117, 116))
  #|state pair_def taut
  #|state pair_def (|- tautology = `@` (λ tautology : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> ite -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), ∀ e : ite, tautology _v1 e <=> taut (NIL[num], NIL[num]) (norm e)) (116, 97, 117, 116, 111, 108, 111, 103, 121))
  #|state pair_def tautology
  #|state spec ["sizeof"] (|- ∃ sizeof : ite -> num, sizeof False = 1 ∧ sizeof True = 1 ∧ (∀ i : num, sizeof (Atomic i) = 1) ∧ (∀ x y z : ite, sizeof (Ite x y z) = sizeof x * (1 + (sizeof y + sizeof z)))) => (|- sizeof False = 1 ∧ sizeof True = 1 ∧ (∀ i : num, sizeof (Atomic i) = 1) ∧ (∀ x y z : ite, sizeof (Ite x y z) = sizeof x * (1 + (sizeof y + sizeof z))))
  #|state spec ["norm"] eth' => norm
  #|state spec ["normalized"] (|- ∃ normalized : ite -> bool, (normalized False <=> T) ∧ (normalized True <=> T) ∧ (∀ a : num, normalized (Atomic a) <=> T) ∧ (∀ x y : ite, normalized (Ite False x y) <=> F) ∧ (∀ x y : ite, normalized (Ite True x y) <=> F) ∧ (∀ a : num, ∀ x y : ite, normalized (Ite (Atomic a) x y) <=> normalized x ∧ normalized y) ∧ (∀ u v w x y : ite, normalized (Ite (Ite u v w) x y) <=> F)) => (|- (normalized False <=> T) ∧ (normalized True <=> T) ∧ (∀ a : num, normalized (Atomic a) <=> T) ∧ (∀ x y : ite, normalized (Ite False x y) <=> F) ∧ (∀ x y : ite, normalized (Ite True x y) <=> F) ∧ (∀ a : num, ∀ x y : ite, normalized (Ite (Atomic a) x y) <=> normalized x ∧ normalized y) ∧ (∀ u v w x y : ite, normalized (Ite (Ite u v w) x y) <=> F))
  #|state spec ["holds"] (|- ∃ holds : (num -> bool) -> ite -> bool, (∀ v : num -> bool, holds v False <=> F) ∧ (∀ v : num -> bool, holds v True <=> T) ∧ (∀ v : num -> bool, ∀ i : num, holds v (Atomic i) <=> v i) ∧ (∀ v : num -> bool, ∀ b x y : ite, holds v (Ite b x y) <=> COND (holds v b) (holds v x) (holds v y))) => (|- (∀ v : num -> bool, holds v False <=> F) ∧ (∀ v : num -> bool, holds v True <=> T) ∧ (∀ v : num -> bool, ∀ i : num, holds v (Atomic i) <=> v i) ∧ (∀ v : num -> bool, ∀ b x y : ite, holds v (Ite b x y) <=> COND (holds v b) (holds v x) (holds v y)))
  #|state spec ["taut"] (|- ∃ taut : prod(list(num), list(num)) -> ite -> bool, (∀ t f : list(num), taut (t, f) False <=> F) ∧ (∀ t f : list(num), taut (t, f) True <=> T) ∧ (∀ t f : list(num), ∀ i : num, taut (t, f) (Atomic i) <=> MEM i t) ∧ (∀ t f : list(num), ∀ i : num, ∀ x y : ite, taut (t, f) (Ite (Atomic i) x y) <=> COND (MEM i t) (taut (t, f) x) (COND (MEM i f) (taut (t, f) y) (taut (CONS i t, f) x ∧ taut (t, CONS i f) y)))) => (|- (∀ t f : list(num), taut (t, f) False <=> F) ∧ (∀ t f : list(num), taut (t, f) True <=> T) ∧ (∀ t f : list(num), ∀ i : num, taut (t, f) (Atomic i) <=> MEM i t) ∧ (∀ t f : list(num), ∀ i : num, ∀ x y : ite, taut (t, f) (Ite (Atomic i) x y) <=> COND (MEM i t) (taut (t, f) x) (COND (MEM i f) (taut (t, f) y) (taut (CONS i t, f) x ∧ taut (t, CONS i f) y))))
  #|state spec ["tautology"] (|- ∃ tautology : ite -> bool, ∀ e : ite, tautology e <=> taut (NIL[num], NIL[num]) (norm e)) => (|- ∀ e : ite, tautology e <=> taut (NIL[num], NIL[num]) (norm e))
  #|state ind_store ("ite", 4) ite_INDUCT ite_RECURSION
  #|state ind_type "enum Ite { False; True; Atomic(Num); Ite(Ite, Ite, Ite) }" ite_INDUCT ite_RECURSION
  #|state distinct "ite" (|- ¬(False = True) ∧ (∀ a' : num, ¬(False = Atomic a')) ∧ (∀ a0' a1' a2' : ite, ¬(False = Ite a0' a1' a2')) ∧ (∀ a' : num, ¬(True = Atomic a')) ∧ (∀ a0' a1' a2' : ite, ¬(True = Ite a0' a1' a2')) ∧ (∀ a : num, ∀ a0' a1' a2' : ite, ¬(Atomic a = Ite a0' a1' a2')))
  #|state injective "ite" (|- (∀ a a' : num, Atomic a = Atomic a' <=> a = a') ∧ (∀ a0 a1 a2 a0' a1' a2' : ite, Ite a0 a1 a2 = Ite a0' a1' a2' <=> a0 = a0' ∧ a1 = a1' ∧ a2 = a2'))

///|
fn init {
  @theory.register_interface("Tutorial/HOL_as_a_functional_programming_language", theory_interface)
}
