// Checked-in human-readable theory interface for Formal_ineqs/lib/ssreflect/ssreflect.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/lib/ssreflect/ssreflect`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/lib/ssreflect/ssreflect"
  #|
  #|const ssreflect_eq : 'A -> bool -> bool
  #|
  #|def ssreflect_eq['A] = (λ _v1 : 'A, λ _v2 : bool, _v2)
  #|
  #|thm ssreflect_eq_def = |- ∀ v : 'A, ∀ P : bool, ssreflect_eq v P <=> P
  #|thm bool_cases = |- ∀ P : bool -> bool, P T ∧ P F ==> (∀ x : bool, P x)
  #|thm list_cases = |- ∀ P : list('A) -> bool, P NIL['A] ∧ (∀ h : 'A, ∀ t : list('A), P (CONS h t)) ==> (∀ l : list('A), P l)
  #|thm pair_cases = |- ∀ P : prod('A, 'B) -> bool, (∀ x : 'A, ∀ y : 'B, P (x, y)) ==> (∀ p : prod('A, 'B), P p)
  #|thm num_cases = |- ∀ P : num -> bool, P 0 ∧ (∀ n : num, P (SUC n)) ==> (∀ m : num, P m)
  #|thm option_cases = |- ∀ P : option('A) -> bool, P NONE['A] ∧ (∀ a : 'A, P (SOME a)) ==> (∀ x : option('A), P x)
  #|thm bool_elim = |- ∀ P : bool -> bool, P T ∧ P F ==> (∀ x : bool, P x)
  #|thm list_elim = |- ∀ P : list('A) -> bool, P NIL['A] ∧ (∀ a0 : 'A, ∀ a1 : list('A), P a1 ==> P (CONS a0 a1)) ==> (∀ x : list('A), P x)
  #|thm pair_elim = |- ∀ P : prod('A, 'B) -> bool, (∀ x : 'A, ∀ y : 'B, P (x, y)) ==> (∀ p : prod('A, 'B), P p)
  #|thm num_elim = |- ∀ P : num -> bool, P 0 ∧ (∀ n : num, P n ==> P (SUC n)) ==> (∀ n : num, P n)
  #|thm option_elim = |- ∀ P : option('A) -> bool, P NONE['A] ∧ (∀ a : 'A, P (SOME a)) ==> (∀ x : option('A), P x)
  #|
  #|state pair_def ssreflect_eq_def

///|
fn init {
  @theory.register_interface("Formal_ineqs/lib/ssreflect/ssreflect", theory_interface)
}
