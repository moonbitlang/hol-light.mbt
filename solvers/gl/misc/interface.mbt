// Checked-in human-readable theory interface for GL/misc.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- solvers/gl/misc`.

///|
pub let theory_interface : String =
  #|theory "GL/misc"
  #|
  #|const FLATMAP : ('A -> list('B)) -> list('A) -> list('B)
  #|const LISTDIFF : list('A) -> list('A) -> list('A)
  #|const SUBLIST : list('A) -> list('A) -> bool
  #|const NOREPETITION : list('A) -> bool
  #|
  #|def FLATMAP['A, 'B] = `@` (λ FLATMAP : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> ('A -> list('B)) -> list('A) -> list('B), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ f : 'A -> list('B), FLATMAP _v1 f NIL['A] = NIL['B]) ∧ (∀ f : 'A -> list('B), ∀ h : 'A, ∀ t : list('A), FLATMAP _v1 f (CONS h t) = APPEND (f h) (FLATMAP _v1 f t))) (70, 76, 65, 84, 77, 65, 80)
  #|def LISTDIFF['A] = (λ _v1 _v2 : list('A), FILTER (λ x : 'A, ¬MEM x _v2) _v1)
  #|def SUBLIST['A] = (λ _v1 _v2 : list('A), ∀ x : 'A, MEM x _v1 ==> MEM x _v2)
  #|def NOREPETITION['A] = (λ _v1 : list('A), PAIRWISE (λ x y : 'A, ¬(x = y)) _v1)
  #|
  #|thm FLATMAP = |- (∀ f : 'A -> list('B), FLATMAP f NIL['A] = NIL['B]) ∧ (∀ f : 'A -> list('B), ∀ h : 'A, ∀ t : list('A), FLATMAP f (CONS h t) = APPEND (f h) (FLATMAP f t))
  #|thm MEM_FLATMAP = |- ∀ x : 'B, ∀ f : 'A -> list('B), ∀ l : list('A), MEM x (FLATMAP f l) <=> (∃ y : 'A, MEM y l ∧ MEM x (f y))
  #|thm LISTDIFF = |- ∀ m l : list('A), LISTDIFF l m = FILTER (λ x : 'A, ¬MEM x m) l
  #|thm MEM_LISTDIFF = |- ∀ x : 'A, ∀ l m : list('A), MEM x (LISTDIFF l m) <=> MEM x l ∧ ¬MEM x m
  #|thm SUBLIST = |- ∀ l m : list('A), SUBLIST l m <=> (∀ x : 'A, MEM x l ==> MEM x m)
  #|thm NIL_NOT_MEM = |- ∀ l : list('A), l = NIL['A] <=> (∀ x : 'A, ¬MEM x l)
  #|thm SUBLIST_NIL = |- ∀ l : list('A), SUBLIST l NIL['A] <=> l = NIL['A]
  #|thm NIL_SUBLIST = |- ∀ l : list('A), SUBLIST NIL['A] l
  #|thm SUBLIST_REFL = |- ∀ l : list('A), SUBLIST l l
  #|thm CONS_SUBLIST = |- ∀ h : 'A, ∀ t l : list('A), SUBLIST (CONS h t) l <=> MEM h l ∧ SUBLIST t l
  #|thm SUBLIST_TRANS = |- ∀ l m n : list('?1), SUBLIST l m ∧ SUBLIST m n ==> SUBLIST l n
  #|thm LISTDIFF_SUBLIST = |- ∀ l m : list('A), SUBLIST (LISTDIFF m l) m
  #|thm NOREPETITION = |- ∀ l : list('A), NOREPETITION l <=> PAIRWISE (λ x y : 'A, ¬(x = y)) l
  #|thm NOREPETITION_CLAUSES = |- NOREPETITION NIL['?1] ∧ (∀ h : 'A, ∀ t : list('A), NOREPETITION (CONS h t) <=> ¬MEM h t ∧ NOREPETITION t)
  #|thm NOREPETITION_LIST_OF_SET = |- ∀ s : 'A -> bool, FINITE s ==> NOREPETITION (list_of_set s)
  #|thm EXISTS_NOREPETITION = |- ∀ l : list('A), ∃ m : list('A), NOREPETITION m ∧ SUBLIST l m ∧ SUBLIST m l
  #|thm NOREPETION_FILTER = |- ∀ P : 'A -> bool, ∀ l : list('A), NOREPETITION l ==> NOREPETITION (FILTER P l)
  #|thm DELETE_HAS_SIZE = |- ∀ s : 'A -> bool, ∀ a : 'A, ∀ n : num, HAS_SIZE (DELETE s a) n <=> IN a s ∧ HAS_SIZE s (SUC n) ∨ ¬IN a s ∧ HAS_SIZE s n
  #|thm HAS_SIZE_LENGTH_EQ = |- ∀ s : 'A -> bool, ∀ m n : num, HAS_SIZE s m ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (LENGTH l = n ∧ (∀ x : 'A, MEM x l ==> IN x s)) l)) (EXP m n)
  #|thm FINITE_LENGTH_EQ = |- ∀ s : 'A -> bool, ∀ n : num, FINITE s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (LENGTH l = n ∧ (∀ x : 'A, MEM x l ==> IN x s)) l))
  #|thm FINITE_LENGTH_LE = |- ∀ s : 'A -> bool, ∀ n : num, FINITE s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (LENGTH l <= n ∧ (∀ x : 'A, MEM x l ==> IN x s)) l))
  #|thm LENGTH_NOREPETITION = |- ∀ n : num, ∀ l : list('A), ∀ s : 'A -> bool, HAS_SIZE s n ∧ (∀ x : 'A, MEM x l ==> IN x s) ∧ NOREPETITION l ==> LENGTH l <= n
  #|thm FINITE_NOREPETITION = |- ∀ s : 'A -> bool, ∀ n : '?1, FINITE s ==> FINITE (GSPEC (λ `GEN%PVAR%1` : list('A), ∃ l : list('A), SETSPEC `GEN%PVAR%1` (NOREPETITION l ∧ (∀ x : 'A, MEM x l ==> IN x s)) l))
  #|thm `FINITE_CHAR#v1` = |- FINITE UNIV[char]
  #|thm HAS_SIZE_CHAR = |- HAS_SIZE UNIV[char] 256
  #|thm FINITE_CHAR = |- FINITE UNIV[char]
  #|thm COUNTABLE_CHAR = |- COUNTABLE UNIV[char]
  #|thm COUNTABLE_STRING = |- COUNTABLE UNIV[list(char)]
  #|
  #|state pair_def (|- FLATMAP['A, 'B] = `@` (λ FLATMAP : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> ('A -> list('B)) -> list('A) -> list('B), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ f : 'A -> list('B), FLATMAP _v1 f NIL['A] = NIL['B]) ∧ (∀ f : 'A -> list('B), ∀ h : 'A, ∀ t : list('A), FLATMAP _v1 f (CONS h t) = APPEND (f h) (FLATMAP _v1 f t))) (70, 76, 65, 84, 77, 65, 80))
  #|state pair_def LISTDIFF
  #|state pair_def SUBLIST
  #|state pair_def NOREPETITION
  #|state spec ["FLATMAP"] (|- ∃ FLATMAP : ('A -> list('B)) -> list('A) -> list('B), (∀ f : 'A -> list('B), FLATMAP f NIL['A] = NIL['B]) ∧ (∀ f : 'A -> list('B), ∀ h : 'A, ∀ t : list('A), FLATMAP f (CONS h t) = APPEND (f h) (FLATMAP f t))) => FLATMAP

///|
fn init {
  @theory.register_interface("GL/misc", theory_interface)
}
