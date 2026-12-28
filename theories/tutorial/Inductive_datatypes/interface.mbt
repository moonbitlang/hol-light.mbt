// Checked-in human-readable theory interface for Tutorial/Inductive_datatypes.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Inductive_datatypes`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Inductive_datatypes"
  #|
  #|type line/0
  #|type point/0
  #|
  #|const _mk_line : recspace(bool) -> line
  #|const _dest_line : line -> recspace(bool)
  #|const _g_Tutorial_Inductive_datatypes_1 : line
  #|const _g_Tutorial_Inductive_datatypes_2 : line
  #|const _g_Tutorial_Inductive_datatypes_3 : line
  #|const _g_Tutorial_Inductive_datatypes_4 : line
  #|const _g_Tutorial_Inductive_datatypes_5 : line
  #|const _g_Tutorial_Inductive_datatypes_6 : line
  #|const _g_Tutorial_Inductive_datatypes_7 : line
  #|const Line_1 : line
  #|const Line_2 : line
  #|const Line_3 : line
  #|const Line_4 : line
  #|const Line_5 : line
  #|const Line_6 : line
  #|const Line_7 : line
  #|const _mk_point : recspace(bool) -> point
  #|const _dest_point : point -> recspace(bool)
  #|const _g_Tutorial_Inductive_datatypes_8 : point
  #|const _g_Tutorial_Inductive_datatypes_9 : point
  #|const _g_Tutorial_Inductive_datatypes_10 : point
  #|const _g_Tutorial_Inductive_datatypes_11 : point
  #|const _g_Tutorial_Inductive_datatypes_12 : point
  #|const _g_Tutorial_Inductive_datatypes_13 : point
  #|const _g_Tutorial_Inductive_datatypes_14 : point
  #|const Point_1 : point
  #|const Point_2 : point
  #|const Point_3 : point
  #|const Point_4 : point
  #|const Point_5 : point
  #|const Point_6 : point
  #|const Point_7 : point
  #|const ON : point -> line -> bool
  #|
  #|def _g_Tutorial_Inductive_datatypes_1 = _mk_line (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_2 = _mk_line (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_3 = _mk_line (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_4 = _mk_line (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_5 = _mk_line (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_6 = _mk_line (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_7 = _mk_line (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def Line_1 = _g_Tutorial_Inductive_datatypes_1
  #|def Line_2 = _g_Tutorial_Inductive_datatypes_2
  #|def Line_3 = _g_Tutorial_Inductive_datatypes_3
  #|def Line_4 = _g_Tutorial_Inductive_datatypes_4
  #|def Line_5 = _g_Tutorial_Inductive_datatypes_5
  #|def Line_6 = _g_Tutorial_Inductive_datatypes_6
  #|def Line_7 = _g_Tutorial_Inductive_datatypes_7
  #|def _g_Tutorial_Inductive_datatypes_8 = _mk_point (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_9 = _mk_point (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_10 = _mk_point (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_11 = _mk_point (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_12 = _mk_point (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_13 = _mk_point (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Tutorial_Inductive_datatypes_14 = _mk_point (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def Point_1 = _g_Tutorial_Inductive_datatypes_8
  #|def Point_2 = _g_Tutorial_Inductive_datatypes_9
  #|def Point_3 = _g_Tutorial_Inductive_datatypes_10
  #|def Point_4 = _g_Tutorial_Inductive_datatypes_11
  #|def Point_5 = _g_Tutorial_Inductive_datatypes_12
  #|def Point_6 = _g_Tutorial_Inductive_datatypes_13
  #|def Point_7 = _g_Tutorial_Inductive_datatypes_14
  #|def ON = (λ _v1 : point, λ _v2 : line, _v1 = Point_1 ∧ _v2 = Line_1 ∨ _v1 = Point_1 ∧ _v2 = Line_2 ∨ _v1 = Point_1 ∧ _v2 = Line_3 ∨ _v1 = Point_2 ∧ _v2 = Line_1 ∨ _v1 = Point_2 ∧ _v2 = Line_4 ∨ _v1 = Point_2 ∧ _v2 = Line_5 ∨ _v1 = Point_3 ∧ _v2 = Line_1 ∨ _v1 = Point_3 ∧ _v2 = Line_6 ∨ _v1 = Point_3 ∧ _v2 = Line_7 ∨ _v1 = Point_4 ∧ _v2 = Line_2 ∨ _v1 = Point_4 ∧ _v2 = Line_4 ∨ _v1 = Point_4 ∧ _v2 = Line_6 ∨ _v1 = Point_5 ∧ _v2 = Line_2 ∨ _v1 = Point_5 ∧ _v2 = Line_5 ∨ _v1 = Point_5 ∧ _v2 = Line_7 ∨ _v1 = Point_6 ∧ _v2 = Line_3 ∨ _v1 = Point_6 ∧ _v2 = Line_4 ∨ _v1 = Point_6 ∧ _v2 = Line_7 ∨ _v1 = Point_7 ∧ _v2 = Line_3 ∨ _v1 = Point_7 ∧ _v2 = Line_5 ∨ _v1 = Point_7 ∧ _v2 = Line_6)
  #|
  #|thm line_INDUCT = |- ∀ P : line -> bool, P Line_1 ∧ P Line_2 ∧ P Line_3 ∧ P Line_4 ∧ P Line_5 ∧ P Line_6 ∧ P Line_7 ==> (∀ x : line, P x)
  #|thm line_RECURSION = |- ∀ f0 f1 f2 f3 f4 f5 f6 : 'Z, ∃ fn_ : line -> 'Z, fn_ Line_1 = f0 ∧ fn_ Line_2 = f1 ∧ fn_ Line_3 = f2 ∧ fn_ Line_4 = f3 ∧ fn_ Line_5 = f4 ∧ fn_ Line_6 = f5 ∧ fn_ Line_7 = f6
  #|thm point_INDUCT = |- ∀ P : point -> bool, P Point_1 ∧ P Point_2 ∧ P Point_3 ∧ P Point_4 ∧ P Point_5 ∧ P Point_6 ∧ P Point_7 ==> (∀ x : point, P x)
  #|thm point_RECURSION = |- ∀ f0 f1 f2 f3 f4 f5 f6 : 'Z, ∃ fn_ : point -> 'Z, fn_ Point_1 = f0 ∧ fn_ Point_2 = f1 ∧ fn_ Point_3 = f2 ∧ fn_ Point_4 = f3 ∧ fn_ Point_5 = f4 ∧ fn_ Point_6 = f5 ∧ fn_ Point_7 = f6
  #|thm ON = |- ∀ p : point, ∀ l : line, ON p l <=> p = Point_1 ∧ l = Line_1 ∨ p = Point_1 ∧ l = Line_2 ∨ p = Point_1 ∧ l = Line_3 ∨ p = Point_2 ∧ l = Line_1 ∨ p = Point_2 ∧ l = Line_4 ∨ p = Point_2 ∧ l = Line_5 ∨ p = Point_3 ∧ l = Line_1 ∨ p = Point_3 ∧ l = Line_6 ∨ p = Point_3 ∧ l = Line_7 ∨ p = Point_4 ∧ l = Line_2 ∨ p = Point_4 ∧ l = Line_4 ∨ p = Point_4 ∧ l = Line_6 ∨ p = Point_5 ∧ l = Line_2 ∨ p = Point_5 ∧ l = Line_5 ∨ p = Point_5 ∧ l = Line_7 ∨ p = Point_6 ∧ l = Line_3 ∨ p = Point_6 ∧ l = Line_4 ∨ p = Point_6 ∧ l = Line_7 ∨ p = Point_7 ∧ l = Line_3 ∨ p = Point_7 ∧ l = Line_5 ∨ p = Point_7 ∧ l = Line_6
  #|thm ON_CLAUSES = |- (ON Point_1 Line_1 <=> T) ∧ (ON Point_1 Line_2 <=> T) ∧ (ON Point_1 Line_3 <=> T) ∧ (ON Point_1 Line_4 <=> F) ∧ (ON Point_1 Line_5 <=> F) ∧ (ON Point_1 Line_6 <=> F) ∧ (ON Point_1 Line_7 <=> F) ∧ (ON Point_2 Line_1 <=> T) ∧ (ON Point_2 Line_2 <=> F) ∧ (ON Point_2 Line_3 <=> F) ∧ (ON Point_2 Line_4 <=> T) ∧ (ON Point_2 Line_5 <=> T) ∧ (ON Point_2 Line_6 <=> F) ∧ (ON Point_2 Line_7 <=> F) ∧ (ON Point_3 Line_1 <=> T) ∧ (ON Point_3 Line_2 <=> F) ∧ (ON Point_3 Line_3 <=> F) ∧ (ON Point_3 Line_4 <=> F) ∧ (ON Point_3 Line_5 <=> F) ∧ (ON Point_3 Line_6 <=> T) ∧ (ON Point_3 Line_7 <=> T) ∧ (ON Point_4 Line_1 <=> F) ∧ (ON Point_4 Line_2 <=> T) ∧ (ON Point_4 Line_3 <=> F) ∧ (ON Point_4 Line_4 <=> T) ∧ (ON Point_4 Line_5 <=> F) ∧ (ON Point_4 Line_6 <=> T) ∧ (ON Point_4 Line_7 <=> F) ∧ (ON Point_5 Line_1 <=> F) ∧ (ON Point_5 Line_2 <=> T) ∧ (ON Point_5 Line_3 <=> F) ∧ (ON Point_5 Line_4 <=> F) ∧ (ON Point_5 Line_5 <=> T) ∧ (ON Point_5 Line_6 <=> F) ∧ (ON Point_5 Line_7 <=> T) ∧ (ON Point_6 Line_1 <=> F) ∧ (ON Point_6 Line_2 <=> F) ∧ (ON Point_6 Line_3 <=> T) ∧ (ON Point_6 Line_4 <=> T) ∧ (ON Point_6 Line_5 <=> F) ∧ (ON Point_6 Line_6 <=> F) ∧ (ON Point_6 Line_7 <=> T) ∧ (ON Point_7 Line_1 <=> F) ∧ (ON Point_7 Line_2 <=> F) ∧ (ON Point_7 Line_3 <=> T) ∧ (ON Point_7 Line_4 <=> F) ∧ (ON Point_7 Line_5 <=> T) ∧ (ON Point_7 Line_6 <=> T) ∧ (ON Point_7 Line_7 <=> F)
  #|thm FORALL_POINT = [P : point -> bool] |- (∀ p : point, P p) <=> P Point_1 ∧ P Point_2 ∧ P Point_3 ∧ P Point_4 ∧ P Point_5 ∧ P Point_6 ∧ P Point_7
  #|thm FORALL_LINE = [P : line -> bool] |- (∀ p : line, P p) <=> P Line_1 ∧ P Line_2 ∧ P Line_3 ∧ P Line_4 ∧ P Line_5 ∧ P Line_6 ∧ P Line_7
  #|thm EXISTS_POINT = [P : point -> bool] |- (∃ p : point, P p) <=> P Point_1 ∨ P Point_2 ∨ P Point_3 ∨ P Point_4 ∨ P Point_5 ∨ P Point_6 ∨ P Point_7
  #|thm EXISTS_LINE = [P : line -> bool] |- (∃ p : line, P p) <=> P Line_1 ∨ P Line_2 ∨ P Line_3 ∨ P Line_4 ∨ P Line_5 ∨ P Line_6 ∨ P Line_7
  #|thm AXIOM_1 = |- ∀ p p' : point, ¬(p = p') ==> (∃ l : line, ON p l ∧ ON p' l ∧ (∀ l' : line, ON p l' ∧ ON p' l' ==> l' = l))
  #|thm AXIOM_2 = |- ∀ l l' : line, ∃ p : point, ON p l ∧ ON p l'
  #|thm AXIOM_3 = |- ∃ p p' p'' : point, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ ¬(∃ l : line, ON p l ∧ ON p' l ∧ ON p'' l)
  #|thm AXIOM_4 = |- ∀ l : line, ∃ p p' p'' : point, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ ON p l ∧ ON p' l ∧ ON p'' l
  #|
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_1 = _mk_line (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_2 = _mk_line (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_3 = _mk_line (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_4 = _mk_line (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_5 = _mk_line (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_6 = _mk_line (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_7 = _mk_line (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- Line_1 = _g_Tutorial_Inductive_datatypes_1)
  #|state pair_def (|- Line_2 = _g_Tutorial_Inductive_datatypes_2)
  #|state pair_def (|- Line_3 = _g_Tutorial_Inductive_datatypes_3)
  #|state pair_def (|- Line_4 = _g_Tutorial_Inductive_datatypes_4)
  #|state pair_def (|- Line_5 = _g_Tutorial_Inductive_datatypes_5)
  #|state pair_def (|- Line_6 = _g_Tutorial_Inductive_datatypes_6)
  #|state pair_def (|- Line_7 = _g_Tutorial_Inductive_datatypes_7)
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_8 = _mk_point (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_9 = _mk_point (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_10 = _mk_point (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_11 = _mk_point (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_12 = _mk_point (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_13 = _mk_point (CONSTR (SUC (SUC (SUC (SUC (SUC 0))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Tutorial_Inductive_datatypes_14 = _mk_point (CONSTR (SUC (SUC (SUC (SUC (SUC (SUC 0)))))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- Point_1 = _g_Tutorial_Inductive_datatypes_8)
  #|state pair_def (|- Point_2 = _g_Tutorial_Inductive_datatypes_9)
  #|state pair_def (|- Point_3 = _g_Tutorial_Inductive_datatypes_10)
  #|state pair_def (|- Point_4 = _g_Tutorial_Inductive_datatypes_11)
  #|state pair_def (|- Point_5 = _g_Tutorial_Inductive_datatypes_12)
  #|state pair_def (|- Point_6 = _g_Tutorial_Inductive_datatypes_13)
  #|state pair_def (|- Point_7 = _g_Tutorial_Inductive_datatypes_14)
  #|state pair_def ON
  #|state ind_store ("line", 7) line_INDUCT line_RECURSION
  #|state ind_store ("point", 7) point_INDUCT point_RECURSION
  #|state ind_type "enum Line { Line_1; Line_2; Line_3; Line_4; Line_5; Line_6; Line_7 }" line_INDUCT line_RECURSION
  #|state ind_type "enum Point { Point_1; Point_2; Point_3; Point_4; Point_5; Point_6; Point_7 }" point_INDUCT point_RECURSION
  #|state distinct "line" (|- ¬(Line_1 = Line_2) ∧ ¬(Line_1 = Line_3) ∧ ¬(Line_1 = Line_4) ∧ ¬(Line_1 = Line_5) ∧ ¬(Line_1 = Line_6) ∧ ¬(Line_1 = Line_7) ∧ ¬(Line_2 = Line_3) ∧ ¬(Line_2 = Line_4) ∧ ¬(Line_2 = Line_5) ∧ ¬(Line_2 = Line_6) ∧ ¬(Line_2 = Line_7) ∧ ¬(Line_3 = Line_4) ∧ ¬(Line_3 = Line_5) ∧ ¬(Line_3 = Line_6) ∧ ¬(Line_3 = Line_7) ∧ ¬(Line_4 = Line_5) ∧ ¬(Line_4 = Line_6) ∧ ¬(Line_4 = Line_7) ∧ ¬(Line_5 = Line_6) ∧ ¬(Line_5 = Line_7) ∧ ¬(Line_6 = Line_7))
  #|state distinct "point" (|- ¬(Point_1 = Point_2) ∧ ¬(Point_1 = Point_3) ∧ ¬(Point_1 = Point_4) ∧ ¬(Point_1 = Point_5) ∧ ¬(Point_1 = Point_6) ∧ ¬(Point_1 = Point_7) ∧ ¬(Point_2 = Point_3) ∧ ¬(Point_2 = Point_4) ∧ ¬(Point_2 = Point_5) ∧ ¬(Point_2 = Point_6) ∧ ¬(Point_2 = Point_7) ∧ ¬(Point_3 = Point_4) ∧ ¬(Point_3 = Point_5) ∧ ¬(Point_3 = Point_6) ∧ ¬(Point_3 = Point_7) ∧ ¬(Point_4 = Point_5) ∧ ¬(Point_4 = Point_6) ∧ ¬(Point_4 = Point_7) ∧ ¬(Point_5 = Point_6) ∧ ¬(Point_5 = Point_7) ∧ ¬(Point_6 = Point_7))

///|
fn init {
  @theory.register_interface("Tutorial/Inductive_datatypes", theory_interface)
}
