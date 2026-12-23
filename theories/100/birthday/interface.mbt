// Checked-in human-readable theory interface for 100/birthday.
// Verified by `moon test`; regenerate with `moon run tools/gen_interface.mbtx -- theories/100/birthday`.

///|
pub let theory_interface : String =
  #|theory "100/birthday"
  #|
  #|const `-->` : ('A -> bool) -> ('B -> bool) -> ('A -> 'B) -> bool
  #|
  #|def `-->`['A, 'B] = (λ _v1 : 'A -> bool, λ _v2 : 'B -> bool, GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` ((∀ x : 'A, IN x _v1 ==> IN (f x) _v2) ∧ (∀ x : 'A, ¬IN x _v1 ==> f x = `@` (λ y : 'B, T))) f))
  #|
  #|thm funspace = |- ∀ t : 'B -> bool, ∀ s : 'A -> bool, `-->` s t = GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` ((∀ x : 'A, IN x s ==> IN (f x) t) ∧ (∀ x : 'A, ¬IN x s ==> f x = `@` (λ y : 'B, T))) f)
  #|thm FUNSPACE_EMPTY = [t : '?2 -> bool] |- `-->` EMPTY['?1] t = INSERT (λ x : '?1, `@` (λ y : '?2, T)) EMPTY['?1 -> '?2]
  #|thm HAS_SIZE_FUNSPACE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ m n : num, HAS_SIZE s m ∧ HAS_SIZE t n ==> HAS_SIZE (`-->` s t) (EXP n m)
  #|thm FACT_DIVIDES = |- ∀ m n : num, m <= n ==> (∃ d : num, FACT n = d * FACT m)
  #|thm FACT_DIV_MULT = |- ∀ m n : num, m <= n ==> FACT n = DIV (FACT n) (FACT m) * FACT m
  #|thm HAS_SIZE_FUNSPACE_INJECTIVE = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ m n : num, HAS_SIZE s m ∧ HAS_SIZE t n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (IN f (`-->` s t) ∧ (∀ x y : 'A, IN x s ∧ IN y s ∧ f x = f y ==> x = y)) f)) (COND (n < m) 0 (DIV (FACT n) (FACT (n - m))))
  #|thm HAS_SIZE_DIFF = |- ∀ s t : 'A -> bool, ∀ m n : num, SUBSET s t ∧ HAS_SIZE s m ∧ HAS_SIZE t n ==> HAS_SIZE (DIFF t s) (n - m)
  #|thm BIRTHDAY_THM = |- ∀ s : 'A -> bool, ∀ t : 'B -> bool, ∀ m n : num, HAS_SIZE s m ∧ HAS_SIZE t n ==> HAS_SIZE (GSPEC (λ `GEN%PVAR%1` : 'A -> 'B, ∃ f : 'A -> 'B, SETSPEC `GEN%PVAR%1` (IN f (`-->` s t) ∧ (∃ x y : 'A, IN x s ∧ IN y s ∧ ¬(x = y) ∧ f x = f y)) f)) (COND (m <= n) (EXP n m - DIV (FACT n) (FACT (n - m))) (EXP n m))
  #|thm FACT_DIV_SIMP = |- ∀ m n : num, m < n ==> DIV (FACT n) (FACT m) = n * DIV (FACT (n - 1)) (FACT m)
  #|thm BIRTHDAY_THM_EXPLICIT = |- ∀ s : '?1 -> bool, ∀ t : '?2 -> bool, HAS_SIZE s 23 ∧ HAS_SIZE t 365 ==> 2 * CARD (GSPEC (λ `GEN%PVAR%1` : '?1 -> '?2, ∃ f : '?1 -> '?2, SETSPEC `GEN%PVAR%1` (IN f (`-->` s t) ∧ (∃ x y : '?1, IN x s ∧ IN y s ∧ ¬(x = y) ∧ f x = f y)) f)) >= CARD (`-->` s t)
  #|
  #|state pair_def funspace

///|
fn init {
  @theory.register_interface("100/birthday", theory_interface)
}
