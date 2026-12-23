// Checked-in human-readable theory interface for Permutation/morelist.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/permutation/morelist`.

///|
pub let theory_interface : String =
  #|theory "Permutation/morelist"
  #|
  #|const DELETE1 : '?1 -> list('?1) -> list('?1)
  #|const COUNT : '?1 -> list('?1) -> num
  #|const LIST_UNIQ : list('?1) -> bool
  #|
  #|def DELETE1['?1] = `@` (λ DELETE1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> '?1 -> list('?1) -> list('?1), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ x : '?1, DELETE1 _v1 x NIL['?1] = NIL['?1]) ∧ (∀ x h : '?1, ∀ t : list('?1), DELETE1 _v1 x (CONS h t) = COND (x = h) t (CONS h (DELETE1 _v1 x t)))) (68, 69, 76, 69, 84, 69, 49)
  #|def COUNT['?1] = `@` (λ COUNT : prod(num, prod(num, prod(num, prod(num, num)))) -> '?1 -> list('?1) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ x : '?1, COUNT _v1 x NIL['?1] = 0) ∧ (∀ x h : '?1, ∀ t : list('?1), COUNT _v1 x (CONS h t) = COND (x = h) (SUC (COUNT _v1 x t)) (COUNT _v1 x t))) (67, 79, 85, 78, 84)
  #|def LIST_UNIQ['?1] = (λ a : list('?1), ∀ LIST_UNIQ' : list('?1) -> bool, (∀ a : list('?1), a = NIL['?1] ∨ (∃ x : '?1, ∃ xs : list('?1), a = CONS x xs ∧ LIST_UNIQ' xs ∧ ¬MEM x xs) ==> LIST_UNIQ' a) ==> LIST_UNIQ' a)
  #|
  #|thm NULL_EQ_NIL = |- ∀ l : list('?1), NULL l <=> l = NIL['?1]
  #|thm NULL_LENGTH = |- ∀ l : list('?1), NULL l <=> LENGTH l = 0
  #|thm LENGTH_FILTER_LE = |- ∀ f : 'A -> bool, ∀ l : list('A), LENGTH (FILTER f l) <= LENGTH l
  #|thm list_WF = |- ∀ P : list('A) -> bool, (∀ l : list('A), (∀ l' : list('A), LENGTH l' < LENGTH l ==> P l') ==> P l) ==> (∀ l : list('A), P l)
  #|thm DELETE1 = |- (∀ x : '?1, DELETE1 x NIL['?1] = NIL['?1]) ∧ (∀ x h : '?1, ∀ t : list('?1), DELETE1 x (CONS h t) = COND (x = h) t (CONS h (DELETE1 x t)))
  #|thm DELETE1_ID = |- ∀ x : '?1, ∀ l : list('?1), ¬MEM x l ==> DELETE1 x l = l
  #|thm DELETE1_APPEND = |- ∀ x : '?1, ∀ l1 l2 : list('?1), DELETE1 x (APPEND l1 l2) = COND (MEM x l1) (APPEND (DELETE1 x l1) l2) (APPEND l1 (DELETE1 x l2))
  #|thm FILTER_DELETE1 = |- ∀ P : '?1 -> bool, ∀ x : '?1, ∀ l : list('?1), FILTER P (DELETE1 x l) = COND (P x) (DELETE1 x (FILTER P l)) (FILTER P l)
  #|thm LENGTH_DELETE1 = |- ∀ l : list('A), ∀ x : 'A, LENGTH (DELETE1 x l) = COND (MEM x l) (PRE (LENGTH l)) (LENGTH l)
  #|thm MEM_DELETE1_MEM_IMP = |- ∀ h : '?1, ∀ t : list('?1), ∀ x : '?1, MEM x (DELETE1 h t) ==> MEM x t
  #|thm NOT_MEM_DELETE1 = |- ∀ t : list('?1), ∀ h x : '?1, ¬MEM x t ==> ¬MEM x (DELETE1 h t)
  #|thm MEM_DELETE1 = |- ∀ l : list('A), ∀ x y : 'A, MEM x l ∧ ¬(x = y) ==> MEM x (DELETE1 y l)
  #|thm ALL_DELETE1_ALL_IMP = |- ∀ P : '?1 -> bool, ∀ x : '?1, ∀ l : list('?1), P x ∧ ALL P (DELETE1 x l) ==> ALL P l
  #|thm COUNT = |- (∀ x : '?1, COUNT x NIL['?1] = 0) ∧ (∀ x h : '?1, ∀ t : list('?1), COUNT x (CONS h t) = COND (x = h) (SUC (COUNT x t)) (COUNT x t))
  #|thm COUNT_LENGTH_FILTER = |- ∀ x : '?1, ∀ l : list('?1), COUNT x l = LENGTH (FILTER (`=` x) l)
  #|thm COUNT_FILTER = |- ∀ P : '?1 -> bool, ∀ x : '?1, ∀ l : list('?1), COUNT x (FILTER P l) = COND (P x) (COUNT x l) 0
  #|thm COUNT_APPEND = |- ∀ x : '?1, ∀ l1 l2 : list('?1), COUNT x (APPEND l1 l2) = COUNT x l1 + COUNT x l2
  #|thm COUNT_LE_LENGTH = |- ∀ x : '?1, ∀ l : list('?1), COUNT x l <= LENGTH l
  #|thm COUNT_ZERO = |- ∀ x : '?1, ∀ l : list('?1), COUNT x l = 0 <=> ¬MEM x l
  #|thm MEM_COUNT = |- ∀ x : '?1, ∀ l : list('?1), MEM x l <=> ¬(COUNT x l = 0)
  #|thm COUNT_DELETE1 = |- ∀ y x : 'A, ∀ l : list('A), COUNT y (DELETE1 x l) = COND (y = x ∧ MEM x l) (PRE (COUNT y l)) (COUNT y l)
  #|thm LIST_UNIQ_RULES = |- LIST_UNIQ NIL['?1] ∧ (∀ x : '?1, ∀ xs : list('?1), LIST_UNIQ xs ∧ ¬MEM x xs ==> LIST_UNIQ (CONS x xs))
  #|thm LIST_UNIQ_INDUCT = |- ∀ LIST_UNIQ' : list('?1) -> bool, LIST_UNIQ' NIL['?1] ∧ (∀ x : '?1, ∀ xs : list('?1), LIST_UNIQ' xs ∧ ¬MEM x xs ==> LIST_UNIQ' (CONS x xs)) ==> (∀ a : list('?1), LIST_UNIQ a ==> LIST_UNIQ' a)
  #|thm LIST_UNIQ_CASES = |- ∀ a : list('?1), LIST_UNIQ a <=> a = NIL['?1] ∨ (∃ x : '?1, ∃ xs : list('?1), a = CONS x xs ∧ LIST_UNIQ xs ∧ ¬MEM x xs)
  #|thm LIST_UNIQ = |- LIST_UNIQ NIL['?1] ∧ (∀ x : '?2, LIST_UNIQ (CONS x NIL['?2])) ∧ (∀ x : '?3, ∀ xs : list('?3), LIST_UNIQ (CONS x xs) <=> ¬MEM x xs ∧ LIST_UNIQ xs)
  #|thm LIST_UNIQ_EQ_PAIRWISE_DISTINCT = |- LIST_UNIQ['?1] = PAIRWISE (λ x y : '?1, ¬(x = y))
  #|thm LIST_UNIQ_COUNT = |- ∀ l : list('A), LIST_UNIQ l <=> (∀ x : 'A, COUNT x l = COND (MEM x l) 1 0)
  #|thm LIST_UNIQ_DELETE1 = |- ∀ l : list('?1), ∀ x : '?1, LIST_UNIQ l ==> LIST_UNIQ (DELETE1 x l)
  #|thm DELETE1_LIST_UNIQ = |- ∀ l : list('A), ∀ x : 'A, ¬MEM x (DELETE1 x l) ∧ LIST_UNIQ (DELETE1 x l) ==> LIST_UNIQ l
  #|thm LIST_UNIQ_APPEND = |- ∀ l m : list('?1), LIST_UNIQ (APPEND l m) <=> LIST_UNIQ l ∧ LIST_UNIQ m ∧ (∀ x : '?1, ¬(MEM x l ∧ MEM x m))
  #|thm CARD_LENGTH = |- ∀ l : list('A), CARD (set_of_list l) <= LENGTH l
  #|thm LIST_UNIQ_CARD_LENGTH = |- ∀ l : list('A), LIST_UNIQ l <=> CARD (set_of_list l) = LENGTH l
  #|thm LIST_UNIQ_LIST_OF_SET = |- ∀ s : '?1 -> bool, FINITE s ==> LIST_UNIQ (list_of_set s)
  #|
  #|state pair_def (|- DELETE1['?1] = `@` (λ DELETE1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> '?1 -> list('?1) -> list('?1), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), (∀ x : '?1, DELETE1 _v1 x NIL['?1] = NIL['?1]) ∧ (∀ x h : '?1, ∀ t : list('?1), DELETE1 _v1 x (CONS h t) = COND (x = h) t (CONS h (DELETE1 _v1 x t)))) (68, 69, 76, 69, 84, 69, 49))
  #|state pair_def DELETE1
  #|state pair_def (|- COUNT['?1] = `@` (λ COUNT : prod(num, prod(num, prod(num, prod(num, num)))) -> '?1 -> list('?1) -> num, ∀ _v1 : prod(num, prod(num, prod(num, prod(num, num)))), (∀ x : '?1, COUNT _v1 x NIL['?1] = 0) ∧ (∀ x h : '?1, ∀ t : list('?1), COUNT _v1 x (CONS h t) = COND (x = h) (SUC (COUNT _v1 x t)) (COUNT _v1 x t))) (67, 79, 85, 78, 84))
  #|state pair_def COUNT
  #|state spec ["DELETE1"] (|- ∃ DELETE1 : '?1 -> list('?1) -> list('?1), (∀ x : '?1, DELETE1 x NIL['?1] = NIL['?1]) ∧ (∀ x h : '?1, ∀ t : list('?1), DELETE1 x (CONS h t) = COND (x = h) t (CONS h (DELETE1 x t)))) => DELETE1
  #|state spec ["COUNT"] (|- ∃ COUNT : '?1 -> list('?1) -> num, (∀ x : '?1, COUNT x NIL['?1] = 0) ∧ (∀ x h : '?1, ∀ t : list('?1), COUNT x (CONS h t) = COND (x = h) (SUC (COUNT x t)) (COUNT x t))) => COUNT
  #|state ind_def LIST_UNIQ_RULES LIST_UNIQ_INDUCT LIST_UNIQ_CASES

///|
fn init {
  @theory.register_interface("Permutation/morelist", theory_interface)
}
