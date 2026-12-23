// Checked-in human-readable theory interface for Permutation/permutation.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/permutation/permutation`.

///|
pub let theory_interface : String =
  #|theory "Permutation/permutation"
  #|
  #|const REVPERM : num -> list(num)
  #|const PERMUTATION : list(num) -> bool
  #|
  #|def REVPERM = `@` (λ REVPERM : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> list(num), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), REVPERM _v1 0 = NIL[num] ∧ (∀ n : num, REVPERM _v1 (SUC n) = CONS n (REVPERM _v1 n))) (82, 69, 86, 80, 69, 82, 77)
  #|def PERMUTATION = (λ _v1 : list(num), PERMUTED (REVPERM (LENGTH _v1)) _v1)
  #|
  #|thm REVPERM = [n : num] |- REVPERM 0 = NIL[num] ∧ REVPERM (SUC n) = CONS n (REVPERM n)
  #|thm MEM_REVPERM = |- ∀ n m : num, MEM m (REVPERM n) <=> m < n
  #|thm LIST_UNIQ_REVPERM = |- ∀ n : num, LIST_UNIQ (REVPERM n)
  #|thm DELETE1_REVPERM = |- ∀ n : num, DELETE1 n (REVPERM (SUC n)) = REVPERM n
  #|thm COUNT_REVPERM = |- ∀ n i : num, COUNT i (REVPERM n) = COND (i < n) 1 0
  #|thm SET_OF_LIST_REVPERM = |- ∀ n : num, set_of_list (REVPERM n) = GSPEC (λ `GEN%PVAR%1` : num, ∃ m : num, SETSPEC `GEN%PVAR%1` (m < n) m)
  #|thm PERMUTATION = |- ∀ l : list(num), PERMUTATION l <=> PERMUTED (REVPERM (LENGTH l)) l
  #|thm PERMUTATION_NIL = |- PERMUTATION NIL[num]
  #|thm PERMUTATION_LIST_UNIQ = |- ∀ l : list(num), PERMUTATION l ==> LIST_UNIQ l
  #|thm PERMUTATION_MEM = |- ∀ l : list(num), PERMUTATION l ==> (∀ i : num, MEM i l <=> i < LENGTH l)
  #|thm PERMUTATION_COUNT = |- ∀ l : list(num), PERMUTATION l <=> (∀ x : num, COUNT x l = COND (x < LENGTH l) 1 0)
  #|thm LIST_UNIQ_PERMUTED_SET_OF_LIST = |- ∀ l1 l2 : list('?1), LIST_UNIQ l1 ∧ LIST_UNIQ l2 ==> (PERMUTED l1 l2 <=> set_of_list l1 = set_of_list l2)
  #|thm PERMUTED_LENGTH_MEM = |- ∀ l l' : list('A), LIST_UNIQ l ∧ LENGTH l = LENGTH l' ∧ (∀ x : 'A, MEM x l <=> MEM x l') ==> PERMUTED l l'
  #|thm PERMUTATION_SET_OF_LIST = |- ∀ l : list(num), PERMUTATION l <=> set_of_list l = GSPEC (λ `GEN%PVAR%1` : num, ∃ n : num, SETSPEC `GEN%PVAR%1` (n < LENGTH l) n)
  #|thm MEM_PERMUTATION = |- ∀ l : list(num), (∀ n : num, n < LENGTH l ==> MEM n l) ==> PERMUTATION l
  #|thm LIST_UNIQ_MEM_PERMUTATION = |- ∀ l : list(num), LIST_UNIQ l ∧ (∀ n : num, MEM n l ==> n < LENGTH l) ==> PERMUTATION l
  #|thm PERMUTATION_UNIQ_LT = |- ∀ l : list(num), PERMUTATION l <=> LIST_UNIQ l ∧ (∀ n : num, MEM n l ==> n < LENGTH l)
  #|
  #|state pair_def (|- REVPERM = `@` (λ REVPERM : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))) -> num -> list(num), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))), REVPERM _v1 0 = NIL[num] ∧ (∀ n : num, REVPERM _v1 (SUC n) = CONS n (REVPERM _v1 n))) (82, 69, 86, 80, 69, 82, 77))
  #|state pair_def REVPERM
  #|state pair_def PERMUTATION
  #|state spec ["REVPERM"] (|- ∃ REVPERM : num -> list(num), REVPERM 0 = NIL[num] ∧ (∀ n : num, REVPERM (SUC n) = CONS n (REVPERM n))) => (|- REVPERM 0 = NIL[num] ∧ (∀ n : num, REVPERM (SUC n) = CONS n (REVPERM n)))

///|
fn init {
  @theory.register_interface("Permutation/permutation", theory_interface)
}
