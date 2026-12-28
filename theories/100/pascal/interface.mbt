// Checked-in human-readable theory interface for 100/pascal.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/pascal`.

///|
pub let theory_interface : String =
  #|theory "100/pascal"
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
  #|const projl : cart(real, tybit1(`1`)) -> line
  #|const projp : cart(real, tybit1(`1`)) -> point
  #|const homol : line -> cart(real, tybit1(`1`))
  #|const homop : point -> cart(real, tybit1(`1`))
  #|const parallel : cart(real, tybit1(`1`)) -> cart(real, tybit1(`1`)) -> bool
  #|const bracket : list(point) -> real
  #|const COLLINEAR : (point -> bool) -> bool
  #|const homogeneous_conic : (cart(real, tybit1(`1`)) -> bool) -> bool
  #|const projective_conic : (point -> bool) -> bool
  #|const homogenize : cart(real, tybit0(`1`)) -> cart(real, tybit1(`1`))
  #|const projectivize : cart(real, tybit0(`1`)) -> point
  #|const affine_conic : (cart(real, tybit0(`1`)) -> bool) -> bool
  #|
  #|def `_|_` = (λ _v1 _v2 : direction, orthogonal (dest_dir _v1) (dest_dir _v2))
  #|def `||` = (λ _v1 _v2 : direction, cross (dest_dir _v1) (dest_dir _v2) = vec[tybit1(`1`)] 0)
  #|def perpl = (λ x y : line, `@` (λ u : bool, ∃ x y : direction, (`_|_` x y <=> u) ∧ dest_line var(x : line) x ∧ dest_line var(y : line) y))
  #|def on = (λ _v1 : point, λ _v2 : line, perpl (dest_point _v1) _v2)
  #|def projl = (λ _v1 : cart(real, tybit1(`1`)), mk_line (`||` (mk_dir _v1)))
  #|def projp = (λ _v1 : cart(real, tybit1(`1`)), mk_point (projl _v1))
  #|def homol = `@` (λ x : prod(num, prod(num, prod(num, prod(num, num)))) -> line -> cart(real, tybit1(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ l : line, ¬(x _v1 l = vec[tybit1(`1`)] 0) ∧ l = projl (x _v1 l)) (104, 111, 109, 111, 108)
  #|def homop = (λ _v1 : point, homol (dest_point _v1))
  #|def parallel = (λ _v1 _v2 : cart(real, tybit1(`1`)), cross _v1 _v2 = vec[tybit1(`1`)] 0)
  #|def bracket = `@` (λ bracket : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> list(point) -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ a b c : point, bracket _v1 (CONS a (CONS b (CONS c NIL[point]))) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS (homop a) (CONS (homop b) (CONS (homop c) NIL[cart(real, tybit1(`1`))]))))) (98, 114, 97, 99, 107, 101, 116)
  #|def COLLINEAR = (λ _v1 : point -> bool, ∃ l : line, ∀ p : point, IN p _v1 ==> on p l)
  #|def homogeneous_conic = (λ _v1 : cart(real, tybit1(`1`)) -> bool, ∃ a b c d e f : real, ¬(a = real_of_num 0 ∧ b = real_of_num 0 ∧ c = real_of_num 0 ∧ d = real_of_num 0 ∧ e = real_of_num 0 ∧ f = real_of_num 0) ∧ _v1 = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ x : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (real_add (real_mul a (real_pow (`$` x 1) 2)) (real_add (real_mul b (real_pow (`$` x 2) 2)) (real_add (real_mul c (real_pow (`$` x 3) 2)) (real_add (real_mul d (real_mul (`$` x 1) (`$` x 2))) (real_add (real_mul e (real_mul (`$` x 1) (`$` x 3))) (real_mul f (real_mul (`$` x 2) (`$` x 3))))))) = real_of_num 0) x))
  #|def projective_conic = (λ _v1 : point -> bool, ∃ c : cart(real, tybit1(`1`)) -> bool, homogeneous_conic c ∧ _v1 = GSPEC (λ `GEN%PVAR%1` : point, ∃ p : point, SETSPEC `GEN%PVAR%1` (IN (homop p) c) p))
  #|def homogenize = (λ _v1 : cart(real, tybit0(`1`)), vector[real, tybit1(`1`)] (CONS (`$` _v1 1) (CONS (`$` _v1 2) (CONS (real_of_num 1) NIL[real]))))
  #|def projectivize = o projp homogenize
  #|def affine_conic = (λ _v1 : cart(real, tybit0(`1`)) -> bool, ∃ a b c d e f : real, ¬(a = real_of_num 0 ∧ b = real_of_num 0 ∧ c = real_of_num 0 ∧ d = real_of_num 0 ∧ e = real_of_num 0 ∧ f = real_of_num 0) ∧ _v1 = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ x : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_add (real_mul a (real_pow (`$` x 1) 2)) (real_add (real_mul b (real_pow (`$` x 2) 2)) (real_add (real_mul c (real_mul (`$` x 1) (`$` x 2))) (real_add (real_mul d (`$` x 1)) (real_add (real_mul e (`$` x 2)) f)))) = real_of_num 0) x))
  #|
  #|thm NORMAL_EXISTS = |- ∀ u v : cart(real, tybit1(`1`)), ∃ w : cart(real, tybit1(`1`)), ¬(w = vec[tybit1(`1`)] 0) ∧ orthogonal u w ∧ orthogonal v w
  #|thm direction_tybij = |- (∀ a : direction, mk_dir (dest_dir a) = a) ∧ (∀ r : cart(real, tybit1(`1`)), ¬(r = vec[tybit1(`1`)] 0) <=> dest_dir (mk_dir r) = r)
  #|thm perpdir = |- ∀ x y : direction, `_|_` x y <=> orthogonal (dest_dir x) (dest_dir y)
  #|thm pardir = |- ∀ x y : direction, `||` x y <=> cross (dest_dir x) (dest_dir y) = vec[tybit1(`1`)] 0
  #|thm DIRECTION_CLAUSES = [P : cart(real, tybit1(`1`)) -> bool] |- ((∀ x : direction, P (dest_dir x)) <=> (∀ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ==> P x)) ∧ ((∃ x : direction, P (dest_dir x)) <=> (∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ P x))
  #|thm PARDIR_REFL = |- ∀ x : direction, `||` x x
  #|thm PARDIR_SYM = |- ∀ x y : direction, `||` x y <=> `||` y x
  #|thm PARDIR_TRANS = |- ∀ x y z : direction, `||` x y ∧ `||` y z ==> `||` x z
  #|thm PARDIR_EQUIV = |- ∀ x y : direction, `||` x = `||` y <=> `||` x y
  #|thm DIRECTION_AXIOM_1 = |- ∀ p p' : direction, ¬`||` p p' ==> (∃ l : direction, `_|_` p l ∧ `_|_` p' l ∧ (∀ l' : direction, `_|_` p l' ∧ `_|_` p' l' ==> `||` l' l))
  #|thm DIRECTION_AXIOM_2 = |- ∀ l l' : direction, ∃ p : direction, `_|_` p l ∧ `_|_` p l'
  #|thm DIRECTION_AXIOM_3 = |- ∃ p p' p'' : direction, ¬`||` p p' ∧ ¬`||` p' p'' ∧ ¬`||` p p'' ∧ ¬(∃ l : direction, `_|_` p l ∧ `_|_` p' l ∧ `_|_` p'' l)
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
  #|thm projl = |- ∀ x : cart(real, tybit1(`1`)), projl x = mk_line (`||` (mk_dir x))
  #|thm projp = |- ∀ x : cart(real, tybit1(`1`)), projp x = mk_point (projl x)
  #|thm PROJL_TOTAL = |- ∀ l : line, ∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ l = projl x
  #|thm homol = |- ∀ l : line, ¬(homol l = vec[tybit1(`1`)] 0) ∧ l = projl (homol l)
  #|thm PROJP_TOTAL = |- ∀ p : point, ∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ∧ p = projp x
  #|thm homop_def = |- ∀ p : point, homop p = homol (dest_point p)
  #|thm homop = |- ∀ p : point, ¬(homop p = vec[tybit1(`1`)] 0) ∧ p = projp (homop p)
  #|thm parallel = |- ∀ x y : cart(real, tybit1(`1`)), parallel x y <=> cross x y = vec[tybit1(`1`)] 0
  #|thm ON_HOMOL = |- ∀ p : point, ∀ l : line, on p l <=> orthogonal (homop p) (homol l)
  #|thm EQ_HOMOL = |- ∀ l l' : line, l = l' <=> parallel (homol l) (homol l')
  #|thm EQ_HOMOP = |- ∀ p p' : point, p = p' <=> parallel (homop p) (homop p')
  #|thm PARALLEL_PROJL_HOMOL = |- ∀ x : cart(real, tybit1(`1`)), parallel x (homol (projl x))
  #|thm PARALLEL_PROJP_HOMOP = |- ∀ x : cart(real, tybit1(`1`)), parallel x (homop (projp x))
  #|thm PARALLEL_PROJP_HOMOP_EXPLICIT = |- ∀ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0) ==> (∃ a : real, ¬(a = real_of_num 0) ∧ homop (projp x) = `%` a x)
  #|thm bracket = [a : point, b : point, c : point] |- bracket (CONS a (CONS b (CONS c NIL[point]))) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS (homop a) (CONS (homop b) (CONS (homop c) NIL[cart(real, tybit1(`1`))]))))
  #|thm COLLINEAR = |- ∀ s : point -> bool, COLLINEAR s <=> (∃ l : line, ∀ p : point, IN p s ==> on p l)
  #|thm COLLINEAR_SINGLETON = |- ∀ a : point, COLLINEAR (INSERT a EMPTY[point])
  #|thm COLLINEAR_PAIR = |- ∀ a b : point, COLLINEAR (INSERT a (INSERT b EMPTY[point]))
  #|thm COLLINEAR_TRIPLE = |- ∀ a b c : point, COLLINEAR (INSERT a (INSERT b (INSERT c EMPTY[point]))) <=> (∃ l : line, on a l ∧ on b l ∧ on c l)
  #|thm COLLINEAR_BRACKET = |- ∀ p1 p2 p3 : point, COLLINEAR (INSERT p1 (INSERT p2 (INSERT p3 EMPTY[point]))) <=> bracket (CONS p1 (CONS p2 (CONS p3 NIL[point]))) = real_of_num 0
  #|thm homogeneous_conic = |- ∀ con : cart(real, tybit1(`1`)) -> bool, homogeneous_conic con <=> (∃ a b c d e f : real, ¬(a = real_of_num 0 ∧ b = real_of_num 0 ∧ c = real_of_num 0 ∧ d = real_of_num 0 ∧ e = real_of_num 0 ∧ f = real_of_num 0) ∧ con = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit1(`1`)), ∃ x : cart(real, tybit1(`1`)), SETSPEC `GEN%PVAR%1` (real_add (real_mul a (real_pow (`$` x 1) 2)) (real_add (real_mul b (real_pow (`$` x 2) 2)) (real_add (real_mul c (real_pow (`$` x 3) 2)) (real_add (real_mul d (real_mul (`$` x 1) (`$` x 2))) (real_add (real_mul e (real_mul (`$` x 1) (`$` x 3))) (real_mul f (real_mul (`$` x 2) (`$` x 3))))))) = real_of_num 0) x))
  #|thm projective_conic = |- ∀ con : point -> bool, projective_conic con <=> (∃ c : cart(real, tybit1(`1`)) -> bool, homogeneous_conic c ∧ con = GSPEC (λ `GEN%PVAR%1` : point, ∃ p : point, SETSPEC `GEN%PVAR%1` (IN (homop p) c) p))
  #|thm HOMOGENEOUS_CONIC_BRACKET = |- ∀ con : cart(real, tybit1(`1`)) -> bool, ∀ x1 x2 x3 x4 x5 x6 : cart(real, tybit1(`1`)), homogeneous_conic con ∧ IN x1 con ∧ IN x2 con ∧ IN x3 con ∧ IN x4 con ∧ IN x5 con ∧ IN x6 con ==> real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x6 (CONS x1 (CONS x4 NIL[cart(real, tybit1(`1`))]))))) (real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x6 (CONS x2 (CONS x3 NIL[cart(real, tybit1(`1`))]))))) (real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x5 (CONS x1 (CONS x3 NIL[cart(real, tybit1(`1`))]))))) (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x5 (CONS x2 (CONS x4 NIL[cart(real, tybit1(`1`))]))))))) = real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x6 (CONS x1 (CONS x3 NIL[cart(real, tybit1(`1`))]))))) (real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x6 (CONS x2 (CONS x4 NIL[cart(real, tybit1(`1`))]))))) (real_mul (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x5 (CONS x1 (CONS x4 NIL[cart(real, tybit1(`1`))]))))) (det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS x5 (CONS x2 (CONS x3 NIL[cart(real, tybit1(`1`))])))))))
  #|thm PROJECTIVE_CONIC_BRACKET = |- ∀ con : point -> bool, ∀ p1 p2 p3 p4 p5 p6 : point, projective_conic con ∧ IN p1 con ∧ IN p2 con ∧ IN p3 con ∧ IN p4 con ∧ IN p5 con ∧ IN p6 con ==> real_mul (bracket (CONS p6 (CONS p1 (CONS p4 NIL[point])))) (real_mul (bracket (CONS p6 (CONS p2 (CONS p3 NIL[point])))) (real_mul (bracket (CONS p5 (CONS p1 (CONS p3 NIL[point])))) (bracket (CONS p5 (CONS p2 (CONS p4 NIL[point])))))) = real_mul (bracket (CONS p6 (CONS p1 (CONS p3 NIL[point])))) (real_mul (bracket (CONS p6 (CONS p2 (CONS p4 NIL[point])))) (real_mul (bracket (CONS p5 (CONS p1 (CONS p4 NIL[point])))) (bracket (CONS p5 (CONS p2 (CONS p3 NIL[point]))))))
  #|thm PASCAL_DIRECT = [x7 : point] |- ∀ con : point -> bool, ∀ x1 x2 x3 x4 x5 : point, ∀ x6 : '?1, ∀ x6 x8 x9 : point, ¬COLLINEAR (INSERT x2 (INSERT x5 (INSERT x7 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x2 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x3 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x4 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x3 (INSERT x4 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x5 (INSERT x7 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x5 (INSERT x9 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x2 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x3 (INSERT x6 (INSERT x8 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x4 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x4 (INSERT x7 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x6 (INSERT x8 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x3 (INSERT x4 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x3 (INSERT x5 (INSERT x8 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x3 (INSERT x5 EMPTY[point]))) ==> projective_conic con ∧ IN x1 con ∧ IN x2 con ∧ IN x3 con ∧ IN x4 con ∧ IN x5 con ∧ IN x6 con ∧ COLLINEAR (INSERT x1 (INSERT x9 (INSERT x5 EMPTY[point]))) ∧ COLLINEAR (INSERT x1 (INSERT x8 (INSERT x6 EMPTY[point]))) ∧ COLLINEAR (INSERT x2 (INSERT x9 (INSERT x4 EMPTY[point]))) ∧ COLLINEAR (INSERT x2 (INSERT x7 (INSERT x6 EMPTY[point]))) ∧ COLLINEAR (INSERT x3 (INSERT x8 (INSERT x4 EMPTY[point]))) ∧ COLLINEAR (INSERT x3 (INSERT x7 (INSERT x5 EMPTY[point]))) ==> COLLINEAR (INSERT x7 (INSERT x8 (INSERT x9 EMPTY[point])))
  #|thm PASCAL = [x7 : point] |- ∀ con : point -> bool, ∀ x1 x2 x3 x4 x5 : point, ∀ x6 : '?1, ∀ x6 x8 x9 : point, ¬COLLINEAR (INSERT x1 (INSERT x2 (INSERT x4 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x2 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x2 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x3 (INSERT x4 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x3 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x1 (INSERT x3 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x3 (INSERT x4 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x3 (INSERT x5 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x2 (INSERT x3 (INSERT x6 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x5 (INSERT x1 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x5 (INSERT x2 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x5 (INSERT x3 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x6 (INSERT x1 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x6 (INSERT x2 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x4 (INSERT x6 (INSERT x3 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x5 (INSERT x6 (INSERT x1 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x5 (INSERT x6 (INSERT x2 EMPTY[point]))) ∧ ¬COLLINEAR (INSERT x5 (INSERT x6 (INSERT x3 EMPTY[point]))) ==> projective_conic con ∧ IN x1 con ∧ IN x2 con ∧ IN x3 con ∧ IN x4 con ∧ IN x5 con ∧ IN x6 con ∧ COLLINEAR (INSERT x1 (INSERT x9 (INSERT x5 EMPTY[point]))) ∧ COLLINEAR (INSERT x1 (INSERT x8 (INSERT x6 EMPTY[point]))) ∧ COLLINEAR (INSERT x2 (INSERT x9 (INSERT x4 EMPTY[point]))) ∧ COLLINEAR (INSERT x2 (INSERT x7 (INSERT x6 EMPTY[point]))) ∧ COLLINEAR (INSERT x3 (INSERT x8 (INSERT x4 EMPTY[point]))) ∧ COLLINEAR (INSERT x3 (INSERT x7 (INSERT x5 EMPTY[point]))) ==> COLLINEAR (INSERT x7 (INSERT x8 (INSERT x9 EMPTY[point])))
  #|thm homogenize = |- ∀ x : cart(real, tybit0(`1`)), homogenize x = vector[real, tybit1(`1`)] (CONS (`$` x 1) (CONS (`$` x 2) (CONS (real_of_num 1) NIL[real])))
  #|thm projectivize = |- projectivize = o projp homogenize
  #|thm HOMOGENIZE_NONZERO = |- ∀ x : cart(real, tybit0(`1`)), ¬(homogenize x = vec[tybit1(`1`)] 0)
  #|thm affine_conic = |- ∀ con : cart(real, tybit0(`1`)) -> bool, affine_conic con <=> (∃ a b c d e f : real, ¬(a = real_of_num 0 ∧ b = real_of_num 0 ∧ c = real_of_num 0 ∧ d = real_of_num 0 ∧ e = real_of_num 0 ∧ f = real_of_num 0) ∧ con = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ x : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (real_add (real_mul a (real_pow (`$` x 1) 2)) (real_add (real_mul b (real_pow (`$` x 2) 2)) (real_add (real_mul c (real_mul (`$` x 1) (`$` x 2))) (real_add (real_mul d (`$` x 1)) (real_add (real_mul e (`$` x 2)) f)))) = real_of_num 0) x))
  #|thm COLLINEAR_PROJECTIVIZE = |- ∀ a b c : cart(real, tybit0(`1`)), collinear (INSERT a (INSERT b (INSERT c EMPTY[cart(real, tybit0(`1`))]))) <=> COLLINEAR (INSERT (projectivize a) (INSERT (projectivize b) (INSERT (projectivize c) EMPTY[point])))
  #|thm AFFINE_PROJECTIVE_CONIC = |- ∀ con : cart(real, tybit0(`1`)) -> bool, affine_conic con <=> (∃ con' : point -> bool, projective_conic con' ∧ con = GSPEC (λ `GEN%PVAR%1` : cart(real, tybit0(`1`)), ∃ x : cart(real, tybit0(`1`)), SETSPEC `GEN%PVAR%1` (IN (projectivize x) con') x))
  #|thm PASCAL_AFFINE = |- ∀ con : cart(real, tybit0(`1`)) -> bool, ∀ x1 x2 x3 x4 x5 x6 x7 x8 x9 : cart(real, tybit0(`1`)), ¬collinear (INSERT x1 (INSERT x2 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x1 (INSERT x2 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x1 (INSERT x2 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x1 (INSERT x3 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x1 (INSERT x3 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x1 (INSERT x3 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x2 (INSERT x3 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x2 (INSERT x3 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x2 (INSERT x3 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x5 (INSERT x1 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x5 (INSERT x2 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x5 (INSERT x3 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x6 (INSERT x1 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x6 (INSERT x2 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x4 (INSERT x6 (INSERT x3 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x5 (INSERT x6 (INSERT x1 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x5 (INSERT x6 (INSERT x2 EMPTY[cart(real, tybit0(`1`))]))) ∧ ¬collinear (INSERT x5 (INSERT x6 (INSERT x3 EMPTY[cart(real, tybit0(`1`))]))) ==> affine_conic con ∧ IN x1 con ∧ IN x2 con ∧ IN x3 con ∧ IN x4 con ∧ IN x5 con ∧ IN x6 con ∧ collinear (INSERT x1 (INSERT x9 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x1 (INSERT x8 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x2 (INSERT x9 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x2 (INSERT x7 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x3 (INSERT x8 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x3 (INSERT x7 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ==> collinear (INSERT x7 (INSERT x8 (INSERT x9 EMPTY[cart(real, tybit0(`1`))])))
  #|thm COLLINEAR_NOT_COCIRCULAR = |- ∀ r : real, ∀ c x y z : cart(real, tybit0(`1`)), distance (c, x) = r ∧ distance (c, y) = r ∧ distance (c, z) = r ∧ ¬(x = y) ∧ ¬(x = z) ∧ ¬(y = z) ==> ¬collinear (INSERT x (INSERT y (INSERT z EMPTY[cart(real, tybit0(`1`))])))
  #|thm PASCAL_AFFINE_CIRCLE = |- ∀ c : cart(real, tybit0(`1`)), ∀ r : real, ∀ x1 x2 x3 x4 x5 x6 x7 x8 x9 : cart(real, tybit0(`1`)), PAIRWISE (λ x y : cart(real, tybit0(`1`)), ¬(x = y)) (CONS x1 (CONS x2 (CONS x3 (CONS x4 (CONS x5 (CONS x6 NIL[cart(real, tybit0(`1`))])))))) ∧ distance (c, x1) = r ∧ distance (c, x2) = r ∧ distance (c, x3) = r ∧ distance (c, x4) = r ∧ distance (c, x5) = r ∧ distance (c, x6) = r ∧ collinear (INSERT x1 (INSERT x9 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x1 (INSERT x8 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x2 (INSERT x9 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x2 (INSERT x7 (INSERT x6 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x3 (INSERT x8 (INSERT x4 EMPTY[cart(real, tybit0(`1`))]))) ∧ collinear (INSERT x3 (INSERT x7 (INSERT x5 EMPTY[cart(real, tybit0(`1`))]))) ==> collinear (INSERT x7 (INSERT x8 (INSERT x9 EMPTY[cart(real, tybit0(`1`))])))
  #|
  #|state pair_def perpdir
  #|state pair_def pardir
  #|state pair_def on
  #|state pair_def projl
  #|state pair_def projp
  #|state pair_def (|- homol = `@` (λ x : prod(num, prod(num, prod(num, prod(num, num)))) -> line -> cart(real, tybit1(`1`)), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), ∀ l : line, ¬(x _v1 l = vec[tybit1(`1`)] 0) ∧ l = projl (x _v1 l)) (104, 111, 109, 111, 108))
  #|state pair_def homop_def
  #|state pair_def parallel
  #|state pair_def (|- bracket = `@` (λ bracket : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> list(point) -> real, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), ∀ a b c : point, bracket _v1 (CONS a (CONS b (CONS c NIL[point]))) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS (homop a) (CONS (homop b) (CONS (homop c) NIL[cart(real, tybit1(`1`))]))))) (98, 114, 97, 99, 107, 101, 116))
  #|state pair_def bracket
  #|state pair_def COLLINEAR
  #|state pair_def homogeneous_conic
  #|state pair_def projective_conic
  #|state pair_def homogenize
  #|state pair_def projectivize
  #|state pair_def affine_conic
  #|state spec ["homol"] (|- ∃ x : line -> cart(real, tybit1(`1`)), ∀ l : line, ¬(x l = vec[tybit1(`1`)] 0) ∧ l = projl (x l)) => homol
  #|state spec ["bracket"] (|- ∃ bracket : list(point) -> real, ∀ a b c : point, bracket (CONS a (CONS b (CONS c NIL[point]))) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS (homop a) (CONS (homop b) (CONS (homop c) NIL[cart(real, tybit1(`1`))]))))) => (|- ∀ a b c : point, bracket (CONS a (CONS b (CONS c NIL[point]))) = det (vector[cart(real, tybit1(`1`)), tybit1(`1`)] (CONS (homop a) (CONS (homop b) (CONS (homop c) NIL[cart(real, tybit1(`1`))])))))
  #|state tydef ("direction", "mk_dir", "dest_dir") (|- ∃ x : cart(real, tybit1(`1`)), ¬(x = vec[tybit1(`1`)] 0)) direction_tybij
  #|state tydef ("point", "mk_point", "dest_point") (|- ∃ x : line, T) point_tybij

///|
fn init {
  @theory.register_interface("100/pascal", theory_interface)
}
