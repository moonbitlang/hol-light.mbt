// Checked-in human-readable theory interface for Permutation/permuted.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/permutation/permuted`.

///|
pub let theory_interface : String =
  #|theory "Permutation/permuted"
  #|
  #|const PERMUTED : list('?1) -> list('?1) -> bool
  #|
  #|def PERMUTED['?1] = (λ a0 a1 : list('?1), ∀ PERMUTED' : list('?1) -> list('?1) -> bool, (∀ a0 a1 : list('?1), a0 = NIL['?1] ∧ a1 = NIL['?1] ∨ (∃ h : '?1, ∃ t1 t2 : list('?1), a0 = CONS h t1 ∧ a1 = CONS h t2 ∧ PERMUTED' t1 t2) ∨ (∃ l2 : list('?1), PERMUTED' a0 l2 ∧ PERMUTED' l2 a1) ∨ (∃ x y : '?1, ∃ t : list('?1), a0 = CONS x (CONS y t) ∧ a1 = CONS y (CONS x t)) ==> PERMUTED' a0 a1) ==> PERMUTED' a0 a1)
  #|
  #|thm PERMUTED_RULES = |- PERMUTED NIL['?1] NIL['?1] ∧ (∀ h : '?1, ∀ t1 t2 : list('?1), PERMUTED t1 t2 ==> PERMUTED (CONS h t1) (CONS h t2)) ∧ (∀ l1 l2 l3 : list('?1), PERMUTED l1 l2 ∧ PERMUTED l2 l3 ==> PERMUTED l1 l3) ∧ (∀ x y : '?1, ∀ t : list('?1), PERMUTED (CONS x (CONS y t)) (CONS y (CONS x t)))
  #|thm PERMUTED_INDUCT = |- ∀ PERMUTED' : list('?1) -> list('?1) -> bool, PERMUTED' NIL['?1] NIL['?1] ∧ (∀ h : '?1, ∀ t1 t2 : list('?1), PERMUTED' t1 t2 ==> PERMUTED' (CONS h t1) (CONS h t2)) ∧ (∀ l1 l2 l3 : list('?1), PERMUTED' l1 l2 ∧ PERMUTED' l2 l3 ==> PERMUTED' l1 l3) ∧ (∀ x y : '?1, ∀ t : list('?1), PERMUTED' (CONS x (CONS y t)) (CONS y (CONS x t))) ==> (∀ a0 a1 : list('?1), PERMUTED a0 a1 ==> PERMUTED' a0 a1)
  #|thm PERMUTED_CASES = |- ∀ a0 a1 : list('?1), PERMUTED a0 a1 <=> a0 = NIL['?1] ∧ a1 = NIL['?1] ∨ (∃ h : '?1, ∃ t1 t2 : list('?1), a0 = CONS h t1 ∧ a1 = CONS h t2 ∧ PERMUTED t1 t2) ∨ (∃ l2 : list('?1), PERMUTED a0 l2 ∧ PERMUTED l2 a1) ∨ (∃ x y : '?1, ∃ t : list('?1), a0 = CONS x (CONS y t) ∧ a1 = CONS y (CONS x t))
  #|thm PERMUTED_INDUCT_STRONG = |- ∀ PERMUTED' : list('?1) -> list('?1) -> bool, PERMUTED' NIL['?1] NIL['?1] ∧ (∀ h : '?1, ∀ t1 t2 : list('?1), PERMUTED t1 t2 ∧ PERMUTED' t1 t2 ==> PERMUTED' (CONS h t1) (CONS h t2)) ∧ (∀ l1 l2 l3 : list('?1), (PERMUTED l1 l2 ∧ PERMUTED' l1 l2) ∧ PERMUTED l2 l3 ∧ PERMUTED' l2 l3 ==> PERMUTED' l1 l3) ∧ (∀ x y : '?1, ∀ t : list('?1), PERMUTED' (CONS x (CONS y t)) (CONS y (CONS x t))) ==> (∀ a0 a1 : list('?1), PERMUTED a0 a1 ==> PERMUTED' a0 a1)
  #|thm PERMUTED_RFL = |- ∀ l : list('?1), PERMUTED l l
  #|thm PERMUTED_SYM = |- ∀ xs l2 : list('A), PERMUTED xs l2 <=> PERMUTED l2 xs
  #|thm PERMUTED_TRS = |- ∀ xs l2 l3 : list('?1), PERMUTED xs l2 ∧ PERMUTED l2 l3 ==> PERMUTED xs l3
  #|thm PERMUTED_TAIL_IMP = |- ∀ h : '?1, ∀ t1 t2 : list('?1), PERMUTED t1 t2 ==> PERMUTED (CONS h t1) (CONS h t2)
  #|thm PERMUTED_MAP = |- ∀ f : '?1 -> '?2, ∀ l1 l2 : list('?1), PERMUTED l1 l2 ==> PERMUTED (MAP f l1) (MAP f l2)
  #|thm PERMUTED_LENGTH = |- ∀ l1 l2 : list('?1), PERMUTED l1 l2 ==> LENGTH l1 = LENGTH l2
  #|thm PERMUTED_SWAP_HEAD = |- ∀ a b : '?1, ∀ l : list('?1), PERMUTED (CONS a (CONS b l)) (CONS b (CONS a l))
  #|thm PERMUTED_MEM = |- ∀ a : 'A, ∀ l1 l2 : list('A), PERMUTED l1 l2 ==> (MEM a l1 <=> MEM a l2)
  #|thm PERMUTED_ALL = |- ∀ P : '?1 -> bool, ∀ xs ys : list('?1), PERMUTED xs ys ==> (ALL P xs <=> ALL P ys)
  #|thm PERMUTED_NIL_EQ_NIL = |- (∀ l : list('A), PERMUTED NIL['A] l <=> l = NIL['A]) ∧ (∀ l : list('A), PERMUTED l NIL['A] <=> l = NIL['A])
  #|thm PERMUTED_SINGLETON = |- (∀ x : 'A, ∀ l : list('A), PERMUTED (CONS x NIL['A]) l <=> l = CONS x NIL['A]) ∧ (∀ x : 'A, ∀ l : list('A), PERMUTED l (CONS x NIL['A]) <=> l = CONS x NIL['A])
  #|thm PERMUTED_CONS_DELETE1 = |- ∀ a : 'A, ∀ l : list('A), MEM a l ==> PERMUTED l (CONS a (DELETE1 a l))
  #|thm PERMUTED_COUNT = |- ∀ l1 l2 : list('A), PERMUTED l1 l2 <=> (∀ x : 'A, COUNT x l1 = COUNT x l2)
  #|thm PERMUTED_TAIL = |- ∀ x : '?1, ∀ t1 t2 : list('?1), PERMUTED (CONS x t1) (CONS x t2) <=> PERMUTED t1 t2
  #|thm PERMUTED_DELETE1_L = |- ∀ h : 'A, ∀ t l : list('A), PERMUTED (CONS h t) l <=> MEM h l ∧ PERMUTED t (DELETE1 h l)
  #|thm PERMUTED_DELETE1_R = |- ∀ h : 'A, ∀ t l : list('A), PERMUTED l (CONS h t) <=> MEM h l ∧ PERMUTED (DELETE1 h l) t
  #|thm PERMUTED_LIST_UNIQ = |- ∀ xs ys : list('?1), PERMUTED xs ys ==> (LIST_UNIQ xs <=> LIST_UNIQ ys)
  #|thm PERMUTED_IMP_PAIRWISE = |- ∀ P : 'A -> 'A -> bool, ∀ l l' : list('A), (∀ x y : 'A, P x y ==> P y x) ∧ PERMUTED l l' ∧ PAIRWISE P l ==> PAIRWISE P l'
  #|thm PERMUTED_PAIRWISE = [l' : list('A)] |- ∀ P : 'A -> 'A -> bool, ∀ l : '?1, ∀ l : list('A), (∀ x y : 'A, P x y ==> P y x) ∧ PERMUTED l l' ==> (PAIRWISE P l <=> PAIRWISE P l')
  #|thm PERMUTED_APPEND_SWAP = |- ∀ l1 l2 : list('?1), PERMUTED (APPEND l1 l2) (APPEND l2 l1)
  #|thm PERMUTED_APPEND_LCANCEL = |- ∀ l1 l2 l3 : list('A), PERMUTED (APPEND l1 l2) (APPEND l1 l3) <=> PERMUTED l2 l3
  #|thm PERMUTED_APPEND_RCANCEL = |- ∀ l1 l2 l3 : list('A), PERMUTED (APPEND l1 l3) (APPEND l2 l3) <=> PERMUTED l1 l2
  #|thm PERMUTED_APPEND_CONG = |- ∀ l1 l1' l2 l2' : list('?1), PERMUTED l1 l1' ∧ PERMUTED l2 l2' ==> PERMUTED (APPEND l1 l2) (APPEND l1' l2')
  #|
  #|state ind_def PERMUTED_RULES PERMUTED_INDUCT PERMUTED_CASES

///|
fn init {
  @theory.register_interface("Permutation/permuted", theory_interface)
}
