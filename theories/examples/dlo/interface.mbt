// Checked-in human-readable theory interface for Examples/dlo.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/examples/dlo`.

///|
pub let theory_interface : String =
  #|theory "Examples/dlo"
  #|
  #|const MINL : list(real) -> real -> real
  #|const MAXL : list(real) -> real -> real
  #|
  #|def MINL = `@` (λ MINL : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ default : real, MINL _v1 NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MINL _v1 (CONS h t) default = real_min h (MINL _v1 t default))) (77, 73, 78, 76)
  #|def MAXL = `@` (λ MAXL : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ default : real, MAXL _v1 NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MAXL _v1 (CONS h t) default = real_max h (MAXL _v1 t default))) (77, 65, 88, 76)
  #|
  #|thm MINL = [h : real, t : list(real), default : real] |- MINL NIL[real] default = default ∧ MINL (CONS h t) default = real_min h (MINL t default)
  #|thm MAXL = [h : real, t : list(real), default : real] |- MAXL NIL[real] default = default ∧ MAXL (CONS h t) default = real_max h (MAXL t default)
  #|thm MAX_LT = |- ∀ x y z : real, real_lt (real_max x y) z <=> real_lt x z ∧ real_lt y z
  #|thm MIN_GT = |- ∀ x y z : real, real_lt x (real_min y z) <=> real_lt x y ∧ real_lt x z
  #|thm ALL_LT_LEMMA = |- ∀ left x : real, ∀ lefts : list(real), ALL (λ l : real, real_lt l x) (CONS left lefts) <=> real_lt (MAXL lefts left) x
  #|thm ALL_GT_LEMMA = |- ∀ right x : real, ∀ rights : list(real), ALL (λ r : real, real_lt x r) (CONS right rights) <=> real_lt x (MINL rights right)
  #|thm REAL_DENSE = |- ∀ x y : real, real_lt x y ==> (∃ z : real, real_lt x z ∧ real_lt z y)
  #|thm REAL_LT_EXISTS = |- ∀ x : real, ∃ y : real, real_lt x y
  #|thm REAL_GT_EXISTS = |- ∀ x : real, ∃ y : real, real_lt y x
  #|thm PROFORMA_LEFT = |- ∀ l : real, ∀ ls : list(real), (∃ x : real, ALL (λ l : real, real_lt l x) (CONS l ls)) <=> T
  #|thm PROFORMA_RIGHT = |- ∀ r : real, ∀ rs : list(real), (∃ x : real, ALL (λ r : real, real_lt x r) (CONS r rs)) <=> T
  #|thm PROFORMA_BOTH = |- ∀ l : real, ∀ ls : list(real), ∀ r : real, ∀ rs : list(real), (∃ x : real, ALL (λ l : real, real_lt l x) (CONS l ls) ∧ ALL (λ r : real, real_lt x r) (CONS r rs)) <=> ALL (λ l : real, ALL (λ r : real, real_lt l r) (CONS r rs)) (CONS l ls)
  #|thm forall_thm = |- ∀ P : '?1 -> bool, (∀ x : '?1, P x) <=> ¬(∃ x : '?1, ¬P x)
  #|
  #|state pair_def (|- MINL = `@` (λ MINL : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ default : real, MINL _v1 NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MINL _v1 (CONS h t) default = real_min h (MINL _v1 t default))) (77, 73, 78, 76))
  #|state pair_def (|- MAXL = `@` (λ MAXL : prod(num, prod(num, prod(num, num))) -> list(real) -> real -> real, ∀ _v1 : prod(num, prod(num, prod(num, num))), (∀ default : real, MAXL _v1 NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MAXL _v1 (CONS h t) default = real_max h (MAXL _v1 t default))) (77, 65, 88, 76))
  #|state spec ["MINL"] (|- ∃ MINL : list(real) -> real -> real, (∀ default : real, MINL NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MINL (CONS h t) default = real_min h (MINL t default))) => (|- (∀ default : real, MINL NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MINL (CONS h t) default = real_min h (MINL t default)))
  #|state spec ["MAXL"] (|- ∃ MAXL : list(real) -> real -> real, (∀ default : real, MAXL NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MAXL (CONS h t) default = real_max h (MAXL t default))) => (|- (∀ default : real, MAXL NIL[real] default = default) ∧ (∀ h : real, ∀ t : list(real), ∀ default : real, MAXL (CONS h t) default = real_max h (MAXL t default)))

///|
fn init {
  @theory.register_interface("Examples/dlo", theory_interface)
}
