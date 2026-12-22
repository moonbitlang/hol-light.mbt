// Checked-in human-readable theory interface for Tutorial/Defining_new_types.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/tutorial/Defining_new_types`.

///|
pub let theory_interface : String =
  #|theory "Tutorial/Defining_new_types"
  #|
  #|type direction/0
  #|type line/0
  #|type point/0
  #|
  #|const mk_dir : cart(real, tybit1(`1`)) -> direction
  #|const dest_dir : direction -> cart(real, tybit1(`1`))
  #|const `_|_` : direction -> direction -> bool
  #|const `||` : direction -> direction -> bool
  #|const mk_line : (direction -> bool) -> line
  #|const dest_line : line -> direction -> bool
  #|const perpl : line -> line -> bool
  #|const mk_point : line -> point
  #|const dest_point : point -> line
  #|const on : point -> line -> bool
  #|
  #|def `_|_` = (λ _v1 _v2 : direction, orthogonal (dest_dir _v1) (dest_dir _v2))
  #|def `||` = (λ _v1 _v2 : direction, cross (dest_dir _v1) (dest_dir _v2) = vec[tybit1(`1`)] 0)
  #|def perpl = (λ x y : line, `@` (λ u : bool, ∃ x y : direction, (`_|_` x y <=> u) ∧ dest_line var(x : line) x ∧ dest_line var(y : line) y))
  #|def on = (λ _v1 : point, λ _v2 : line, perpl (dest_point _v1) _v2)
  #|
  #|thm direction_tybij = |- (∀ a : direction, mk_dir (dest_dir a) = a) ∧ (∀ r : cart(real, tybit1(`1`)), ¬(r = vec[tybit1(`1`)] 0) <=> dest_dir (mk_dir r) = r)
  #|thm perpdir = |- ∀ x y : direction, `_|_` x y <=> orthogonal (dest_dir x) (dest_dir y)
  #|thm pardir = |- ∀ x y : direction, `||` x y <=> cross (dest_dir x) (dest_dir y) = vec[tybit1(`1`)] 0
  #|thm DIRECTION_CLAUSES = [P : cart(real, tybit1(`1`)) -> bool] |- ((∀ x : direction, P (dest_dir x)) <=> (∀ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ==> P x)) ∧ ((∃ x : direction, P (dest_dir x)) <=> (∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ P x))
  #|thm PARDIR_REFL = |- ∀ x : direction, `||` x x
  #|thm PARDIR_SYM = |- ∀ x y : direction, `||` x y <=> `||` y x
  #|thm PARDIR_TRANS = |- ∀ x y z : direction, `||` x y ∧ `||` y z ==> `||` x z
  #|thm DIRECTION_AXIOM_1 = |- ∀ p p' : direction, ¬`||` p p' ==> (∃ l : direction, `_|_` p l ∧ `_|_` p' l ∧ (∀ l' : direction, `_|_` p l' ∧ `_|_` p' l' ==> `||` l' l))
  #|thm DIRECTION_AXIOM_2 = |- ∀ l l' : direction, ∃ p : direction, `_|_` p l ∧ `_|_` p l'
  #|thm DIRECTION_AXIOM_3 = |- ∃ p p' p'' : direction, ¬`||` p p' ∧ ¬`||` p' p'' ∧ ¬`||` p p'' ∧ ¬(∃ l : direction, `_|_` p l ∧ `_|_` p' l ∧ `_|_` p'' l)
  #|thm CROSS_0 = [x : cart(real, tybit1(`1`))] |- cross x (vec[tybit1(`1`)] 0) = vec[tybit1(`1`)] 0 ∧ cross (vec[tybit1(`1`)] 0) x = vec[tybit1(`1`)] 0
  #|thm DIRECTION_AXIOM_4_WEAK = |- ∀ l : direction, ∃ p p' : direction, ¬`||` p p' ∧ `_|_` p l ∧ `_|_` p' l
  #|thm ORTHOGONAL_COMBINE = |- ∀ x a b : direction, `_|_` a x ∧ `_|_` b x ∧ ¬`||` a b ==> (∃ c : direction, `_|_` c x ∧ ¬`||` a c ∧ ¬`||` b c)
  #|thm DIRECTION_AXIOM_4 = |- ∀ l : direction, ∃ p p' p'' : direction, ¬`||` p p' ∧ ¬`||` p' p'' ∧ ¬`||` p p'' ∧ `_|_` p l ∧ `_|_` p' l ∧ `_|_` p'' l
  #|thm line_tybij_1 = [a : line] |- mk_line (dest_line a) = a
  #|thm line_tybij_2 = [r : direction -> bool] |- (∃ x : direction, r = `||` x) <=> dest_line (mk_line r) = r
  #|thm PERPDIR_WELLDEF = |- ∀ x y x' y' : direction, `||` x x' ∧ `||` y y' ==> (`_|_` x y <=> `_|_` x' y')
  #|thm perpl = [x : line, y : line] |- perpl x y <=> `@` (λ u : bool, ∃ x y : direction, (`_|_` x y <=> u) ∧ dest_line var(x : line) x ∧ dest_line var(y : line) y)
  #|thm perpl_th = [x : direction, y : direction] |- `_|_` x y <=> perpl (mk_line (`||` x)) (mk_line (`||` y))
  #|thm LINE_AXIOM_1 = |- ∀ p p' : line, ¬(p = p') ==> (∃ l : line, perpl p l ∧ perpl p' l ∧ (∀ l' : line, perpl p l' ∧ perpl p' l' ==> l' = l))
  #|thm LINE_AXIOM_2 = |- ∀ l l' : line, ∃ p : line, perpl p l ∧ perpl p l'
  #|thm LINE_AXIOM_3 = |- ∃ p p' p'' : line, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ ¬(∃ l : line, perpl p l ∧ perpl p' l ∧ perpl p'' l)
  #|thm LINE_AXIOM_4 = |- ∀ l : line, ∃ p p' p'' : line, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ perpl p l ∧ perpl p' l ∧ perpl p'' l
  #|thm point_tybij = |- (∀ a : point, mk_point (dest_point a) = a) ∧ (∀ r : line, T <=> dest_point (mk_point r) = r)
  #|thm on = |- ∀ p : point, ∀ l : line, on p l <=> perpl (dest_point p) l
  #|thm POINT_CLAUSES = [p : point, p' : point, P : line -> bool] |- (p = p' <=> dest_point p = dest_point p') ∧ ((∀ p : point, P (dest_point p)) <=> (∀ l : line, P l)) ∧ ((∃ p : point, P (dest_point p)) <=> (∃ l : line, P l))
  #|thm AXIOM_1 = |- ∀ p p' : point, ¬(p = p') ==> (∃ l : line, on p l ∧ on p' l ∧ (∀ l' : line, on p l' ∧ on p' l' ==> l' = l))
  #|thm AXIOM_2 = |- ∀ l l' : line, ∃ p : point, on p l ∧ on p l'
  #|thm AXIOM_3 = |- ∃ p p' p'' : point, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ ¬(∃ l : line, on p l ∧ on p' l ∧ on p'' l)
  #|thm AXIOM_4 = |- ∀ l : line, ∃ p p' p'' : point, ¬(p = p') ∧ ¬(p' = p'') ∧ ¬(p = p'') ∧ on p l ∧ on p' l ∧ on p'' l
  #|
  #|state pair_def perpdir
  #|state pair_def pardir
  #|state pair_def on
  #|state tydef ("direction", "mk_dir", "dest_dir") (|- ∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0)) direction_tybij
  #|state tydef ("point", "mk_point", "dest_point") (|- ∃ x : line, T) point_tybij

///|
fn init {
  @theory.register_interface("Tutorial/Defining_new_types", theory_interface)
}
