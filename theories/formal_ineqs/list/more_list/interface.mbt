// Checked-in human-readable theory interface for Formal_ineqs/list/more_list.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/formal_ineqs/list/more_list`.

///|
pub let theory_interface : String =
  #|theory "Formal_ineqs/list/more_list"
  #|
  #|const REVERSE_TABLE : (num -> 'A) -> num -> list('A)
  #|const TABLE : (num -> 'A) -> num -> list('A)
  #|const l_seq : num -> num -> list(num)
  #|
  #|def REVERSE_TABLE['A] = `@` (λ REVERSE_TABLE : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> (num -> 'A) -> num -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), (∀ f : num -> 'A, REVERSE_TABLE _v1 f 0 = NIL['A]) ∧ (∀ f : num -> 'A, ∀ i : num, REVERSE_TABLE _v1 f (SUC i) = CONS (f i) (REVERSE_TABLE _v1 f i))) (82, 69, 86, 69, 82, 83, 69, 95, 84, 65, 66, 76, 69)
  #|def TABLE['A] = (λ _v1 : num -> 'A, λ _v2 : num, REVERSE (REVERSE_TABLE _v1 _v2))
  #|def l_seq = (λ _v1 _v2 : num, TABLE (λ i : num, _v1 + i) (_v2 + 1 - _v1))
  #|
  #|thm REVERSE_TABLE = [f : num -> 'A, i : num] |- REVERSE_TABLE f 0 = NIL['A] ∧ REVERSE_TABLE f (SUC i) = CONS (f i) (REVERSE_TABLE f i)
  #|thm TABLE = |- ∀ f : num -> 'A, ∀ k : num, TABLE f k = REVERSE (REVERSE_TABLE f k)
  #|thm l_seq = |- ∀ m n : num, l_seq n m = TABLE (λ i : num, n + i) (m + 1 - n)
  #|thm LENGTH_REVERSE_TABLE = |- ∀ f : num -> 'A, ∀ n : num, LENGTH (REVERSE_TABLE f n) = n
  #|thm LENGTH_REVERSE = |- ∀ l : list('A), LENGTH (REVERSE l) = LENGTH l
  #|thm LENGTH_TABLE = |- ∀ f : num -> 'A, ∀ n : num, LENGTH (TABLE f n) = n
  #|thm EL_TABLE = |- ∀ f : num -> 'A, ∀ n i : num, i < n ==> EL i (TABLE f n) = f i
  #|thm TABLE_0 = |- ∀ f : num -> 'A, TABLE f 0 = NIL['A]
  #|thm TABLE_SUC = |- ∀ f : num -> 'A, ∀ n : num, TABLE f (SUC n) = APPEND (TABLE f n) (CONS (f n) NIL['A])
  #|thm LIST_EL_EQ = |- ∀ ul vl : list('A), ul = vl <=> LENGTH ul = LENGTH vl ∧ (∀ j : num, j < LENGTH ul ==> EL j ul = EL j vl)
  #|thm LENGTH_L_SEQ = [m : num, n : num] |- LENGTH (l_seq n m) = m + 1 - n
  #|thm EL_L_SEQ = |- ∀ i m n : num, i < m + 1 - n ==> EL i (l_seq n m) = n + i
  #|thm L_SEQ_NIL = |- ∀ n m : num, l_seq n m = NIL[num] <=> m < n
  #|thm L_SEQ_NN = |- ∀ n : num, l_seq n n = CONS n NIL[num]
  #|thm L_SEQ_CONS = |- ∀ n m : num, n <= m ==> l_seq n m = CONS n (l_seq (n + 1) m)
  #|thm LENGTH_BUTLAST = |- ∀ l : list('?1), LENGTH (BUTLAST l) = LENGTH l - 1
  #|thm EL_BUTLAST = |- ∀ l : list('A), ∀ i : num, i < LENGTH l - 1 ==> EL i (BUTLAST l) = EL i l
  #|
  #|state pair_def (|- REVERSE_TABLE['A] = `@` (λ REVERSE_TABLE : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))) -> (num -> 'A) -> num -> list('A), ∀ _v1 : prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, prod(num, num)))))))))))), (∀ f : num -> 'A, REVERSE_TABLE _v1 f 0 = NIL['A]) ∧ (∀ f : num -> 'A, ∀ i : num, REVERSE_TABLE _v1 f (SUC i) = CONS (f i) (REVERSE_TABLE _v1 f i))) (82, 69, 86, 69, 82, 83, 69, 95, 84, 65, 66, 76, 69))
  #|state pair_def REVERSE_TABLE
  #|state pair_def TABLE
  #|state pair_def l_seq
  #|state spec ["REVERSE_TABLE"] (|- ∃ REVERSE_TABLE : (num -> 'A) -> num -> list('A), (∀ f : num -> 'A, REVERSE_TABLE f 0 = NIL['A]) ∧ (∀ f : num -> 'A, ∀ i : num, REVERSE_TABLE f (SUC i) = CONS (f i) (REVERSE_TABLE f i))) => (|- (∀ f : num -> 'A, REVERSE_TABLE f 0 = NIL['A]) ∧ (∀ f : num -> 'A, ∀ i : num, REVERSE_TABLE f (SUC i) = CONS (f i) (REVERSE_TABLE f i)))

///|
fn init {
  @theory.register_interface("Formal_ineqs/list/more_list", theory_interface)
}
