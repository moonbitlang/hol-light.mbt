// Checked-in human-readable theory interface for Rqe/defs.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/rqe/defs`.

///|
pub let theory_interface : String =
  #|theory "Rqe/defs"
  #|
  #|type sign/0
  #|
  #|const _mk_sign : recspace(bool) -> sign
  #|const _dest_sign : sign -> recspace(bool)
  #|const _g_Rqe_defs_1 : sign
  #|const _g_Rqe_defs_2 : sign
  #|const _g_Rqe_defs_3 : sign
  #|const _g_Rqe_defs_4 : sign
  #|const _g_Rqe_defs_5 : sign
  #|const Zero : sign
  #|const Pos : sign
  #|const Neg : sign
  #|const Nonzero : sign
  #|const Unknown : sign
  #|const interpsign : (real -> bool) -> (real -> real) -> sign -> bool
  #|const interpsigns : list(real -> real) -> (real -> bool) -> list(sign) -> bool
  #|const partition_line : list(real) -> list(real -> bool)
  #|const interpmat : list(real) -> list(real -> real) -> list(list(sign)) -> bool
  #|
  #|def _g_Rqe_defs_1 = _mk_sign (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Rqe_defs_2 = _mk_sign (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Rqe_defs_3 = _mk_sign (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Rqe_defs_4 = _mk_sign (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def _g_Rqe_defs_5 = _mk_sign (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool]))
  #|def Zero = _g_Rqe_defs_1
  #|def Pos = _g_Rqe_defs_2
  #|def Neg = _g_Rqe_defs_3
  #|def Nonzero = _g_Rqe_defs_4
  #|def Unknown = _g_Rqe_defs_5
  #|def interpsign = `@` (λ interpsign : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (real -> bool) -> (real -> real) -> sign -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Zero <=> (∀ x : real, set x ==> ply x = real_of_num 0)) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Pos <=> (∀ x : real, set x ==> real_gt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Neg <=> (∀ x : real, set x ==> real_lt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Nonzero <=> (∀ x : real, set x ==> `<>` (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Unknown <=> (∀ x : real, set x ==> ply x = ply x))) (105, 110, 116, 101, 114, 112, 115, 105, 103, 110)
  #|def interpsigns = (λ _v1 : list(real -> real), λ _v2 : real -> bool, λ _v3 : list(sign), ALL2 (interpsign _v2) _v1 _v3)
  #|def partition_line = `@` (λ partition_line : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> list(real) -> list(real -> bool), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), partition_line _v1 NIL[real] = CONS (λ x : real, T) NIL[real -> bool] ∧ (∀ h : real, ∀ t : list(real), partition_line _v1 (CONS h t) = COND (t = NIL[real]) (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x) NIL[real -> bool]))) (APPEND (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x ∧ real_lt x (HD t)) NIL[real -> bool]))) (TL (partition_line _v1 t))))) (112, 97, 114, 116, 105, 116, 105, 111, 110, 95, 108, 105, 110, 101)
  #|def interpmat = (λ _v1 : list(real), λ _v2 : list(real -> real), λ _v3 : list(list(sign)), real_ordered_list _v1 ∧ ALL2 (interpsigns _v2) (partition_line _v1) _v3)
  #|
  #|thm sign_INDUCT = |- ∀ P : sign -> bool, P Zero ∧ P Pos ∧ P Neg ∧ P Nonzero ∧ P Unknown ==> (∀ x : sign, P x)
  #|thm sign_RECURSION = |- ∀ f0 f1 f2 f3 f4 : 'Z, ∃ fn_ : sign -> 'Z, fn_ Zero = f0 ∧ fn_ Pos = f1 ∧ fn_ Neg = f2 ∧ fn_ Nonzero = f3 ∧ fn_ Unknown = f4
  #|thm SIGN_CASES = |- ∀ s : sign, s = Pos ∨ s = Neg ∨ s = Zero ∨ s = Nonzero ∨ s = Unknown
  #|thm interpsign = [set : real -> bool, ply : real -> real] |- (interpsign set ply Zero <=> (∀ x : real, set x ==> ply x = real_of_num 0)) ∧ (interpsign set ply Pos <=> (∀ x : real, set x ==> real_gt (ply x) (real_of_num 0))) ∧ (interpsign set ply Neg <=> (∀ x : real, set x ==> real_lt (ply x) (real_of_num 0))) ∧ (interpsign set ply Nonzero <=> (∀ x : real, set x ==> `<>` (ply x) (real_of_num 0))) ∧ (interpsign set ply Unknown <=> (∀ x : real, set x ==> ply x = ply x))
  #|thm interpsigns = |- ∀ set : real -> bool, ∀ polyl : list(real -> real), ∀ signl : list(sign), interpsigns polyl set signl <=> ALL2 (interpsign set) polyl signl
  #|thm t0 = [a : bool] |- a ∧ T <=> a
  #|thm interp_sing = [p : real -> real, set : real -> bool, s : sign] |- interpsign set p s <=> interpsigns (CONS p NIL[real -> real]) set (CONS s NIL[sign])
  #|thm interp_doub = [p1 : real -> real, pl : list(real -> real), set : real -> bool, s1 : sign, sl : list(sign)] |- interpsigns (CONS p1 NIL[real -> real]) set (CONS s1 NIL[sign]) ==> interpsigns pl set sl ==> interpsigns (CONS p1 pl) set (CONS s1 sl)
  #|thm partition_line = [h : real, t : list(real)] |- partition_line NIL[real] = CONS (λ x : real, T) NIL[real -> bool] ∧ partition_line (CONS h t) = COND (t = NIL[real]) (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x) NIL[real -> bool]))) (APPEND (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x ∧ real_lt x (HD t)) NIL[real -> bool]))) (TL (partition_line t)))
  #|thm interpmat = |- ∀ polyl : list(real -> real), ∀ ptl : list(real), ∀ signll : list(list(sign)), interpmat ptl polyl signll <=> real_ordered_list ptl ∧ ALL2 (interpsigns polyl) (partition_line ptl) signll
  #|thm all2_thm0 = |- ∀ P : 'A -> 'B -> bool, ALL2 P NIL['A] NIL['B]
  #|thm all2_thm = |- ∀ P : 'A -> 'B -> bool, ∀ h1 : 'A, ∀ t1 : list('A), ∀ h2 : 'B, ∀ t2 : list('B), P h1 h2 ==> ALL2 P t1 t2 ==> ALL2 P (CONS h1 t1) (CONS h2 t2)
  #|
  #|state pair_def (|- _g_Rqe_defs_1 = _mk_sign (CONSTR 0 (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Rqe_defs_2 = _mk_sign (CONSTR (SUC 0) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Rqe_defs_3 = _mk_sign (CONSTR (SUC (SUC 0)) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Rqe_defs_4 = _mk_sign (CONSTR (SUC (SUC (SUC 0))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- _g_Rqe_defs_5 = _mk_sign (CONSTR (SUC (SUC (SUC (SUC 0)))) (`@` (λ x : bool, T)) (λ n : num, BOTTOM[bool])))
  #|state pair_def (|- Zero = _g_Rqe_defs_1)
  #|state pair_def (|- Pos = _g_Rqe_defs_2)
  #|state pair_def (|- Neg = _g_Rqe_defs_3)
  #|state pair_def (|- Nonzero = _g_Rqe_defs_4)
  #|state pair_def (|- Unknown = _g_Rqe_defs_5)
  #|state pair_def (|- interpsign = `@` (λ interpsign : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))) -> (real -> bool) -> (real -> real) -> sign -> bool, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))), (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Zero <=> (∀ x : real, set x ==> ply x = real_of_num 0)) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Pos <=> (∀ x : real, set x ==> real_gt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Neg <=> (∀ x : real, set x ==> real_lt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Nonzero <=> (∀ x : real, set x ==> `<>` (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign _v1 set ply Unknown <=> (∀ x : real, set x ==> ply x = ply x))) (105, 110, 116, 101, 114, 112, 115, 105, 103, 110))
  #|state pair_def interpsigns
  #|state pair_def (|- partition_line = `@` (λ partition_line : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))) -> list(real) -> list(real -> bool), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num))))))))))))), partition_line _v1 NIL[real] = CONS (λ x : real, T) NIL[real -> bool] ∧ (∀ h : real, ∀ t : list(real), partition_line _v1 (CONS h t) = COND (t = NIL[real]) (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x) NIL[real -> bool]))) (APPEND (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x ∧ real_lt x (HD t)) NIL[real -> bool]))) (TL (partition_line _v1 t))))) (112, 97, 114, 116, 105, 116, 105, 111, 110, 95, 108, 105, 110, 101))
  #|state pair_def interpmat
  #|state spec ["interpsign"] (|- ∃ interpsign : (real -> bool) -> (real -> real) -> sign -> bool, (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Zero <=> (∀ x : real, set x ==> ply x = real_of_num 0)) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Pos <=> (∀ x : real, set x ==> real_gt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Neg <=> (∀ x : real, set x ==> real_lt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Nonzero <=> (∀ x : real, set x ==> `<>` (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Unknown <=> (∀ x : real, set x ==> ply x = ply x))) => (|- (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Zero <=> (∀ x : real, set x ==> ply x = real_of_num 0)) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Pos <=> (∀ x : real, set x ==> real_gt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Neg <=> (∀ x : real, set x ==> real_lt (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Nonzero <=> (∀ x : real, set x ==> `<>` (ply x) (real_of_num 0))) ∧ (∀ set : real -> bool, ∀ ply : real -> real, interpsign set ply Unknown <=> (∀ x : real, set x ==> ply x = ply x)))
  #|state spec ["partition_line"] (|- ∃ partition_line : list(real) -> list(real -> bool), partition_line NIL[real] = CONS (λ x : real, T) NIL[real -> bool] ∧ (∀ h : real, ∀ t : list(real), partition_line (CONS h t) = COND (t = NIL[real]) (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x) NIL[real -> bool]))) (APPEND (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x ∧ real_lt x (HD t)) NIL[real -> bool]))) (TL (partition_line t))))) => (|- partition_line NIL[real] = CONS (λ x : real, T) NIL[real -> bool] ∧ (∀ h : real, ∀ t : list(real), partition_line (CONS h t) = COND (t = NIL[real]) (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x) NIL[real -> bool]))) (APPEND (CONS (λ x : real, real_lt x h) (CONS (λ x : real, x = h) (CONS (λ x : real, real_lt h x ∧ real_lt x (HD t)) NIL[real -> bool]))) (TL (partition_line t)))))
  #|state ind_store ("sign", 5) sign_INDUCT sign_RECURSION
  #|state ind_type "enum Sign { Zero; Pos; Neg; Nonzero; Unknown }" sign_INDUCT sign_RECURSION
  #|state distinct "sign" (|- ¬(Zero = Pos) ∧ ¬(Zero = Neg) ∧ ¬(Zero = Nonzero) ∧ ¬(Zero = Unknown) ∧ ¬(Pos = Neg) ∧ ¬(Pos = Nonzero) ∧ ¬(Pos = Unknown) ∧ ¬(Neg = Nonzero) ∧ ¬(Neg = Unknown) ∧ ¬(Nonzero = Unknown))

///|
fn init {
  @theory.register_interface("Rqe/defs", theory_interface)
}
