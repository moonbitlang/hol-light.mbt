// Checked-in human-readable theory interface for Rqe/rol.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/rol`.

///|
pub let theory_interface : String =
  #|theory "Rqe/rol"
  #|
  #|const real_ordered_list : list(real) -> bool
  #|
  #|def real_ordered_list = `@` (λ real_ordered_list : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> list(real) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), (real_ordered_list _v1 NIL[real] <=> T) ∧ (∀ h : real, ∀ t : list(real), real_ordered_list _v1 (CONS h t) <=> real_ordered_list _v1 t ∧ (t = NIL[real] ∨ real_lt h (HD t)))) (114, 101, 97, 108, 95, 111, 114, 100, 101, 114, 101, 100, 95, 108, 105, 115, 116)
  #|
  #|thm real_ordered_list = [h : real, t : list(real)] |- (real_ordered_list NIL[real] <=> T) ∧ (real_ordered_list (CONS h t) <=> real_ordered_list t ∧ (t = NIL[real] ∨ real_lt h (HD t)))
  #|thm ROL_EMPTY = |- real_ordered_list NIL[real]
  #|thm ROL_SING = |- ∀ x : real, real_ordered_list (CONS x NIL[real])
  #|thm ROL_TAIL = |- ∀ l : list(real), ¬(l = NIL[real]) ∧ real_ordered_list l ==> real_ordered_list (TL l)
  #|thm EL_CONS = [t : list('?2)] |- ∀ l : '?1, ∀ h : '?2, ∀ n : num, EL n t = EL (SUC n) (CONS h t)
  #|thm NOT_ROL = |- ∀ l : list(real), ¬real_ordered_list l ==> (∃ n : num, real_ge (EL n l) (EL (SUC n) l))
  #|thm ROL_CONS = |- ∀ h : real, ∀ t : list(real), real_ordered_list (CONS h t) ==> real_ordered_list t
  #|thm ROL_CONS_CONS = [h1 : real, h2 : real] |- ∀ h : '?1, ∀ t : list(real), real_ordered_list (CONS h1 (CONS h2 t)) <=> real_ordered_list (CONS h2 t) ∧ real_lt h1 h2
  #|thm ROL_APPEND = |- ∀ l1 l2 : list(real), real_ordered_list (APPEND l1 l2) ==> real_ordered_list l1 ∧ real_ordered_list l2
  #|thm ROL_CONS_CONS_LT = |- ∀ h1 h2 : real, ∀ t : list(real), real_ordered_list (CONS h1 (CONS h2 t)) ==> real_lt h1 h2
  #|thm ROL_INSERT_THM = |- ∀ x : real, ∀ l1 l2 : list(real), real_ordered_list l1 ∧ real_ordered_list l2 ∧ ¬(l1 = NIL[real]) ∧ ¬(l2 = NIL[real]) ∧ real_lt (LAST l1) x ∧ real_lt x (HD l2) ==> real_ordered_list (APPEND l1 (CONS x l2))
  #|thm ROL_INSERT_FRONT_THM = |- ∀ x : real, ∀ l : list(real), real_ordered_list l ∧ ¬(l = NIL[real]) ∧ real_lt x (HD l) ==> real_ordered_list (CONS x l)
  #|thm ROL_CONS_CONS_DELETE = |- ∀ h1 h2 : real, ∀ t : list(real), real_ordered_list (CONS h1 (CONS h2 t)) ==> real_ordered_list (CONS h1 t)
  #|thm LAST_CONS_LT = |- ∀ x : real, ∀ t : list(real), ∀ h : real, real_ordered_list (CONS h t) ∧ real_lt (LAST (CONS h t)) x ==> real_lt h x
  #|thm ROL_INSERT_BACK_THM = |- ∀ x : real, ∀ l : list(real), real_ordered_list l ∧ ¬(l = NIL[real]) ∧ real_lt (LAST l) x ==> real_ordered_list (APPEND l (CONS x NIL[real]))
  #|thm t1 = |- real_ordered_list (CONS (real_of_num 1) (CONS (real_of_num 2) (CONS (real_of_num 3) (CONS (real_of_num 4) NIL[real]))))
  #|thm `lem1#v1` = |- ∀ e x : real, ∀ l : list(real), real_lt e x ∧ LAST l = e ==> real_lt (LAST l) x
  #|thm `lem#v1` = |- ∀ x : '?1, ∃ y : '?1, y = x
  #|thm `lem0#v1` = |- ∃ x : real, T
  #|thm `lem1#v2` = |- ∀ x : real, (∃ y : real, real_lt y x) ∧ (∃ y : real, y = x) ∧ (∃ y : real, real_lt x y)
  #|thm lem0 = |- real_ordered_list NIL[real]
  #|thm lem1 = |- ∀ x y : real, real_lt x y ==> real_ordered_list (CONS x (CONS y NIL[real]))
  #|thm `lem2#v1` = [t : list(real)] |- ∀ x y : real, real_lt x y ==> real_ordered_list (CONS y t) ==> real_ordered_list (CONS x (CONS y t))
  #|thm ROL_NIL = |- real_ordered_list NIL[real]
  #|thm lem = |- ∀ y x : real, real_lt x y ∨ x = y ∨ real_lt y x
  #|thm lem2 = |- ∀ x y z : real, real_lt y z ==> (real_lt y x <=> real_lt y x ∧ real_lt x z ∨ x = z ∨ real_lt z x)
  #|
  #|state pair_def (|- real_ordered_list = `@` (λ real_ordered_list : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))) -> list(real) -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))))))), (real_ordered_list _v1 NIL[real] <=> T) ∧ (∀ h : real, ∀ t : list(real), real_ordered_list _v1 (CONS h t) <=> real_ordered_list _v1 t ∧ (t = NIL[real] ∨ real_lt h (HD t)))) (114, 101, 97, 108, 95, 111, 114, 100, 101, 114, 101, 100, 95, 108, 105, 115, 116))
  #|state spec ["real_ordered_list"] (|- ∃ real_ordered_list : list(real) -> bool, (real_ordered_list NIL[real] <=> T) ∧ (∀ h : real, ∀ t : list(real), real_ordered_list (CONS h t) <=> real_ordered_list t ∧ (t = NIL[real] ∨ real_lt h (HD t)))) => (|- (real_ordered_list NIL[real] <=> T) ∧ (∀ h : real, ∀ t : list(real), real_ordered_list (CONS h t) <=> real_ordered_list t ∧ (t = NIL[real] ∨ real_lt h (HD t))))

///|
fn init {
  @theory.register_interface("Rqe/rol", theory_interface)
}
