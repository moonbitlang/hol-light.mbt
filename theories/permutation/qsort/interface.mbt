// Checked-in human-readable theory interface for Permutation/qsort.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/permutation/qsort`.

///|
pub let theory_interface : String =
  #|theory "Permutation/qsort"
  #|
  #|const ORDERED : ('?1 -> '?1 -> bool) -> list('?1) -> bool
  #|const QSORT : ('A -> 'A -> bool) -> list('A) -> list('A)
  #|
  #|def ORDERED['?1] = (λ a0 : '?1 -> '?1 -> bool, λ a1 : list('?1), ∀ ORDERED' : ('?1 -> '?1 -> bool) -> list('?1) -> bool, (∀ a0 : '?1 -> '?1 -> bool, ∀ a1 : list('?1), a1 = NIL['?1] ∨ (∃ h : '?1, ∃ t : list('?1), a1 = CONS h t ∧ ORDERED' a0 t ∧ ALL (a0 h) t) ==> ORDERED' a0 a1) ==> ORDERED' a0 a1)
  #|def QSORT['A] = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> ('A -> 'A -> bool) -> list('A) -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ le : 'A -> 'A -> bool, f _v1 le NIL['A] = NIL['A]) ∧ (∀ le : 'A -> 'A -> bool, ∀ h : 'A, ∀ t : list('A), f _v1 le (CONS h t) = APPEND (f _v1 le (FILTER (λ x : 'A, ¬le h x) t)) (CONS h (f _v1 le (FILTER (λ x : 'A, le h x) t))))) (81, 83, 79, 82, 84)
  #|
  #|thm ORDERED_RULES = |- (∀ le : '?1 -> '?1 -> bool, ORDERED le NIL['?1]) ∧ (∀ le : '?1 -> '?1 -> bool, ∀ h : '?1, ∀ t : list('?1), ORDERED le t ∧ ALL (le h) t ==> ORDERED le (CONS h t))
  #|thm ORDERED_INDUCT = |- ∀ ORDERED' : ('?1 -> '?1 -> bool) -> list('?1) -> bool, (∀ le : '?1 -> '?1 -> bool, ORDERED' le NIL['?1]) ∧ (∀ le : '?1 -> '?1 -> bool, ∀ h : '?1, ∀ t : list('?1), ORDERED' le t ∧ ALL (le h) t ==> ORDERED' le (CONS h t)) ==> (∀ a0 : '?1 -> '?1 -> bool, ∀ a1 : list('?1), ORDERED a0 a1 ==> ORDERED' a0 a1)
  #|thm ORDERED_CASES = |- ∀ a0 : '?1 -> '?1 -> bool, ∀ a1 : list('?1), ORDERED a0 a1 <=> a1 = NIL['?1] ∨ (∃ h : '?1, ∃ t : list('?1), a1 = CONS h t ∧ ORDERED a0 t ∧ ALL (a0 h) t)
  #|thm ORDERED_CONS = |- ∀ le : 'A -> 'A -> bool, ∀ h : 'A, ∀ t : list('A), ORDERED le (CONS h t) <=> ORDERED le t ∧ ALL (le h) t
  #|thm ORDERED_APPEND = [le : 'A -> 'A -> bool] |- ∀ l1 l2 : list('A), ORDERED le (APPEND l1 l2) <=> ORDERED le l1 ∧ ORDERED le l2 ∧ ALL (λ x : 'A, ALL (le x) l2) l1
  #|thm ORDERED_PAIRWISE = |- ORDERED['?1] = PAIRWISE['?1]
  #|thm QSORT = |- (∀ le : 'A -> 'A -> bool, QSORT le NIL['A] = NIL['A]) ∧ (∀ le : 'A -> 'A -> bool, ∀ h : 'A, ∀ t : list('A), QSORT le (CONS h t) = APPEND (QSORT le (FILTER (λ x : 'A, ¬le h x) t)) (CONS h (QSORT le (FILTER (λ x : 'A, le h x) t))))
  #|thm COUNT_QSORT = |- ∀ le : '?1 -> '?1 -> bool, ∀ x : '?1, ∀ l : list('?1), COUNT x (QSORT le l) = COUNT x l
  #|thm QSORT_PERMUTED = |- ∀ le : 'A -> 'A -> bool, ∀ l : list('A), PERMUTED (QSORT le l) l
  #|thm ALL_QSORT = |- ∀ P : '?1 -> bool, ∀ le : '?1 -> '?1 -> bool, ∀ l : list('?1), ALL P (QSORT le l) <=> ALL P l
  #|thm LENGTH_QSORT = |- ∀ le : '?1 -> '?1 -> bool, ∀ l : list('?1), LENGTH (QSORT le l) = LENGTH l
  #|thm MEM_QSORT = |- ∀ le : '?1 -> '?1 -> bool, ∀ l : list('?1), ∀ x : '?1, MEM x (QSORT le l) <=> MEM x l
  #|thm ORDERED_QSORT = |- ∀ le : 'A -> 'A -> bool, ∀ l : list('A), (∀ x y : 'A, le x y ∨ le y x) ∧ (∀ x y z : 'A, le x y ∨ le y z ==> le x z) ==> ORDERED le (QSORT le l)
  #|
  #|state pair_def (|- QSORT['A] = `@` (λ f : prod(num, prod(num, prod(num, prod(num, num)))) -> ('A -> 'A -> bool) -> list('A) -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ le : 'A -> 'A -> bool, f _v1 le NIL['A] = NIL['A]) ∧ (∀ le : 'A -> 'A -> bool, ∀ h : 'A, ∀ t : list('A), f _v1 le (CONS h t) = APPEND (f _v1 le (FILTER (λ x : 'A, ¬le h x) t)) (CONS h (f _v1 le (FILTER (λ x : 'A, le h x) t))))) (81, 83, 79, 82, 84))
  #|state spec ["QSORT"] (|- ∃ f : ('A -> 'A -> bool) -> list('A) -> list('A), (∀ le : 'A -> 'A -> bool, f le NIL['A] = NIL['A]) ∧ (∀ le : 'A -> 'A -> bool, ∀ h : 'A, ∀ t : list('A), f le (CONS h t) = APPEND (f le (FILTER (λ x : 'A, ¬le h x) t)) (CONS h (f le (FILTER (λ x : 'A, le h x) t))))) => QSORT
  #|state ind_def ORDERED_RULES ORDERED_INDUCT ORDERED_CASES

///|
fn init {
  @theory.register_interface("Permutation/qsort", theory_interface)
}
