// Checked-in human-readable theory interface for Rqe/rqe_list.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/rqe_list`.

///|
pub let theory_interface : String =
  #|theory "Rqe/rqe_list"
  #|
  #|const REMOVE : 'A -> list('A) -> list('A)
  #|const CHOP_LIST : num -> list('?1) -> prod(list('?1), list('?1))
  #|
  #|def REMOVE['A] = `@` (λ REMOVE : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> 'A -> list('A) -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ x : 'A, REMOVE _v1 x NIL['A] = NIL['A]) ∧ (∀ h x : 'A, ∀ t : list('A), REMOVE _v1 x (CONS h t) = LET (λ rest : list('A), LET_END (COND (x = h) rest (CONS h rest))) (REMOVE _v1 x t))) (82, 69, 77, 79, 86, 69)
  #|def CHOP_LIST['?1] = `@` (λ CHOP_LIST : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> list('?1) -> prod(list('?1), list('?1)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ l : list('?1), CHOP_LIST _v1 0 l = (NIL['?1], l)) ∧ (∀ n : num, ∀ l : list('?1), CHOP_LIST _v1 (SUC n) l = LET (GABS (λ f : prod(list('?1), list('?1)) -> prod(list('?1), list('?1)), ∀ a b : list('?1), GEQ (f (a, b)) (LET_END (CONS (HD l) a, b)))) (CHOP_LIST _v1 n (TL l)))) (67, 72, 79, 80, 95, 76, 73, 83, 84)
  #|
  #|thm NOT_CONS = |- ∀ l : list('A), ¬(∃ h : 'A, ∃ t : list('A), l = CONS h t) ==> l = NIL['A]
  #|thm REMOVE = [h : 'A, x : 'A, t : list('A)] |- REMOVE x NIL['A] = NIL['A] ∧ REMOVE x (CONS h t) = LET (λ rest : list('A), LET_END (COND (x = h) rest (CONS h rest))) (REMOVE x t)
  #|thm CHOP_LIST = [n : num, l : list('?1)] |- CHOP_LIST 0 l = (NIL['?1], l) ∧ CHOP_LIST (SUC n) l = LET (GABS (λ f : prod(list('?1), list('?1)) -> prod(list('?1), list('?1)), ∀ a b : list('?1), GEQ (f (a, b)) (LET_END (CONS (HD l) a, b)))) (CHOP_LIST n (TL l))
  #|thm REM_NIL = [x : '?1] |- REMOVE x NIL['?1] = NIL['?1]
  #|thm REM_FALSE = |- ∀ x : '?1, ∀ l : list('?1), ¬MEM x (REMOVE x l)
  #|thm MEM_REMOVE = |- ∀ x y z : '?1, ∀ l : list('?1), MEM x (REMOVE y l) ==> MEM x (REMOVE y (CONS z l))
  #|thm REM_NEQ = |- ∀ x x1 : '?1, ∀ l : list('?1), MEM x l ∧ ¬(x = x1) ==> MEM x (REMOVE x1 l)
  #|thm LAST_SING = |- ∀ h : '?1, LAST (CONS h NIL['?1]) = h
  #|thm LAST_CONS = |- ∀ h : '?1, ∀ t : list('?1), ¬(t = NIL['?1]) ==> LAST (CONS h t) = LAST t
  #|thm LAST_CONS_CONS = |- ∀ h1 h2 : '?1, ∀ t : list('?1), ¬(t = NIL['?1]) ==> LAST (CONS h1 (CONS h2 t)) = LAST (CONS h1 t)
  #|thm HD_APPEND = |- ∀ h : '?1, ∀ t l : list('?1), HD (APPEND (CONS h t) l) = h
  #|thm LENGTH_0 = |- ∀ l : list('?1), LENGTH l = 0 <=> l = NIL['?1]
  #|thm LENGTH_1 = |- ∀ l : list('?1), LENGTH l = 1 <=> (∃ x : '?1, l = CONS x NIL['?1])
  #|thm LIST_TRI = |- ∀ p : list('A), p = NIL['A] ∨ (∃ x : 'A, p = CONS x NIL['A]) ∨ (∃ x y : 'A, ∃ t : list('A), p = CONS x (CONS y t))
  #|thm LENGTH_PAIR = |- ∀ p : list('A), LENGTH p = 2 <=> (∃ h t : 'A, p = CONS h (CONS t NIL['A]))
  #|thm LENGTH_SING = |- ∀ p : list('A), LENGTH p = 1 <=> (∃ h : 'A, p = CONS h NIL['A])
  #|thm TL_NIL = |- ∀ l : list('?1), ¬(l = NIL['?1]) ==> (TL l = NIL['?1] <=> (∃ x : '?1, l = CONS x NIL['?1]))
  #|thm LAST_TL = |- ∀ l : list('?1), ¬(l = NIL['?1]) ∧ ¬(TL l = NIL['?1]) ==> LAST (TL l) = LAST l
  #|thm LENGTH_TL = |- ∀ l : list('?1), ¬(l = NIL['?1]) ∧ ¬(TL l = NIL['?1]) ==> LENGTH (TL l) = PRE (LENGTH l)
  #|thm LENGTH_NZ = |- ∀ p : list('?1), 0 < LENGTH p <=> ¬(p = NIL['?1])
  #|
  #|state pair_def (|- REMOVE['A] = `@` (λ REMOVE : prod(num, prod(num, prod(num, prod(num, prod(num, num))))) -> 'A -> list('A) -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, num))))), (∀ x : 'A, REMOVE _v1 x NIL['A] = NIL['A]) ∧ (∀ h x : 'A, ∀ t : list('A), REMOVE _v1 x (CONS h t) = LET (λ rest : list('A), LET_END (COND (x = h) rest (CONS h rest))) (REMOVE _v1 x t))) (82, 69, 77, 79, 86, 69))
  #|state pair_def (|- CHOP_LIST['?1] = `@` (λ CHOP_LIST : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))) -> num -> list('?1) -> prod(list('?1), list('?1)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))), (∀ l : list('?1), CHOP_LIST _v1 0 l = (NIL['?1], l)) ∧ (∀ n : num, ∀ l : list('?1), CHOP_LIST _v1 (SUC n) l = LET (GABS (λ f : prod(list('?1), list('?1)) -> prod(list('?1), list('?1)), ∀ a b : list('?1), GEQ (f (a, b)) (LET_END (CONS (HD l) a, b)))) (CHOP_LIST _v1 n (TL l)))) (67, 72, 79, 80, 95, 76, 73, 83, 84))
  #|state spec ["REMOVE"] (|- ∃ REMOVE : 'A -> list('A) -> list('A), (∀ x : 'A, REMOVE x NIL['A] = NIL['A]) ∧ (∀ h x : 'A, ∀ t : list('A), REMOVE x (CONS h t) = LET (λ rest : list('A), LET_END (COND (x = h) rest (CONS h rest))) (REMOVE x t))) => (|- (∀ x : 'A, REMOVE x NIL['A] = NIL['A]) ∧ (∀ h x : 'A, ∀ t : list('A), REMOVE x (CONS h t) = LET (λ rest : list('A), LET_END (COND (x = h) rest (CONS h rest))) (REMOVE x t)))
  #|state spec ["CHOP_LIST"] (|- ∃ CHOP_LIST : num -> list('?1) -> prod(list('?1), list('?1)), (∀ l : list('?1), CHOP_LIST 0 l = (NIL['?1], l)) ∧ (∀ n : num, ∀ l : list('?1), CHOP_LIST (SUC n) l = LET (GABS (λ f : prod(list('?1), list('?1)) -> prod(list('?1), list('?1)), ∀ a b : list('?1), GEQ (f (a, b)) (LET_END (CONS (HD l) a, b)))) (CHOP_LIST n (TL l)))) => (|- (∀ l : list('?1), CHOP_LIST 0 l = (NIL['?1], l)) ∧ (∀ n : num, ∀ l : list('?1), CHOP_LIST (SUC n) l = LET (GABS (λ f : prod(list('?1), list('?1)) -> prod(list('?1), list('?1)), ∀ a b : list('?1), GEQ (f (a, b)) (LET_END (CONS (HD l) a, b)))) (CHOP_LIST n (TL l))))

///|
fn init {
  @theory.register_interface("Rqe/rqe_list", theory_interface)
}
