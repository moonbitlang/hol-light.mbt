// Checked-in human-readable theory interface for Tutorial/Semantics_of_programming_languages_deep.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Semantics_of_programming_languages_deep`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Semantics_of_programming_languages_deep"
  #|
  #|type string/0
  #|type expression/0
  #|type command/0
  #|
  #|const _mk_string : recspace(list(int)) -> string
  #|const _dest_string : string -> recspace(list(int))
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_1 : list(int) -> string
  #|const String : list(int) -> string
  #|const _mk_expression : recspace(prod(num, list(char))) -> expression
  #|const _dest_expression : expression -> recspace(prod(num, list(char)))
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_2 : num -> expression
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_3 : list(char) -> expression
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_4 : expression -> expression -> expression
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_5 : expression -> expression -> expression
  #|const Literal : num -> expression
  #|const Variable : list(char) -> expression
  #|const Plus : expression -> expression -> expression
  #|const Times : expression -> expression -> expression
  #|const _mk_command : recspace(prod(list(char), expression)) -> command
  #|const _dest_command : command -> recspace(prod(list(char), expression))
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_6 : list(char) -> expression -> command
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_7 : command -> command -> command
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_8 : expression -> command -> command -> command
  #|const _g_Tutorial_Semantics_of_programming_languages_deep_9 : expression -> command -> command
  #|const Assign : list(char) -> expression -> command
  #|const Sequence : command -> command -> command
  #|const If : expression -> command -> command -> command
  #|const While : expression -> command -> command
  #|const value : expression -> (list(char) -> num) -> num
  #|const sem : command -> (list(char) -> num) -> (list(char) -> num) -> bool
  #|const wlp : command -> ((list(char) -> num) -> bool) -> (list(char) -> num) -> bool
  #|const terminates : command -> (list(char) -> num) -> bool
  #|const wp : command -> ((list(char) -> num) -> bool) -> (list(char) -> num) -> bool
  #|const correct : ((list(char) -> num) -> bool) -> command -> ((list(char) -> num) -> bool) -> bool
  #|
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_1 = (λ a : list(int), _mk_string ((λ a : list(int), CONSTR 0 a (λ n : num, BOTTOM[list(int)])) a))
  #|def String = _g_Tutorial_Semantics_of_programming_languages_deep_1
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_2 = (λ a : num, _mk_expression ((λ a : num, CONSTR 0 (a, `@` (λ v : list(char), T)) (λ n : num, BOTTOM[prod(num, list(char))])) a))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_3 = (λ a : list(char), _mk_expression ((λ a : list(char), CONSTR (SUC 0) (`@` (λ v : num, T), a) (λ n : num, BOTTOM[prod(num, list(char))])) a))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_4 = (λ a0 a1 : expression, _mk_expression ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_expression a0) (_dest_expression a1)))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_5 = (λ a0 a1 : expression, _mk_expression ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_expression a0) (_dest_expression a1)))
  #|def Literal = _g_Tutorial_Semantics_of_programming_languages_deep_2
  #|def Variable = _g_Tutorial_Semantics_of_programming_languages_deep_3
  #|def Plus = _g_Tutorial_Semantics_of_programming_languages_deep_4
  #|def Times = _g_Tutorial_Semantics_of_programming_languages_deep_5
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_6 = (λ a0 : list(char), λ a1 : expression, _mk_command ((λ a0 : list(char), λ a1 : expression, CONSTR 0 (a0, a1) (λ n : num, BOTTOM[prod(list(char), expression)])) a0 a1))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_7 = (λ a0 a1 : command, _mk_command ((λ a0 a1 : recspace(prod(list(char), expression)), CONSTR (SUC 0) (`@` (λ v : list(char), T), `@` (λ v : expression, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(list(char), expression)])))) (_dest_command a0) (_dest_command a1)))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_8 = (λ a0 : expression, λ a1 a2 : command, _mk_command ((λ a0 : expression, λ a1 a2 : recspace(prod(list(char), expression)), CONSTR (SUC (SUC 0)) (`@` (λ v : list(char), T), a0) (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[prod(list(char), expression)])))) a0 (_dest_command a1) (_dest_command a2)))
  #|def _g_Tutorial_Semantics_of_programming_languages_deep_9 = (λ a0 : expression, λ a1 : command, _mk_command ((λ a0 : expression, λ a1 : recspace(prod(list(char), expression)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : list(char), T), a0) (FCONS a1 (λ n : num, BOTTOM[prod(list(char), expression)]))) a0 (_dest_command a1)))
  #|def Assign = _g_Tutorial_Semantics_of_programming_languages_deep_6
  #|def Sequence = _g_Tutorial_Semantics_of_programming_languages_deep_7
  #|def If = _g_Tutorial_Semantics_of_programming_languages_deep_8
  #|def While = _g_Tutorial_Semantics_of_programming_languages_deep_9
  #|def value = `@` (λ value : prod(num, prod(num, prod(num, prod(num, num)))) -> expression -> (list(char) -> num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, ∀ s : list(char) -> num, value _v1 (Literal n) s = n) ∧ (∀ x : list(char), ∀ s : list(char) -> num, value _v1 (Variable x) s = s x) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value _v1 (Plus e1 e2) s = value _v1 e1 s + value _v1 e2 s) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value _v1 (Times e1 e2) s = value _v1 e1 s * value _v1 e2 s)) (118, 97, 108, 117, 101)
  #|def sem = (λ a0 : command, λ a1 a2 : list(char) -> num, ∀ sem' : command -> (list(char) -> num) -> (list(char) -> num) -> bool, (∀ a0 : command, ∀ a1 a2 : list(char) -> num, (∃ x : list(char), ∃ e : expression, a0 = Assign x e ∧ a2 x = value e a1 ∧ (∀ y : list(char), ¬(y = x) ==> a2 y = a1 y)) ∨ (∃ c1 c2 : command, ∃ s' : list(char) -> num, a0 = Sequence c1 c2 ∧ sem' c1 a1 s' ∧ sem' c2 s' a2) ∨ (∃ e : expression, ∃ c1 c2 : command, a0 = If e c1 c2 ∧ ¬(value e a1 = 0) ∧ sem' c1 a1 a2) ∨ (∃ e : expression, ∃ c1 c2 : command, a0 = If e c1 c2 ∧ value e a1 = 0 ∧ sem' c2 a1 a2) ∨ (∃ e : expression, ∃ c : command, a0 = While e c ∧ a2 = a1 ∧ value e a1 = 0) ∨ (∃ e : expression, ∃ c : command, ∃ s' : list(char) -> num, a0 = While e c ∧ ¬(value e a1 = 0) ∧ sem' c a1 s' ∧ sem' (While e c) s' a2) ==> sem' a0 a1 a2) ==> sem' a0 a1 a2)
  #|def wlp = (λ _v1 : command, λ _v2 : (list(char) -> num) -> bool, λ _v3 : list(char) -> num, ∀ s' : list(char) -> num, sem _v1 _v3 s' ==> _v2 s')
  #|def terminates = (λ _v1 : command, λ _v2 : list(char) -> num, ∃ s' : list(char) -> num, sem _v1 _v2 s')
  #|def wp = (λ _v1 : command, λ _v2 : (list(char) -> num) -> bool, λ _v3 : list(char) -> num, terminates _v1 _v3 ∧ wlp _v1 _v2 _v3)
  #|def correct = (λ _v1 : (list(char) -> num) -> bool, λ _v2 : command, λ _v3 : (list(char) -> num) -> bool, SUBSET _v1 (wp _v2 _v3))
  #|
  #|thm string_INDUCT = |- ∀ P : string -> bool, (∀ a : list(int), P (String a)) ==> (∀ x : string, P x)
  #|thm string_RECURSION = |- ∀ f : list(int) -> 'Z, ∃ fn_ : string -> 'Z, ∀ a : list(int), fn_ (String a) = f a
  #|thm expression_INDUCT = |- ∀ P : expression -> bool, (∀ a : num, P (Literal a)) ∧ (∀ a : list(char), P (Variable a)) ∧ (∀ a0 a1 : expression, P a0 ∧ P a1 ==> P (Plus a0 a1)) ∧ (∀ a0 a1 : expression, P a0 ∧ P a1 ==> P (Times a0 a1)) ==> (∀ x : expression, P x)
  #|thm expression_RECURSION = |- ∀ f0 : num -> 'Z, ∀ f1 : list(char) -> 'Z, ∀ f2 f3 : expression -> expression -> 'Z -> 'Z -> 'Z, ∃ fn_ : expression -> 'Z, (∀ a : num, fn_ (Literal a) = f0 a) ∧ (∀ a : list(char), fn_ (Variable a) = f1 a) ∧ (∀ a0 a1 : expression, fn_ (Plus a0 a1) = f2 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 a1 : expression, fn_ (Times a0 a1) = f3 a0 a1 (fn_ a0) (fn_ a1))
  #|thm command_INDUCT = |- ∀ P : command -> bool, (∀ a0 : list(char), ∀ a1 : expression, P (Assign a0 a1)) ∧ (∀ a0 a1 : command, P a0 ∧ P a1 ==> P (Sequence a0 a1)) ∧ (∀ a0 : expression, ∀ a1 a2 : command, P a1 ∧ P a2 ==> P (If a0 a1 a2)) ∧ (∀ a0 : expression, ∀ a1 : command, P a1 ==> P (While a0 a1)) ==> (∀ x : command, P x)
  #|thm command_RECURSION = |- ∀ f0 : list(char) -> expression -> 'Z, ∀ f1 : command -> command -> 'Z -> 'Z -> 'Z, ∀ f2 : expression -> command -> command -> 'Z -> 'Z -> 'Z, ∀ f3 : expression -> command -> 'Z -> 'Z, ∃ fn_ : command -> 'Z, (∀ a0 : list(char), ∀ a1 : expression, fn_ (Assign a0 a1) = f0 a0 a1) ∧ (∀ a0 a1 : command, fn_ (Sequence a0 a1) = f1 a0 a1 (fn_ a0) (fn_ a1)) ∧ (∀ a0 : expression, ∀ a1 a2 : command, fn_ (If a0 a1 a2) = f2 a0 a1 a2 (fn_ a1) (fn_ a2)) ∧ (∀ a0 : expression, ∀ a1 : command, fn_ (While a0 a1) = f3 a0 a1 (fn_ a1))
  #|thm value = [n : num, x : list(char), e1 : expression, e2 : expression, s : list(char) -> num] |- value (Literal n) s = n ∧ value (Variable x) s = s x ∧ value (Plus e1 e2) s = value e1 s + value e2 s ∧ value (Times e1 e2) s = value e1 s * value e2 s
  #|thm sem_RULES = |- (∀ x : list(char), ∀ e : expression, ∀ s s' : list(char) -> num, s' x = value e s ∧ (∀ y : list(char), ¬(y = x) ==> s' y = s y) ==> sem (Assign x e) s s') ∧ (∀ c1 c2 : command, ∀ s s' s'' : list(char) -> num, sem c1 s s' ∧ sem c2 s' s'' ==> sem (Sequence c1 c2) s s'') ∧ (∀ e : expression, ∀ c1 c2 : command, ∀ s s' : list(char) -> num, ¬(value e s = 0) ∧ sem c1 s s' ==> sem (If e c1 c2) s s') ∧ (∀ e : expression, ∀ c1 c2 : command, ∀ s s' : list(char) -> num, value e s = 0 ∧ sem c2 s s' ==> sem (If e c1 c2) s s') ∧ (∀ e : expression, ∀ c : command, ∀ s : list(char) -> num, value e s = 0 ==> sem (While e c) s s) ∧ (∀ e : expression, ∀ c : command, ∀ s s' s'' : list(char) -> num, ¬(value e s = 0) ∧ sem c s s' ∧ sem (While e c) s' s'' ==> sem (While e c) s s'')
  #|thm sem_INDUCT = |- ∀ sem' : command -> (list(char) -> num) -> (list(char) -> num) -> bool, (∀ x : list(char), ∀ e : expression, ∀ s s' : list(char) -> num, s' x = value e s ∧ (∀ y : list(char), ¬(y = x) ==> s' y = s y) ==> sem' (Assign x e) s s') ∧ (∀ c1 c2 : command, ∀ s s' s'' : list(char) -> num, sem' c1 s s' ∧ sem' c2 s' s'' ==> sem' (Sequence c1 c2) s s'') ∧ (∀ e : expression, ∀ c1 c2 : command, ∀ s s' : list(char) -> num, ¬(value e s = 0) ∧ sem' c1 s s' ==> sem' (If e c1 c2) s s') ∧ (∀ e : expression, ∀ c1 c2 : command, ∀ s s' : list(char) -> num, value e s = 0 ∧ sem' c2 s s' ==> sem' (If e c1 c2) s s') ∧ (∀ e : expression, ∀ c : command, ∀ s : list(char) -> num, value e s = 0 ==> sem' (While e c) s s) ∧ (∀ e : expression, ∀ c : command, ∀ s s' s'' : list(char) -> num, ¬(value e s = 0) ∧ sem' c s s' ∧ sem' (While e c) s' s'' ==> sem' (While e c) s s'') ==> (∀ a0 : command, ∀ a1 a2 : list(char) -> num, sem a0 a1 a2 ==> sem' a0 a1 a2)
  #|thm sem_CASES = |- ∀ a0 : command, ∀ a1 a2 : list(char) -> num, sem a0 a1 a2 <=> (∃ x : list(char), ∃ e : expression, a0 = Assign x e ∧ a2 x = value e a1 ∧ (∀ y : list(char), ¬(y = x) ==> a2 y = a1 y)) ∨ (∃ c1 c2 : command, ∃ s' : list(char) -> num, a0 = Sequence c1 c2 ∧ sem c1 a1 s' ∧ sem c2 s' a2) ∨ (∃ e : expression, ∃ c1 c2 : command, a0 = If e c1 c2 ∧ ¬(value e a1 = 0) ∧ sem c1 a1 a2) ∨ (∃ e : expression, ∃ c1 c2 : command, a0 = If e c1 c2 ∧ value e a1 = 0 ∧ sem c2 a1 a2) ∨ (∃ e : expression, ∃ c : command, a0 = While e c ∧ a2 = a1 ∧ value e a1 = 0) ∨ (∃ e : expression, ∃ c : command, ∃ s' : list(char) -> num, a0 = While e c ∧ ¬(value e a1 = 0) ∧ sem c a1 s' ∧ sem (While e c) s' a2)
  #|thm DETERMINISM = |- ∀ c : command, ∀ s s' s'' : list(char) -> num, sem c s s' ∧ sem c s s'' ==> s' = s''
  #|thm wlp = |- ∀ c : command, ∀ s : list(char) -> num, ∀ q : (list(char) -> num) -> bool, wlp c q s <=> (∀ s' : list(char) -> num, sem c s s' ==> q s')
  #|thm terminates = |- ∀ c : command, ∀ s : list(char) -> num, terminates c s <=> (∃ s' : list(char) -> num, sem c s s')
  #|thm wp = |- ∀ c : command, ∀ q : (list(char) -> num) -> bool, ∀ s : list(char) -> num, wp c q s <=> terminates c s ∧ wlp c q s
  #|thm WP_TOTAL = |- ∀ c : command, wp c EMPTY[list(char) -> num] = EMPTY[list(char) -> num]
  #|thm WP_MONOTONIC = [q : (list(char) -> num) -> bool, c : command, r : (list(char) -> num) -> bool] |- SUBSET q r ==> SUBSET (wp c q) (wp c r)
  #|thm WP_DISJUNCTIVE = [c : command, p : (list(char) -> num) -> bool, q : (list(char) -> num) -> bool] |- UNION (wp c p) (wp c q) = wp c (UNION p q)
  #|thm WP_SEQ = |- ∀ c1 c2 : command, ∀ q : '?1, wp (Sequence c1 c2) = o (wp c1) (wp c2)
  #|thm correct = |- ∀ p : (list(char) -> num) -> bool, ∀ c : command, ∀ q : (list(char) -> num) -> bool, correct p c q <=> SUBSET p (wp c q)
  #|thm CORRECT_PRESTRENGTH = |- ∀ p p' : (list(char) -> num) -> bool, ∀ c : command, ∀ q : (list(char) -> num) -> bool, SUBSET p p' ∧ correct p' c q ==> correct p c q
  #|thm CORRECT_POSTWEAK = |- ∀ p : (list(char) -> num) -> bool, ∀ c : command, ∀ q q' : (list(char) -> num) -> bool, correct p c q' ∧ SUBSET q' q ==> correct p c q
  #|thm CORRECT_SEQ = |- ∀ p q r : (list(char) -> num) -> bool, ∀ c1 c2 : command, correct p c1 r ∧ correct r c2 q ==> correct p (Sequence c1 c2) q
  #|
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_1 = (λ a : list(int), _mk_string ((λ a : list(int), CONSTR 0 a (λ n : num, BOTTOM[list(int)])) a)))
  #|state pair_def (|- String = _g_Tutorial_Semantics_of_programming_languages_deep_1)
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_2 = (λ a : num, _mk_expression ((λ a : num, CONSTR 0 (a, `@` (λ v : list(char), T)) (λ n : num, BOTTOM[prod(num, list(char))])) a)))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_3 = (λ a : list(char), _mk_expression ((λ a : list(char), CONSTR (SUC 0) (`@` (λ v : num, T), a) (λ n : num, BOTTOM[prod(num, list(char))])) a)))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_4 = (λ a0 a1 : expression, _mk_expression ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC 0)) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_expression a0) (_dest_expression a1))))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_5 = (λ a0 a1 : expression, _mk_expression ((λ a0 a1 : recspace(prod(num, list(char))), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : num, T), `@` (λ v : list(char), T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(num, list(char))])))) (_dest_expression a0) (_dest_expression a1))))
  #|state pair_def (|- Literal = _g_Tutorial_Semantics_of_programming_languages_deep_2)
  #|state pair_def (|- Variable = _g_Tutorial_Semantics_of_programming_languages_deep_3)
  #|state pair_def (|- Plus = _g_Tutorial_Semantics_of_programming_languages_deep_4)
  #|state pair_def (|- Times = _g_Tutorial_Semantics_of_programming_languages_deep_5)
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_6 = (λ a0 : list(char), λ a1 : expression, _mk_command ((λ a0 : list(char), λ a1 : expression, CONSTR 0 (a0, a1) (λ n : num, BOTTOM[prod(list(char), expression)])) a0 a1)))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_7 = (λ a0 a1 : command, _mk_command ((λ a0 a1 : recspace(prod(list(char), expression)), CONSTR (SUC 0) (`@` (λ v : list(char), T), `@` (λ v : expression, T)) (FCONS a0 (FCONS a1 (λ n : num, BOTTOM[prod(list(char), expression)])))) (_dest_command a0) (_dest_command a1))))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_8 = (λ a0 : expression, λ a1 a2 : command, _mk_command ((λ a0 : expression, λ a1 a2 : recspace(prod(list(char), expression)), CONSTR (SUC (SUC 0)) (`@` (λ v : list(char), T), a0) (FCONS a1 (FCONS a2 (λ n : num, BOTTOM[prod(list(char), expression)])))) a0 (_dest_command a1) (_dest_command a2))))
  #|state pair_def (|- _g_Tutorial_Semantics_of_programming_languages_deep_9 = (λ a0 : expression, λ a1 : command, _mk_command ((λ a0 : expression, λ a1 : recspace(prod(list(char), expression)), CONSTR (SUC (SUC (SUC 0))) (`@` (λ v : list(char), T), a0) (FCONS a1 (λ n : num, BOTTOM[prod(list(char), expression)]))) a0 (_dest_command a1))))
  #|state pair_def (|- Assign = _g_Tutorial_Semantics_of_programming_languages_deep_6)
  #|state pair_def (|- Sequence = _g_Tutorial_Semantics_of_programming_languages_deep_7)
  #|state pair_def (|- If = _g_Tutorial_Semantics_of_programming_languages_deep_8)
  #|state pair_def (|- While = _g_Tutorial_Semantics_of_programming_languages_deep_9)
  #|state pair_def (|- value = `@` (λ value : prod(num, prod(num, prod(num, prod(num, num)))) -> expression -> (list(char) -> num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ n : num, ∀ s : list(char) -> num, value _v1 (Literal n) s = n) ∧ (∀ x : list(char), ∀ s : list(char) -> num, value _v1 (Variable x) s = s x) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value _v1 (Plus e1 e2) s = value _v1 e1 s + value _v1 e2 s) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value _v1 (Times e1 e2) s = value _v1 e1 s * value _v1 e2 s)) (118, 97, 108, 117, 101))
  #|state pair_def value
  #|state pair_def wlp
  #|state pair_def terminates
  #|state pair_def wp
  #|state pair_def correct
  #|state spec ["value"] (|- ∃ value : expression -> (list(char) -> num) -> num, (∀ n : num, ∀ s : list(char) -> num, value (Literal n) s = n) ∧ (∀ x : list(char), ∀ s : list(char) -> num, value (Variable x) s = s x) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value (Plus e1 e2) s = value e1 s + value e2 s) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value (Times e1 e2) s = value e1 s * value e2 s)) => (|- (∀ n : num, ∀ s : list(char) -> num, value (Literal n) s = n) ∧ (∀ x : list(char), ∀ s : list(char) -> num, value (Variable x) s = s x) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value (Plus e1 e2) s = value e1 s + value e2 s) ∧ (∀ e1 e2 : expression, ∀ s : list(char) -> num, value (Times e1 e2) s = value e1 s * value e2 s))
  #|state ind_store ("string", 1) string_INDUCT string_RECURSION
  #|state ind_store ("expression", 4) expression_INDUCT expression_RECURSION
  #|state ind_store ("command", 4) command_INDUCT command_RECURSION
  #|state ind_def sem_RULES sem_INDUCT sem_CASES
  #|state ind_type "enum String { String(List[Int]) }" string_INDUCT string_RECURSION
  #|state ind_type "enum Expression { Literal(Num); Variable(String); Plus(Expression, Expression); Times(Expression, Expression) }" expression_INDUCT expression_RECURSION
  #|state ind_type "enum Command { Assign(String, Expression); Sequence(Command, Command); If(Expression, Command, Command); While(Expression, Command) }" command_INDUCT command_RECURSION
  #|state distinct "expression" (|- (∀ a : num, ∀ a' : list(char), ¬(Literal a = Variable a')) ∧ (∀ a : num, ∀ a0' a1' : expression, ¬(Literal a = Plus a0' a1')) ∧ (∀ a : num, ∀ a0' a1' : expression, ¬(Literal a = Times a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : expression, ¬(Variable a = Plus a0' a1')) ∧ (∀ a : list(char), ∀ a0' a1' : expression, ¬(Variable a = Times a0' a1')) ∧ (∀ a0 a1 a0' a1' : expression, ¬(Plus a0 a1 = Times a0' a1')))
  #|state distinct "command" (|- (∀ a0 : list(char), ∀ a1 : expression, ∀ a0' a1' : command, ¬(Assign a0 a1 = Sequence a0' a1')) ∧ (∀ a0 : list(char), ∀ a1 a0' : expression, ∀ a1' a2' : command, ¬(Assign a0 a1 = If a0' a1' a2')) ∧ (∀ a0 : list(char), ∀ a1 a0' : expression, ∀ a1' : command, ¬(Assign a0 a1 = While a0' a1')) ∧ (∀ a0 a1 : command, ∀ a0' : expression, ∀ a1' a2' : command, ¬(Sequence a0 a1 = If a0' a1' a2')) ∧ (∀ a0 a1 : command, ∀ a0' : expression, ∀ a1' : command, ¬(Sequence a0 a1 = While a0' a1')) ∧ (∀ a0 : expression, ∀ a1 a2 : command, ∀ a0' : expression, ∀ a1' : command, ¬(If a0 a1 a2 = While a0' a1')))
  #|state injective "string" (|- ∀ a a' : list(int), String a = String a' <=> a = a')
  #|state injective "expression" (|- (∀ a a' : num, Literal a = Literal a' <=> a = a') ∧ (∀ a a' : list(char), Variable a = Variable a' <=> a = a') ∧ (∀ a0 a1 a0' a1' : expression, Plus a0 a1 = Plus a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : expression, Times a0 a1 = Times a0' a1' <=> a0 = a0' ∧ a1 = a1'))
  #|state injective "command" (|- (∀ a0 : list(char), ∀ a1 : expression, ∀ a0' : list(char), ∀ a1' : expression, Assign a0 a1 = Assign a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 a1 a0' a1' : command, Sequence a0 a1 = Sequence a0' a1' <=> a0 = a0' ∧ a1 = a1') ∧ (∀ a0 : expression, ∀ a1 a2 : command, ∀ a0' : expression, ∀ a1' a2' : command, If a0 a1 a2 = If a0' a1' a2' <=> a0 = a0' ∧ a1 = a1' ∧ a2 = a2') ∧ (∀ a0 : expression, ∀ a1 : command, ∀ a0' : expression, ∀ a1' : command, While a0 a1 = While a0' a1' <=> a0 = a0' ∧ a1 = a1'))

///|
fn init {
  @theory.register_interface("Tutorial/Semantics_of_programming_languages_deep", theory_interface)
}
