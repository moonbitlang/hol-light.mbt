// Checked-in human-readable theory interface for Permutation/nummax.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/permutation/nummax`.

///|
pub let theory_interface : String =
  #|theory "Permutation/nummax"
  #|
  #|const MAXL : list(num) -> num
  #|
  #|def MAXL = `@` (λ MAXL : prod(num, prod(num, prod(num, num))) -> list(num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), MAXL _v1 NIL[num] = 0 ∧ (∀ h : num, ∀ t : list(num), MAXL _v1 (CONS h t) = MAX h (MAXL _v1 t))) (77, 65, 88, 76)
  #|
  #|thm MAX_LT = |- ∀ m n p : num, MAX m n < p <=> m < p ∧ n < p
  #|thm MAX_LE = |- ∀ m n p : num, MAX m n <= p <=> m <= p ∧ n <= p
  #|thm LT_MAX = |- ∀ m n p : num, p < MAX m n <=> p < m ∨ p < n
  #|thm LE_MAX = |- ∀ m n p : num, p <= MAX m n <=> p <= m ∨ p <= n
  #|thm MAX_SYM = |- ∀ m n : num, MAX n m = MAX m n
  #|thm MAX_ASSOC = |- ∀ m n p : num, MAX (MAX m n) p = MAX m (MAX n p)
  #|thm MAX_ACI = |- (∀ m n : num, MAX n m = MAX m n) ∧ (∀ m n p : num, MAX (MAX m n) p = MAX m (MAX n p)) ∧ (∀ m n p : num, MAX m (MAX n p) = MAX n (MAX m p)) ∧ (∀ m : num, MAX m m = m) ∧ (∀ m n : num, MAX m (MAX m n) = MAX m n)
  #|thm MAX_0 = |- (∀ n : num, MAX n 0 = n) ∧ (∀ n : num, MAX 0 n = n)
  #|thm MAXL = |- MAXL NIL[num] = 0 ∧ (∀ h : num, ∀ t : list(num), MAXL (CONS h t) = MAX h (MAXL t))
  #|thm MAXL_LE = |- ∀ l : list(num), ∀ n : num, MAXL l <= n <=> ALL (λ m : num, m <= n) l
  #|thm LT_MAXL = |- ∀ l : list(num), ∀ n : num, n < MAXL l <=> EX (λ m : num, n < m) l
  #|thm LE_MAXL = |- ∀ n : num, ∀ l : list(num), MEM n l ==> n <= MAXL l
  #|thm MEM_MAXL = |- ∀ l : list(num), ¬NULL l ==> MEM (MAXL l) l
  #|
  #|state pair_def (|- MAXL = `@` (λ MAXL : prod(num, prod(num, prod(num, num))) -> list(num) -> num, ∀ _v1 : prod(num, prod(num, prod(num, num))), MAXL _v1 NIL[num] = 0 ∧ (∀ h : num, ∀ t : list(num), MAXL _v1 (CONS h t) = MAX h (MAXL _v1 t))) (77, 65, 88, 76))
  #|state pair_def MAXL
  #|state spec ["MAXL"] (|- ∃ MAXL : list(num) -> num, MAXL NIL[num] = 0 ∧ (∀ h : num, ∀ t : list(num), MAXL (CONS h t) = MAX h (MAXL t))) => MAXL

///|
fn init {
  @theory.register_interface("Permutation/nummax", theory_interface)
}
